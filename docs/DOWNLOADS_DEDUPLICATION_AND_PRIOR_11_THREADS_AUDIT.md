# Downloads Standards Deduplication & 11-Prior-Thread Non-Overlap Audit

**Audit Date:** 2026-12-07  
**Author:** Alexander Stephen Donahue (ORCID `0009-0006-8168-9648`)

---

## Part 1: Hash-Verified Deduplication of `White Papers` & `Repo Checklist` Folders

Every manifest in `C:\Users\Alexa\Downloads\White Papers`, `I:\White Papers`, and `C:\Users\Alexa\Downloads\Repo Checklist` was audited via SHA-256 verification (`scratch/audit_downloads_folders.py`).

### 1.1 `White Papers` (`C:\Users\Alexa\Downloads\White Papers` == `I:\White Papers`)
- **Integrity Verification:** `RELEASE_MANIFEST.sha256` passed **42 / 42** files (`fail = 0, missing = 0`); root `MANIFEST.sha256` passed **8 / 8**; `Gemini Verification Playbook/MANIFEST.sha256` passed **8 / 8**.
- **Cross-Drive Parity:** `C:\Users\Alexa\Downloads\White Papers` and `I:\White Papers` are **byte-for-byte identical**.

| Path Inside `White Papers` | Classification | Action / Recommendation |
|---|---|---|
| `DEFENSIBLE_INDEPENDENT_AI_RESEARCH_PLAYBOOK.md` (v1.3 merged, 2026-11-24 PT, 84,220 B) + `.pdf` (326,008 B) | **CANONICAL AUTHORITATIVE** | Use as the sole master white-paper & epistemic-rigor standard. |
| `Gemini Verification Playbook/` (v1.3 verification companion) | **CANONICAL AUTHORITATIVE** | Use alongside Playbook v1.3 for multi-pass independent verification. |
| `INDEX.md`, `CHANGELOG.md`, `HARDENING_LOG.md`, `MANIFEST.sha256`, `RELEASE_MANIFEST.sha256`, `_source/` | **CANONICAL AUTHORITATIVE** | Keep as release metadata and source index. |
| `_old-2026-11-22/` (v1.0) | **ARCHIVED / SUPERSEDED** | Tech debt; do NOT use as template. |
| `_old-2026-11-24/` (v1.2 run F + `_previous_versions/v1.1/`) | **ARCHIVED / SUPERSEDED** | Tech debt; superseded by merged v1.3. |
| `_old-2026-11-24-pre-merge/` | **DUPLICATE ARCHIVE** | Exact pre-merge copy of v1.2; safe to ignore/archive. |
| `Formal Errata Sentinel/`, `LTS Formal Errata Frontier/`, `LTS Spectral Errata Atlas/` | **SYNCED OUTPUT MIRRORS** | Finished paper exports from prior workspace builds (also mirrored under `Z:\[Vibe Coded (AI)]\ANTIGRAVITY\White Papers`), NOT templates. |

### 1.2 `Repo Checklist` (`C:\Users\Alexa\Downloads\Repo Checklist`)

| Path Inside `Repo Checklist` | Classification | Action / Recommendation |
|---|---|---|
| `build-standard/` (Build Standard for LLMs **v1.2.0**, 2026-11-24: `build-standard.md`, `build-standard-prompt.md`, `audit-checks.tsv` [90 checks A01–A45 & B01–B45], `repo-standard.schema.json`, `template/`, `src/check.py`) | **CANONICAL AUTHORITATIVE** | Use as the sole repository engineering standard (`R1`–`R8` + 90-item rubric). |
| `repo-template/` (`Audit-Repo.ps1`, `audit-repo.sh`, `New-Repo.ps1`, `new-repo.sh`, `dev.sh`, `audit-checks.tsv`) | **CANONICAL AUTHORITATIVE** | Executable audit and scaffolding harness for v1.2.0. |
| `_old-2026-11-24/` (91 files, 2.73 MB) | **ARCHIVED / SUPERSEDED** | Superseded v1.1/draft archive; do NOT use. |
| `_old-v1.0/` (25 files, 1.45 MB) | **ARCHIVED / SUPERSEDED** | Superseded v1.0 archive; do NOT use. |
| `LTS Formal Errata Frontier/`, `LTS Spectral Errata Atlas/` | **SYNCED OUTPUT MIRRORS** | Prior project snapshots, NOT templates. |

