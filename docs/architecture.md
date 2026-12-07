# Architecture (`docs/architecture.md`)

`right2solve-adversarial-chain` is structured as a four-tier, zero-overlap verification architecture unifying five mathematical and forensic links:

```
+-----------------------------------------------------------------------------+
| Tier 4: Live 2026-12-07 LTS Forensic Snapshots & Ready-to-Submit Outreach   |
|   data/lts_snapshot_2026_12_07.json  |  patches/  |  outreach/              |
+-----------------------------------------------------------------------------+
                                      |
                                      v
+-----------------------------------------------------------------------------+
| Tier 1: Six-Kernel Zero-Mathlib, Zero-Classical.choice Lean 4.35.0 Core     |
|   lean/Right2SolveChain/{Core, Link1..Link5, NonVacuity, AdversarialTests}  |
|   Kernels: lean, leanchecker, leanchecker-paranoid, nanoda, con-leche, ron  |
+-----------------------------------------------------------------------------+
                   |                                     |
                   v                                     v
+--------------------------------------+  +-----------------------------------+
| Tier 2: 6-Language Polyglot Oracles  |  | Tier 3: Quantum & PRNG Control    |
|   Safe Rust, Zig, ISO C11+x86-64 ASM |  |   Moonlab WASM, QGTL C,           |
|   C++20 constexpr, Eshkol AD, Python |  |   64-Batch QRNG vs xorshift64*    |
|   -> Canonical FNV-1a64 Digest Parity|  |   (outside Lean trust base)       |
+--------------------------------------+  +-----------------------------------+
                                      |
                                      v
+-----------------------------------------------------------------------------+
| Publication & Archival Artifact Layer                                       |
|   paper/main.tex -> dist/Donahue_2026_right2solve_adversarial_chain.pdf     |
|   dist/arxiv_submission.tar.gz | CHECKSUMS.sha256 | RFC 3161 TSA (.tsr)     |
+-----------------------------------------------------------------------------+
```

## Five-Link Unified Mathematical Thread
All five links study **exact matrix-invariant degeneracy, bilinear non-degeneracy, and formal soundness obstructions**:
1. **Link 1 (`mo-326021`):** Murakami–Yano tetrahedral face–star Gram matrix duality (`c <-> f`), universal cleared syzygy $c_2^2 - 4c_3c_1 = 16(abcdef)^2 \det(G_{\mathrm{MY}})$, exact `24/720` $S_6$ orbit classification, and codimension-2 degeneracy refutation.
2. **Link 2 (`arxiv-2202.11520`):** Continuum refutation of the $q$-deformed Böttcher–Wenzel conjecture for all real $q \neq 0, 1$, sharp rank-1 / $n=2$ trace-orthogonality dichotomy, and `[shorten]` proof.
3. **Link 3 (`mo-45330`):** Universal $U(3)$ zero-diagonal monomial 3-cycle rigidity over star integral domains, complete graph classification (complete $k$-partite components, $k \le 3$), and sharp $d=3 \to d=4$ collapse ($P_8$ YES / $P_9$ NO in $S_4$).
4. **Link 4 (`mo-288872` + `/api/physics`):** Permanent-vs-determinantal minor poset separation across $\mathbb F_3$ and $\mathbb Q$, exact two-ququint cubic-norm Alltop Hessian non-degeneracy yielding $P(\psi)=49/625$, and 3-qubit stabilizer cardinality $1080$ & purity-inradius equivalence $2/15 \leftrightarrow 1/120$.
5. **Link 5 (`proposal_vote.py:159`):** Formal automaton proving dual ordering bugs in LTS governance + 8 unreviewed pending-known literature contamination filings.
