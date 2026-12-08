# Refutations

Each row is one claim this repository has treated as a refutation of a Left to Solve target.
The local Lean theorem is named when there is one. `negates exact type` means the theorem
is `¬ (type_of% @OMA.S_<id>.main)` for the statement file on the recorded commit.
No row in this tree has that type.

Rechecked against `lefttosolve2/open-math-agents` `a88cb2ed2c11a8486f985c6999cbbbd1bc364e9c` (2026-12-08T00:22:53Z).
Regenerate with `python scripts/build_refutation_catalog.py`.
The marker script is `python scripts/recheck_lts_upstream.py <checkout>`.

Kind counts: `counterexample` 6, `degenerate_witness` 2, `statement_drift` 6, `vacuous_hypothesis` 2. Total 16.
Upstream status counts: `disproof_on_main` 10, `solution_on_main` 2, `unfixed_on_main` 3, `vacuous_solution_on_main` 1.
LTS-ready (`tools/check.sh` on Lean 4.33.1, importing the statement module): 0.
Not LTS-ready: 16.

LTS tools/check.sh compiles a proof inside google-deepmind/formal-conjectures at 9097e2f90e66d2f6244209cb1c07f7120d17ec53. The wpc-hilbert-twelfth-problem statement on main cites that pin as Lean 4.33.1. Each mathematics statement imports Mathlib. This repository did not run tools/check.sh against that checkout, so no row is marked LTS-ready.

| Id | Kind | LTS id | File | Upstream | Exact negation | LTS-ready |
|---|---|---|---|---|---|---|
| `link1-transposition-witness` | statement_drift | `mo-326021` | `statements/mo-326021.lean` `proofs/mo-326021.lean` | disproof_on_main | false | false |
| `link1-codim2-infinity` | degenerate_witness | `mo-326021` | `statements/mo-326021.lean` `proofs/mo-326021.lean` | disproof_on_main | false | false |
| `link1-codim2-zero` | degenerate_witness | `mo-326021` | `statements/mo-326021.lean` `proofs/mo-326021.lean` | disproof_on_main | false | false |
| `link2-continuum` | counterexample | `arxiv-2202.11520` | `statements/arxiv-2202.11520.lean` `proofs/arxiv-2202.11520.lean` | disproof_on_main | false | false |
| `link2-q2-witness` | counterexample | `arxiv-2202.11520` | `statements/arxiv-2202.11520.lean` `proofs/arxiv-2202.11520.lean` | disproof_on_main | false | false |
| `link3-p4-local` | statement_drift | `mo-45330` | `statements/mo-45330.lean` `proofs/mo-45330.lean` | disproof_on_main | false | false |
| `link4-f3-antichain` | counterexample | `mo-288872` | `statements/mo-288872.lean` `proofs/mo-288872.lean` | disproof_on_main | false | false |
| `link5-young-objection` | counterexample | `tools/proposal_vote.py` | `tools/proposal_vote.py` | unfixed_on_main | false | false |
| `link5-young-maintainer` | counterexample | `tools/proposal_vote.py` | `tools/proposal_vote.py` | unfixed_on_main | false | false |
| `link6-hilbert-prop-vacuum` | vacuous_hypothesis | `wpc-hilbert-twelfth-problem` | `statements/wpc-hilbert-twelfth-problem.lean` `proofs/wpc-hilbert-twelfth-problem.lean` | vacuous_solution_on_main | false | false |
| `link6-final-state-copy` | vacuous_hypothesis | `wpc-final-state-conjecture` | `statements/wpc-final-state-conjecture.lean` `proofs/wpc-final-state-conjecture.lean` | disproof_on_main | false | false |
| `link6-bost-not-proved-here` | statement_drift | `wp-bost-conjecture` | `statements/wp-bost-conjecture.lean` `proofs/wp-bost-conjecture.lean` | disproof_on_main | false | false |
| `link6-holyhedron-precedence` | statement_drift | `wp-what-is-the-lowest-number-of-faces-possible-for-a-holyhedron` | `statements/wp-what-is-the-lowest-number-of-faces-possible-for-a-holyhedron.lean` `proofs/wp-what-is-the-lowest-number-of-faces-possible-for-a-holyhedron.lean` | disproof_on_main | false | false |
| `link6-mse-not-a-disproof` | statement_drift | `mse-2014146` | `statements/mse-2014146.lean` `proofs/mse-2014146.lean` | solution_on_main | false | false |
| `link6-circulant-row-sums` | statement_drift | `mo-208955` | `statements/mo-208955.lean` `proofs/mo-208955.lean` | solution_on_main | false | false |
| `link6-review-split-brain` | counterexample | `tools/review_vote.py` | `tools/review_vote.py` | unfixed_on_main | false | false |

