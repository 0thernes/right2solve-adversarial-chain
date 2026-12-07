/* SPDX-License-Identifier: Apache-2.0
 * Copyright (c) 2026 Alexander Stephen Donahue
 *
 * Pre-registered 64-batch paired statistical comparison (`docs/preregistration.md`):
 *   - Generator A: Tsotchke `quantum_rng` deterministic 64-bit classical mixer (`hadamard_mix` /
 *     `splitmix64`, verbatim MIT from `third_party/quantum_rng/src/quantum_rng/quantum_rng.c`).
 *   - Generator B: Standard deterministic `xorshift64*` PRNG.
 *
 * Per batch (64 batches x 10,000 trials = 640,000 trials/generator):
 *   1. Primary paired endpoint: coprime probability P(gcd(a,b)=1) = 6/pi^2.
 *   2. Secondary Link 1 stress invariant: exact i128 Murakami-Yano universal syzygy on random
 *      nonzero 6-tuples (0 violations expected).
 *   3. Secondary Link 2 stress invariant: exact i128 q-Bottcher-Wenzel continuum excess > 0 on
 *      random rational q = p/r != 0, 1 (0 violations expected).
 *
 * HONEST LABELLING: `classical_prng_control_not_quantum_hardware`.
 */
#include <inttypes.h>
#include <stdint.h>
#include <stdio.h>

typedef __int128 i128;

/* ---- BEGIN UPSTREAM (verbatim from tsotchke/quantum_rng, MIT) ----------- */
#define QRNG_FINE_STRUCTURE 0x7297352743776A1BULL
#define QRNG_PLANCK 0x6955927086495225ULL
#define QRNG_GOLDEN_RATIO 0x9E3779B97F4A7C15ULL
#define QRNG_SQRT2 0x6A09E667F3BCC908ULL
#define QRNG_HEISENBERG 0xC13FA9A902A6328FULL
#define QRNG_SCHRODINGER 0x91E10DA5C79E7B1DULL
#define QRNG_PAULI_X 0x4C957F2D8A1E6B3CULL
#define QRNG_PAULI_Y 0xD3E99E3B6C1A4F78ULL
#define QRNG_PAULI_Z 0x8F142FC07892A5B6ULL

static inline uint64_t splitmix64(uint64_t x) {
    x ^= x >> 30;
    x *= 0xbf58476d1ce4e5b9ULL;
    x ^= x >> 27;
    x *= 0x94d049bb133111ebULL;
    x ^= x >> 31;
    x *= QRNG_HEISENBERG;
    x ^= x >> 29;
    return x;
}

static inline uint64_t hadamard_mix(uint64_t x) {
    x = splitmix64(x);
    x ^= QRNG_PAULI_X * (x >> 12);
    x *= QRNG_FINE_STRUCTURE;
    x ^= QRNG_PAULI_Y * (x >> 25);
    x *= QRNG_PLANCK;
    x ^= QRNG_PAULI_Z * (x >> 27);
    x *= QRNG_SCHRODINGER;
    x ^= x >> 13;
    return x;
}

static uint64_t absorb_seed(const uint8_t *seed, size_t seed_len) {
    uint64_t h = QRNG_SQRT2 ^ splitmix64((uint64_t)seed_len + QRNG_GOLDEN_RATIO);
    for (size_t i = 0; i < seed_len; i++) {
        h ^= (uint64_t)seed[i] + QRNG_GOLDEN_RATIO + (h << 6) + (h >> 2);
        h = hadamard_mix(h);
    }
    return h ^ splitmix64((uint64_t)seed_len);
}
/* ---- END UPSTREAM ------------------------------------------------------- */

static inline uint64_t qrng_next(uint64_t *st) {
    *st = hadamard_mix(*st + QRNG_GOLDEN_RATIO);
    return *st;
}

static inline uint64_t xorshift64star_next(uint64_t *st) {
    uint64_t x = *st;
    x ^= x >> 12;
    x ^= x << 25;
    x ^= x >> 27;
    *st = x;
    return x * 0x2545F4914F6CDD1DULL;
}

