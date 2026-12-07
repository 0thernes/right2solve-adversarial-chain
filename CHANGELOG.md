# Changelog

All notable changes to `right2solve-adversarial-chain` are documented in this file.
Format follows Keep a Changelog and Semantic Versioning (`VERSION`).

## [1.0.0] - 2026-12-07

### Added
- Zero-overlap five-link formal mathematics and Left to Solve (LTS) forensic errata suite targeting `lefttosolve.com`, `wiki.lefttosolve.com`, and `github.com/lefttosolve2/open-math-agents` (commit `dc3db4bb831e248f19e130880253a390397d73d1`, wiki commit `5886597c3ec493562a608525c26f00d906f75936`).
- Zero-Mathlib, zero-`Classical.choice` Lean 4.35.0 library (`lean/Right2SolveChain/`) verified across all 6 independent local Lean kernels (`lean`, `leanchecker --fresh`, `leanchecker-paranoid --fresh`, `nanoda_bin`, `con-leche --verified`, `con-ron --verified`) plus live negative tamper tests.
- Six independent polyglot differential oracles: Safe Rust (`#![forbid(unsafe_code)]`), Zig, ISO C11 + hand-written x86-64 NASM Assembly, C++20 (`constexpr`), Eshkol AD (`eshkol-run`), and Python reference oracle.
- Quantum & statistical cross-check suite (`stack/`): Moonlab WASM unitary replay, QGTL Fubini–Study geodesic differential geometry, and pre-registered 64-batch paired Tsotchke `quantum_rng` classical mixer vs `xorshift64*` Monte Carlo control.
- Strategic documentation: `Right2Solve` LTS onboarding & spoiler playbook, hash-verified deduplication audit of Downloads/`I:\` standards + 11 prior workspace threads, and Master Architectural Prompt v3.0.
- Ready-to-submit `Right2Solve` review reports (2 confirmed errata + 8 unreviewed pending-known filings), `[shorten]` continuum Lean proof upgrade for `arxiv-2202.11520`, and constructive upstream patch for `tools/proposal_vote.py:159`.
- Publication-grade AMS-LaTeX monograph (`paper/main.tex` -> `dist/Donahue_2026_right2solve_adversarial_chain.pdf`), clean-room `dist/arxiv_submission.tar.gz`, verified Crossref DOI audit, and 3-cycle hardening audit log (`docs/HARDENING_LOG.md`).
