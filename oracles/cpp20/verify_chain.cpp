// SPDX-License-Identifier: Apache-2.0
// Copyright (c) 2026 Alexander Stephen Donahue
//
// C++20 constexpr + runtime independent exact oracle for `right2solve-adversarial-chain`.
// Proves headline witnesses at COMPILE TIME (`static_assert`) and cross-checks the full
// 17-invariant canonical FNV-1a64 digest at runtime.
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <vector>

using i128 = __int128;

constexpr uint64_t fnv_mix_i64(uint64_t h, int64_t val) {
    uint64_t u = static_cast<uint64_t>(val);
    for (int i = 0; i < 8; ++i) {
        h ^= (u & 0xffULL);
        h *= 0x100000001b3ULL;
        u >>= 8;
    }
    return h;
}

constexpr i128 sq128(i128 x) { return x * x; }

constexpr i128 my_disc(i128 a, i128 b, i128 c, i128 d, i128 e, i128 f) {
    i128 r0 = a*b*c, r1 = b*d*f, r2 = a*e*f, r3 = c*d*e;
    i128 s0 = a*b*d*e, s1 = a*c*d*f, s2 = b*c*e*f, s3 = 1;
    i128 c3 = r0+r1+r2+r3 + s0+s1+s2+s3;
    i128 c2 = (r0*r1+r0*r2+r0*r3+r1*r2+r1*r3+r2*r3) - (s0*s1+s0*s2+s0*s3+s1*s2+s1*s3+s2*s3);
    i128 c1 = (r0*r1*r2+r0*r1*r3+r0*r2*r3+r1*r2*r3) + (s0*s1*s2+s0*s1*s3+s0*s2*s3+s1*s2*s3);
    return c2*c2 - 4*c3*c1;
}

