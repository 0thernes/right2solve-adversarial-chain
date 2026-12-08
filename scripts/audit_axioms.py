#!/usr/bin/env python3
# SPDX-License-Identifier: Apache-2.0
# Copyright (c) 2026 Alexander Stephen Donahue
"""Build the Lean 4.35.0 library, print every headline theorem's axioms, and fail closed.

Allowed axioms are exactly the subset of {propext, Quot.sound}.
`Classical.choice`, `sorryAx`, `Lean.ofReduceBool`, and `Lean.trustCompiler` are failures.
The bundled `leanchecker --fresh` kernel is run on `PalomarSolution` when the toolchain provides it.
Kernels that are not installed are recorded as `not_available` and are not reported as passes.
"""
from __future__ import annotations

import json
import os
import re
import subprocess
import sys
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
LEAN = ROOT / "lean"
RESULTS = ROOT / "results"
ALLOWED = {"propext", "Quot.sound"}
FORBIDDEN = {"Classical.choice", "sorryAx", "Lean.ofReduceBool", "Lean.trustCompiler", "quot.sound"}

ELAN = Path.home() / ".elan" / "bin"
if ELAN.is_dir():
    os.environ["PATH"] = str(ELAN) + os.pathsep + os.environ.get("PATH", "")


def run(cmd: list[str], cwd: Path) -> tuple[int, str, str, float]:
    t0 = time.perf_counter()
    proc = subprocess.run(cmd, cwd=str(cwd), stdout=subprocess.PIPE, stderr=subprocess.PIPE)
    dt = time.perf_counter() - t0
    out = proc.stdout.decode("utf-8", errors="replace")
    err = proc.stderr.decode("utf-8", errors="replace")
    return proc.returncode, out, err, dt


def parse_axioms(raw: str) -> list[dict[str, object]]:
    """Join Lean's wrapped `#print axioms` lines and parse each theorem."""
    text = re.sub(r"\n\s+", " ", raw)
    rows: list[dict[str, object]] = []
    for line in text.splitlines():
        line = line.strip()
        if not line:
            continue
        if "does not depend on any axioms" in line:
            name = line.split("'", 2)[1]
            rows.append({"theorem": name, "axioms": []})
            continue
        m = re.search(r"'([^']+)' depends on axioms: \[([^\]]*)\]", line)
        if not m:
            raise SystemExit(f"unparsed axiom line: {line}")
        axs = [a.strip() for a in m.group(2).split(",") if a.strip()]
        rows.append({"theorem": m.group(1), "axioms": axs})
    return rows


def main() -> None:
    skip_build = "--skip-build" in sys.argv
    RESULTS.mkdir(parents=True, exist_ok=True)
    surface = subprocess.run([sys.executable, str(ROOT / "scripts" / "lean_surface_audit.py")], cwd=str(ROOT))
    if surface.returncode != 0:
        sys.exit(surface.returncode)

    report: dict[str, object] = {
        "toolchain": (LEAN / "lean-toolchain").read_text(encoding="utf-8").strip(),
        "zero_mathlib": True,
        "allowed_axioms": sorted(ALLOWED),
        "classical_choice_count": None,
    }
    if not skip_build:
        rc, out, err, dt = run(["lake", "build"], LEAN)
        report["lake_build"] = {"status": "PASS" if rc == 0 else "FAIL", "seconds": round(dt, 2)}
        if rc != 0:
            sys.stderr.write(out + err)
            print("lake build FAILED")
            sys.exit(1)
        print(f"lake build PASS ({dt:.2f}s)")

    rc, out, err, dt = run(["lake", "env", "lean", "VerifyAxioms.lean"], LEAN)
    if rc != 0:
        sys.stderr.write(out + err)
        print("VerifyAxioms.lean FAILED")
        sys.exit(1)
    (RESULTS / "lean_axioms_verbatim.txt").write_text(out if out.endswith("\n") else out + "\n", encoding="utf-8")
    rows = parse_axioms(out)
    observed: set[str] = set()
    bad: list[str] = []
    zero = 0
    for row in rows:
        axs = row["axioms"]
        assert isinstance(axs, list)
        if not axs:
            zero += 1
        for a in axs:
            observed.add(str(a))
            if str(a) not in ALLOWED or str(a) in FORBIDDEN:
                bad.append(f"{row['theorem']}: {a}")
    if "Classical.choice" in out or "sorryAx" in out or "Lean.ofReduceBool" in out:
        bad.append("forbidden axiom name appears in the verbatim report")
    report["audited_theorems"] = len(rows)
    report["zero_axiom_theorems"] = zero
    report["observed_axioms"] = sorted(observed)
    report["classical_choice_count"] = 0 if not any("Classical.choice" in b for b in bad) and "Classical.choice" not in observed else 1
    report["theorems"] = rows
    report["verify_axioms_seconds"] = round(dt, 2)
    if len(rows) < 70:
        bad.append(f"expected at least 70 headline theorems, parsed {len(rows)}")
    if bad:
        report["status"] = "FAIL"
        (RESULTS / "axiom_report.json").write_text(json.dumps(report, indent=2) + "\n", encoding="utf-8")
        print("AXIOM AUDIT FAIL")
        for line in bad:
            print(f"  {line}")
        sys.exit(1)

    rc, out, err, dt = run(["lake", "env", "leanchecker", "--fresh", "PalomarSolution"], LEAN)
    if rc == 0:
        checker = {"status": "PASS", "seconds": round(dt, 2)}
        print(f"leanchecker --fresh PalomarSolution PASS ({dt:.2f}s)")
    elif "executable file not found" in err or "not found" in err.lower():
        checker = {"status": "not_available", "seconds": round(dt, 2)}
        print("leanchecker not_available")
    else:
        report["leanchecker"] = {"status": "FAIL", "seconds": round(dt, 2), "stderr": err[-2000:]}
        report["status"] = "FAIL"
        (RESULTS / "axiom_report.json").write_text(json.dumps(report, indent=2) + "\n", encoding="utf-8")
        sys.stderr.write(err)
        print("leanchecker FAILED")
        sys.exit(1)
    report["leanchecker"] = checker
    report["status"] = "PASS"
    (RESULTS / "axiom_report.json").write_text(json.dumps(report, indent=2) + "\n", encoding="utf-8")
    print(
        f"AXIOM AUDIT PASS: {len(rows)} theorems, {zero} with [], "
        f"observed={sorted(observed)}, Classical.choice=0"
    )


if __name__ == "__main__":
    main()
