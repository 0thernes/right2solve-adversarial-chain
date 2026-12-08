#!/usr/bin/env python3
# SPDX-License-Identifier: Apache-2.0
# Copyright (c) 2026 Alexander Stephen Donahue
"""Enforce exact consistency across README.md, CLAIMS.md, results/six_kernel_report.json,
results/lean_axioms_verbatim.txt, and results/polyglot_oracle_report.json (Rules R5-R6).
"""
from __future__ import annotations

import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


def main() -> None:
    readme = (ROOT / "README.md").read_text(encoding="utf-8")
    claims = (ROOT / "CLAIMS.md").read_text(encoding="utf-8")
    axioms_txt = (ROOT / "results" / "lean_axioms_verbatim.txt").read_text(encoding="utf-8")
    six_kernel = json.loads((ROOT / "results" / "six_kernel_report.json").read_text(encoding="utf-8"))
    polyglot = json.loads((ROOT / "results" / "polyglot_oracle_report.json").read_text(encoding="utf-8"))

    # 1. Six-kernel status and zero Classical.choice
    kernels = six_kernel["kernels"]
    for kname in ("lean4_primary", "leanchecker", "leanchecker_paranoid", "nanoda_bin", "con_leche", "con_ron"):
        assert kernels[kname]["status"] == "PASS", f"Kernel {kname} did not PASS!"
    assert six_kernel["palomar_parity"]["status"] == "PASS", "Palomar parity did not PASS!"
    assert six_kernel["negative_tamper_test"]["status"] == "PASS", "Negative tamper test did not PASS!"
    assert six_kernel["classical_choice_forbidden"] is True
    assert "Classical.choice" not in kernels["lean4_primary"]["observed_axioms"]
    assert "Classical.choice" not in axioms_txt, "Classical.choice found in lean_axioms_verbatim.txt!"
    assert "sorryAx" not in axioms_txt, "sorryAx found in lean_axioms_verbatim.txt!"
    assert "Lean.ofReduceBool" not in axioms_txt, "Lean.ofReduceBool found!"
    assert "Lean.trustCompiler" not in axioms_txt, "Lean.trustCompiler found!"

    thm_count = kernels["lean4_primary"]["audited_theorems"]
    zero_ax_count = kernels["lean4_primary"]["zero_axiom_theorems"]
    assert f"{thm_count} audited theorems" in readme, f"README missing '{thm_count} audited theorems'"
    assert f"{zero_ax_count} `[]`-axiom" in readme, f"README missing '{zero_ax_count} `[]`-axiom'"

    # 2. Polyglot canonical FNV-1a64 digest parity
    assert polyglot["status"] == "PASS", "polyglot_oracle_report.json status != PASS"
    digest = polyglot["canonical_fnv1a64"]
    assert re.fullmatch(r"0x[0-9a-f]{16}", digest), f"Unexpected digest format: {digest}"
    assert digest in readme, f"README missing canonical FNV-1a64 digest {digest}"

    # 3. Legal/identity hygiene
    for name, text in [("README.md", readme), ("CLAIMS.md", claims)]:
        assert "0thernes LLC" not in text, f"Forbidden legal string '0thernes LLC' found in {name}"
    assert "Alexander Stephen Donahue" in readme, "README missing author name"

    headline = subprocess_headline()
    print(
        f"README/AXIOM/ORACLE SYNC PASS: {thm_count} theorems ({zero_ax_count} zero-axiom, 0 Classical.choice), "
        f"6/6 stored Lean kernel receipt PASS, polyglot digest {digest} parity verified. {headline}"
    )


def subprocess_headline() -> str:
    import subprocess
    proc = subprocess.run(
        [sys.executable, str(ROOT / "scripts" / "headline_numbers.py")],
        cwd=str(ROOT),
        stdout=subprocess.PIPE,
        stderr=subprocess.STDOUT,
        text=True,
    )
    if proc.returncode != 0:
        raise SystemExit(proc.stdout)
    return proc.stdout.strip()


if __name__ == "__main__":
    main()
