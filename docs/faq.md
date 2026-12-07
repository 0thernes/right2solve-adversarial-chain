# Frequently Asked Questions (`docs/faq.md`)

**Q1: Does `right2solve-adversarial-chain` depend on Mathlib or `Classical.choice`?**  
No. All Lean 4.35.0 modules under `lean/Right2SolveChain/` are 100% self-contained with zero Mathlib dependencies and zero `Classical.choice`, audited by `VerifyAxioms.lean` and 5 independent external checkers (`leanchecker --fresh`, `leanchecker-paranoid --fresh`, `nanoda_bin`, `con-leche --verified`, `con-ron --verified`).

**Q2: Does this repository duplicate any problems from the 11 earlier Left to Solve audit repositories?**  
No. Every target (`mo-326021`, `arxiv-2202.11520`, `mo-45330`, `mo-288872`, LTS `/api/physics` two-ququint & three-qubit invariants, `tools/proposal_vote.py:159`, and 8 unreviewed pending-known solves) is strictly disjoint from all 12 prior builds. See `docs/DOWNLOADS_DEDUPLICATION_AND_PRIOR_11_THREADS_AUDIT.md`.

**Q3: Are you claiming LTS `PR #35899` (`arxiv-2202.11520`) is invalid?**  
No. `PR #35899` is a valid single-point disproof at $q = 2$. Our Link 2 theorem upgrades it to an exact analytic continuum refutation covering **all** $q \in \mathbb{R} \setminus \{0, 1\}$, proves why $n = 2$ and rank-1 $B$ hold universally, and provides an ~80% shorter `[shorten]` proof.

**Q4: Why is Tsotchke `quantum_rng` labeled as a classical PRNG control?**  
Because `third_party/quantum_rng` implements a deterministic 64-bit integer mixer (`splitmix64` / `hadamard_mix`) with physics-themed constants, NOT physical quantum hardware randomness. Honest epistemic labeling is mandatory under Playbook v1.3 and Build Standard Rule R5–R6.

**Q5: Have the `outreach/` issues, PRs, or author emails already been sent?**  
No. All outreach payloads are frozen locally under `outreach/` and `patches/` for review and submission once the author creates and authenticates the `Right2Solve` GitHub account.
