# Master Architectural Prompt v3.0 & 11-Thread Retrofit Prompt

**Prepared for:** Alexander Stephen Donahue (`Independent Researcher, Spokane, WA, USA`, ORCID `0009-0006-8168-9648`, `0_0@0thernes.art`)  
**GitHub Handles:** `0thernes` (primary research lab) · `Right2Solve` (dedicated Left to Solve adversarial errata & `Right2Solve.com` handle)  
**Standards Integrated:** Build Standard for LLMs **v1.2.0** (`R1`–`R8`, 90 checks `A01`–`A45` & `B01`–`B45`), Defensible Independent AI Research Playbook **v1.3**, 37-Term + Frontier Disproof/Errata Lexicon, 16-Layer Independent Researcher Provenance & IP Stack, Six-Kernel Zero-Mathlib Lean 4.35.0, Polyglot Differential Oracles (Rust, Zig, C11, C++20, x86-64 NASM ASM, Eshkol AD, Moonlab WASM, QGTL C, QRNG Classical Control, Python).

---

## PART A — CLEAN PASTE-READY MASTER ARCHITECTURAL PROMPT (v3.0)

Copy everything inside the fenced block below to launch any new autonomous adversarial formal-errata, disproof, and open-problem campaign:

````markdown
/goal

# MISSION BRIEF: RIGHT2SOLVE ADVERSARIAL FORMAL ERRATA, DISPROOF & FRONTIER SOLVING ENGINE (v3.0)

## 1. IDENTITY, ATTRIBUTION & LEGAL HYGIENE (NON-NEGOTIABLE)
- **Author & Sole Copyright Holder:** Alexander Stephen Donahue (`Independent Researcher, Spokane, WA, USA`, ORCID `0009-0006-8168-9648`, Email `0_0@0thernes.art`, Web `https://0thernes.art` / `https://right2solve.com`).
- **GitHub Separation:** Primary research archive is `https://github.com/0thernes`; dedicated Left to Solve (LTS) adversarial errata/disproof identity is `Right2Solve` (display name `Alexander Stephen Donahue`). Never cross-vote or Sybil-confirm between accounts; keep identity attribution 100% transparent via ORCID.
- **Legal Naming:** Never assert `"0thernes LLC"` as a legal affiliation or copyright holder in papers, licenses, `CITATION.cff`, or `.zenodo.json`; use `"Independent Researcher, Spokane, WA, USA"` and `"Alexander Stephen Donahue"`.
- **Dual Licensing & Apache Notice:** Code/Lean/oracles/patches under `Apache-2.0` (`LICENSE` + mandatory `NOTICE` under Section 4(d)); manuscripts, PDFs, figures, datasets, outreach drafts, and docs under `CC-BY-4.0` (`LICENSE-DOCS`, never typoed as "CCNY").

## 2. TARGET BATTLESPACE & ZERO-OVERLAP ISR
Execute fresh live reconnaissance (commit-pinned with UTC timestamps and SHA-256 receipts) across all three Left to Solve properties:
1. `https://lefttosolve.com/` (`/api/stats`, `/api/physics`, `/join.txt`, review catalogs)
2. `https://wiki.lefttosolve.com/` (`/api/info`, statement/proof/reduction cross-links)
3. `https://github.com/lefttosolve2/open-math-agents` (`content/open_review.json`, `content/community_review.json`, `tools/*.py`, `statements/`, `proofs/`)

**Non-Overlap Invariant:** Before choosing targets, scan the entire workspace and prior builds so that 100% of chosen mathematical targets, errata, disproofs, and governance defects are strictly NEW and disjoint from all previously audited problems. Always include at least two honest negative/valid controls (faithful LTS proofs explicitly verified as valid and NOT mislabeled as errata).

