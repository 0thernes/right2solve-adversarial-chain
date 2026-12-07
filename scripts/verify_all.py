#!/usr/bin/env python3
# SPDX-License-Identifier: Apache-2.0
# Copyright (c) 2026 Alexander Stephen Donahue
"""Master end-to-end clean-room verification pipeline (`just reproduce` / `python scripts/verify_all.py`)."""
from __future__ import annotations

import argparse
import subprocess
import sys
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


def run_step(label: str, cmd: list[str]) -> None:
    print(f"\n=== [{label}] ===", flush=True)
    t0 = time.perf_counter()
    p = subprocess.run(cmd, cwd=str(ROOT))
    dt = time.perf_counter() - t0
    if p.returncode != 0:
        raise SystemExit(f"FAILED [{label}] with exit code {p.returncode} after {dt:.2f}s")
    print(f"=== [{label}] PASS ({dt:.2f}s) ===", flush=True)


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--skip-lean", action="store_true", help="Skip 6-kernel Lean rebuild (reuse existing receipts)")
    ap.add_argument("--skip-network", action="store_true", help="Skip live Crossref DOI check (offline mode)")
    args = ap.parse_args()

    py = sys.executable
    if not args.skip_lean:
        run_step("1/8 Six-Kernel Lean 4.35.0 Suite + Tamper Gate", [py, "scripts/verify_lean_six_kernels.py"])
    run_step("2/8 Six-Language Polyglot Oracles", [py, "scripts/run_polyglot_oracles.py"])
    run_step("3/8 Quantum Simulation & Pre-Registered PRNG Control", [py, "scripts/run_quantum_stack.py"])
    run_step("4/8 Quickstart Example Smoke Check", [py, "examples/verify_quick.py"])
    run_step("5/8 Pytest Falsifiable/Negative/Property/Mutation Suite", [py, "-m", "pytest", "-v"])
    if not args.skip_network:
        run_step("6/8 Live Crossref DOI Verification", [py, "scripts/verify_citations.py"])
    run_step("7/8 Publication Figures + Tectonic Monograph + arXiv Tarball", [py, "scripts/generate_figures.py"])
    run_step("7b/8 Tectonic Compile + 0.00 pt Hbox Check", [py, "scripts/compile_paper.py"])
    run_step("8/8 README/Axiom Sync + Full Hardening Index", [py, "scripts/check_readme_axioms.py"])
    run_step("8b/8 Recursive Hardening Audit", [py, "scripts/harden_3x1000.py"])
    print("\nALL REPRODUCIBILITY STAGES PASSED!", flush=True)


if __name__ == "__main__":
    main()
