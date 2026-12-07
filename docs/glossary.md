# Glossary (`docs/glossary.md`)

- **Alltop Cubic-Norm Two-Ququint State:** The pure state $\psi(x_1, x_2) = \frac{1}{5}\omega^{x_1^3 + x_1 x_2^2}$ over $\mathbb{F}_5^2$ ($\omega = e^{2\pi i/5}$), whose non-degenerate mod-5 Hessian yields exact Weyl stabilizer purity $P(\psi) = 49/625$.
- **Codimension-2 Degeneracy Locus:** Algebraic subvariety where $\det(G_{\mathrm{MY}}) = 0$ coincides with leading/constant polynomial collapse ($c_3 = c_2 = 0$ or $c_1 = c_2 = 0$), breaking the naive double-root equivalence of `mo-326021` even after fixing the `c <-> f` duality swap.
- **Disproof / Proof of Negation:** A constructive proof of $\neg P$ (inhabiting $P \to \bot$ in Lean 4), distinct from an editorial erratum or corrigendum.
- **Erratum / Corrigendum:** Editorial/formalization repair of a misstated formula or misplaced variable (e.g., the `c <-> f` face–star transposition in `mo-326021`).
- **Murakami–Yano Syzygy:** The exact polynomial identity $c_2^2 - 4c_3c_1 = 16(abcdef)^2 \det(G_{\mathrm{MY}})$ relating the discriminant of the hyperbolic tetrahedral volume polynomial to the face-consistent Gram determinant (`arXiv:math/0402087`).
- **Palomar Signature Parity:** Maintaining an unedited challenge interface (`PalomarChallenge.lean`) alongside a zero-`sorry` implementation (`PalomarSolution.lean`) checked for exact theorem-type equality.
- **$q$-Deformed Böttcher–Wenzel Conjecture (CKOS Conjecture 1):** The conjectured bound $\|AB - qBA\|_F^2 \le (1+q^2)\|A\|_F^2\|B\|_F^2$ for traceless $A$ or $B$ (`arXiv:2202.11520`), proved here to fail for every real $q \neq 0, 1$ in dimension $n \ge 3$.
- **Rule R7 Finding Classes:** Build Standard v1.2.0's 10 disjoint defect classes: `bug`, `error`, `issue`, `problem`, `concern`, `dilemma`, `conflict`, `gap`, `hole`, `blindspot`.
- **Strict $U(d)$ Orthogonal Matrix Representation:** Assignment of $U_v \in U(d)$ to vertices of a simple graph $G$ such that $\operatorname{diag}(U_u^* U_v) = 0$ if and only if $uv \in E(G)$ (`mo-45330`).
- **Zero-Choice Six-Kernel Verification:** Machine-checking Lean 4.35.0 proofs with zero Mathlib and zero `Classical.choice` across `lean`, `leanchecker --fresh`, `leanchecker-paranoid --fresh`, `nanoda_bin`, `con-leche --verified`, and `con-ron --verified`.
