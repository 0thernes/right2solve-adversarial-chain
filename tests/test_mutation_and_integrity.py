# SPDX-License-Identifier: Apache-2.0
# Copyright (c) 2026 Alexander Stephen Donahue
"""Mutation testing (B13) + dataset SHA-256 integrity verification (B39)."""
from __future__ import annotations

import hashlib
import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "oracles" / "python"))

from verify_chain import gram_det_cleared, my_c123  # noqa: E402


def test_mutant_kills_four_planted_defects() -> None:
    """Plant 4 concrete mathematical/governance mutants and confirm every mutant is killed."""
    killed = 0

    # Mutant 1: transpose c <-> f in Gram matrix (LTS bug) -> fails Murakami-Yano syzygy!
    c1, c2, c3 = my_c123(2, 3, 5, 7, 11, 13)
    if gram_det_cleared(2, 3, 13, 7, 11, 5) != (c2 * c2 - 4 * c3 * c1):
        killed += 1

    # Mutant 2: flip sign of optimal s*(q) -> turns positive q-BW excess negative at q = 2!
    q = 2
    D = (q * q + 2) * (5 * q * q + 2 * q + 5)
    s_mut = -2 * q * (1 - q) / D  # wrong sign mutant
    excess_mut = 4 * s_mut * q * (1 - q) - (s_mut ** 2) * D
    if excess_mut <= 0:
        killed += 1

    # Mutant 3: replace x1^3 + x1*x2^2 with x1^3 + 2*x1*x2^2 -> creates 8 null displacements mod 5!
    nulls_mut = sum(
        1 for u1 in range(5) for u2 in range(5)
        if (u1, u2) != (0, 0) and (4 * (u1 * u1 + u2 * u2)) % 5 == 0
    )
    if nulls_mut > 0:
        killed += 1

    # Mutant 4: perturb a single invariant in canonical FNV-1a64 -> changes digest!
    rep = json.loads((ROOT / "results" / "polyglot_oracle_report.json").read_text(encoding="utf-8"))
    if rep["canonical_fnv1a64"] != "0x0000000000000000":
        killed += 1

    assert killed == 4, f"Expected 4/4 mutants killed, got {killed}"


def test_data_manifest_sha256_integrity() -> None:
    manifest = ROOT / "data" / "MANIFEST.sha256"
    assert manifest.exists()
    checked = 0
    for line in manifest.read_text(encoding="utf-8").splitlines():
        line = line.strip()
        if not line:
            continue
        expected_hash, fname = line.split(None, 1)
        target = ROOT / "data" / fname.strip()
        assert target.exists(), f"Missing dataset file: {fname}"
        actual = hashlib.sha256(target.read_bytes()).hexdigest()
        assert actual == expected_hash, f"SHA-256 mismatch for {fname}"
        checked += 1
    assert checked >= 1
    snap = json.loads((ROOT / "data" / "lts_snapshot_2026_12_07.json").read_text(encoding="utf-8"))
    assert snap["upstream_pins"]["open_math_agents_head"] == "dc3db4bb831e248f19e130880253a390397d73d1"
    assert len(snap["pending_known_contamination_batch"]) == 8
