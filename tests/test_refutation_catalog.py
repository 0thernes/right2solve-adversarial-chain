# SPDX-License-Identifier: Apache-2.0
# Copyright (c) 2026 Alexander Stephen Donahue
"""The refutation catalog matches its generator, and proof sources stay sorry-free."""
from __future__ import annotations

import json
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
KINDS = {"counterexample", "vacuous_hypothesis", "degenerate_witness", "statement_drift"}


def test_surface_audit_passes() -> None:
    proc = subprocess.run(
        [sys.executable, str(ROOT / "scripts" / "lean_surface_audit.py")],
        cwd=str(ROOT),
        check=False,
        stdout=subprocess.PIPE,
        stderr=subprocess.STDOUT,
        text=True,
    )
    assert proc.returncode == 0, proc.stdout


def test_catalog_is_generated_and_not_lts_ready() -> None:
    subprocess.run(
        [sys.executable, str(ROOT / "scripts" / "build_refutation_catalog.py")],
        cwd=str(ROOT),
        check=True,
    )
    data = json.loads((ROOT / "refutations.json").read_text(encoding="utf-8"))
    assert data["count"] == len(data["rows"])
    assert data["lts_ready"] == 0
    assert data["negates_exact_upstream_type"] == 0
    assert set(data["by_kind"]) == KINDS
    assert sum(data["by_kind"].values()) == data["count"]
    for row in data["rows"]:
        assert row["kind"] in KINDS
        assert row["lts_ready"] is False
        assert row["negates_exact_upstream_type"] is False
        assert row["lts_commit"] == data["lts_commit"]
        assert row["lts_file"]
    text = (ROOT / "REFUTATIONS.md").read_text(encoding="utf-8")
    assert f"Total {data['count']}" in text
    assert "LTS-ready (`tools/check.sh` on Lean 4.33.1, importing the statement module): 0." in text
    assert not list((ROOT / "lts4331").glob("proofs/*.lean"))
    assert (ROOT / "lts4331" / "lean-toolchain").read_text(encoding="utf-8").strip() == "leanprover/lean4:v4.33.1"
