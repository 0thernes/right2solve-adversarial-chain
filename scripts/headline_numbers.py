#!/usr/bin/env python3
# SPDX-License-Identifier: Apache-2.0
# Copyright (c) 2026 Alexander Stephen Donahue
"""Check that README.md repeats the numbers produced by the axiom and refutation scripts.

The script does not invent counts. It reads results/axiom_report.json and refutations.json.
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


def phrases(axiom: dict[str, object], refs: dict[str, object]) -> list[str]:
    observed = ", ".join(str(a) for a in axiom["observed_axioms"])
    kinds = refs["by_kind"]
    assert isinstance(kinds, dict)
    kind_text = ", ".join(f"{k} {kinds[k]}" for k in sorted(kinds))
    statuses = refs["by_upstream_status"]
    assert isinstance(statuses, dict)
    status_text = ", ".join(f"{k} {statuses[k]}" for k in sorted(statuses))
    return [
        f"{axiom['audited_theorems']} audited theorems",
        f"{axiom['zero_axiom_theorems']} with no axioms",
        f"observed axioms `{observed}`",
        "Classical.choice count 0",
        f"{refs['count']} refutation rows",
        kind_text,
        status_text,
        f"LTS-ready {refs['lts_ready']}",
        f"exact upstream negations {refs['negates_exact_upstream_type']}",
        str(refs["lts_commit"]),
    ]


def main() -> None:
    axiom_path = ROOT / "results" / "axiom_report.json"
    ref_path = ROOT / "refutations.json"
    if not axiom_path.is_file():
        raise SystemExit("missing results/axiom_report.json; run python scripts/audit_axioms.py")
    if not ref_path.is_file():
        raise SystemExit("missing refutations.json; run python scripts/build_refutation_catalog.py")
    axiom = json.loads(axiom_path.read_text(encoding="utf-8"))
    refs = json.loads(ref_path.read_text(encoding="utf-8"))
    if axiom.get("status") != "PASS":
        raise SystemExit("axiom_report.json status is not PASS")
    if axiom.get("classical_choice_count") != 0:
        raise SystemExit("classical_choice_count is not 0")
    needed = phrases(axiom, refs)
    readme = (ROOT / "README.md").read_text(encoding="utf-8")
    begin = "<!-- HEADLINE:BEGIN -->"
    end = "<!-- HEADLINE:END -->"
    if begin not in readme or end not in readme:
        raise SystemExit("README.md is missing HEADLINE markers")
    block = readme.split(begin, 1)[1].split(end, 1)[0]
    missing = [p for p in needed if p not in block]
    payload = {
        "phrases": needed,
        "audited_theorems": axiom["audited_theorems"],
        "zero_axiom_theorems": axiom["zero_axiom_theorems"],
        "observed_axioms": axiom["observed_axioms"],
        "classical_choice_count": axiom["classical_choice_count"],
        "refutation_rows": refs["count"],
        "by_kind": refs["by_kind"],
        "by_upstream_status": refs["by_upstream_status"],
        "lts_ready": refs["lts_ready"],
        "negates_exact_upstream_type": refs["negates_exact_upstream_type"],
        "lts_commit": refs["lts_commit"],
        "leanchecker": axiom.get("leanchecker", {}).get("status"),
    }
    (ROOT / "results" / "headline_numbers.json").write_text(json.dumps(payload, indent=2) + "\n", encoding="utf-8")
    if missing:
        print("HEADLINE CHECK FAIL; README block is missing:")
        for p in missing:
            print(f"  {p}")
        sys.exit(1)
    print("HEADLINE CHECK PASS: " + "; ".join(needed[:4]))


if __name__ == "__main__":
    main()
