# Independent Red-Team & Adversarial Self-Review (`docs/reviews/red-team-review-v1.md`)

**Date:** 2026-12-07  
**Reviewer Protocol:** Adversarial Playbook v1.3 + Build Standard v1.2.0 Rule R7 10-class checklist

## High-Priority Red-Team Challenges Resolved Before Freeze

1. **Challenge (`blindspot`): Did we accidentally misclassify valid LTS solves as errata?**
   - *Verification:* Audited `mo-309804`, `mo-499788`, `wpc-barendregt-geuvers-klop`, and `arxiv-2202.11520` (`PR #35899`) against their original primary sources (StackExchange API + arXiv). Confirmed `mo-309804` and `mo-499788` are valid controls, `wpc-barendregt-geuvers-klop` is intentionally `kind=known`, and `arxiv-2202.11520` `PR #35899` is a valid single-point disproof at `q = 2` (so we frame Link 2 honestly as a continuum upgrade + `[shorten]`, never as an invalid-proof allegation).
2. **Challenge (`hole`): Does `mo-326021` become completely true once `c <-> f` is fixed?**
   - *Verification:* Red-teamed our own repaired Murakami–Yano syzygy and discovered the codimension-2 degeneracy locus (`c3 = c2 = 0` at `(-1,-1,1,2,2,5/4)` and `c1 = c2 = 0` at `(-1,-1,1,1/2,1/2,4/5)`), where `det(G_MY) = 0` yet `P_MY(t)` has NO nonzero double root! Formalized both counterexamples and the exact non-degeneracy side condition in Lean 4.
3. **Challenge (`conflict`): Does Link 4 overclaim solving the open LTS `/api/physics` conjectures?**
   - *Verification:* Explicitly separated our kernel-proved exact finite algebraic theorems (`P(psi_Alltop) = 49/625` via mod-5 Hessian non-degeneracy, `|S_3| = 1080`, `2/15 <-> 1/120`, Cauchy–Schwarz floor `1/13`) from the open global lower bound / convex-hull inclusion conjectures in `CLAIMS.md`, `LIMITATIONS.md`, and `paper/main.tex`.
4. **Challenge (`gap`): Could a fresh `Right2Solve` account immediately execute `/object` votes on LTS?**
   - *Verification:* Audited `tools/proposal_vote.py:146-171` directly and proved formally in Link 5 that line 159 blocks BOTH maintainers and `strict=False` `/object` votes for accounts younger than 60 days — documented in `docs/RIGHT2SOLVE_LTS_ONBOARDING_AND_SPOILER_PLAYBOOK.md` with an upstream fix in `patches/fix_proposal_vote_age_gate.patch`.
