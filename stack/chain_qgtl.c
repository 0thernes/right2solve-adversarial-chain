/* SPDX-License-Identifier: Apache-2.0
 * Copyright (c) 2026 Alexander Stephen Donahue
 *
 * Tsotchke QGTL Differential-Geometry Stage for `right2solve-adversarial-chain`:
 * Linked against unmodified vendored MIT
 *   `third_party/qgtl/src/quantum_geometric/distributed/differential_geometry.c`.
 *
 * Computes Fubini-Study projective Hilbert-space geometry on Links 3 & 4:
 *   1. Link 3 (`mo-45330`): pairwise Fubini-Study distances between the 4 columns of
 *      our strict S_4 <= U(4) P_4 unitary witness in CP^3 (all orthogonal: pi/2 rad).
 *   2. Link 4 (`three-qubit-magic-purity-threshold`): exact Fubini-Study geodesic distances
 *      in CP^7 among canonical 3-qubit stabilizer states {|000>, |111>, |GHZ_3>, |+++>}
 *      (exact values: pi/2, pi/4, arccos(1/sqrt(8)) = 1.209429202888189 rad, arccos(1/2) = pi/3).
 *   3. Continuous Fubini-Study quantum metric g_{tt}(theta) = 1/4 along a 1-parameter
 *      geodesic connecting |000> and |GHZ_3> via QGTL finite differences.
 *
 * HONEST LABELLING: `numerical_approximation` (IEEE-754 float64 differential geometry via QGTL;
 * strictly OUTSIDE the Lean 4.35.0 formal proof trust base).
 */
#include "quantum_geometric/distributed/differential_geometry.h"
#include <math.h>
#include <stdio.h>
#include <stdlib.h>

#ifndef M_PI
#define M_PI 3.14159265358979323846
#endif

