# Batch of 8 Ready-to-Submit `Review report` Issues — Unreviewed `PENDING` Already-Known Literature Solves

**Captured Live:** `2026-12-07` (`open-math-agents` HEAD `dc3db4bb831e248f19e130880253a390397d73d1`)  
**Verification Status on `2026-12-07`:** None of the 8 problem IDs below appear in `content/open_review.json` (`confirmed`/`flagged`/`known`) or `content/community_review.json` (`flagged`/`known`/`checked`), yet each merged `proofs/<id>.lean` explicitly formalizes a published result cited directly in its own file header.  
**Reporter:** Alexander Stephen Donahue (`Right2Solve`, ORCID `0009-0006-8168-9648`)

---

## 1. `Review report: opg-point-sets-with-no-empty-pentagon` -> `known`
- **Evidence:** Settled in the literature by Cibulka, Kynčl, and Valtr (*SoCG* 2013; Harborth/Abel et al. empty-pentagon bounds). Should be classified as `known` in `content/open_review.json` rather than remaining unreviewed pending open credit.

## 2. `Review report: opg-covering-systems-with-big-moduli` -> `known`
- **Evidence:** Merged `proofs/opg-covering-systems-with-big-moduli.lean` header verbatim states:
  > *"Disproof: no distinct covering system has all moduli at least M, for a suitable M (Hough 2015). The proof formalises the distortion method of Balister, Bollobas, Morris, Sahasrabudhe and Tiba (Inventiones 2022) in a crude form..."*
- **Requested Verdict:** `known` (formalization of Hough 2015 / BBMST 2022).

## 3. `Review report: opg-3-decomposition-conjecture` -> `known`
- **Evidence:** Merged `proofs/opg-3-decomposition-conjecture.lean` header verbatim states:
  > *"Original Lean 4 formalization of the 3-Decomposition Conjecture (Hoffmann-Ostenhof) for finite connected cubic simple graphs, following Jicheng Ma (arXiv:2608.25385v3)..."*
- **Requested Verdict:** `known` (formalization of `arXiv:2608.25385v3`).

## 4. `Review report: opg-antidirected-trees-in-digraphs` -> `known`
- **Evidence:** Merged `proofs/opg-antidirected-trees-in-digraphs.lean` header verbatim states:
  > *"Original Lean 4 formalization of the Addario-Berry--Havet--Linhares Sales--Reed--Thomasse conjecture on antidirected trees in digraphs, following the random cyclic ordering method of Bryce Frederickson (arXiv:2609.21159v2, Section 2)."*
- **Requested Verdict:** `known` (formalization of `arXiv:2609.21159v2`).

## 5. `Review report: opg-stable-set-meeting-all-longest-directed-paths` -> `known`
- **Evidence:** Merged `proofs/opg-stable-set-meeting-all-longest-directed-paths.lean` header states `# Disproof of the Laborde-Payan-Xuong Conjecture`, formalizing the finite counterexample from Ai–Wang–Zhao rather than an open-problem breakthrough.
- **Requested Verdict:** `known`.

## 6. `Review report: wp-how-many-unit-distances-can-be-determined-by-a-set-of-points-in-the-euclidean-pl` -> `known`
- **Evidence:** Merged `proofs/wp-how-many-unit-distances-can-be-determined-by-a-set-of-points-in-the-euclidean-pl.lean` header verbatim states:
  > *"We use the unramified tower and the bounds on relative norm-one units from the merged proofs `Erdos1207.erdos_1207` and `Erdos1207.erdos_1207.R1.H1`. Their number-field lemmas are based on Tom Adamczewski / Epoch AI, 2026, erdos1207..."* (Will Sawin's `arXiv:2605.20579` construction).
- **Requested Verdict:** `known`.

## 7. `Review report: wp-universal-point-sets-of-subquadratic-size-for-planar-graphs` -> `known`
- **Evidence:** Merged `proofs/wp-universal-point-sets-of-subquadratic-size-for-planar-graphs.lean` header verbatim states:
  > *"1. Layered interval embedding of ordered rooted trees (adapted from Taylor Gordon, arXiv:2609.10916)..."*
- **Requested Verdict:** `known`.

## 8. `Review report: aist-optimal-komlos-constant` -> `flagged` / `known`
- **Evidence:** Merged `proofs/aist-optimal-komlos-constant.lean` header verbatim states:
  > *"Proof: Upper bound K < 69013/10000 via Akbas-Sra epigraph lifting + Gaussian comparison + certified Taylor bound at C0 = 690129... Lower bound K >= 1 + sqrt 2 via Kunisky binary-tree construction."*
- **Dual Defect:** (a) Formalizes published bounds (Kunisky + Akbas–Sra) -> `known`; (b) does not determine the exact optimal Komlós constant $K^*$, only reproducing bracketed bounds -> statement-fidelity `gap` (`flagged` or `known`).
