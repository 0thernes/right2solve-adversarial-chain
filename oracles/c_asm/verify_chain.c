/* SPDX-License-Identifier: Apache-2.0
 * Copyright (c) 2026 Alexander Stephen Donahue
 *
 * ISO C11 + hand-written x86-64 NASM Assembly differential oracle
 * for all 5 links of `right2solve-adversarial-chain`.
 */
#include <assert.h>
#include <inttypes.h>
#include <stdbool.h>
#include <stdint.h>
#include <stdio.h>

extern uint64_t asm_fnv1a64_mix(uint64_t hash, uint64_t val);
extern uint64_t asm_s4_is_derangement(uint32_t u_packed, uint32_t v_packed);
extern uint64_t asm_alltop_hessian_det_mod5(uint64_t u1, uint64_t u2);
extern int64_t asm_qbw_q2_excess(int64_t p, int64_t r);

typedef __int128 i128;

static inline i128 sq128(i128 x) { return x * x; }

static i128 my_disc(i128 a, i128 b, i128 c, i128 d, i128 e, i128 f) {
    i128 r[4] = { a*b*c, b*d*f, a*e*f, c*d*e };
    i128 s[4] = { a*b*d*e, a*c*d*f, b*c*e*f, 1 };
    i128 c3 = r[0]+r[1]+r[2]+r[3] + s[0]+s[1]+s[2]+s[3];
    i128 c2 = (r[0]*r[1]+r[0]*r[2]+r[0]*r[3]+r[1]*r[2]+r[1]*r[3]+r[2]*r[3])
            - (s[0]*s[1]+s[0]*s[2]+s[0]*s[3]+s[1]*s[2]+s[1]*s[3]+s[2]*s[3]);
    i128 c1 = (r[0]*r[1]*r[2]+r[0]*r[1]*r[3]+r[0]*r[2]*r[3]+r[1]*r[2]*r[3])
            + (s[0]*s[1]*s[2]+s[0]*s[1]*s[3]+s[0]*s[2]*s[3]+s[1]*s[2]*s[3]);
    return c2*c2 - 4*c3*c1;
}

static i128 gram_det_cleared(i128 a, i128 b, i128 c, i128 d, i128 e, i128 f) {
    i128 sa = -(a*a+1), sb = -(b*b+1), sc = -(c*c+1), sd = -(d*d+1), se = -(e*e+1), sf = -(f*f+1);
    i128 P = a*b*c*d*e*f;
    i128 t_id = 16*sq128(P);
    i128 t2 = -4*(sq128(sa)*sq128(b*c*d*e*f) + sq128(sb)*sq128(a*c*d*e*f) + sq128(sc)*sq128(a*b*d*e*f)
                + sq128(sd)*sq128(a*b*c*e*f) + sq128(se)*sq128(a*b*c*d*f) + sq128(sf)*sq128(a*b*c*d*e));
    i128 t22 = sq128(sa)*sq128(sd)*sq128(b*c*e*f) + sq128(sb)*sq128(se)*sq128(a*c*d*f) + sq128(sc)*sq128(sf)*sq128(a*b*d*e);
    i128 t3 = 4*(sa*sb*sc*a*b*c*sq128(d*e*f) + sa*se*sf*a*e*f*sq128(b*c*d)
               + sb*sd*sf*b*d*f*sq128(a*c*e) + sc*sd*se*c*d*e*sq128(a*b*f));
    i128 t4 = -2*(sa*sc*sd*sf*a*c*d*f*sq128(b*e) + sa*sb*sd*se*a*b*d*e*sq128(c*f) + sb*sc*se*sf*b*c*e*f*sq128(a*d));
    return t_id + t2 + t22 + t3 + t4;
}

static bool next_perm(int *a, int n) {
    int i = n - 2;
    while (i >= 0 && a[i] >= a[i + 1]) i--;
    if (i < 0) return false;
    int j = n - 1;
    while (a[j] <= a[i]) j--;
    int tmp = a[i]; a[i] = a[j]; a[j] = tmp;
    for (int l = i + 1, r = n - 1; l < r; l++, r--) {
        int t = a[l]; a[l] = a[r]; a[r] = t;
    }
    return true;
}

static int64_t dfs_s4(int fuel, int last, uint32_t non_adj, const uint32_t der[24]) {
    if (fuel == 0) return 1;
    uint32_t cand = der[last] & non_adj;
    uint32_t next_non = non_adj & ~der[last];
    int64_t tot = 0;
    for (int v = 0; v < 24; v++) {
        if ((cand >> v) & 1U) tot += dfs_s4(fuel - 1, v, next_non, der);
    }
    return tot;
}

static uint8_t symp6(uint8_t a, uint8_t b) {
    unsigned xa = a & 7U, za = (a >> 3) & 7U, xb = b & 7U, zb = (b >> 3) & 7U;
    return (uint8_t)((__builtin_popcount(xa & zb) + __builtin_popcount(za & xb)) & 1);
}

