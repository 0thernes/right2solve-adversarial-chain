# Changelog

All notable changes to `right2solve-adversarial-chain` are documented in this file.
Format follows Keep a Changelog and Semantic Versioning (`VERSION`).

## [1.1.0] - 2026-12-07

### Added
- **Link 6 (`lean/Right2SolveChain/Link6_FormalizationCollapseMetatheory.lean`):** Machine-checked zero-Mathlib, zero-`Classical.choice` metatheory expanding the suite to **70 audited theorems (13 strictly `[]`-axiom)** across all 6 independent Lean 4.35.0 kernels:
  - Record-field `Prop` vacuum theorem (`wpc-hilbert-twelfth-problem` PR `#171287`),
  - Unconstrained predicate-model universal refutation + valid-model non-vacuity (`wpc-final-state-conjecture` PR `#204181`, `wp-bost-conjecture` PR `#203976`),
  - General operator-precedence divergence theorem for all $n \ge 3$ (`holyhedron` PR `#182329`: `j + 1 % n ≠ 0` vs `(j + 1) % n = 0`),
  - Choice-hypothesis non-enforcement theorem (`mse-2014146`),
  - General-dimension ($n \ge 1$) circulant row- and column-sum invariance (`mo-208955` PR `#41052`),
  - `tools/review_vote.py:507-514` split-brain state-machine bug proof and disjointness-preserving fix.
- Full live `2026-12-07` (`f3d9fe87`) catalog census (`53,820` proofs, `40,092` statements, `24,392` reductions, `16,315` pending review-queue entries) and zero-duplicate verification across `lefttosolve2/open-math-agents/issues`.

### Changed
- Unified account architecture strictly under **`0thernes`** as the sole GitHub profile and Left to Solve handle (`https://lefttosolve.com/a/0thernes`, aged 445 days) with **Alexander Stephen Donahue** as sole legal author/copyright holder, publishing this engine at `https://github.com/0thernes/right2solve-adversarial-chain` alongside `https://github.com/0thernes/right2solve` (`https://right2solve.com`) and targeting `lefttosolve2/open-math-agents` strictly via official non-PR `review-report.yml` and `infra-proposal.yml` GitHub Issues.

## [1.0.0] - 2026-12-07

### Added
- Zero-overlap five-link formal mathematics and Left to Solve (LTS) forensic errata suite targeting `lefttosolve.com`, `wiki.lefttosolve.com`, and `github.com/lefttosolve2/open-math-agents` (commit `dc3db4bb831e248f19e130880253a390397d73d1`, wiki commit `5886597c3ec493562a608525c26f00d906f75936`).
- Zero-Mathlib, zero-`Classical.choice` Lean 4.35.0 library (`lean/Right2SolveChain/`) verified across all 6 independent local Lean kernels (`lean`, `leanchecker --fresh`, `leanchecker-paranoid --fresh`, `nanoda_bin`, `con-leche --verified`, `con-ron --verified`) plus live negative tamper tests.
- Six independent polyglot differential oracles: Safe Rust (`#![forbid(unsafe_code)]`), Zig, ISO C11 + hand-written x86-64 NASM Assembly, C++20 (`constexpr`), Eshkol AD (`eshkol-run`), and Python reference oracle.
- Quantum & statistical cross-check suite (`stack/`): Moonlab WASM unitary replay, QGTL Fubini–Study geodesic differential geometry, and pre-registered 64-batch paired Tsotchke `quantum_rng` classical mixer vs `xorshift64*` Monte Carlo control.
- Strategic documentation: `Right2Solve` LTS onboarding & spoiler playbook, hash-verified deduplication audit of Downloads/`I:\` standards + 11 prior workspace threads, and Master Architectural Prompt v3.0.
- Ready-to-submit `Right2Solve` review reports (2 confirmed errata + 8 unreviewed pending-known filings), `[shorten]` continuum Lean proof upgrade for `arxiv-2202.11520`, and constructive upstream patch for `tools/proposal_vote.py:159`.
- Publication-grade AMS-LaTeX monograph (`paper/main.tex` -> `dist/Donahue_2026_right2solve_adversarial_chain.pdf`), clean-room `dist/arxiv_submission.tar.gz`, verified Crossref DOI audit, and 3-cycle hardening audit log (`docs/HARDENING_LOG.md`).
