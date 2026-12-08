# Lean 4.33.1 LTS lane

Toolchain pin, taken from the `wpc-hilbert-twelfth-problem` statement's description of
formal-conjectures `9097e2f90e66d2f6244209cb1c07f7120d17ec53`: `leanprover/lean4:v4.33.1` (`lts4331/lean-toolchain`).

An entry is ready when a file under `lts4331/proofs/` imports the LTS statement module
(`OMAStatements.S_…` or `FormalConjectures.…`) and `results/lts_check_verdicts.json`
records `accepted` from `tools/check.sh`.

Ready: 0. Not ready: 16.

| Id | LTS id | Ready | Why |
|---|---|---|---|
| `link1-transposition-witness` | `mo-326021` | false | Not LTS-ready. The statement module imports Mathlib and is type-checked only inside tools/check.sh. The local theorem does not import OMAStatements and was not compiled there. |
| `link1-codim2-infinity` | `mo-326021` | false | Not LTS-ready. The statement module imports Mathlib and is type-checked only inside tools/check.sh. The local theorem does not import OMAStatements and was not compiled there. |
| `link1-codim2-zero` | `mo-326021` | false | Not LTS-ready. The statement module imports Mathlib and is type-checked only inside tools/check.sh. The local theorem does not import OMAStatements and was not compiled there. |
| `link2-continuum` | `arxiv-2202.11520` | false | Not LTS-ready. The statement module imports Mathlib and is type-checked only inside tools/check.sh. The local theorem does not import OMAStatements and was not compiled there. |
| `link2-q2-witness` | `arxiv-2202.11520` | false | Not LTS-ready. The statement module imports Mathlib and is type-checked only inside tools/check.sh. The local theorem does not import OMAStatements and was not compiled there. |
| `link3-p4-local` | `mo-45330` | false | Not LTS-ready. The statement module imports Mathlib and is type-checked only inside tools/check.sh. The local theorem does not import OMAStatements and was not compiled there. |
| `link4-f3-antichain` | `mo-288872` | false | Not LTS-ready. The statement module imports Mathlib and is type-checked only inside tools/check.sh. The local theorem does not import OMAStatements and was not compiled there. |
| `link5-young-objection` | `tools/proposal_vote.py` | false | Not LTS-ready. tools/check.sh accepts a Lean file whose theorem is the statement's type or its negation. This target is Python, and there is no statement module to import. |
| `link5-young-maintainer` | `tools/proposal_vote.py` | false | Not LTS-ready. tools/check.sh accepts a Lean file whose theorem is the statement's type or its negation. This target is Python, and there is no statement module to import. |
| `link6-hilbert-prop-vacuum` | `wpc-hilbert-twelfth-problem` | false | Not LTS-ready. The statement module imports Mathlib and is type-checked only inside tools/check.sh. The local theorem does not import OMAStatements and was not compiled there. |
| `link6-final-state-copy` | `wpc-final-state-conjecture` | false | Not LTS-ready. The statement module imports Mathlib and is type-checked only inside tools/check.sh. The local theorem does not import OMAStatements and was not compiled there. |
| `link6-bost-not-proved-here` | `wp-bost-conjecture` | false | Not LTS-ready. A disproof submitted to tools/check.sh must have type ¬ (type_of% @<statement>.main). This theorem does not have that type. |
| `link6-holyhedron-precedence` | `wp-what-is-the-lowest-number-of-faces-possible-for-a-holyhedron` | false | Not LTS-ready. The statement module imports Mathlib and is type-checked only inside tools/check.sh. The local theorem does not import OMAStatements and was not compiled there. |
| `link6-mse-not-a-disproof` | `mse-2014146` | false | Not LTS-ready. A disproof submitted to tools/check.sh must have type ¬ (type_of% @<statement>.main). This theorem does not have that type. |
| `link6-circulant-row-sums` | `mo-208955` | false | Not LTS-ready. A disproof submitted to tools/check.sh must have type ¬ (type_of% @<statement>.main). This theorem does not have that type. |
| `link6-review-split-brain` | `tools/review_vote.py` | false | Not LTS-ready. tools/check.sh accepts a Lean file whose theorem is the statement's type or its negation. This target is Python, and there is no statement module to import. |