---

## Part 2: Complete Non-Overlap Registry & Upgrade Audit of All 12 Prior Workspace Projects

Before selecting a single target for `right2solve-adversarial-chain`, every existing project inside `Z:\[Vibe Coded (AI)]\ANTIGRAVITY\FUCK LTS WE RIDE OR DIE BRO` and `Z:\[Vibe Coded (AI)]\ANTIGRAVITY\RIGHT 2 SOLVE WEBSITE MOGGING` was inventoried to enforce **100% zero overlap** and identify exact retrofit upgrades needed when re-hardening those 11 prior threads.

| # | Workspace Folder | Targets Already Covered (EXCLUDED from New Repo) | Key Retrofit Upgrades Needed on Re-Hardening Pass |
|---|---|---|---|
| 1 | `.` (`lts-formal-errata-frontier`, root) | `mo-107437`, `mo-298064`, `mo-217457`, `mo-331165`, `[shorten]` TOCTOU (`SYS-01`) | Refresh pinned LTS commit from `c9fb3b6d` to `dc3db4bb` (2026-12-07); add 6-kernel verification (`nanoda_bin`, `con-leche`, `con-ron`), `NOTICE`, `.zenodo.json`, `codemeta.json`. |
| 2 | `lts-formal-errata-frontier/` (subdir) | `E1`–`E8` (`opg-order-invariant-queries`, `wpc-hilbert-twelfth`, `wpc-final-state`, `wp-manin`, `wp-bost`, `wp-holyhedron`, `@Oceanswave` inline MP, qubit/qutrit SIC-POVM) | Already has 6-kernel Lean + Moonlab/QGTL/QRNG; refresh 2026-12-07 LTS `/api/stats` & add `proposal_vote.py:159` cross-reference + `NOTICE`/SWHID contextual qualifiers. |
| 3 | `formal-errata-sentinel/` | `tools/lint.py` char-literal `'«'` desync, `wpc-hilbert-twelfth-problem`, `wpc-final-state-conjecture`, `wp-bost-conjecture`, `mo-107437` 5-vertex census, `mo-298064`, `mo-217457`, `mo-331165`, `wp-holyhedron`, `wp-manin-conjecture` | Upgrade to 6-kernel Lean audit + `Audit-Repo.ps1` v1.2.0 90-item check + Tectonic `0.00 pt` hbox audit + Crossref DOI check. |
| 4 | `lts-causality-errata-frontier/` | `AllenSwenbergClasp`, `S4CausalityTower`, `SierpinskiVacuity`, `SkewesCollapse` (`wp-what-is-the-smallest-skewes-s-number`), `LtsSoundnessMetatheory` | Upgrade to 6-kernel Lean (`nanoda_bin`, `con-leche`, `con-ron`) + polyglot differential parity + 90-item `repo.yaml` validation + `CITATION.cff` / `.zenodo.json`. |
| 5 | `lts-chebyshev-erdos-errata/` | `Erdos142.R8.H2`/`R20.H2`/`R21.H2`, `mse-2615963`, `AgohGiuga.R2.H1`, `Eval-stack/edens-conjecture` Variant 3, `tools/lint.py:630` private/protected bypass | Add 6-kernel Lean + Eshkol/Rust/Zig/C+ASM differential parity + `CLAIMS.md` falsification criteria + live `2026-12-07` commit refresh. |
| 6 | `lts-errata-ame-sovereign/` | `mo-107437`, `mo-298064`, `oeis-a357127`, `mo-331165`, `mo-217457`, `OpenQuantumProblem35.R1.H2`, `AME(6,2)`, char-literal DFA | Upgrade to 6-kernel Lean + add `NOTICE`/`codemeta.json`/`llms.txt` + reconcile with live LTS `/api/physics` quantum suite. |
| 7 | `lts-errata-collapse-suite/` | `mo-172723`, `wpc-hilbert-twelfth-problem`, `wpc-final-state-conjecture`, `wp-bost-conjecture`, `wp-manin-conjecture`, `wp-holyhedron`, `opg-order-invariant-queries` | Confirm `mo-172723` still simultaneously `open_review.flagged` & `community_review.checked` on `2026-12-07`; upgrade to 6-kernel + v1.2.0 90-item schema. |
| 8 | `lts-forensic-errata-frontier/` | `mo-107437`, `mo-217457`, `mo-298064`, `mo-331165`, `euler_mersenne`, `oeis-a161323.R1`, trinomial Apéry `A_{p-1}^{(3)}` (`mo-137989`), `arxiv-2603.18243`, 1/2-hop placeholder bypass, `mo-371684`/`mo-260379`/`mo-427161` | Upgrade to 6-kernel Lean + `VerifyAxioms.lean` zero-`Classical.choice` gate + Crossref DOI audit + `Audit-Repo.ps1` v1.2.0 pass. |
| 9 | `lts-forensic-soundness-frontier/` | `wiki/api/reuse` 396 false positives, `mo-474314`, 5D Kaprekar (`oeis-a164736`, `oeis-a164735`) | Re-verify live `wiki.lefttosolve.com/api/info` (`1,169,768` decls on `2026-12-07`); add 6-kernel Lean + polyglot parity + RFC 3161 TSA timestamp. |
| 10 | `lts-formal-errata-atlas/` | `mo-107437`, `mo-298064`, `mo-331165`, vacuity metatheory | Deduplicate overlapping targets against root repo, upgrade to 6-kernel Lean + Build Standard v1.2.0 90-item compliance. |
| 11 | `lts-spectral-errata-atlas/` & `lts-toctou-spectral-chain/` | `mo-107437`, `mo-237999`, `mo-298064`, `mo-331165`, `mo-217457`, 6-state lexer automaton, `[shorten]` TOCTOU | Add 6-kernel Lean (`nanoda_bin`, `con-leche`, `con-ron`), `NOTICE`, `codemeta.json`, `.zenodo.json`, and 3-cycle Rule R7 hardening log. |
| 12 | `RIGHT 2 SOLVE WEBSITE MOGGING` (sibling folder) | Next.js 16 `Right2Solve.com` scorecard/benchmark platform (`Right2SolveScoring`, ORMEC dominance, 52 dual Rule R7 findings) | Wire `right2solve-adversarial-chain` verified receipts (`results/*.json`, 5-link findings, `proposal_vote.py:159`, 8 pending-known filings) into the live scorecard dataset. |

