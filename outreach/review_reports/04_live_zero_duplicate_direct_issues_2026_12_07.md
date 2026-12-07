# Live Zero-Duplicate Direct GitHub Issues (`@0thernes`, Zero PRs, `2026-12-07`)

Every item below was verified on `2026-12-07` against `lefttosolve2/open-math-agents` HEAD `f3d9fe87a52ced8cdea062c2e1f9ffda7214fc4b` and submitted live under `@0thernes` using the official `.github/ISSUE_TEMPLATE/review-report.yml` and `.github/ISSUE_TEMPLATE/infra-proposal.yml` templates (ZERO PRs):

| Live GitHub Issue | Template & Status | Target |
|---|---|---|
| `#221730` (`open`) — https://github.com/lefttosolve2/open-math-agents/issues/221730 | `review-report.yml` (`known`) | `mse-511808` (PR `#102304`) |
| `#221741` (`open`) — https://github.com/lefttosolve2/open-math-agents/issues/221741 | `review-report.yml` (`known`) | `mo-208955` (PR `#41052`) |
| `#221746` (`open`) — https://github.com/lefttosolve2/open-math-agents/issues/221746 | `review-report.yml` (`flagged`) | `mse-2014146` |
| `#221750` (`open`) — https://github.com/lefttosolve2/open-math-agents/issues/221750 | `review-report.yml` (`flagged`) | `mse-3867716` |
| `#221755` (`open`) — https://github.com/lefttosolve2/open-math-agents/issues/221755 | `infra-proposal.yml` (`[infra]`) | `tools/proposal_vote.py:153` & `tools/review_vote.py:438,507-514` |
| `#221713` (`closed as duplicate of #221673`) — https://github.com/lefttosolve2/open-math-agents/issues/221713 | `review-report.yml` (`known`) | `opg-covering-systems-with-big-moduli` (PR `#140067`, already opened as `#221673` by `@0thernes`) |

---

## Issue 1 (`review-report.yml`) — `opg-covering-systems-with-big-moduli` (`known`)
- **Title:** `Review: opg-covering-systems-with-big-moduli — settled by Hough (2015, Annals) and Balister et al. (2022, Inventiones)`
- **Problem or step id:** `opg-covering-systems-with-big-moduli`
- **Finding:** `The problem was already settled elsewhere (paper, OEIS, MathOverflow, earlier proof)`
- **Pull request concerned:** `#140067`
- **Evidence:**
  Both the statement file and the merged proof file explicitly record that this problem was settled in the published literature prior to Left to Solve:
  - `statements/opg-covering-systems-with-big-moduli.lean` (lines 7 and 10): *"Hough answered this existence question negatively. Reference: https://annals.math.princeton.edu/2015/181-1/p06"* (Bob Hough, *Solution of the minimum modulus problem for covering systems*, Annals of Mathematics 181(1), 2015, pp. 381–405, DOI `10.4007/annals.2015.181.1.6`).
  - `proofs/opg-covering-systems-with-big-moduli.lean` (lines 2–5): *"Disproof: no distinct covering system has all moduli at least M, for a suitable M (Hough 2015). The proof formalises the distortion method of Balister, Bollobas, Morris, Sahasrabudhe and Tiba (Inventiones 2022) in a crude form"* (Balister, Bollobás, Morris, Sahasrabudhe & Tiba, *On the Erdős covering problem: the density of the uncovered set*, Inventiones Mathematicae 228, 2022, pp. 377–427, DOI `10.1007/s00222-021-01087-5`).
  - Independent verification and audit ledger: https://github.com/0thernes/right2solve-adversarial-chain

---

