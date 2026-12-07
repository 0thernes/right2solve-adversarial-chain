# Constructive Author & Maintainer Notification Drafts (`outreach/author_notices/`)

> **Status:** Frozen local drafts (`2026-12-07`). Zero emails, PRs, or issues have been transmitted automatically. Review and send from `0_0@0thernes.art` / GitHub `Right2Solve` once the author provisions the `Right2Solve` account.

---

## Notice 1 — Left to Solve (`lefttosolve2/open-math-agents`) Maintainers: `proposal_vote.py:159` Patch & 2026-12-07 Review Batch

**Subject:** Constructive patch for `tools/proposal_vote.py:159` + verified errata (`mo-326021`) & 8 pending `known` classifications

Hello Left to Solve maintainers,

During a commit-pinned audit of `lefttosolve2/open-math-agents` (commit `dc3db4bb831e248f19e130880253a390397d73d1`, 2026-12-07), I identified and formally verified three constructive improvements:

1. **Governance Bug Fix (`tools/proposal_vote.py:159`):** Line 159 enforces `account_age < 60` before checking `perm in ("admin", "maintain", "write")` (line 167) and `elif not strict:` (line 169). Consequently, both repository maintainers and `/object` voters with a merged PR are blocked if their GitHub account is younger than 60 days, contradicting `rule_text()` (lines 190–193). A minimal 4-line unified patch (`patches/fix_proposal_vote_age_gate.patch`) and formal Lean 4 soundness proof (`Right2SolveChain.Link5`) are attached.
2. **Confirmed Erratum & Repaired Syzygy (`mo-326021`, PR `#58547`):** Both MO-326021 and `statements/mo-326021.lean` transpose `c <-> f` relative to Murakami–Yano (`arXiv:math/0402087`), and even after fixing `c <-> f`, a codimension-2 degeneracy locus (`(-1,-1,1,2,2,5/4)` and `(-1,-1,1,1/2,1/2,4/5)`) invalidates the naive double-root biconditional.
3. **Eight Unreviewed `PENDING` Already-Known Formalizations:** Eight merged proofs (`opg-point-sets-with-no-empty-pentagon`, `opg-covering-systems-with-big-moduli`, `opg-3-decomposition-conjecture`, `opg-antidirected-trees-in-digraphs`, `opg-stable-set-meeting-all-longest-directed-paths`, `wp-how-many-unit-distances-can-be-determined-by-a-set-of-points-in-the-euclidean-pl`, `wp-universal-point-sets-of-subquadratic-size-for-planar-graphs`, `aist-optimal-komlos-constant`) explicitly cite published proofs in their own file headers and remain outside `open_review.json` / `community_review.json`.

Additionally, we noticed your new `/api/physics` entry `two-ququint-maximal-stabilizer-entropy` cites our earlier `0thernes/weyl-magic-stabilizer-frontier` repository—thank you for the careful attribution! Our new artifact includes a zero-Mathlib, six-kernel Lean 4 proof of the mod-5 Hessian non-degeneracy yielding exact stabilizer purity $49/625$ for the entangled cubic-norm Alltop state $\psi(x_1, x_2) = \frac{1}{5}\omega^{x_1^3 + x_1 x_2^2}$.

Best regards,  
Alexander Stephen Donahue  
Independent Researcher, Spokane, WA, USA  
ORCID: https://orcid.org/0009-0006-8168-9648  
Email: 0_0@0thernes.art

---

## Notice 2 — Authors of Chruściński, Kimura, Ohno, Singal (`arXiv:2202.11520`, *LAA* 646, 2022)

**Subject:** Complete continuum refutation of Conjecture 1 (`arXiv:2202.11520`) for all real $q \neq 0, 1$ and exact $n = 2$ SOS proof

Dear Professors Chruściński, Kimura, Ohno, and Singal,

Following up on your 2022 *Linear Algebra and its Applications* paper *"Bounding the Frobenius norm of a $q$-deformed commutator"* (`arXiv:2202.11520`, Vol. 646, pp. 95–106) and the recent single-point numerical counterexample at $q = 2$ posted on Left to Solve (PR `#35899`), I wanted to share a simple closed-form analytic family that refutes Conjecture 1 in dimension $n \ge 3$ for **every real parameter $q \in \mathbb{R} \setminus \{0, 1\}$**:

$$A(s) = \begin{pmatrix} s & 1 & 0 \\ 0 & s & 0 \\ 0 & 0 & -2s \end{pmatrix}, \qquad B(q) = \begin{pmatrix} -q & 0 & 0 \\ -1 & 1 & 0 \\ 0 & 0 & 0 \end{pmatrix},$$

which satisfies $\operatorname{tr}(A(s)) = 0$ and the exact identity
$$\|A(s)B(q) - q B(q)A(s)\|_F^2 - (1+q^2)\|A(s)\|_F^2\|B(q)\|_F^2 = 4 s q (1-q) - s^2(q^2+2)(5q^2+2q+5).$$
Choosing $s^*(q) = \frac{2q(1-q)}{(q^2+2)(5q^2+2q+5)}$ yields the strictly positive excess $\frac{4q^2(1-q)^2}{(q^2+2)(5q^2+2q+5)} > 0$ for every $q \neq 0, 1$.

Conversely, in dimension $n = 2$, our formal proof also yields a one-line 5-square sum-of-squares identity proving the inequality holds for all real $2 \times 2$ traceless $A$, all real $2 \times 2$ $B = t I_2 + B_0$, and **all real $q \in \mathbb{R}$** (extending Theorem 2.1 to $q \le 0$):
$$4(1+q^2)\|A\|_F^2\|B\|_F^2 - 4\|AB - qBA\|_F^2 = \|2(1+q)tA - (1-q)[A, B_0^T]\|_F^2 + 2(1+q)^2 \langle A, B_0 \rangle_F^2 \ge 0.$$

Both theorems are machine-checked in Lean 4.35.0 (zero Mathlib, zero `Classical.choice`, verified across six independent kernels). I would welcome any comments.

Sincerely,  
Alexander Stephen Donahue (ORCID: 0009-0006-8168-9648)