static uint64_t gcd_u64(uint64_t a, uint64_t b) {
    while (b != 0ULL) {
        uint64_t t = a % b;
        a = b;
        b = t;
    }
    return a;
}

static inline i128 sq128(i128 x) { return x * x; }

static int check_link1_my_syzygy(uint64_t r) {
    /* Extract 6 small nonzero integers in [-4..-1, 1..4] */
    i128 v[6];
    for (int i = 0; i < 6; ++i) {
        int raw = (int)((r >> (i * 4)) & 7U);
        v[i] = (raw < 4) ? (i128)(raw - 4) : (i128)(raw - 3);
    }
    i128 a=v[0], b=v[1], c=v[2], d=v[3], e=v[4], f=v[5];
    i128 rr[4] = { a*b*c, b*d*f, a*e*f, c*d*e };
    i128 ss[4] = { a*b*d*e, a*c*d*f, b*c*e*f, 1 };
    i128 c3 = rr[0]+rr[1]+rr[2]+rr[3] + ss[0]+ss[1]+ss[2]+ss[3];
    i128 c2 = (rr[0]*rr[1]+rr[0]*rr[2]+rr[0]*rr[3]+rr[1]*rr[2]+rr[1]*rr[3]+rr[2]*rr[3])
            - (ss[0]*ss[1]+ss[0]*ss[2]+ss[0]*ss[3]+ss[1]*ss[2]+ss[1]*ss[3]+ss[2]*ss[3]);
    i128 c1 = (rr[0]*rr[1]*rr[2]+rr[0]*rr[1]*rr[3]+rr[0]*rr[2]*rr[3]+rr[1]*rr[2]*rr[3])
            + (ss[0]*ss[1]*ss[2]+ss[0]*ss[1]*ss[3]+ss[0]*ss[2]*ss[3]+ss[1]*ss[2]*ss[3]);
    i128 disc = c2*c2 - 4*c3*c1;
    i128 sa=-(a*a+1), sb=-(b*b+1), sc=-(c*c+1), sd=-(d*d+1), se=-(e*e+1), sf=-(f*f+1);
    i128 P = a*b*c*d*e*f;
    i128 gd = 16*sq128(P)
            - 4*(sq128(sa)*sq128(b*c*d*e*f) + sq128(sb)*sq128(a*c*d*e*f) + sq128(sc)*sq128(a*b*d*e*f)
               + sq128(sd)*sq128(a*b*c*e*f) + sq128(se)*sq128(a*b*c*d*f) + sq128(sf)*sq128(a*b*c*d*e))
            + (sq128(sa)*sq128(sd)*sq128(b*c*e*f) + sq128(sb)*sq128(se)*sq128(a*c*d*f) + sq128(sc)*sq128(sf)*sq128(a*b*d*e))
            + 4*(sa*sb*sc*a*b*c*sq128(d*e*f) + sa*se*sf*a*e*f*sq128(b*c*d)
               + sb*sd*sf*b*d*f*sq128(a*c*e) + sc*sd*se*c*d*e*sq128(a*b*f))
            - 2*(sa*sc*sd*sf*a*c*d*f*sq128(b*e) + sa*sb*sd*se*a*b*d*e*sq128(c*f) + sb*sc*se*sf*b*c*e*f*sq128(a*d));
    return disc == gd;
}

static int check_link2_qbw_pos(uint64_t r) {
    i128 denom_r = (i128)((r >> 24) % 19ULL) + 1;
    i128 p_raw = (i128)((r >> 32) % 39ULL) - 19;
    if (p_raw == 0 || p_raw == denom_r) p_raw = -3;
    i128 D = (p_raw*p_raw + 2*denom_r*denom_r) * (5*p_raw*p_raw + 2*p_raw*denom_r + 5*denom_r*denom_r);
    i128 excess = 4 * p_raw*p_raw * denom_r*denom_r*denom_r*denom_r * (denom_r - p_raw)*(denom_r - p_raw) * D;
    return excess > 0;
}