int main(void) {
    /* Link 1 */
    const i128 vals6[6] = {2, 3, 5, 7, 11, 13};
    const i128 target = my_disc(2, 3, 5, 7, 11, 13);
    int p6[6] = {0, 1, 2, 3, 4, 5};
    int64_t l1_s6 = 0;
    do {
        if (gram_det_cleared(vals6[p6[0]], vals6[p6[1]], vals6[p6[2]], vals6[p6[3]], vals6[p6[4]], vals6[p6[5]]) == target)
            l1_s6++;
    } while (next_perm(p6, 6));
    int64_t l1_lts = (int64_t)gram_det_cleared(1, 1, 2, -1, 2, 1);
    int64_t l1_my  = (int64_t)gram_det_cleared(1, 1, 1, -1, 2, 2);
    assert(l1_s6 == 24 && l1_lts == 0 && l1_my == -64);

    /* Link 2 */
    int64_t l2_cnt = 0;
    for (i128 r = 1; r <= 25 && l2_cnt < 1000; r++) {
        for (i128 p = -25; p <= 25 && l2_cnt < 1000; p++) {
            if (p == 0 || p == r) continue;
            i128 D = (p*p + 2*r*r) * (5*p*p + 2*p*r + 5*r*r);
            i128 N = 2*p*r*r*(r - p);
            i128 A[3][3] = {{N, D, 0}, {0, N, 0}, {0, 0, -2*N}};
            i128 B[3][3] = {{-p, 0, 0}, {-r, r, 0}, {0, 0, 0}};
            i128 lhs = 0, fA = 0, fB = 0;
            for (int i = 0; i < 3; i++) {
                for (int j = 0; j < 3; j++) {
                    i128 ab = 0, ba = 0;
                    for (int k = 0; k < 3; k++) { ab += A[i][k]*B[k][j]; ba += B[i][k]*A[k][j]; }
                    i128 c = r*ab - p*ba;
                    lhs += c*c; fA += A[i][j]*A[i][j]; fB += B[i][j]*B[i][j];
                }
            }
            i128 diff = lhs - (r*r + p*p)*fA*fB;
            i128 expected = 4*p*p*r*r*r*r*(r-p)*(r-p)*D;
            assert(diff == expected && diff > 0);
            l2_cnt++;
        }
    }
    int64_t l2_q2 = asm_qbw_q2_excess(2, 1);
    assert(l2_cnt == 1000 && l2_q2 == 2784);

    /* Link 3 using hand-written x86-64 ASM derangement kernel */
    uint32_t packed4[24];
    int p4[4] = {0, 1, 2, 3};
    int idx4 = 0;
    do {
        packed4[idx4++] = (uint32_t)(p4[0] | (p4[1] << 8) | (p4[2] << 16) | (p4[3] << 24));
    } while (next_perm(p4, 4));
    uint32_t der[24] = {0};
    for (int u = 0; u < 24; u++) {
        for (int v = 0; v < 24; v++) {
            if (asm_s4_is_derangement(packed4[u], packed4[v])) der[u] |= (1U << v);
        }
    }
    uint32_t m0 = 0x00ffffffU & ~der[0];
    int64_t l3_p4 = 3*dfs_s4(2, 7, m0, der) + 6*dfs_s4(2, 9, m0, der);
    int64_t l3_p8 = 3*dfs_s4(6, 7, m0, der) + 6*dfs_s4(6, 9, m0, der);
    int64_t l3_p9 = 3*dfs_s4(7, 7, m0, der) + 6*dfs_s4(7, 9, m0, der);
    assert(l3_p4 == 168 && l3_p8 == 48 && l3_p9 == 0);

    /* Link 4 using hand-written x86-64 ASM Hessian det kernel */
    const int64_t M[3][4] = {{1,2,1,1}, {2,1,1,2}, {2,1,2,2}};
    int64_t pm3_2 = 0, dm3_2 = 0, pz_2 = 0, dz_2 = 0, pm3_3 = 0, dm3_3 = 0;
    for (int r0 = 0; r0 < 3; r0++)
        for (int r1 = r0 + 1; r1 < 3; r1++)
            for (int c0 = 0; c0 < 4; c0++)
                for (int c1 = c0 + 1; c1 < 4; c1++) {
                    int64_t pv = M[r0][c0]*M[r1][c1] + M[r0][c1]*M[r1][c0];
                    int64_t dv = M[r0][c0]*M[r1][c1] - M[r0][c1]*M[r1][c0];
                    if (((pv % 3) + 3) % 3 != 0) pm3_2++;
                    if (((dv % 3) + 3) % 3 != 0) dm3_2++;
                    if (pv != 0) pz_2++;
                    if (dv != 0) dz_2++;
                }
    const int cols3[4][3] = {{0,1,2}, {0,1,3}, {0,2,3}, {1,2,3}};
    for (int i = 0; i < 4; i++) {
        int c0 = cols3[i][0], c1 = cols3[i][1], c2 = cols3[i][2];
        int64_t pv = M[0][c0]*(M[1][c1]*M[2][c2]+M[1][c2]*M[2][c1])
                   + M[0][c1]*(M[1][c0]*M[2][c2]+M[1][c2]*M[2][c0])
                   + M[0][c2]*(M[1][c0]*M[2][c1]+M[1][c1]*M[2][c0]);
        int64_t dv = M[0][c0]*(M[1][c1]*M[2][c2]-M[1][c2]*M[2][c1])
                   - M[0][c1]*(M[1][c0]*M[2][c2]-M[1][c2]*M[2][c0])
                   + M[0][c2]*(M[1][c0]*M[2][c1]-M[1][c1]*M[2][c0]);
        if (((pv % 3) + 3) % 3 != 0) pm3_3++;
        if (((dv % 3) + 3) % 3 != 0) dm3_3++;
    }
    int64_t alltop_nd = 0;
    for (uint64_t u1 = 0; u1 < 5; u1++)
        for (uint64_t u2 = 0; u2 < 5; u2++) {
            if (u1 == 0 && u2 == 0) continue;
            if (asm_alltop_hessian_det_mod5(u1, u2) != 0) alltop_nd++;
        }
    uint64_t subs[200];
    int n_subs = 0;
    for (uint8_t g1 = 1; g1 < 64; g1++)
        for (uint8_t g2 = (uint8_t)(g1 + 1); g2 < 64; g2++) {
            if (symp6(g1, g2)) continue;
            for (uint8_t g3 = (uint8_t)(g2 + 1); g3 < 64; g3++) {
                if (g3 == (g1 ^ g2) || symp6(g1, g3) || symp6(g2, g3)) continue;
                uint64_t mask = 0;
                for (int c = 0; c < 8; c++) {
                    uint8_t v = 0;
                    if (c & 1) v ^= g1;
                    if (c & 2) v ^= g2;
                    if (c & 4) v ^= g3;
                    mask |= (1ULL << v);
                }
                if (__builtin_popcountll(mask) == 8) {
                    bool seen = false;
                    for (int k = 0; k < n_subs; k++) if (subs[k] == mask) { seen = true; break; }
                    if (!seen) subs[n_subs++] = mask;
                }
            }
        }
    int64_t stab3 = (int64_t)n_subs * 8;
    assert(alltop_nd == 24 && stab3 == 1080);

    /* Link 5 */
    int64_t buggy_err = 0, fixed_err = 0;
    for (int days = 0; days < 100; days++)
        for (int strict = 0; strict < 2; strict++)
            for (int maint = 0; maint < 2; maint++)
                for (int hm = 0; hm < 2; hm++) {
                    int buggy = (days < 60) ? 0 : (maint ? 1 : hm);
                    int spec  = maint ? 1 : (!strict ? hm : (days >= 60 && hm));
                    int fixed = maint ? 1 : (!strict ? hm : (days < 60 ? 0 : hm));
                    if (buggy != spec) buggy_err++;
                    if (fixed != spec) fixed_err++;
                }
    assert(buggy_err == 300 && fixed_err == 0);

    const int64_t digest_vals[17] = {
        l1_s6, l1_lts, l1_my, l2_cnt, l2_q2, l3_p4, l3_p8, l3_p9,
        pm3_2, pm3_3, dm3_2, dm3_3, pz_2, dz_2, alltop_nd, stab3, buggy_err
    };
    uint64_t h = 0xcbf29ce484222325ULL;
    for (int i = 0; i < 17; i++) h = asm_fnv1a64_mix(h, (uint64_t)digest_vals[i]);

    printf("{\n");
    printf("  \"oracle\": \"iso_c11_plus_x86_64_nasm_asm\",\n");
    printf("  \"link1_s6_valid\": %" PRId64 ",\n", l1_s6);
    printf("  \"link1_lts_det\": %" PRId64 ",\n", l1_lts);
    printf("  \"link1_my_det\": %" PRId64 ",\n", l1_my);
    printf("  \"link2_continuum_checked\": %" PRId64 ",\n", l2_cnt);
    printf("  \"link2_q2_excess\": %" PRId64 ",\n", l2_q2);
    printf("  \"link3_s4_p4\": %" PRId64 ",\n", l3_p4);
    printf("  \"link3_s4_p8\": %" PRId64 ",\n", l3_p8);
    printf("  \"link3_s4_p9\": %" PRId64 ",\n", l3_p9);
    printf("  \"link4_mo288872_layers\": [%" PRId64 ", %" PRId64 ", %" PRId64 ", %" PRId64 ", %" PRId64 ", %" PRId64 "],\n",
           pm3_2, pm3_3, dm3_2, dm3_3, pz_2, dz_2);
    printf("  \"link4_alltop_nondeg\": %" PRId64 ",\n", alltop_nd);
    printf("  \"link4_3qubit_stabilizers\": %" PRId64 ",\n", stab3);
    printf("  \"link5_buggy_disagreements\": %" PRId64 ",\n", buggy_err);
    printf("  \"link5_fixed_disagreements\": %" PRId64 ",\n", fixed_err);
    printf("  \"canonical_fnv1a64\": \"0x%016" PRIx64 "\",\n", h);
    printf("  \"status\": \"PASS\"\n");
    printf("}\n");
    return 0;
}
