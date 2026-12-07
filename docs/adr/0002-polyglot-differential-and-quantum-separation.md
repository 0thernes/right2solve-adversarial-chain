# ADR-0002: Domain-Native Polyglot Differential Oracles & Strict Quantum Trust-Base Separation

- **Status:** Accepted (2026-12-07)
- **Context:** Independent numerical/combinatorial checks should neither rely on a single compiler nor falsely blur classical float64 simulation or classical PRNGs with formal kernel proofs.
- **Decision:**
  1. Compute all discrete/exact algebraic invariants across six independent languages — Safe Rust (`#![forbid(unsafe_code)]`), Zig, ISO C11 + x86-64 NASM Assembly, C++20 (`constexpr`), Eshkol compiler-primitive AD, and Python — cross-checking a shared canonical FNV-1a64 digest.
  2. Isolate Moonlab WASM, QGTL C (`differential_geometry.c`), and the pre-registered 64-batch Tsotchke `quantum_rng` vs `xorshift64*` control under `stack/`, stamping every JSON output with explicit epistemic labels (`numerical_approximation` / `classical_prng_control_not_quantum_hardware`).
- **Consequences:** Eliminates single-toolchain blind spots while maintaining airtight Playbook v1.3 epistemic honesty.
