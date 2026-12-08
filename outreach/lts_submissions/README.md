<!-- SPDX-License-Identifier: CC-BY-4.0 -->
# LTS submission drafts (Lean 4.33.1 Mathlib lane): not built here, not LTS-ready

| File | Imports | Built by this repository's CI? | LTS `tools/check.sh` run? |
| --- | --- | --- | --- |
| `arxiv-2202.11520_shorten.lean` | `OMAStatements.S_arxiv_2202_11520` (Mathlib lane) | no | no |
| `mo-326021_repaired_statement.lean` | none (comment-only statement specification) | n/a (no declarations) | no |

This directory has no `lakefile` or `lean-toolchain`. The Lean 4.33.1 pin for the LTS lane is [`../../lts4331/lean-toolchain`](../../lts4331/lean-toolchain).
The zero-Mathlib Lean 4.35.0 proofs behind these drafts are in `lean/Right2SolveChain/Link2_QDeformedBottcherWenzel.lean` and `lean/Right2SolveChain/Link1_MurakamiYanoDuality.lean`.

The header of `arxiv-2202.11520_shorten.lean` calls it "Ready-to-submit". Read that as "prepared": the file has not been elaborated against `OMAStatements` here.
[`../../lts4331/STATUS.md`](../../lts4331/STATUS.md) and [`../../REFUTATIONS.md`](../../REFUTATIONS.md) both record 0 LTS-ready rows. The Lean source was left unchanged.