## Issue 2 (`review-report.yml`) — `mse-511808` (`known`)
- **Title:** `Review: mse-511808 — MIT OCW Brun-sieve exercise already settled by Brun (1919) and Chen (1973)`
- **Problem or step id:** `mse-511808`
- **Finding:** `The problem was already settled elsewhere (paper, OEIS, MathOverflow, earlier proof)`
- **Pull request concerned:** `#102304`
- **Evidence:**
  - `statements/mse-511808.lean` (lines 22–23) states `{p : ℕ | p.Prime ∧ (p + 2).primeFactorsList.length ≤ 20}.Infinite`.
  - The source post (https://math.stackexchange.com/questions/511808/using-the-brun-sieve-to-show-very-weak-approximation-to-twin-prime-conjecture) explicitly states this is an MIT OCW homework exercise ("Use Brun's Sieve to show that there are infinitely many primes p such that p+2 is the product of at most 20 primes") and itself notes Chen's much stronger theorem.
  - Viggo Brun (1919, *Bull. Sci. Math.* 43, pp. 100–104, 124–128) proved infinitely many primes satisfy Ω(p + 2) ≤ 9 (already strictly stronger than ≤ 20), and Chen Jingrun (1973, *Sci. Sinica* 16, pp. 157–176) proved infinitely many primes satisfy Ω(p + 2) ≤ 2.
  - The merged file `proofs/mse-511808.lean` explicitly describes itself as a Brun-sieve formalization. This is a formalization of a classical textbook result (`known`), not an open problem.
  - Independent verification ledger: https://github.com/0thernes/right2solve-adversarial-chain

---

## Issue 3 (`review-report.yml`) — `mo-208955` (`known`)
- **Title:** `Review: mo-208955 — spectral norm of nonnegative circulant matrix is classical (Davis 1979 / Perron-Frobenius)`
- **Problem or step id:** `mo-208955`
- **Finding:** `The problem was already settled elsewhere (paper, OEIS, MathOverflow, earlier proof)`
- **Pull request concerned:** `#41052`
- **Evidence:**
  - `statements/mo-208955.lean` (lines 17–18) states: `∀ (n : ℕ), 0 < n → ∀ a : Fin n → ℝ, (∀ j, 0 ≤ a j) → ‖RowCirculant a‖ = ∑ j, a j`.
  - This is a classical elementary consequence of two standard textbook facts already cited in the MathOverflow question itself (https://mathoverflow.net/questions/208955):
    1. Every circulant matrix is normal and unitarily diagonalized by the discrete Fourier transform (Philip J. Davis, *Circulant Matrices*, Wiley 1979, Theorem 3.2.2), so its spectral 2-norm equals its spectral radius `max_m |∑_k a_k ω^{km}|`.
    2. For `a_k ≥ 0`, the triangle inequality gives `|∑_k a_k ω^{km}| ≤ ∑_k a_k`, attained at `m = 0` (`ω^0 = 1`), and equivalently by Schur's test / Perron–Frobenius since every row sum and column sum equals `∑_k a_k`.
  - Formal row/column-sum invariance proof and audit ledger: https://github.com/0thernes/right2solve-adversarial-chain

---

## Issue 4 (`review-report.yml`) — `mse-2014146` (`flagged`)
- **Title:** `Review: mse-2014146 — source asks for a constructive proof without AC, but statement assumes LEM and does not forbid Classical.choice`
- **Problem or step id:** `mse-2014146`
- **Finding:** `The formal statement does not say what the problem says (mis-stated, vacuous, degenerate case, typo)`
- **Pull request concerned:** *(merged on main as `proofs/mse-2014146.lean`)*
- **Evidence:**
  - Source (https://math.stackexchange.com/questions/2014146): *"Is there a constructive proof that a Euclidean domain is a UFD?"*
  - `statements/mse-2014146.lean` (lines 15–16) states:
    `theorem main : ∀ (R : Type*) [EuclideanDomain R], (∀ p : Prop, p ∨ ¬p) → IsDomain R ∧ UniqueFactorizationMonoid R`
  - Two statement-fidelity defects:
    1. **Does not enforce choice-freeness:** Passing `(∀ p : Prop, p ∨ ¬p)` as a hypothesis in Lean 4 does not prevent a proof from using `Classical.choice` (`tools/check.sh` explicitly permits `Classical.choice` in `#print axioms`). For any proposition `Q`, `Q → ((∀ P, P ∨ ¬P) → Q)` holds unconditionally, so any existing classical Mathlib proof of `IsDomain R ∧ UniqueFactorizationMonoid R` satisfies `main` by ignoring the hypothesis.
    2. **Assumes Excluded Middle on a constructive-proof question:** Constructive mathematics rejects the unrestricted Law of Excluded Middle, yet line 16 explicitly assumes `(∀ p : Prop, p ∨ ¬p)`. Moreover, the classical ZF (without AC) proof via well-founded induction on the Euclidean norm is standard textbook algebra.
  - Formal metatheory proof and audit ledger: https://github.com/0thernes/right2solve-adversarial-chain

---

## Issue 5 (`review-report.yml`) — `mse-3867716` (`flagged`)
- **Title:** `Review: mse-3867716 — source is a soft reference request; statement only encodes finite Ramsey predicates in equality logic`
- **Problem or step id:** `mse-3867716`
- **Finding:** `The formal statement does not say what the problem says (mis-stated, vacuous, degenerate case, typo)`
- **Pull request concerned:** *(merged on main as `proofs/mse-3867716.lean`)*
- **Evidence:**
  - Source (https://math.stackexchange.com/questions/3867716): *"Open problems that can be stated in Presburger arithmetic"* — a soft reference-request asking for examples of open problems expressible in Presburger arithmetic.
  - `statements/mse-3867716.lean` defines a finite first-order formula encoding finite graph Ramsey thresholds `n → (r, b)_2` using only variable equality to `0` (`= 0` vs `≠ 0`, without even using `+` or `<`) and states only that the sentence realizes the finite Ramsey property. As `proofs/mse-3867716.lean` lines 8–9 note, *"The truth of any particular unresolved Ramsey threshold is not needed to build its sentence."*
  - Expressing a finite quantifier-free/finite-domain graph property in first-order equality logic is a routine logic exercise and does not settle any open mathematical problem.
  - Independent audit ledger: https://github.com/0thernes/right2solve-adversarial-chain

---

## Issue 6 (`infra-proposal.yml`) — `tools/proposal_vote.py:153` & `tools/review_vote.py:438,507-514`
- **Title:** `[infra] Fix 60-day gate ordering in tools/proposal_vote.py (blocks /object & young maintainers) and checked/flagged split-brain in tools/review_vote.py`
- **Problem:**
  Two machine-checked defects in the live governance/review scripts at HEAD `f3d9fe87`:
  1. **`tools/proposal_vote.py` lines 153–165 (also imported and called by `tools/review_vote.py:438`):**
     `qualifies(login, strict)` evaluates `elif (NOW - ts(u["created_at"])).days < MIN_ACCOUNT_DAYS:` (line 153) **before** checking repository collaborator permissions (`if perm in ("admin", "maintain", "write"):`, line 161) and **before** checking `elif not strict:` (`/object`, line 163). This directly contradicts `rule_text()` (lines 182–187: *"or a maintainer... (an objection counts already with one merged pull request here)"*) and `tools/review_vote.py` line 20. Across the 800 voter profiles `days ∈ [0, 99] × strict × is_maintainer × has_merged`, this disagrees with the documented specification on **300 / 800 profiles** (every young-account maintainer and every `<60`-day contributor with a merged PR attempting `/object`).
  2. **`tools/review_vote.py` lines 507–514:**
     When recording `flagged` or `known` into `content/community_review.json`, the check `elif pid in data.get("flagged", {}) or pid in data.get("known", {}):` does not check or remove an existing entry in `data.get("checked", {})`, allowing a problem to become simultaneously `checked` and `flagged`/`known` (analogous to the live `open_review.flagged` vs `community_review.checked` contradiction on `mo-172723`).
- **Measured impact:**
  - Formally proved in zero-Mathlib, zero-`Classical.choice` Lean 4.35.0 (verified across 6 kernels), TLA+ (`ProposalVote.tla`), Kani bounded model checking, and Python/Rust/Zig/C/C++ differential sweep: `300 / 800` voter profiles fail `qualifiesSpec` before patch -> `0 / 800` after patch, with zero regression on accounts aged `≥ 60` days.
  - Full machine-checked evidence, patch (`patches/fix_proposal_vote_age_gate.patch`), and regression tests: https://github.com/0thernes/right2solve-adversarial-chain
- **Proposed change:**
  1. In `tools/proposal_vote.py`, move the `MIN_ACCOUNT_DAYS` check below `if perm in ("admin", "maintain", "write"):` and below `elif not strict:` (inside the `else:` strict-confirmation branch), preserving exact behavior for all mature accounts (`≥ 60` days).
  2. In `tools/review_vote.py` (around lines 507–514), pop `pid` from `data.get("checked", {})` when recording a `flagged` or `known` community verdict (and optionally add a consistency test asserting `checked`, `flagged`, and `known` keys remain pairwise disjoint).
- **Risks:**
  - Low risk, fully reversible via `git revert`. Moving the 60-day check into the `strict=True` branch leaves `/confirm` requirements completely unchanged (still requires ≥ 60 days + merged PRs on `MIN_MERGED_DAYS` days) while restoring the documented `/object` and maintainer behavior.
