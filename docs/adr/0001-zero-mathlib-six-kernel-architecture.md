# ADR-0001: Zero-Mathlib, Zero-`Classical.choice`, Six-Kernel Lean 4.35.0 Architecture

- **Status:** Accepted (2026-12-07)
- **Context:** Large Mathlib imports obscure axiom footprints, introduce `Classical.choice` ubiquitously, slow clean builds, and tie trust to a single Lean C++ kernel.
- **Decision:** Build the entire `lean/Right2SolveChain/` proof suite on bare Lean 4.35.0 (`Init` only) with `autoImplicit = false`, `relaxedAutoImplicit = false`, strictly zero `Classical.choice` (`[]` or subset of `[propext, Quot.sound]`), zero `native_decide`, and export every flagship theorem through `leanexport` into five independent checkers (`leanchecker --fresh`, `leanchecker-paranoid --fresh`, `nanoda_bin`, `con-leche --verified`, `con-ron --verified`), paired with a live negative tamper test.
- **Consequences:** Build completes in seconds, axiom footprints are auditably minimal, and independent external kernels verify every exported term. A separate Mathlib-compatible submission file is generated under `outreach/lts_submissions/` strictly for upstream LTS PR compatibility.