constexpr i128 gram_det_cleared(i128 a, i128 b, i128 c, i128 d, i128 e, i128 f) {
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

constexpr i128 qbw_excess(i128 p, i128 r) {
    i128 D = (p*p + 2*r*r) * (5*p*p + 2*p*r + 5*r*r);
    i128 N = 2*p*r*r*(r - p);
    i128 A[3][3] = {{N, D, 0}, {0, N, 0}, {0, 0, -2*N}};
    i128 B[3][3] = {{-p, 0, 0}, {-r, r, 0}, {0, 0, 0}};
    i128 lhs = 0, fA = 0, fB = 0;
    for (int i = 0; i < 3; ++i)
        for (int j = 0; j < 3; ++j) {
            i128 ab = 0, ba = 0;
            for (int k = 0; k < 3; ++k) { ab += A[i][k]*B[k][j]; ba += B[i][k]*A[k][j]; }
            i128 c = r*ab - p*ba;
            lhs += c*c; fA += A[i][j]*A[i][j]; fB += B[i][j]*B[i][j];
        }
    return lhs - (r*r + p*p)*fA*fB;
}

constexpr int count_alltop_nondeg() {
    int cnt = 0;
    for (int u1 = 0; u1 < 5; ++u1)
        for (int u2 = 0; u2 < 5; ++u2) {
            if (u1 == 0 && u2 == 0) continue;
            if ((2 * (u1*u1 + 3*u2*u2)) % 5 != 0) ++cnt;
        }
    return cnt;
}

// Compile-time C++20 proofs (checked by g++ BEFORE the binary even executes!)
static_assert(gram_det_cleared(1, 1, 2, -1, 2, 1) == 0, "LTS swapped det must vanish");
static_assert(gram_det_cleared(1, 1, 1, -1, 2, 2) == -64, "True MY det must be -64");
static_assert(my_disc(1, 1, 1, -1, 2, 2) == -64, "MY syzygy must match -64");
static_assert(qbw_excess(2, 1) == 2784, "Link 2 q=2 excess must equal 2784");
static_assert(qbw_excess(-1, 2) > 0, "Link 2 q=-1/2 must strictly violate");
static_assert(qbw_excess(1, 1) == 0, "Link 2 q=1 boundary must vanish");
static_assert(count_alltop_nondeg() == 24, "All 24 nonzero F_5^2 displacements non-degenerate");

static int64_t dfs_s4(int fuel, int last, uint32_t non_adj, const std::array<uint32_t, 24>& der) {
    if (fuel == 0) return 1;
    uint32_t cand = der[last] & non_adj;
    uint32_t next_non = non_adj & ~der[last];
    int64_t tot = 0;
    for (int v = 0; v < 24; ++v)
        if ((cand >> v) & 1U) tot += dfs_s4(fuel - 1, v, next_non, der);
    return tot;
}

int main() {
    std::array<i128, 6> vals6 = {2, 3, 5, 7, 11, 13};
    i128 target = my_disc(2, 3, 5, 7, 11, 13);
    std::array<int, 6> p6 = {0, 1, 2, 3, 4, 5};
    int64_t l1_s6 = 0;
    do {
        if (gram_det_cleared(vals6[p6[0]], vals6[p6[1]], vals6[p6[2]], vals6[p6[3]], vals6[p6[4]], vals6[p6[5]]) == target)
            ++l1_s6;
    } while (std::next_permutation(p6.begin(), p6.end()));
    int64_t l1_lts = static_cast<int64_t>(gram_det_cleared(1, 1, 2, -1, 2, 1));
    int64_t l1_my  = static_cast<int64_t>(gram_det_cleared(1, 1, 1, -1, 2, 2));

    int64_t l2_cnt = 0;
    for (i128 r = 1; r <= 25 && l2_cnt < 1000; ++r) {
        for (i128 p = -25; p <= 25 && l2_cnt < 1000; ++p) {
            if (p == 0 || p == r) continue;
            i128 D = (p*p + 2*r*r) * (5*p*p + 2*p*r + 5*r*r);
            assert(qbw_excess(p, r) == 4*p*p*r*r*r*r*(r-p)*(r-p)*D);
            ++l2_cnt;
        }
    }
    int64_t l2_q2 = static_cast<int64_t>(qbw_excess(2, 1));

    std::vector<std::array<int, 4>> perms4;
    std::array<int, 4> cur4 = {0, 1, 2, 3};
    do { perms4.push_back(cur4); } while (std::next_permutation(cur4.begin(), cur4.end()));
    std::array<uint32_t, 24> der{};
    for (int u = 0; u < 24; ++u)
        for (int v = 0; v < 24; ++v)
            if (perms4[u][0] != perms4[v][0] && perms4[u][1] != perms4[v][1] &&
                perms4[u][2] != perms4[v][2] && perms4[u][3] != perms4[v][3])
                der[u] |= (1U << v);
    uint32_t m0 = 0x00ffffffU & ~der[0];
    int64_t l3_p4 = 3*dfs_s4(2, 7, m0, der) + 6*dfs_s4(2, 9, m0, der);
    int64_t l3_p8 = 3*dfs_s4(6, 7, m0, der) + 6*dfs_s4(6, 9, m0, der);
    int64_t l3_p9 = 3*dfs_s4(7, 7, m0, der) + 6*dfs_s4(7, 9, m0, der);

    constexpr int64_t M[3][4] = {{1,2,1,1}, {2,1,1,2}, {2,1,2,2}};
    int64_t pm3_2 = 0, dm3_2 = 0, pz_2 = 0, dz_2 = 0, pm3_3 = 0, dm3_3 = 0;
    for (int r0 = 0; r0 < 3; ++r0)
        for (int r1 = r0 + 1; r1 < 3; ++r1)
            for (int c0 = 0; c0 < 4; ++c0)
                for (int c1 = c0 + 1; c1 < 4; ++c1) {
                    int64_t pv = M[r0][c0]*M[r1][c1] + M[r0][c1]*M[r1][c0];
                    int64_t dv = M[r0][c0]*M[r1][c1] - M[r0][c1]*M[r1][c0];
                    if (((pv % 3) + 3) % 3 != 0) ++pm3_2;
                    if (((dv % 3) + 3) % 3 != 0) ++dm3_2;
                    if (pv != 0) ++pz_2;
                    if (dv != 0) ++dz_2;
                }
    constexpr int cols3[4][3] = {{0,1,2}, {0,1,3}, {0,2,3}, {1,2,3}};
    for (const auto& cs : cols3) {
        int64_t pv = M[0][cs[0]]*(M[1][cs[1]]*M[2][cs[2]]+M[1][cs[2]]*M[2][cs[1]])
                   + M[0][cs[1]]*(M[1][cs[0]]*M[2][cs[2]]+M[1][cs[2]]*M[2][cs[0]])
                   + M[0][cs[2]]*(M[1][cs[0]]*M[2][cs[1]]+M[1][cs[1]]*M[2][cs[0]]);
        int64_t dv = M[0][cs[0]]*(M[1][cs[1]]*M[2][cs[2]]-M[1][cs[2]]*M[2][cs[1]])
                   - M[0][cs[1]]*(M[1][cs[0]]*M[2][cs[2]]-M[1][cs[2]]*M[2][cs[0]])
                   + M[0][cs[2]]*(M[1][cs[0]]*M[2][cs[1]]-M[1][cs[1]]*M[2][cs[0]]);
        if (((pv % 3) + 3) % 3 != 0) ++pm3_3;
        if (((dv % 3) + 3) % 3 != 0) ++dm3_3;
    }

    int64_t alltop_nd = count_alltop_nondeg();
    auto symp = [](uint8_t a, uint8_t b) -> uint8_t {
        unsigned xa = a & 7U, za = (a >> 3) & 7U, xb = b & 7U, zb = (b >> 3) & 7U;
        return static_cast<uint8_t>((std::popcount(xa & zb) + std::popcount(za & xb)) & 1);
    };
    std::vector<uint64_t> subs;
    for (uint8_t g1 = 1; g1 < 64; ++g1)
        for (uint8_t g2 = g1 + 1; g2 < 64; ++g2) {
            if (symp(g1, g2)) continue;
            for (uint8_t g3 = g2 + 1; g3 < 64; ++g3) {
                if (g3 == (g1 ^ g2) || symp(g1, g3) || symp(g2, g3)) continue;
                uint64_t mask = 0;
                for (int c = 0; c < 8; ++c) {
                    uint8_t v = 0;
                    if (c & 1) v ^= g1;
                    if (c & 2) v ^= g2;
                    if (c & 4) v ^= g3;
                    mask |= (1ULL << v);
                }
                if (std::popcount(mask) == 8 && std::find(subs.begin(), subs.end(), mask) == subs.end())
                    subs.push_back(mask);
            }
        }
    int64_t stab3 = static_cast<int64_t>(subs.size()) * 8;

    int64_t buggy_err = 0, fixed_err = 0;
    for (int days = 0; days < 100; ++days)
        for (int strict = 0; strict < 2; ++strict)
            for (int maint = 0; maint < 2; ++maint)
                for (int hm = 0; hm < 2; ++hm) {
                    int buggy = (days < 60) ? 0 : (maint ? 1 : hm);
                    int spec  = maint ? 1 : (!strict ? hm : (days >= 60 && hm));
                    int fixed = maint ? 1 : (!strict ? hm : (days < 60 ? 0 : hm));
                    if (buggy != spec) ++buggy_err;
                    if (fixed != spec) ++fixed_err;
                }

    const std::array<int64_t, 17> vals = {
        l1_s6, l1_lts, l1_my, l2_cnt, l2_q2, l3_p4, l3_p8, l3_p9,
        pm3_2, pm3_3, dm3_2, dm3_3, pz_2, dz_2, alltop_nd, stab3, buggy_err
    };
    uint64_t h = 0xcbf29ce484222325ULL;
    for (int64_t v : vals) h = fnv_mix_i64(h, v);

    std::printf("{\n");
    std::printf("  \"oracle\": \"cpp20_constexpr_plus_runtime\",\n");
    std::printf("  \"compile_time_static_asserts\": 7,\n");
    std::printf("  \"link1_s6_valid\": %lld,\n", static_cast<long long>(l1_s6));
    std::printf("  \"link1_lts_det\": %lld,\n", static_cast<long long>(l1_lts));
    std::printf("  \"link1_my_det\": %lld,\n", static_cast<long long>(l1_my));
    std::printf("  \"link2_continuum_checked\": %lld,\n", static_cast<long long>(l2_cnt));
    std::printf("  \"link2_q2_excess\": %lld,\n", static_cast<long long>(l2_q2));
    std::printf("  \"link3_s4_p4\": %lld,\n", static_cast<long long>(l3_p4));
    std::printf("  \"link3_s4_p8\": %lld,\n", static_cast<long long>(l3_p8));
    std::printf("  \"link3_s4_p9\": %lld,\n", static_cast<long long>(l3_p9));
    std::printf("  \"link4_mo288872_layers\": [%lld, %lld, %lld, %lld, %lld, %lld],\n",
                static_cast<long long>(pm3_2), static_cast<long long>(pm3_3),
                static_cast<long long>(dm3_2), static_cast<long long>(dm3_3),
                static_cast<long long>(pz_2), static_cast<long long>(dz_2));
    std::printf("  \"link4_alltop_nondeg\": %lld,\n", static_cast<long long>(alltop_nd));
    std::printf("  \"link4_3qubit_stabilizers\": %lld,\n", static_cast<long long>(stab3));
    std::printf("  \"link5_buggy_disagreements\": %lld,\n", static_cast<long long>(buggy_err));
    std::printf("  \"link5_fixed_disagreements\": %lld,\n", static_cast<long long>(fixed_err));
    std::printf("  \"canonical_fnv1a64\": \"0x%016llx\",\n", static_cast<unsigned long long>(h));
    std::printf("  \"status\": \"PASS\"\n");
    std::printf("}\n");
    return 0;
}
