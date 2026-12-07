# Security Policy

## Scope
`right2solve-adversarial-chain` is an offline mathematical verification, formal proof, and research-artifact repository. It executes local compilers (Lean 4, Rust, Zig, C/C++, NASM, Eshkol, Python, Node/WASM) and never requires credentials or secret tokens to verify all claims.

## Reporting a Vulnerability or Proof-Soundness Defect
If you discover a soundness loophole (e.g., an unintended axiom, vacuous hypothesis, native-oracle mismatch, or unsafe memory bug in C/ASM/WASM verification code), report it privately to `0_0@0thernes.art` or open an issue using `.github/ISSUE_TEMPLATE/erratum_report.yml` with the appropriate Rule R7 class (`hole`, `bug`, `error`).