## Notes

### `link1-transposition-witness`

Theorem: `Right2SolveChain.Link1.lts_duality_transposition_witness`. Kind: `statement_drift`.

Proves the local cleared determinants gramDetClearedLTS 1 1 1 (-1) 2 2 = 0 and gramDetCleared = myDisc = -64. The statement on main is a Mathlib gramEntry matrix and a polynomial double-root equivalence, not this cleared integer matrix. proofs/mo-326021.lean is already a disproof of that main at the same 6-tuple.

Not LTS-ready. The statement module imports Mathlib and is type-checked only inside tools/check.sh. The local theorem does not import OMAStatements and was not compiled there.

### `link1-codim2-infinity`

Theorem: `Right2SolveChain.Link1.codim2_infinity_collapse`. Kind: `degenerate_witness`.

At (-1,-1,1,2,2,5/4) the local c3 and c2 vanish and c1 = 45/2, so the local polynomial has no nonzero root. This is a degeneracy witness for the repaired double-root criterion in this repository. It is not ¬ OMA.S_mo_326021.main.

Not LTS-ready. The statement module imports Mathlib and is type-checked only inside tools/check.sh. The local theorem does not import OMAStatements and was not compiled there.

### `link1-codim2-zero`

Theorem: `Right2SolveChain.Link1.codim2_zero_collapse`. Kind: `degenerate_witness`.

At (-1,-1,1,1/2,1/2,4/5) the local c1 and c2 vanish and c3 = 9/10, so the only root of the local polynomial is 0. Same relationship to the upstream statement as the infinity witness.

Not LTS-ready. The statement module imports Mathlib and is type-checked only inside tools/check.sh. The local theorem does not import OMAStatements and was not compiled there.

### `link2-continuum`

Theorem: `Right2SolveChain.Link2.qbw_continuum_refutation_all_q`. Kind: `counterexample`.

For every integers p, r with r ≠ 0, p ≠ 0, and p ≠ r, an explicit traceless integer 3×3 pair makes the cleared Frobenius excess strictly positive. That is a counterexample to the rational form of the CKOS inequality. It does not import the Mathlib statement, whose quantifiers are complex n×n matrices and q > 0. proofs/arxiv-2202.11520.lean is already a disproof of that statement at one q = 2 pair, with different matrices.

Not LTS-ready. The statement module imports Mathlib and is type-checked only inside tools/check.sh. The local theorem does not import OMAStatements and was not compiled there.

### `link2-q2-witness`

Theorem: `Right2SolveChain.Link2.qbw_q2_concrete_witness`. Kind: `counterexample`.

Specializes the local family at p = 2, r = 1 and records excess 2784. The upstream disproof uses a different integer pair and the excess 106482 > 106480.

Not LTS-ready. The statement module imports Mathlib and is type-checked only inside tools/check.sh. The local theorem does not import OMAStatements and was not compiled there.

### `link3-p4-local`

Theorem: `Right2SolveChain.Link3.u3_strict_rep_forbids_p4`. Kind: `statement_drift`.

Proves there is no map Fin 4 → Fin 3 whose inequality graph is the path P4. OMA.S_mo_45330.main says an orthogonal representation in ℂ^d yields an orthogonal matrix representation in the same dimension. proofs/mo-45330.lean is already a disproof of that implication for P4. This theorem does not mention unitary matrices.

Not LTS-ready. The statement module imports Mathlib and is type-checked only inside tools/check.sh. The local theorem does not import OMAStatements and was not compiled there.

### `link4-f3-antichain`

Theorem: `Right2SolveChain.Link4.mo288872_isolated_entry_13_antichain`. Kind: `counterexample`.

On the shared 3×4 matrix over ℤ/3ℤ, the entry (1,2) is nonzero and every 2×2 permanent containing it vanishes, which is the local 13-element antichain mechanism. The upstream disproof proves ¬ main for that matrix. This theorem does not quantify over fields and does not use the upstream minorPermanent definition.

Not LTS-ready. The statement module imports Mathlib and is type-checked only inside tools/check.sh. The local theorem does not import OMAStatements and was not compiled there.

### `link5-young-objection`

Theorem: `Right2SolveChain.Link5.buggy_blocks_young_objection`. Kind: `counterexample`.

In the local model, a user younger than 60 days with one merged pull request is rejected by qualifiesBuggy for an objection and accepted by qualifiesSpec. At a88cb2ed, qualifies still takes the age branch (line 153) before the not-strict branch (line 163). rule_text() still counts one merged pull request as enough for an objection.