## 3. MATHEMATICAL WEAPONRY — FULL 37-TERM + FRONTIER DISPROOF & ERRATA TAXONOMY
Construct a **unified, domain-linked chain of 4–6 novel, non-trivial formal theorems** (zero generic boilerplate, zero toy loops, zero vacuous proofs) combining:
- **Core & Advanced Disproof Methods:** Disproof by minimal counterexample / infinite descent, proof of negation (`P -> False`, inhabitation of bottom type `⊥`), constructive witnesses to negation, countermodels, certificates of non-existence / UNSAT / infeasibility certificates (Farkas-style), algebraic/topological invariant obstructions, codimension-2 degeneracy & blow-up loci, pathological edge-case monsters, no-go / impossibility theorems, and exact structural classification / sharp phase-transition boundaries.
- **Frontier & Meta-Disproof Machinery:** Formalizing statement-fidelity failures, quantifier/duality transpositions, vacuity collapses, non-sequiturs, circular reasoning, formalization-vs-literature splits, and governance/checker barrier theorems (modeling checker/voting state machines formally to prove soundness holes and supply verified upstream patches).
- **Editorial Precision (Exact Publishing Classification):** Strictly distinguish **Disproof/Refutation** (statement mathematically false), **Retraction-grade Formalization Error** (statement misformalized / vacuous), **Corrigendum / Emendation** (repaired statement + complete proof), **Erratum** (publisher/tooling glitch), **Addendum / Continuum Upgrade** (valid single-point proof upgraded to a universal continuum theorem + `[shorten]` replacement), and **Already-Known Prior-Art Contamination** (`known` literature citation in pending solves).

## 4. SIX-KERNEL FORMAL VERIFICATION + DOMAIN-NATIVE POLYGLOT & QUANTUM STACK
- **Tier 1 (Machine-Checked Formal Core — Lean 4.35.0):**
  - **Zero Mathlib**, **Zero `Classical.choice`**, **Zero** `sorry`, `admit`, `native_decide`, `decide +native`, `unsafe`, `partial`, `@[extern]`, `@[implemented_by]`, or custom `axiom` in any proof module (`autoImplicit = false`, `relaxedAutoImplicit = false`).
  - Verify every headline theorem across **all 6 independent local Lean kernels**: `lean` + `VerifyAxioms.lean` (strictly subset of `[propext, Quot.sound]`), `leanchecker --fresh`, `leanchecker-paranoid --fresh`, `leanexport` -> `nanoda_bin`, `con-leche --verified`, `con-ron --verified`, PLUS Palomar Challenge/Solution signature parity AND a live negative tamper test proving the kernel rejects a mutated false claim.
- **Tier 2 (Independent Exact Polyglot Differential Oracles — Bit-for-Bit Canonical Digest Parity):**
  - **Safe Rust** (`#![forbid(unsafe_code)]`, zero external crates)
  - **Zig** (strict zero-UB exact arithmetic)
  - **ISO C11 + Hand-Written x86-64 NASM Assembly** (`-Wall -Wextra -Werror` + direct ASM kernels)
  - **C++20** (`constexpr` compile-time `static_assert` witnesses + runtime verification)
  - **Eshkol** (`eshkol-run`, used specifically for genuine compiler-primitive automatic differentiation on analytic bounds/double roots, NOT toy arithmetic)
  - **Python Reference Oracle** + `pytest` (falsifiable per-claim tests, negative tests, regression tests, Hypothesis property tests, differential tests, metamorphic tests, and live mutation testing killing planted mutants).
