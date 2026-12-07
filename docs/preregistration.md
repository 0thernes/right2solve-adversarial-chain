# Pre-Registration Protocol (`docs/preregistration.md`)

**Locked Prior to Execution:** 2026-12-07  
**Author:** Alexander Stephen Donahue (`0009-0006-8168-9648`)

## Study Objective
Evaluate statistical equivalence between the Tsotchke `quantum_rng` deterministic 64-bit classical mixer (`hadamard_mix` / `splitmix64`, MIT, vendored in `third_party/quantum_rng`) and standard `xorshift64*` across randomized mathematical stress tests derived directly from Links 1–3 of `right2solve-adversarial-chain`.

**Explicit Epistemic Classification:** `classical_prng_control_not_quantum_hardware`. Both generators are deterministic classical 64-bit integer mixers. We pre-register a **null equivalence test**, NOT a quantum-advantage claim.

## Pre-Registered Experimental Design
1. **Batch Structure:** `B = 64` paired batches, `T = 10,000` trials per batch per generator (`640,000` trials per generator total).
2. **Deterministic Seeding:** Batch $b \in \{0, \dots, 63\}$ uses `seed = 20261207 + b * 0x9E3779B9`.
3. **Known-Answer Tests (KAT):** Prior to any Monte Carlo trials, assert upstream mixer invariants `splitmix64(0) == 0`, `hadamard_mix(0) == 0`, `splitmix64(1) == 0x6b6a95bfe299a90e`, `hadamard_mix(1) == 0x7590e4342b418e25`.
4. **Primary Endpoints (3 hypotheses, Holm–Bonferroni corrected at $\alpha = 0.05$):**
   - **H1 (Paired Generator Equivalence):** Two-sided paired permutation test (`10,000` permutations, seed `20261207`) on batch empirical coprime density $\hat{p}_{\mathrm{qrng},b} - \hat{p}_{\mathrm{prng},b}$, plus 95% bootstrap CI (`10,000` resamples) and Cliff's delta.
   - **H2 (QRNG vs Theoretical Schanuel Density $6/\pi^2$):** Two-sided paired permutation test of $\hat{p}_{\mathrm{qrng},b} - 6/\pi^2$.
   - **H3 (PRNG vs Theoretical Schanuel Density $6/\pi^2$):** Two-sided paired permutation test of $\hat{p}_{\mathrm{prng},b} - 6/\pi^2$.
5. **Zero-Violation Mathematical Stress Invariants (Secondary Deterministic Assertions):**
   - **S1 (Link 1 Murakami–Yano Syzygy):** For all `640,000` random nonzero integer 6-tuples per generator, exact `int128` verification that `c2^2 - 4*c3*c1 == 16*(abcdef)^2*det(G_MY)` (`0` violations expected).
   - **S2 (Link 2 $q$-Böttcher–Wenzel Continuum Excess):** For all `640,000` random rational $q = p/r \notin \{0, 1\}$ per generator, exact verification that cleared polynomial excess `4*q^2*(1-q)^2 > 0` (`0` violations expected).
   - **S3 (Link 3 $S_4$ Derangement Counting):** Empirical derangement fraction over random $S_4$ draws converging to $9/24 = 0.375$ (`0` algebra violations).

## Decision Rule
Null equivalence is retained iff all 3 Holm–Bonferroni adjusted $p$-values satisfy $p_{\mathrm{adj}} \ge 0.05$ AND `S1`/`S2` record strictly `0` violations. All raw 64-batch counts are published verbatim in `results/qrng_statistical_report.json`.
