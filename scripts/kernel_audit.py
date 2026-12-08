#!/usr/bin/env python3
# SPDX-License-Identifier: Apache-2.0
# Copyright (c) 2026 Alexander Stephen Donahue
"""Kernel axiom audit for every Lake package in a repository.

For each package (a directory holding lakefile.toml) this script:
  1. statically scans proof modules, with comments stripped, for sorry, admit,
     native_decide, implemented_by, extern and custom `axiom` declarations;
  2. generates a Lean file with one `#print axioms` per theorem/lemma declared in
     the built modules and runs it with `lake env lean` (the kernel is the judge);
  3. writes results/kernel_axiom_audit.json and results/kernel_axiom_audit.tsv;
  4. exits non-zero if any theorem depends on an axiom outside the allowlist
     {propext, Classical.choice, Quot.sound} (or --allow), on sorryAx or
     Lean.ofReduceBool, or if a banned token / custom axiom is found in a proof module.

Challenge stubs (Challenge.lean, PalomarChallenge.lean) intentionally contain `sorry` and
are excluded from the build and the audit, and are counted separately.
Upstream snapshots and fixtures (data/**) are third-party text and are not audited.

Design follows the HumanLean convention (0thernes/HumanLean, VerifyAxioms.lean: allowlist
{propext, Classical.choice, Quot.sound}; sorryAx and Lean.ofReduceBool are not on it).

Usage: python3 scripts/kernel_audit.py [--allow propext,Quot.sound] [--root DIR] [--only PKGDIR ...]
"""
from __future__ import annotations

import argparse, json, os, re, subprocess, sys
from pathlib import Path

STUBS = {"Challenge.lean", "PalomarChallenge.lean"}
SKIP_DIRS = {".git", ".lake", "node_modules", "data", "fixtures", "lean-bridge", "outreach", "dist"}
DECL = re.compile(r'^\s*(?:@\[[^\]]*\]\s*)*(?:public\s+)?(private\s+)?(?:protected\s+|noncomputable\s+|scoped\s+)*(theorem|lemma)\s+([^\s:({\[⦃]+)')
AXIOM = re.compile(r'^\s*(?:public\s+|private\s+)*axiom\s+')
NS_OPEN = re.compile(r'^\s*namespace\s+(\S+)')
SEC_OPEN = re.compile(r'^\s*(?:noncomputable\s+)?section\b')
MUTUAL = re.compile(r'^\s*mutual\b')
END = re.compile(r'^\s*end\b')
BANNED = {k: re.compile(rf'\b{k}\b') for k in ("sorry", "admit", "native_decide", "implemented_by", "extern")}
AX_LINE = re.compile(r"^'([^']+)' (?:depends on axioms: \[(.*)\]|does not depend on any axioms)$")


def strip_comments(text: str) -> str:
    out, i, depth, n = [], 0, 0, len(text)
    while i < n:
        if text.startswith('/-', i):
            depth += 1; i += 2; out.append('  '); continue
        if depth and text.startswith('-/', i):
            depth -= 1; i += 2; out.append('  '); continue
        if depth:
            out.append('\n' if text[i] == '\n' else ' '); i += 1; continue
        if text.startswith("'\"'", i):
            out.append("   "); i += 3; continue
        if text.startswith('--', i):
            j = text.find('\n', i); j = n if j == -1 else j
            out.append(' ' * (j - i)); i = j; continue
        out.append(text[i]); i += 1
    return ''.join(out)


def packages(root: Path):
    for p in sorted(root.rglob('lakefile.toml')):
        if any(part in {'.lake', 'node_modules', '.git'} for part in p.parts):
            continue
        yield p.parent


def own_sources(pkg: Path):
    for p in sorted(pkg.rglob('*.lean')):
        rel = p.relative_to(pkg)
        if any(part in SKIP_DIRS for part in rel.parts[:-1]):
            continue
        yield p, rel


def olean_exists(pkg: Path, mod: str) -> bool:
    parts = mod.split('.')
    return (pkg / '.lake' / 'build' / 'lib' / 'lean' / Path(*parts)).with_suffix('.olean').exists()


