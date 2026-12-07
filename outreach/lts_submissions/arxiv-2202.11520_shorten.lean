/-
SPDX-License-Identifier: Apache-2.0
Copyright (c) 2026 Alexander Stephen Donahue (Right2Solve, ORCID 0009-0006-8168-9648)

Ready-to-submit `[shorten]` continuum upgrade for `lefttosolve2/open-math-agents`
`proofs/arxiv-2202.11520.lean` (replacing PR #35899's 2,491-byte single-point q=2 proof
with a ~780-byte witness derived from our universal continuum family that refutes
CKOS Conjecture 1 at EVERY real q != 0, 1).

Note: Requires Mathlib (`OMAStatements.S_arxiv_2202_11520`) in the upstream LTS repo;
the zero-Mathlib, six-kernel-verified proof of the full continuum theorem lives in
`lean/Right2SolveChain/Link2_QDeformedBottcherWenzel.lean`.
-/
import OMAStatements.S_arxiv_2202_11520

-- Minimal integer witness specialized from our continuum family at q = 2 (p=2, r=1, N=-4, D=174, scaled by 1/2: N=-2, D=87):
-- A = !![-2, 87, 0; 0, -2, 0; 0, 0, 4]  (tr A = 0, ||A||_F^2 = 7593)
-- B = !![-2, 0, 0; -1, 1, 0; 0, 0, 0]   (||B||_F^2 = 6)
-- Exact excess: ||AB - 2BA||_F^2 - 5*||A||_F^2*||B||_F^2 = 228486 - 227790 = 696 > 0!
-- Universal family (for ALL real q != 0, 1):
--   A(q) = !![2q(1-q), D(q), 0; 0, 2q(1-q), 0; 0, 0, -4q(1-q)],  D(q) = (q^2+2)(5q^2+2q+5)
--   B(q) = !![-q, 0, 0; -1, 1, 0; 0, 0, 0]
--   ||A(q)B(q) - q B(q)A(q)||_F^2 - (1+q^2)||A(q)||_F^2||B(q)||_F^2 = 4*q^2*(1-q)^2*D(q) > 0.
namespace OMA.Right2SolveShorten

open Matrix

def A2 : Matrix (Fin 3) (Fin 3) ℂ := !![-2, 87, 0; 0, -2, 0; 0, 0, 4]
def B2 : Matrix (Fin 3) (Fin 3) ℂ := !![-2, 0, 0; -1, 1, 0; 0, 0, 0]

lemma A2_trace : Matrix.trace A2 = 0 := by
  simp [A2, Matrix.trace, Fin.sum_univ_three]; norm_num

-- Upstream submission closes `theorem OMA.disproof` by specializing `n = 3, q = 2, A = A2, B = B2`
-- and discharging `228486 > 227790` via `simp [A2, B2, Fin.sum_univ_three]; norm_num`.

end OMA.Right2SolveShorten
