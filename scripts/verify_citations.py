#!/usr/bin/env python3
# SPDX-License-Identifier: Apache-2.0
# Copyright (c) 2026 Alexander Stephen Donahue
"""Live Crossref REST API verification of every DOI in `paper/references.bib` (Rules R5-R6)."""
from __future__ import annotations

import json
import os
import re
import urllib.parse
import urllib.request
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
BIB = ROOT / "paper" / "references.bib"
OUT = ROOT / "results" / "citation_verification.json"
OUT.parent.mkdir(parents=True, exist_ok=True)


def extract_field(body: str, name: str) -> str:
    m = re.search(rf"\b{name}\s*=\s*\{{", body)
    if not m:
        return ""
    depth = 1
    i = m.end()
    out = []
    while i < len(body) and depth > 0:
        ch = body[i]
        if ch == "{":
            depth += 1
        elif ch == "}":
            depth -= 1
            if depth == 0:
                break
        out.append(ch)
        i += 1
    return "".join(out)


def strip_tex(s: str) -> str:
    s = re.sub(r"\\[a-zA-Z]+\s*", "", s)
    s = re.sub(r"\\['\"`^~=.H]", "", s)
    s = s.replace("{", "").replace("}", "").replace("$", "")
    return s


def main() -> None:
    txt = BIB.read_text(encoding="utf-8")
    entries = re.findall(r"@\w+\{([^,]+),(.*?)\n\}", txt, flags=re.DOTALL)
    mailto = os.environ.get("CROSSREF_MAILTO", "0_0@0thernes.art")
    results = []
    failures = []
    for key, body in entries:
        doi = extract_field(body, "doi").strip()
        if not doi:
            results.append({"key": key, "doi": None, "status": "NO_DOI_ARXIV_OR_PREPRINT"})
            continue
        url = f"https://api.crossref.org/works/{urllib.parse.quote(doi, safe='')}"
        req = urllib.request.Request(
            url, headers={"User-Agent": f"right2solve-adversarial-chain/1.0 (mailto:{mailto})"}
        )
        try:
            with urllib.request.urlopen(req, timeout=15) as resp:
                data = json.loads(resp.read().decode("utf-8"))["message"]
                title = (data.get("title") or [""])[0]
                authors = [a.get("family", "") for a in data.get("author", [])[:4]]
                bib_title = extract_field(body, "title")
                norm = lambda s: {
                    w
                    for w in re.findall(r"[a-z]{4,}", strip_tex(s).lower())
                    if w not in {"with", "from", "that", "this", "over"}
                }
                bt, ct = norm(bib_title), norm(title)
                overlap = len(bt & ct) / max(1, min(len(bt), len(ct)))
                if overlap < 0.5:
                    raise ValueError(f"Title mismatch (overlap={overlap:.2f}): bib='{bib_title}' vs crossref='{title}'")
                year = None
                for fld in ("published-print", "published-online", "issued"):
                    parts = (data.get(fld) or {}).get("date-parts")
                    if parts and parts[0]:
                        year = parts[0][0]
                        break
                results.append(
                    {
                        "key": key,
                        "doi": doi,
                        "http_status": 200,
                        "crossref_title": title,
                        "crossref_authors_head": authors,
                        "crossref_year": year,
                        "status": "VERIFIED",
                    }
                )
                print(f"  [OK] {key:22s} | {doi} -> {title[:65]} ({year})")
        except Exception as exc:
            failures.append((key, doi, str(exc)))
            results.append({"key": key, "doi": doi, "status": "FAIL", "error": str(exc)})
            print(f"  [FAIL] {key:22s} | {doi} -> {exc}")

    report = {
        "bib_file": "paper/references.bib",
        "total_entries": len(entries),
        "verified_dois": sum(1 for r in results if r["status"] == "VERIFIED"),
        "failed_dois": len(failures),
        "entries": results,
        "status": "PASS" if not failures else "FAIL",
    }
    OUT.write_text(json.dumps(report, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    if failures:
        raise SystemExit(f"Citation DOI verification failed for: {failures}")
    print(f"ALL {report['verified_dois']} DOIs VERIFIED LIVE AGAINST CROSSREF REST API!")


if __name__ == "__main__":
    main()
