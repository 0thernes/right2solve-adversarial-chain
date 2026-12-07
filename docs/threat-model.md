# Threat Model (`docs/threat-model.md`)

## Scope & Assets Protected
This repository produces formal mathematical claims, forensic errata filings, and upstream patches. The primary security and integrity threats are **epistemic corruption**, **proof-trust-base evasion**, **oracle collusion/bugs**, and **attribution tampering**:

| Threat ID | Threat Scenario | Rule R7 Class | Mitigation Implemented |
|---|---|---|---|
| **T1** | Silent `sorry`, `admit`, `native_decide`, `Classical.choice`, or custom `axiom` leaking into Lean theorems | `hole` | `VerifyAxioms.lean` enforces strictly subset of `[propext, Quot.sound]`; `nanoda_bin` hard-errors on any unpermitted axiom; `lakefile.toml` sets `autoImplicit = false`; live negative tamper test confirms kernel rejects mutated claims. |
| **T2** | Lean primary kernel implementation bug or unsound export | `concern` | Six independent kernel checks: `lean`, `leanchecker --fresh`, `leanchecker-paranoid --fresh`, `nanoda_bin` (Rust), `con-leche --verified`, and `con-ron --verified`. |
| **T3** | Statement vacuity or non-fidelity (proving `False -> P` or a wrong signature) | `hole` | `NonVacuity.lean` exhibits concrete explicit witnesses; `PalomarChallenge.lean`/`PalomarSolution.lean` enforce exact signature parity; `lean/STATEMENT_FIDELITY.md` documents statement mappings verbatim. |
| **T4** | Single-language oracle bug or UB in C/ASM | `bug` | Independent 6-language differential parity (Safe Rust `#![forbid(unsafe_code)]`, Zig, ISO C11 + x86-64 NASM ASM with `-Wall -Wextra -Werror`, C++20 `constexpr`, Eshkol AD, Python) converging on one canonical FNV-1a64 digest + live mutation tests. |
| **T5** | Conflating classical PRNG / float64 quantum simulation with formal proof or physical quantum hardware | `conflict` | Explicit epistemic labels (`numerical_approximation`, `classical_prng_control_not_quantum_hardware`) in every JSON receipt, `LIMITATIONS.md`, and paper section. |
| **T6** | Secret leakage or unauthorized outbound submission/email | `concern` | Zero secrets required offline; `.gitleaks.toml` allowlist + report-only CI scan; all outreach payloads frozen locally without executing live posts/emails. |
| **T7** | Post-release tampering or attribution erasure | `concern` | SHA-256 `CHECKSUMS.sha256` == `MANIFEST.sha256`, DigiCert RFC 3161 TSA timestamp, Apache 2.0 `NOTICE`, embedded PDF author/ORCID metadata, `CITATION.cff`, `.zenodo.json`, `codemeta.json`. |
