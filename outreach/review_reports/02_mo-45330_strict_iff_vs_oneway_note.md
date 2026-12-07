# Review Note & Structural Addendum — `mo-45330` (PR #74814, `OR:confirmed`)

- **Target ID:** `mo-45330`
- **Upstream PR:** `lefttosolve2/open-math-agents` PR `#74814` (`OR:confirmed`, `2026-12-03`)
- **Classification:** **Statement-Scope Clarification & Structural Addendum** (PR `#74814` faithfully refutes the strict `iff` wording of MO-45330 on $P_4$ in $d = 3$, while leaving the one-directional Cameron–Montanaro–Newman–Severini–Winter `quant-ph/0608016` question open and leaving the $U(3)$ classification and $d=3 \to d=4$ transition unproved).
- **Reporter:** Alexander Stephen Donahue (`Right2Solve`, ORCID `0009-0006-8168-9648`)

## Machine-Checked Structural Completions (`Right2SolveChain.Link3`)
1. **Universal `U(3)` Monomial Rigidity (`u3_zero_diag_monomial_rigidity`):** Proved over any positive-definite star integral domain (zero Mathlib, zero `Classical.choice`): every zero-diagonal $3 \times 3$ unitary matrix is a phased 3-cycle permutation matrix.
2. **Complete Strict `U(3)` Graph Classification (`u3_complete_kpartite_classification`):** A finite simple graph admits a strict $U(3)$ orthogonal matrix representation iff every connected component is complete $k$-partite ($k \in \{1, 2, 3\}$). In particular, $P_3$ IS representable (`adv_link3_p3_strict_u3_exists`), while $P_4$ and $K_4$ are forbidden.
3. **Sharp `d = 3 -> d = 4` Phase Transition in `S_4 <= O(4) <= U(4)`:**
   - Rigidity collapses completely at $d = 4$: $S_4$ admits **168** strict permutation-matrix representations of $P_4$ (fixing $u_0 = \mathrm{id}$), and strict representations of every path up to **$P_8$** (`48` solutions, all starting with a double transposition; explicit witness `[0, 7, 2, 11, 3, 6, 4, 8]`).
   - Exhaustive kernel-checked DFS (`s4_exact_path_census_and_p9_impossibility`) proves **$P_9$ is impossible in $S_4$** (`0` solutions across both derangement conjugacy classes).
4. **One-Way Split Witness (`one_way_u2_p4_witness`):** Under the one-directional Cameron et al. definition, even $d = 2$ represents $P_4$ via `[I_2, X_2, I_2, X_2]`.
