# Replication Protocol (`REPLICATION.md`)

This protocol enables any independent verifier to reproduce every formal theorem, polyglot oracle digest, quantum/statistical control receipt, forensic snapshot check, and PDF artifact from a clean checkout without network access or secrets.

## 1. Pinned Toolchain Versions
- **Lean 4:** `leanprover/lean4:v4.35.0` (`lean/lean-toolchain`), plus `leanchecker`, `leanchecker-paranoid`, `leanexport`, `nanoda_bin`, `con-leche`, `con-ron`
- **Rust:** `rustc` / `cargo` (edition 2021, `#![forbid(unsafe_code)]`, zero external crates)
- **Zig:** `zig` (`0.17.0` tested)
- **C / C++ / x86-64 ASM:** GCC (`-std=c11`, `-std=c++20`) + NASM (`-f win64` on Windows, `-f elf64` on Linux)
- **Eshkol:** `eshkol-run` (`v1.3.6-evolve`, native compiler-primitive AD)
- **Node.js:** `>= 20` (for pinned Moonlab WASM replay)
- **Python:** `>= 3.11` with `pytest`, `hypothesis`, `jsonschema`, `pyyaml`, `matplotlib`
- **LaTeX:** `tectonic` (`tectonic -X compile paper/main.tex`)

## 2. One-Command Clean-Room Verification
```bash
python scripts/verify_all.py
# Or via justfile:
just reproduce
```

## 3. Stage-by-Stage Commands
1. **Six-Kernel Lean 4.35.0 Audit + Negative Tamper Gate:** `python scripts/verify_lean_six_kernels.py`
2. **Polyglot Differential Oracles (Rust, Zig, C11+ASM, C++20, Eshkol, Python):** `python scripts/run_polyglot_oracles.py`
3. **Quantum & Pre-Registered Classical PRNG Control:** `python scripts/run_quantum_stack.py`
4. **Falsifiable / Negative / Property / Mutation Test Suite:** `pytest -q`
5. **Figures & AMS-LaTeX Paper Compilation:** `python scripts/generate_figures.py && python scripts/compile_paper.py`
6. **Build Standard v1.2.0 Audit & 3-Cycle Hardening Check:** `pwsh -NoProfile -File scripts/Audit-Repo.ps1 -Path . && python scripts/harden_3x1000.py`

## 4. Independent Replication Log

| Date (UTC) | Verifier | OS / Arch | Lean 6-Kernel | Polyglot Digest Parity | Quantum / PRNG | Pytest | Tectonic PDF | Notes |
|---|---|---|---|---|---|---|---|---|
| 2026-12-07 | Alexander Stephen Donahue | Windows 11 x86_64 | PASS (70 thms, 13 `[]`, 0 `Classical.choice`, 6/6 kernels + tamper gate) | PASS (`0xe555d9d202f05412` across Rust/Zig/C+ASM/C++20/Python + Eshkol AD) | PASS (Moonlab WASM + QGTL C + 64-batch Holm `p=1.0`) | PASS (`14 passed`) | PASS (`295,092 B`, `0.00 pt` hboxes, `9/9` Crossref DOIs) | Clean-room `Audit-Repo.ps1` 77/77 (100.0%), v1.1.0 6-Link freeze |