Not LTS-ready. tools/check.sh accepts a Lean file whose theorem is the statement's type or its negation. This target is Python, and there is no statement module to import.

### `link5-young-maintainer`

Theorem: `Right2SolveChain.Link5.buggy_blocks_young_maintainer`. Kind: `counterexample`.

In the local model, a maintainer younger than 60 days is rejected by qualifiesBuggy and accepted by qualifiesSpec. At a88cb2ed the age branch still precedes the permission read (lines 153–161).

Not LTS-ready. tools/check.sh accepts a Lean file whose theorem is the statement's type or its negation. This target is Python, and there is no statement module to import.

### `link6-hilbert-prop-vacuum`

Theorem: `Right2SolveChain.Link6.record_prop_vacuum_universal`. Kind: `vacuous_hypothesis`.

A record whose two mathematical fields are bare Prop is inhabited by True. The statement on main still uses isAnalyticOnDomain : Prop and specialValuesGenerateAllAbelianExtensions : Prop. The merged solution is ⟨⟨fun z => z, True, True⟩, True.intro, True.intro⟩. The negation of main is false for that encoding; the gap is that the encoding does not state the analytic claim.

Not LTS-ready. The statement module imports Mathlib and is type-checked only inside tools/check.sh. The local theorem does not import OMAStatements and was not compiled there.

### `link6-final-state-copy`

Theorem: `Right2SolveChain.Link6.unconstrained_model_universal_refutation`. Kind: `vacuous_hypothesis`.

Refutes a local record whose evolvesTo returns Nat, by the model that never evolves. The statement on main uses evolvesTo : Data → FinalState → Prop. Its disproof is the same unconstrained pattern, already merged. This theorem is not that negation.

Not LTS-ready. The statement module imports Mathlib and is type-checked only inside tools/check.sh. The local theorem does not import OMAStatements and was not compiled there.

### `link6-bost-not-proved-here`

Theorem: (no local theorem). Kind: `statement_drift`.

No theorem in this repository proves ¬ OMA.S_wp_bost_conjecture.main. The earlier write-up grouped this id with the final-state record. The file on main is a separate disproof: a two-point model on which the assembly map in that formalization fails to be injective.

Not LTS-ready. A disproof submitted to tools/check.sh must have type ¬ (type_of% @<statement>.main). This theorem does not have that type.

### `link6-holyhedron-precedence`

Theorem: `Right2SolveChain.Link6.holyhedron_precedence_bug_all_n`. Kind: `statement_drift`.

Proves that for every n ≥ 3, (n - 1) + 1 % n ≠ 0 while ((n - 1) + 1) % n = 0. The statement on main still contains the clause `j + 1 % n`. The merged proof is a disproof of that formalization and says it does not answer the geometric question. This theorem is the precedence identity, not ¬ main.

Not LTS-ready. The statement module imports Mathlib and is type-checked only inside tools/check.sh. The local theorem does not import OMAStatements and was not compiled there.

### `link6-mse-not-a-disproof`

Theorem: `Right2SolveChain.Link6.choice_hypothesis_non_enforcement`. Kind: `statement_drift`.

Proves Q → ((∀ P, P ∨ ¬P) → Q) for an arbitrary proposition Q. OMA.S_mse_2014146.main says a Euclidean domain satisfying excluded middle is a UFD. proofs/mse-2014146.lean is a solution that uses the excluded-middle argument in the division and factorization steps. This theorem does not refute that statement.

Not LTS-ready. A disproof submitted to tools/check.sh must have type ¬ (type_of% @<statement>.main). This theorem does not have that type.

### `link6-circulant-row-sums`

Theorem: `Right2SolveChain.Link6.circulant_every_row_sum_eq`. Kind: `statement_drift`.

Proves that every row sum and, with circulant_every_col_sum_eq, every column sum of the local circulant equals ∑ a (j % n). The statement on main is the L2 operator norm identity ‖RowCirculant a‖ = ∑ a j. proofs/mo-208955.lean is a solution of that identity. These two theorems are not a proof or a disproof of it.

Not LTS-ready. A disproof submitted to tools/check.sh must have type ¬ (type_of% @<statement>.main). This theorem does not have that type.

### `link6-review-split-brain`

Theorem: `Right2SolveChain.Link6.review_vote_buggy_creates_split_brain`. Kind: `counterexample`.

The local transition recordFlagBuggy sets inFlagged on a checked state and leaves inChecked true. At a88cb2ed, apply_finding writes data[state][pid] for state flagged or known and does not remove an existing checked entry.

Not LTS-ready. tools/check.sh accepts a Lean file whose theorem is the statement's type or its negation. This target is Python, and there is no statement module to import.