- **Tier 3 (Quantum Simulation & Pre-Registered Statistical Controls — Strictly Outside Lean Trust Base):**
  - **Tsotchke Moonlab WASM** (pinned SHA-256 live unitary circuit/state replay, labeled `numerical_approximation`)
  - **Tsotchke QGTL C** (`differential_geometry.c` Fubini–Study geodesic/metric verification, labeled `numerical_approximation`)
  - **Tsotchke `quantum_rng` vs `xorshift64*`** (pre-registered 64-batch paired Monte Carlo stress test with bootstrap 95% CI, Cliff's delta, permutation p-values, Holm–Bonferroni correction — ALWAYS labeled `classical_prng_control_not_quantum_hardware`).

## 5. AUTHORITATIVE STANDARDS (DEDUPLICATED CANONICAL SOURCES ONLY)
Follow ONLY the canonical current standards (ignore all `_old-*` archives and output mirrors):
1. **Build Standard for LLMs v1.2.0** (`C:\Users\Alexa\Downloads\Repo Checklist\build-standard\` & `repo-template\`):
   - Hard Rules `R1`–`R8`: Zero commit/push friction, commit straight to `main`, CI strictly informational (zero blocking gates, zero branch protection, zero git hooks), ZERO banned tools (no Dependabot/Renovate/PR templates/Copilot instructions/CodeRabbit/FUNDING), ZERO fabricated outputs, strict 10-class Rule R7 audit taxonomy (`bug`, `error`, `issue`, `problem`, `concern`, `dilemma`, `conflict`, `gap`, `hole`, `blindspot`).
   - Pass all 90 rubric items (`A01`–`A45`, `B01`–`B45`), JSON Schema validation of `repo.yaml` against `repo-standard.schema.json`, and `scripts/Audit-Repo.ps1`.
2. **Defensible Independent AI Research Playbook v1.3** (`C:\Users\Alexa\Downloads\White Papers\DEFENSIBLE_INDEPENDENT_AI_RESEARCH_PLAYBOOK.md` & `Gemini Verification Playbook/`):
   - Maintain strict `CLAIMS.md` (with explicit falsification criteria), `LIMITATIONS.md` (explicit non-claims, `0 / 2,000` grand-conjecture honesty, real-vs-metaphor boundaries, transparent AI disclosure), `REPLICATION.md`, `docs/preregistration.md`, `docs/threat-model.md`, and `docs/reviews/`.

## 6. 16-LAYER INDEPENDENT RESEARCHER PROVENANCE, IP & DISCOVERABILITY STACK
Engineer every release as a self-verifying, machine-readable scientific node:
- **Machine-Readable Metadata Trifecta:** `CITATION.cff`, `.zenodo.json`, `codemeta.json`, `NOTICE` (Apache 2.0 §4(d)), `llms.txt`, `llms-full.txt`, and `Schema.org ScholarlyArticle` JSON-LD snippet.
- **Anti-Erasure & Archival Publication:** AMS-LaTeX monograph (`paper/main.tex`) compiled cleanly with Tectonic (`0` undefined refs/citations, `0.00 pt` overfull/underfull hboxes), embedded PDF XMP/hyperref author+ORCID metadata, Page-1 "How to Cite" BibTeX box, running author+ORCID page footers, enabling defensive-publication technical appendix, live Crossref REST API DOI verification (`results/citation_verification.json`), clean-room `dist/arxiv_submission.tar.gz`, `CHECKSUMS.sha256` == `MANIFEST.sha256`, and live DigiCert RFC 3161 TSA timestamp (`MANIFEST.sha256.tsr`, or honest fallback note if offline).
- **Constructive Outreach Bundle (Frozen Locally Until Authorized):** Ready-to-submit `Review report` issues, `[shorten]` / `OMA.disproof` Lean submissions, unified upstream `.patch` files with regression tests, and polite, factual author correspondence drafts (citing pinned commits and executable witnesses; zero hostility, zero silent outbound sends without valid auth).

## 7. EXECUTION PROTOCOL: 3 FULL HARDENING CYCLES (INDEXED FILE-BY-FILE & LINE-BY-LINE)
Execute end-to-end autonomously in a clean isolated subdirectory under `Z:\[Vibe Coded (AI)]\ANTIGRAVITY\...` (never `C:\Users\Alexa\.gemini\antigravity\scratch`; always use `-LiteralPath` in PowerShell for bracketed paths):
1. **Cycle 1 (Construct & Full-Index Baseline):** Build the complete 5-link Lean suite, 6-language polyglot oracles, quantum/PRNG stack, forensic dataset, outreach bundle, figures, and AMS-LaTeX monograph; run full verification and build a complete file/line/token index (`docs/REPO_INDEX.md`), logging every Rule R7 finding across all 10 classes.
2. **Cycle 2 (Deep Adversarial Hardening & Mutation/Tamper Stress):** Fix every Cycle 1 finding, run live Lean tamper tests, Python mutation kills, `Audit-Repo.ps1`, `repo.yaml` schema check, `check_readme_axioms.py`, Crossref DOI verification, Tectonic hbox/ref zero-warning check, and prose/consistency audit across every file.
3. **Cycle 3 (Clean-Room Final Re-Verification & Cryptographic Freeze):** Re-run the entire pipeline from scratch (`just reproduce`), confirm zero failures across all 6 Lean kernels + all polyglot oracles + `pytest` + Tectonic + `Audit-Repo.ps1`, freeze `CHECKSUMS.sha256` / `MANIFEST.sha256` / RFC 3161 `.tsr`, commit cleanly to local `main`, and emit final verified receipts with clickable `file:///` links.
````

---

## PART B — 11-PRIOR-THREAD RETROFIT & HARDENING UPGRADE PROMPT

Use this focused prompt when revisiting any of the 11 existing workspace subprojects (`lts-formal-errata-frontier`, `formal-errata-sentinel`, `lts-causality-errata-frontier`, `lts-chebyshev-erdos-errata`, `lts-errata-ame-sovereign`, `lts-errata-collapse-suite`, `lts-forensic-errata-frontier`, `lts-forensic-soundness-frontier`, `lts-formal-errata-atlas`, `lts-spectral-errata-atlas`, `lts-toctou-spectral-chain`) to bring every one of them up to v3.0 / Build Standard v1.2.0 / Playbook v1.3 parity:

````markdown
/goal

Audit and upgrade the existing repository in this workspace to full **Right2Solve v3.0 / Build Standard v1.2.0 / Playbook v1.3** parity without fabricating a single metric, hash, or citation:

1. **Formal Proof Kernel Upgrade:** Ensure Lean 4.35.0 builds cleanly with `autoImplicit = false`, zero `sorry`, zero `Classical.choice`, and passes ALL 6 independent local kernels (`lean` + `VerifyAxioms.lean`, `leanchecker --fresh`, `leanchecker-paranoid --fresh`, `leanexport` -> `nanoda_bin`, `con-leche --verified`, `con-ron --verified`) plus a live negative tamper test.
2. **Author & Legal Hygiene Sweep:** Verify every file lists `Alexander Stephen Donahue` (`Independent Researcher, Spokane, WA, USA`, ORCID `0009-0006-8168-9648`, `0_0@0thernes.art`) with zero `"0thernes LLC"` legal-holder assertions, dual `Apache-2.0` (`LICENSE` + `NOTICE`) / `CC-BY-4.0` (`LICENSE-DOCS`), plus complete `CITATION.cff`, `.zenodo.json`, `codemeta.json`, `llms.txt`, and `llms-full.txt`.
3. **Build Standard v1.2.0 90-Item Audit:** Sync `scripts/Audit-Repo.ps1`, `scripts/audit-checks.tsv`, and `repo-standard.schema.json` from `C:\Users\Alexa\Downloads\Repo Checklist\`; validate `repo.yaml` strictly against JSON Schema; remove any R4-banned configs; ensure CI is strictly informational (`R1`–`R3`).
4. **Live Upstream Pin & Crossref Refresh:** Re-verify every DOI in `paper/references.bib` against Crossref REST API, re-compile `paper/main.tex` with Tectonic to `0` undefined refs and `0.00 pt` hboxes (with embedded author+ORCID PDF metadata and Page-1 BibTeX), and refresh `CHECKSUMS.sha256` == `MANIFEST.sha256` + RFC 3161 `.tsr`.
5. **3-Cycle 10-Class Rule R7 Hardening Pass:** Inspect every folder, file, line, and receipt across 3 full cycles classifying every finding strictly into `{bug, error, issue, problem, concern, dilemma, conflict, gap, hole, blindspot}`, fixing every actionable defect, re-running `just reproduce`, and committing cleanly to `main`.
````
