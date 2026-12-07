/-
SPDX-License-Identifier: Apache-2.0
Copyright (c) 2026 Alexander Stephen Donahue (Right2Solve, ORCID 0009-0006-8168-9648)

Repaired statement specification for `mo-326021` fixing BOTH:
  1. The `c <-> f` face-star transposition relative to Murakami-Yano (`arXiv:math/0402087`), AND
  2. The codimension-2 degeneracy exclusion `(c3 != 0 /\ c1 != 0) \/ (c3 = 0 /\ c2 = 0 /\ c1 = 0)`.

Zero-Mathlib, six-kernel-verified proof of this exact repaired equivalence lives in
`lean/Right2SolveChain/Link1_MurakamiYanoDuality.lean` (`murakami_yano_universal_syzygy` +
`repaired_nonzero_double_root_iff`).
-/

-- Face-consistent Murakami-Yano Gram matrix G_MY(a,b,c,d,e,f):
--   Row 0: [1, g(a), g(b), g(f)]
--   Row 1: [g(a), 1, g(c), g(e)]
--   Row 2: [g(b), g(c), 1, g(d)]
--   Row 3: [g(f), g(e), g(d), 1]
-- where g(x) = -(x + x^{-1}) / 2.
--
-- Repaired Theorem Statement (over any field K of char(K) != 2 containing square roots or over Q):
--   For all nonzero a, b, c, d, e, f in K, writing
--     P_MY(t) = (t + a*b*c)*(t + b*d*f)*(t + a*e*f)*(t + c*d*e)
--             - (t - a*b*d*e)*(t - a*c*d*f)*(t - b*c*e*f)*(t - 1)
--             = t * (c3 * t^2 + c2 * t + c1),
--   we have identically:
--     c2^2 - 4 * c3 * c1 = 16 * (a*b*c*d*e*f)^2 * det(G_MY(a,b,c,d,e,f)),
--   and P_MY has a nonzero double root in K iff
--     det(G_MY) = 0 /\ ((c3 != 0 /\ c1 != 0) \/ (c3 = 0 /\ c2 = 0 /\ c1 = 0)).
