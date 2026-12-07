# Configuration & Environment (`docs/configuration.md`)

All offline formal proofs, polyglot differential oracles, quantum/PRNG cross-checks, unit tests, and LaTeX builds require **zero environment variables or secrets**.

## Optional Environment Variables (see `.env.example`)

| Variable | Default | Purpose |
|---|---|---|
| `CROSSREF_MAILTO` | `0_0@0thernes.art` | Polite pool contact header for Crossref REST API DOI verification (`scripts/verify_citations.py`). |
| `TSA_ENDPOINT` | `http://timestamp.digicert.com` | RFC 3161 Trusted Timestamping Authority URL for `MANIFEST.sha256.tsr`. |
| `LTS_GITHUB_REPO` | `lefttosolve2/open-math-agents` | Upstream Left to Solve repository reference for forensic scripts. |
| `RIGHT2SOLVE_GITHUB_HANDLE` | `Right2Solve` | Dedicated LTS errata/disproof GitHub account referenced in outreach templates. |
| `ESHKOL_BIN` | `Z:\Tools\eshkol\current\bin\eshkol-run.exe` | Override path to `eshkol-run` executable if installed outside default `Z:\Tools\eshkol\current\bin`. |

## Windows PowerShell Bracket-Safety Note
Because the canonical workspace path contains literal brackets (`Z:\[Vibe Coded (AI)]\...`), always pass `-LiteralPath` to PowerShell file cmdlets (`Get-ChildItem -LiteralPath`, `Test-Path -LiteralPath`, etc.).