def audit_pkg(pkg: Path, allow: set[str], root: Path) -> dict:
    res = {"package": str(pkg.relative_to(root)) or ".", "toolchain": (pkg / 'lean-toolchain').read_text().strip() if (pkg / 'lean-toolchain').exists() else None,
           "proof_modules": 0, "stub_modules": 0, "unbuilt_modules": [], "scan_hits": [], "theorems": [], "errors": []}
    mods, decls = [], []
    for p, rel in own_sources(pkg):
        if rel.name in STUBS:
            res["stub_modules"] += 1; continue
        if rel.name in {"VerifyAxioms.lean", "AxiomAudit_tmp.lean", "AxiomScan_tmp.lean", "AxiomScan.lean"}:
            continue
        mod = '.'.join(rel.with_suffix('').parts)
        text = strip_comments(p.read_text(encoding='utf-8', errors='replace'))
        stack = []
        for ln, line in enumerate(text.splitlines(), 1):
            if NS_OPEN.match(line):
                stack.append(NS_OPEN.match(line).group(1)); continue
            if SEC_OPEN.match(line):
                stack.append(None); continue
            if MUTUAL.match(line):
                stack.append(None); continue
            if END.match(line) and stack:
                stack.pop(); continue
            for k, rx in BANNED.items():
                if rx.search(line):
                    res["scan_hits"].append({"file": str(rel), "line": ln, "token": k})
            if AXIOM.match(line):
                res["scan_hits"].append({"file": str(rel), "line": ln, "token": "axiom_decl"})
            m = DECL.match(line)
            if m:
                ns = [s for s in stack if s]
                nm = m.group(3)
                decl_priv = bool(m.group(2))
                full = nm[len('_root_.'):] if nm.startswith('_root_.') else '.'.join(ns + [nm])
                decls.append((mod, full, str(rel), ln, decl_priv))
        if olean_exists(pkg, mod):
            mods.append(mod)
        else:
            res["unbuilt_modules"].append(str(rel))
        res["proof_modules"] += 1
    if not mods:
        res["errors"].append("no built modules"); return res
    built = set(mods)
    names = [d for d in decls if d[0] in built]
    res["decls_in_unbuilt_modules"] = [{"name": d[1], "file": d[2], "line": d[3]} for d in decls if d[0] not in built]
    audit = pkg / 'AxiomScan_tmp.lean'
    nfile = pkg / 'AxiomScan_names_tmp.txt'
    namesfile_src = Path(__file__).resolve().parent / 'AxiomScan.lean'
    audit.write_text(namesfile_src.read_text(encoding='utf-8'), encoding='utf-8')
    # Resolve the module roots: root libraries listed in lakefile.toml, else the top-level module of each module.
    lake = (pkg / 'lakefile.toml').read_text(encoding='utf-8')
    roots = re.findall(r'\[\[(?:lean_lib)\]\][^\[]*?name\s*=\s*"([^"]+)"', lake, re.S)
    skip_roots = {"Challenge", "PalomarChallenge", "VerifyAxioms"}
    roots = {r for r in roots if olean_exists(pkg, r) and r not in skip_roots}
    # Also import every built proof module directly, so modules that no root library imports
    # (e.g. AdversarialTests.lean / NonVacuity.lean that are not lean_lib targets) are in the environment.
    roots |= {m for m in built if m.split('.')[0] not in skip_roots and m not in skip_roots}
    roots = sorted(roots)
    nfile.write_text('\n'.join(n for (_, n, _, _, _) in names) + '\n', encoding='utf-8')
    try:
        pr = subprocess.run(['lake', 'env', 'lean', '--run', audit.name, nfile.name] + roots, cwd=pkg,
                            capture_output=True, text=True, timeout=1800)
    finally:
        audit.unlink(missing_ok=True); nfile.unlink(missing_ok=True)
    seen, vis = {}, {}
    if pr.returncode != 0 or 'AXREP_TOTAL' not in pr.stdout:
        res["errors"].append(f"scanner exit {pr.returncode}: " + ' | '.join(l for l in (pr.stdout + pr.stderr).splitlines() if 'error' in l)[:600])
    for ln in (pr.stdout + pr.stderr).splitlines():
        p = ln.split('\t')
        if len(p) == 4 and p[0] == 'AXREP':
            if p[2] == 'MISSING':
                continue
            ax = p[3].strip()
            seen[p[1]] = [a.strip() for a in ax[1:-1].split(',')] if ax[1:-1].strip() else []
            vis[p[1]] = p[2]
    for (m, n, f, l, dp) in names:
        key = next((k for k in seen if k == n or k.endswith('.' + n) or n.endswith('.' + k)), None)
        axs = seen.get(key) if key else None
        res["theorems"].append({"name": key or n, "module": m, "file": f, "line": l,
                                "visibility": vis.get(key, "private" if dp else "public"),
                                "axioms": axs, "ok": axs is not None and all(a in allow for a in axs)})
    return res


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument('--allow', default='propext,Classical.choice,Quot.sound')
    ap.add_argument('--root', default='.')
    ap.add_argument('--only', nargs='*')
    ap.add_argument('--out', default='results/kernel_axiom_audit')
    a = ap.parse_args()
    root = Path(a.root).resolve()
    allow = set(a.allow.split(','))
    reports = []
    for pkg in packages(root):
        if a.only and str(pkg.relative_to(root)) not in a.only:
            continue
        print(f'== {pkg.relative_to(root)}', flush=True)
        reports.append(audit_pkg(pkg, allow, root))
    total = sum(len(r["theorems"]) for r in reports)
    bad = [(r["package"], t["name"], t["axioms"]) for r in reports for t in r["theorems"] if not t["ok"]]
    hits = [(r["package"], h) for r in reports for h in r["scan_hits"]]
    out = {"allow": sorted(allow), "theorem_count": total, "failing": len(bad), "scan_hits": len(hits), "packages": reports}
    outp = root / a.out
    outp.parent.mkdir(parents=True, exist_ok=True)
    outp.with_suffix('.json').write_text(json.dumps(out, indent=1, ensure_ascii=False) + '\n', encoding='utf-8')
    with outp.with_suffix('.tsv').open('w', encoding='utf-8', newline='\n') as f:
        f.write('package\tmodule\ttheorem\tvisibility\taxioms\tallowed\n')
        for r in reports:
            for t in r["theorems"]:
                ax = 'MISSING' if t["axioms"] is None else (','.join(t["axioms"]) or '[]')
                f.write(f'{r["package"]}\t{t["module"]}\t{t["name"]}\t{t["visibility"]}\t{ax}\t{"yes" if t["ok"] else "NO"}\n')
    for r in reports:
        print(f'{r["package"]}: {len(r["theorems"])} theorems, {sum(1 for t in r["theorems"] if not t["ok"])} failing, '
              f'{len(r["scan_hits"])} scan hits, {r["stub_modules"]} stub modules, errors={len(r["errors"])}')
    print(f'TOTAL {total} theorems, {len(bad)} failing, {len(hits)} scan hits')
    return 1 if (bad or hits) else 0


if __name__ == '__main__':
    sys.exit(main())
