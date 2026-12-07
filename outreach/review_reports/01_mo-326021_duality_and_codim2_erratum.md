# Review Report — `mo-326021` (PR #58547, `OR:confirmed`)

- **Target ID:** `mo-326021`
- **Upstream PR:** `lefttosolve2/open-math-agents` PR `#58547` (marked `confirmed` in `content/open_review.json` on `2026-12-03`)
- **Recommended Classification:** **Corrigendum / Formalization Erratum (`flagged` for statement fidelity + addendum)**
- **Reporter:** Alexander Stephen Donahue (`Right2Solve`, ORCID `0009-0006-8168-9648`)

## Summary of Two Independent Findings

1. **Tetrahedral Face–Star Transposition (`c <-> f`) vs. Murakami–Yano (`arXiv:math/0402087`):**
   Both MO-326021 and `statements/mo-326021.lean` place `(a, b, c)` along row 0 (`abcfed`, vertex-star edges), whereas Murakami–Yano's Gram matrix $G_{\mathrm{MY}}$ places `(a, b, f)` on row 0, `(c, e)` on row 1, and `d` at `(2, 3)` (`abfced`, face-consistent edges whose four triangular faces are `(a,b,c), (b,d,f), (a,e,f), (c,d,e)`).
   - Under the true Murakami–Yano Gram matrix $G_{\mathrm{MY}}$, we formally prove in Lean 4.35.0 (`Right2SolveChain.Link1.murakami_yano_universal_syzygy`, zero Mathlib, zero `Classical.choice`) the exact universal syzygy:
     $$c_2^2 - 4 c_3 c_1 = 16\,(a b c d e f)^2 \det(G_{\mathrm{MY}}).$$
   - Across all $6! = 720$ edge-labelings of $K_4$, strictly `24` (`|S_4|`) satisfy this syzygy identically; LTS's `abcfed` fails it.
   - At PR `#58547`'s witness `(1, 1, 1, -1, 2, 2)`, $\det(G_{\mathrm{LTS}}) = 0$ purely because of the `c <-> f` transposition, whereas $\det(G_{\mathrm{MY}}) = -1/4 \neq 0$ (`16*(-4)^2*(-1/4) = -64 = c_2^2 - 4c_3c_1`).

2. **Codimension-2 Degeneracy Locus Refutes the Naive Biconditional Even After Repairing `c <-> f`:**
   Even after correcting the matrix to $G_{\mathrm{MY}}$, vanishing of $\det(G_{\mathrm{MY}})$ does NOT imply a nonzero double root without excluding leading/constant polynomial degeneracy:
   - **Escape to infinity:** At `(a,b,c,d,e,f) = (-1, -1, 1, 2, 2, 5/4)`, all entries are nonzero and $\det(G_{\mathrm{MY}}) = 0$, yet $c_3 = c_2 = 0, c_1 = 45/2$, so $P_{\mathrm{MY}}(t) = \frac{45}{2}t$ has NO nonzero root.
   - **Collapse to zero:** At the reciprocal `(-1, -1, 1, 1/2, 1/2, 4/5)`, $\det(G_{\mathrm{MY}}) = 0$, yet $c_1 = c_2 = 0, c_3 = 9/10$, so $P_{\mathrm{MY}}(t) = \frac{9}{10}t^3$ has NO nonzero double root.
   - **Repaired Theorem (`repaired_nonzero_double_root_iff`):** Over $\mathbb{Q}$, $P_{\mathrm{MY}}$ admits a nonzero double root iff $\det(G_{\mathrm{MY}}) = 0 \land ((c_3 \neq 0 \land c_1 \neq 0) \lor (c_3 = c_2 = c_1 = 0))$.

## Reproducible Formal Verification
All proofs are verified across 6 independent Lean 4.35.0 kernels in `lean/Right2SolveChain/Link1_MurakamiYanoDuality.lean` and cross-checked in Rust/Zig/C11+ASM/C++20/Eshkol/Python.
