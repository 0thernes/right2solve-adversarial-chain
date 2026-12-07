# Contributing

Contributions, independent replications, and adversarial refutation checks are welcome.

1. Read `AGENTS.md`, `CLAIMS.md`, and `LIMITATIONS.md` before modifying proof modules or oracles.
2. All Lean proof modules under `lean/Right2SolveChain/` must compile under Lean `v4.35.0` with **zero Mathlib**, **zero `Classical.choice`**, and **zero** `sorry`, `admit`, `native_decide`, `unsafe`, `partial`, `@[extern]`, or custom `axiom` declarations.
3. Classify every bug or audit finding under Build Standard v1.2.0 Rule R7 (`bug`, `error`, `issue`, `problem`, `concern`, `dilemma`, `conflict`, `gap`, `hole`, `blindspot`).
4. Run `just reproduce` (`python scripts/verify_all.py`) and attach exact command output rather than summary claims (Rules R5–R6).
5. Code contributions are licensed under `Apache-2.0`; documentation and manuscript contributions are licensed under `CC-BY-4.0`.
