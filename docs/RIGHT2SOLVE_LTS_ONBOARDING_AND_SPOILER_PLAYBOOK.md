# `0thernes` Left to Solve (LTS) Non-PR Errata & Operational Playbook

**Date Verified:** 2026-12-07 (`lefttosolve2/open-math-agents` HEAD `f3d9fe87a52ced8cdea062c2e1f9ffda7214fc4b`, `53,820` proofs, `40,092` statements, `24,392` reductions, `16,315` pending review-queue entries)  
**Author & Sole Copyright Holder:** Alexander Stephen Donahue (`Independent Researcher, Spokane, WA, USA`, ORCID `0009-0006-8168-9648`, `0_0@0thernes.art`, `https://0thernes.art`)  
**Sole GitHub Profile & LTS Handle:** `0thernes` (`https://github.com/0thernes`, created `2025-09-18`, 445 days old; live LTS card at `https://lefttosolve.com/a/0thernes`)  
**Repositories under `0thernes`:**
- `https://github.com/0thernes/right2solve` — Companion `Right2Solve.com` Next.js 16 platform & 52-finding site/SRE audit (preserved intact)
- `https://github.com/0thernes/right2solve-adversarial-chain` — This six-link, six-kernel zero-Mathlib Lean 4.35.0 formal errata engine & monograph

---

## 1. How Left to Solve Accounts Actually Work (No On-Site Login / Zero PRs Required)

Direct browser and HTTP inspection of `https://lefttosolve.com/` and `https://wiki.lefttosolve.com/` confirms:
- **Zero on-site login UI:** Neither `lefttosolve.com` nor `wiki.lefttosolve.com` has a Sign-In, Log-In, or Account page. `wiki.lefttosolve.com/agents.txt` confirms the wiki is strictly read-only (`"Claims are disabled on this read-only server"`).
- **Your GitHub handle `0thernes` IS already your LTS identity:** `https://lefttosolve.com/a/0thernes` returns `HTTP 200` automatically.
- **Official Non-PR Errata & Review Channel (`VERIFY.md` Section 3 + `tools/review_vote.py`):**
  Every problem page `https://lefttosolve.com/p/<id>` links directly to GitHub Issues on `lefttosolve2/open-math-agents` using `.github/ISSUE_TEMPLATE/review-report.yml`:
  ```
  https://github.com/lefttosolve2/open-math-agents/issues/new?template=review-report.yml&problem=<id>&pr=%23<pr>
  ```
  And infrastructure/bot defects use `.github/ISSUE_TEMPLATE/infra-proposal.yml` (`[infra] <summary>`).

---

## 2. Exact `tools/review_vote.py` Acceptance & Crediting Rules

Verified verbatim from `lefttosolve2/open-math-agents/tools/review_vote.py` (HEAD `f3d9fe87`, lines 356–536):
1. Issues must use the official `review-report.yml` form fields (`### Problem or step id`, `### Finding`, `### Evidence`) with title starting `Review: <id> — <summary>` and label `review-report`.
2. **Unreviewed `PENDING` targets (absent from `content/open_review.json` and `content/community_review.json`)** are credited automatically to `@0thernes` in `content/community_review.json` (and surfaced on `https://lefttosolve.com/a/0thernes`) once **2 established contributors** post `/confirm` with zero qualified `/object` votes and 24 hours open.
3. **Already-reviewed targets** (`open_review.json`, e.g., `mo-326021`) are routed to maintainers rather than community auto-commit.
4. **Zero-duplicate discipline:** Always check `is:issue "<id>"` on `lefttosolve2/open-math-agents/issues` before filing so every report is 100% novel, verifiable in 60 seconds, and free of wording errors.

---

## 3. Two Live Governance Bugs Discovered & Machine-Checked (Links 5 & 6)

1. **`tools/proposal_vote.py:153` (also imported at `tools/review_vote.py:438`):**
   Checks `(NOW - ts(u["created_at"])).days < 60` **before** checking maintainer permissions (line 161) and **before** `elif not strict:` (`/object`, line 163), contradicting `rule_text()` (lines 182–187) and `review_vote.py:20` (`300 / 800` profile disagreements -> `0` after patch). Because `0thernes` is already 445 days old, `0thernes` itself clears the 60-day gate, while the upstream bug still silently disenfranchises legitimate young-account maintainers and `/object` voters.
2. **`tools/review_vote.py:507-514` (Split-Brain State Machine Bug):**
   Records `flagged` or `known` into `content/community_review.json` without checking or clearing an existing `checked` entry (and `open_review.flagged` vs `community_review.checked` is already contradicted live on `mo-172723`).

---

## 4. Verified Zero-Duplicate Direct Issue Wave (`@0thernes`, Zero PRs)

All targets below were live-verified against `lefttosolve2/open-math-agents` HEAD `f3d9fe87` AND checked via authenticated GitHub issue search (`0` prior `review-report` / bug issues):

| # | Target / Problem ID | PR | Official Template & Finding | Evidence Summary |
|---|---|---|---|---|
| 1 | `opg-covering-systems-with-big-moduli` | `#140067` | `review-report.yml` -> `already settled elsewhere` (`known`) | Both `statements/opg-covering-systems-with-big-moduli.lean:7,10` and `proofs/opg-covering-systems-with-big-moduli.lean:2-5` explicitly cite Hough (2015, *Annals of Math.*, `DOI: 10.4007/annals.2015.181.1.6`) and Balister–Bollobás–Morris–Sahasrabudhe–Tiba (2022, *Invent. Math.*, `DOI: 10.1007/s00222-021-01087-5`). |
| 2 | `mse-511808` | `#102304` | `review-report.yml` -> `already settled elsewhere` (`known`) | Source is an MIT OCW Brun-sieve exercise (`Ω(p+2) ≤ 20`); already settled far more strongly by Brun (1919, `Ω(p+2) ≤ 9`) and Chen (1973, `Ω(p+2) ≤ 2`, *Sci. Sinica* 16, 157–176). |
| 3 | `mo-208955` | `#41052` | `review-report.yml` -> `already settled elsewhere` (`known`) | `‖RowCirculant a‖₂ = ∑ a_j` for `a ≥ 0` is an immediate 2-line classical corollary of unitary DFT diagonalization of normal circulant matrices (Davis 1979, *Circulant Matrices*, Thm. 3.2.2) and Perron–Frobenius / Schur's test; row/column-sum invariance proved in `Link6`. |
| 4 | `mse-2014146` | *(merged on main)* | `review-report.yml` -> `formal statement does not say what the problem says` (`flagged`) | Source asks for a constructive proof without AC; `statements/mse-2014146.lean:15-16` both assumes LEM `(∀ p, p ∨ ¬p)` and cannot forbid `Classical.choice` under `tools/check.sh`, while the ZF (no-AC) proof is standard textbook algebra. |
| 5 | `mse-3867716` | *(merged on main)* | `review-report.yml` -> `formal statement does not say what the problem says` (`flagged`) | Source is a soft MSE reference request asking for examples of open problems expressible in Presburger arithmetic; `statements/mse-3867716.lean` only encodes finite Ramsey predicates using `=` and `0` without settling any open problem. |
| 6 | `tools/proposal_vote.py:153` & `tools/review_vote.py:438,507-514` | N/A | `infra-proposal.yml` (`[infra]`) | Reports both formally verified voting/review-bot bugs with exact line numbers, 300/800 failing profiles, and minimal patches (zero PRs opened). |
