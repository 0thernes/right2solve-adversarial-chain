# AGENTS.md — Canonical Agent Instructions (`right2solve-adversarial-chain`)

## Purpose
`right2solve-adversarial-chain` (`v1.2.0`, `https://github.com/0thernes/right2solve-adversarial-chain`) is a zero-overlap, six-link formal refutation and positive-theorem repository targeting `lefttosolve.com`, `wiki.lefttosolve.com`, and `github.com/lefttosolve2/open-math-agents` (snapshot `2026-12-07`; rechecked `2026-12-08` at `a88cb2ed`).

## Build Standard v1.2.0 Hard Rules (`R1`–`R8`)
- **R1–R3:** Zero commit/push friction. Commit straight to `main`. No branch protection, no commit/tag GPG signing requirement, no git hooks. The Python matrix in `.github/workflows/ci.yml` is informational. The `lean-axiom-gate` job fails on `sorry`, `admit`, `native_decide`, or an axiom outside `{propext, Quot.sound}` (owner instruction, 2026-12-08).
- **R4:** No Dependabot/Renovate, no PR templates, no Copilot instructions, no CodeRabbit, no FUNDING files.
- **R5–R6:** Never fabricate metrics, counts, citations, axiom outputs, hashes, or test passes. Every reported figure must come from an executed command on the current tree.
- **R7:** Classify every audit finding as strictly one of: `bug`, `error`, `issue`, `problem`, `concern`, `dilemma`, `conflict`, `gap`, `hole`, `blindspot`.
- **R8:** Precedence: Owner instruction -> `R1`–`R8` -> Build Standard v1.2.0 / Playbook v1.3 -> ecosystem conventions.

## Author & Legal Hygiene
- **Author / Copyright Holder:** `Alexander Stephen Donahue` (`Independent Researcher, Spokane, WA, USA`, ORCID `0009-0006-8168-9648`, `0_0@0thernes.art`).
- Never assert `"0thernes LLC"` as a legal affiliation or copyright holder; use `0thernes` as the sole GitHub account and Left to Solve contributor handle (`https://lefttosolve.com/a/0thernes`), with `https://github.com/0thernes/right2solve` hosting the companion `Right2Solve.com` platform and `https://github.com/0thernes/right2solve-adversarial-chain` hosting this formal errata suite.
- Dual-licensed: code under `Apache-2.0` (`LICENSE`), papers/docs/data under `CC-BY-4.0` (`LICENSE-DOCS`).

## One-Word Commands (`justfile`)
- `just lean` — Build Lean 4.35.0 suite and verify across all 6 independent local kernels (`lean`, `leanchecker --fresh`, `leanchecker-paranoid --fresh`, `nanoda_bin`, `con-leche --verified`, `con-ron --verified`) + zero-`Classical.choice` `VerifyAxioms.lean` + negative tamper test.
- `just oracles` — Compile and run Safe Rust (`#![forbid(unsafe_code)]`), Zig, ISO C11 + x86-64 NASM Assembly, C++20 (`constexpr`), Eshkol AD (`eshkol-run`), and Python reference differential oracles.
- `just quantum` — Run Moonlab WASM replay, QGTL Fubini–Study geometry, and pre-registered 64-batch paired QRNG-mixer vs `xorshift64*` classical control.
- `just test` — Run `pytest` falsifiable, negative, regression, property, differential, metamorphic, and mutation test suites.
- `just paper` — Generate figures, check citations, and compile `paper/main.tex` via Tectonic (0 undefined refs, `0.00 pt` hboxes).
- `just audit` — Run `scripts/Audit-Repo.ps1`, `repo.yaml` JSON Schema validation, `scripts/check_readme_axioms.py`, and `scripts/harden_3x1000.py`.
- `just reproduce` — Execute complete clean end-to-end verification pipeline (`python scripts/verify_all.py`).

## Formal Verification Invariants
- Zero Mathlib, zero `Classical.choice`, zero `sorry`, `admit`, `native_decide`, `decide +native`, `unsafe`, `partial`, `@[extern]`, `@[implemented_by]`, or custom `axiom` in any Lean proof module (`lean/Challenge.lean` and `lean/PalomarChallenge.lean` contain intentional `sorry` challenge stubs only and are excluded from default library targets).
- `lean/VerifyAxioms.lean` must report strictly subset of `[propext, Quot.sound]` (zero `Classical.choice`).