int main(void) {
    diffgeo_engine_t *eng = diffgeo_engine_create();
    if (!eng) {
        fprintf(stderr, "[qgtl] FAIL diffgeo_engine_create\n");
        return 1;
    }

    /* 1. Link 3: 4 columns of U3 = (1, 3, 2, 0) in CP^3 -> all 6 pairs at pi/2 */
    ComplexDouble u3_cols[4][4] = {
        {{0,0}, {1,0}, {0,0}, {0,0}},
        {{0,0}, {0,0}, {0,0}, {1,0}},
        {{0,0}, {0,0}, {1,0}, {0,0}},
        {{1,0}, {0,0}, {0,0}, {0,0}}
    };
    diffgeo_point_t *p4[4];
    for (int i = 0; i < 4; ++i) p4[i] = diffgeo_point_create(eng, u3_cols[i], 4);
    double u4_max_err = 0.0;
    int u4_pairs = 0;
    for (int i = 0; i < 4; ++i) {
        for (int j = i + 1; j < 4; ++j) {
            double d = diffgeo_distance(eng, p4[i], p4[j]);
            double e = fabs(d - M_PI * 0.5);
            if (e > u4_max_err) u4_max_err = e;
            u4_pairs++;
        }
    }
    for (int i = 0; i < 4; ++i) diffgeo_point_destroy(p4[i]);

    /* 2. Link 4: 3-qubit stabilizer rays in CP^7: |000>, |GHZ_3>, |+++> */
    ComplexDouble v000[8] = {{1,0},{0,0},{0,0},{0,0},{0,0},{0,0},{0,0},{0,0}};
    double is2 = 1.0 / sqrt(2.0);
    ComplexDouble vghz[8] = {{is2,0},{0,0},{0,0},{0,0},{0,0},{0,0},{0,0},{is2,0}};
    double is8 = 1.0 / sqrt(8.0);
    ComplexDouble vppp[8] = {
        {is8,0},{is8,0},{is8,0},{is8,0},{is8,0},{is8,0},{is8,0},{is8,0}
    };
    diffgeo_point_t *pt0 = diffgeo_point_create(eng, v000, 8);
    diffgeo_point_t *ptg = diffgeo_point_create(eng, vghz, 8);
    diffgeo_point_t *ptp = diffgeo_point_create(eng, vppp, 8);

    double d_0_ghz = diffgeo_distance(eng, pt0, ptg);
    double d_0_ppp = diffgeo_distance(eng, pt0, ptp);
    double d_ghz_ppp = diffgeo_distance(eng, ptg, ptp);
    double e_0_ghz = fabs(d_0_ghz - M_PI / 4.0);
    double e_0_ppp = fabs(d_0_ppp - acos(is8));
    double e_ghz_ppp = fabs(d_ghz_ppp - M_PI / 3.0); /* |<GHZ|+++>| = 2/sqrt(16) = 1/2 -> pi/3 */

    diffgeo_point_destroy(pt0);
    diffgeo_point_destroy(ptg);
    diffgeo_point_destroy(ptp);

    /* 3. Fubini-Study metric g_{tt} = 1/4 along geodesic cos(t/2)|000> + sin(t/2)|111> */
    const double dt = 1e-4;
    const int N_PTS = 21;
    double g_mean = 0.0, g_max_err = 0.0;
    for (int m = 0; m < N_PTS; ++m) {
        double th = (M_PI * (double)m) / (double)(N_PTS - 1);
        ComplexDouble vm[8] = {{cos((th - dt) * 0.5), 0.0},{0,0},{0,0},{0,0},{0,0},{0,0},{0,0},{sin((th - dt) * 0.5), 0.0}};
        ComplexDouble vp[8] = {{cos((th + dt) * 0.5), 0.0},{0,0},{0,0},{0,0},{0,0},{0,0},{0,0},{sin((th + dt) * 0.5), 0.0}};
        diffgeo_point_t *pm = diffgeo_point_create(eng, vm, 8);
        diffgeo_point_t *pp = diffgeo_point_create(eng, vp, 8);
        double ds = diffgeo_distance(eng, pm, pp);
        double g = (ds / (2.0 * dt)) * (ds / (2.0 * dt));
        diffgeo_point_destroy(pm);
        diffgeo_point_destroy(pp);
        g_mean += g;
        double e = fabs(g - 0.25);
        if (e > g_max_err) g_max_err = e;
    }
    g_mean /= (double)N_PTS;
    diffgeo_engine_destroy(eng);

    int ok = (u4_pairs == 6) && (u4_max_err < 1e-12) &&
             (e_0_ghz < 1e-12) && (e_0_ppp < 1e-12) && (e_ghz_ppp < 1e-12) &&
             (g_max_err < 1e-7);

    printf("{\n");
    printf("  \"engine\": \"Tsotchke QGTL (differential_geometry.c, MIT)\",\n");
    printf("  \"epistemic_label\": \"numerical_approximation\",\n");
    printf("  \"link3_u4_columns_cp3\": {\n");
    printf("    \"pairs_verified\": %d,\n", u4_pairs);
    printf("    \"exact_geodesic_rad\": %.15f,\n", M_PI * 0.5);
    printf("    \"max_abs_error\": %.3e\n", u4_max_err);
    printf("  },\n");
    printf("  \"link4_3qubit_stabilizer_cp7\": {\n");
    printf("    \"d_000_ghz_rad\": %.15f,\n", d_0_ghz);
    printf("    \"err_000_ghz\": %.3e,\n", e_0_ghz);
    printf("    \"d_000_ppp_rad\": %.15f,\n", d_0_ppp);
    printf("    \"err_000_ppp\": %.3e,\n", e_0_ppp);
    printf("    \"d_ghz_ppp_rad\": %.15f,\n", d_ghz_ppp);
    printf("    \"err_ghz_ppp\": %.3e\n", e_ghz_ppp);
    printf("  },\n");
    printf("  \"cp7_geodesic_metric\": {\n");
    printf("    \"points_sampled\": %d,\n", N_PTS);
    printf("    \"g_tt_mean\": %.12f,\n", g_mean);
    printf("    \"g_tt_exact\": 0.25,\n", 0.25);
    printf("    \"max_abs_error\": %.3e\n", g_max_err);
    printf("  },\n");
    printf("  \"status\": \"%s\"\n", ok ? "PASS" : "FAIL");
    printf("}\n");
    return ok ? 0 : 1;
}
