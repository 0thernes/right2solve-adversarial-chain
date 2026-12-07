# SPDX-License-Identifier: Apache-2.0
# Copyright (c) 2026 Alexander Stephen Donahue
"""Falsifiable per-claim tests (C1-C6), negative tests, and golden receipt tests."""
from __future__ import annotations

import json
import sys
from fractions import Fraction
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "oracles" / "python"))

from verify_chain import compute_oracle, gram_det_cleared, my_c123  # noqa: E402


def test_c1_murakami_yano_duality_and_codim2_degeneracy() -> None:
    # LTS PR #58547 witness: swapped det vanishes while true MY det = -64 = disc
    assert gram_det_cleared(1, 1, 2, -1, 2, 1) == 0
    assert gram_det_cleared(1, 1, 1, -1, 2, 2) == -64
    c1, c2, c3 = my_c123(1, 1, 1, -1, 2, 2)
    assert c2 * c2 - 4 * c3 * c1 == -64

    # Codimension-2 escape to infinity: c3 = c2 = 0, c1 = 45/2 != 0
    ic1, ic2, ic3 = my_c123(
        Fraction(-1), Fraction(-1), Fraction(1), Fraction(2), Fraction(2), Fraction(5, 4)
    )
    assert ic3 == 0 and ic2 == 0 and ic1 == Fraction(45, 2)

    # Codimension-2 collapse to zero: c1 = c2 = 0, c3 = 9/10 != 0
    zc1, zc2, zc3 = my_c123(
        Fraction(-1), Fraction(-1), Fraction(1), Fraction(1, 2), Fraction(1, 2), Fraction(4, 5)
    )
    assert zc1 == 0 and zc2 == 0 and zc3 == Fraction(9, 10)


def test_c2_qbw_continuum_and_negative_boundary_controls() -> None:
    # Strictly positive for all q != 0, 1
    for p, r in [(-5, 1), (-1, 3), (1, 100), (99, 100), (101, 100), (2, 1), (17, 4)]:
        d = (p * p + 2 * r * r) * (5 * p * p + 2 * p * r + 5 * r * r)
        excess = 4 * (p ** 2) * (r ** 4) * ((r - p) ** 2) * d
        assert excess > 0

    # Negative boundary tests: isolated zeros at q = 0 (p=0, r=1) and q = 1 (p=1, r=1)
    for p, r in [(0, 1), (1, 1)]:
        d = (p * p + 2 * r * r) * (5 * p * p + 2 * p * r + 5 * r * r)
        excess = 4 * (p ** 2) * (r ** 4) * ((r - p) ** 2) * d
        assert excess == 0


def test_c3_c4_c5_golden_polyglot_digest_parity() -> None:
    py_res = compute_oracle()
    assert py_res["canonical_fnv1a64"] == "0xe555d9d202f05412"
    rep_path = ROOT / "results" / "polyglot_oracle_report.json"
    assert rep_path.exists(), "Run scripts/run_polyglot_oracles.py first"
    rep = json.loads(rep_path.read_text(encoding="utf-8"))
    assert rep["status"] == "PASS"
    assert rep["differential_parity"] == "PASS"
    assert rep["canonical_fnv1a64"] == "0xe555d9d202f05412"
    for lang in ("rust", "zig", "c11_asm", "cpp20", "python"):
        assert rep["digests_by_language"][lang] == "0xe555d9d202f05412"
    assert rep["oracles"]["eshkol_ad"]["output"]["status"] == "PASS"


def test_tier1_six_kernel_lean_receipt_zero_choice() -> None:
    rep = json.loads((ROOT / "results" / "six_kernel_report.json").read_text(encoding="utf-8"))
    assert rep["zero_mathlib"] is True
    assert rep["classical_choice_forbidden"] is True
    assert rep["palomar_parity"]["status"] == "PASS"
    assert rep["negative_tamper_test"]["status"] == "PASS"
    assert rep["negative_tamper_test"]["rejected_rc"] != 0
    for k in ("lean4_primary", "leanchecker", "leanchecker_paranoid", "nanoda_bin", "con_leche", "con_ron"):
        assert rep["kernels"][k]["status"] == "PASS"
    obs = set(rep["kernels"]["lean4_primary"]["observed_axioms"])
    assert "Classical.choice" not in obs
    assert obs.issubset({"propext", "Quot.sound"})


def test_c6_quantum_and_preregistered_prng_control_receipts() -> None:
    ml = json.loads((ROOT / "results" / "moonlab_receipt.json").read_text(encoding="utf-8"))
    assert ml["status"] == "PASS"
    assert ml["epistemic_label"] == "numerical_approximation"
    assert ml["link3_strict_u4_p4_replay"]["exact_p4_match"] is True

    qg = json.loads((ROOT / "results" / "qgtl_receipt.json").read_text(encoding="utf-8"))
    assert qg["status"] == "PASS"
    assert qg["epistemic_label"] == "numerical_approximation"

    qr = json.loads((ROOT / "results" / "qrng_statistical_report.json").read_text(encoding="utf-8"))
    assert qr["status"] == "PASS"
    assert qr["epistemic_label"] == "classical_prng_control_not_quantum_hardware"
    assert qr["kat_verified"] is True
    assert qr["null_equivalence_retained_alpha_0_05"] is True
    assert qr["link1_syzygy_violations_qrng"] == 0
    assert qr["link1_syzygy_violations_prng"] == 0
    assert qr["link2_qbw_violations_qrng"] == 0
    assert qr["link2_qbw_violations_prng"] == 0