---

## Part 3: Zero-Overlap Proof for `right2solve-adversarial-chain`

Every target in `right2solve-adversarial-chain` is **strictly disjoint** from Rows 1–12 above:
- **Link 1:** `mo-326021` (`PR #58547`, `OR:confirmed`) — Murakami–Yano tetrahedral `c <-> f` duality swap, universal syzygy, 24/720 `S_6` orbit classification, and codimension-2 degeneracy refutations.
- **Link 2:** `arxiv-2202.11520` (`PR #35899`, `OR:confirmed`, `CR:checked`) — Universal continuum refutation of CKOS Conjecture 1 for ALL real $q \neq 0, 1$, sharp rank-1 / $n=2$ bounds, and ~80%-shorter `[shorten]` proof.
- **Link 3:** `mo-45330` (`PR #74814`, `OR:confirmed`) — Universal `U(3)` zero-diagonal monomial rigidity, complete graph classification (complete $k$-partite components, $k \le 3$), and sharp $d=3 \to d=4$ collapse (`168` strict `S_4` $P_4$ witnesses; exact $S_4$ ceiling $P_8$ YES / $P_9$ NO).
- **Link 4:** `mo-288872` (`PR #42467`, `OR:confirmed`) permanent-vs-determinantal minor poset separation + LTS `/api/physics` (`two-ququint-maximal-stabilizer-entropy` exact $49/625$ Alltop cubic-norm Hessian proof & `three-qubit-magic-purity-threshold` $|\mathcal{S}_3|=1080$ and $2/15 \leftrightarrow 1/120$).
- **Link 5:** `tools/proposal_vote.py:159` dual ordering defect + 8 brand-new unreviewed `PENDING` already-known contamination filings (`opg-*`, `wp-*`, `aist-*`).