int main(void) {
    int kat_ok = (splitmix64(1) == 0x6b6a95bfe299a90eULL) &&
                 (hadamard_mix(1) == 0x7590e4342b418e25ULL) &&
                 (splitmix64(0) == 0ULL) &&
                 (hadamard_mix(0) == 0ULL);
    if (!kat_ok) return 1;

    const int BATCHES = 64;
    const int TRIALS = 10000;
    const uint64_t BASE_SEED = 20261207ULL;

    uint64_t q_counts[64], p_counts[64];
    uint64_t l1_viol_q = 0, l1_viol_p = 0;
    uint64_t l2_viol_q = 0, l2_viol_p = 0;

    for (int b = 0; b < BATCHES; ++b) {
        uint64_t seed_val = BASE_SEED + (uint64_t)b * 0x9E3779B9ULL;
        uint8_t le[8];
        for (int k = 0; k < 8; ++k) le[k] = (uint8_t)(seed_val >> (8 * k));
        uint64_t qst = absorb_seed(le, 8);
        uint64_t pst = seed_val ^ 0xA5A5A5A55A5A5A5AULL;
        if (pst == 0ULL) pst = 1ULL;

        uint64_t qc = 0, pc = 0;
        for (int t = 0; t < TRIALS; ++t) {
            uint64_t qr = qrng_next(&qst);
            uint64_t qa = (qr & 0xFFFFFULL) % 100000ULL + 1ULL;
            uint64_t qb = ((qr >> 20) & 0xFFFFFULL) % 100000ULL + 1ULL;
            if (gcd_u64(qa, qb) == 1ULL) qc++;
            if (!check_link1_my_syzygy(qr)) l1_viol_q++;
            if (!check_link2_qbw_pos(qr)) l2_viol_q++;

            uint64_t pr = xorshift64star_next(&pst);
            uint64_t pa = (pr & 0xFFFFFULL) % 100000ULL + 1ULL;
            uint64_t pb = ((pr >> 20) & 0xFFFFFULL) % 100000ULL + 1ULL;
            if (gcd_u64(pa, pb) == 1ULL) pc++;
            if (!check_link1_my_syzygy(pr)) l1_viol_p++;
            if (!check_link2_qbw_pos(pr)) l2_viol_p++;
        }
        q_counts[b] = qc;
        p_counts[b] = pc;
    }

    int ok = (l1_viol_q == 0 && l1_viol_p == 0 && l2_viol_q == 0 && l2_viol_p == 0);
    printf("{\n");
    printf("  \"engine\": \"Tsotchke quantum_rng classical mixer (MIT) vs xorshift64*\",\n");
    printf("  \"epistemic_label\": \"classical_prng_control_not_quantum_hardware\",\n");
    printf("  \"kat_verified\": true,\n");
    printf("  \"batches\": %d,\n", BATCHES);
    printf("  \"trials_per_batch\": %d,\n", TRIALS);
    printf("  \"qrng_coprime_counts\": [");
    for (int b = 0; b < BATCHES; ++b) printf("%" PRIu64 "%s", q_counts[b], (b + 1 < BATCHES) ? ", " : "");
    printf("],\n  \"prng_coprime_counts\": [");
    for (int b = 0; b < BATCHES; ++b) printf("%" PRIu64 "%s", p_counts[b], (b + 1 < BATCHES) ? ", " : "");
    printf("],\n");
    printf("  \"link1_syzygy_violations_qrng\": %" PRIu64 ",\n", l1_viol_q);
    printf("  \"link1_syzygy_violations_prng\": %" PRIu64 ",\n", l1_viol_p);
    printf("  \"link2_qbw_violations_qrng\": %" PRIu64 ",\n", l2_viol_q);
    printf("  \"link2_qbw_violations_prng\": %" PRIu64 ",\n", l2_viol_p);
    printf("  \"status\": \"%s\"\n", ok ? "PASS" : "FAIL");
    printf("}\n");
    return ok ? 0 : 1;
}
