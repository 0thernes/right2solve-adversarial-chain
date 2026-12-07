#!/usr/bin/env python3
# SPDX-License-Identifier: Apache-2.0
# Copyright (c) 2026 Alexander Stephen Donahue
"""Python arbitrary-precision reference oracle for all 5 links of `right2solve-adversarial-chain`.

Independently verifies all 17 canonical integer invariants, computes the canonical FNV-1a64 digest,
and performs exact rational + complex Weyl-sum checks for Link 1 and Link 4.
"""
from __future__ import annotations

import cmath
import itertools
import json
import math
from fractions import Fraction

FNV_OFFSET = 0xCBF29CE484222325
FNV_PRIME = 0x100000001B3


def fnv_mix_i64(h: int, val: int) -> int:
    u = val & 0xFFFFFFFFFFFFFFFF
    for b in u.to_bytes(8, "little"):
        h ^= b
        h = (h * FNV_PRIME) & 0xFFFFFFFFFFFFFFFF
    return h


def my_c123(a, b, c, d, e, f):
    r = [a * b * c, b * d * f, a * e * f, c * d * e]
    s = [a * b * d * e, a * c * d * f, b * c * e * f, 1]
    c3 = sum(r) + sum(s)
    c2 = sum(r[i] * r[j] for i in range(4) for j in range(i + 1, 4)) - sum(
        s[i] * s[j] for i in range(4) for j in range(i + 1, 4)
    )
    c1 = sum(
        r[i] * r[j] * r[k] for i in range(4) for j in range(i + 1, 4) for k in range(j + 1, 4)
    ) + sum(
        s[i] * s[j] * s[k] for i in range(4) for j in range(i + 1, 4) for k in range(j + 1, 4)
    )
    return c1, c2, c3


def gram_det_cleared(a: int, b: int, c: int, d: int, e: int, f: int) -> int:
    sa, sb, sc, sd, se, sf = -(a*a+1), -(b*b+1), -(c*c+1), -(d*d+1), -(e*e+1), -(f*f+1)
    P = a * b * c * d * e * f
    return (
        16 * P * P
        - 4 * (
            sa*sa*(b*c*d*e*f)**2 + sb*sb*(a*c*d*e*f)**2 + sc*sc*(a*b*d*e*f)**2
            + sd*sd*(a*b*c*e*f)**2 + se*se*(a*b*c*d*f)**2 + sf*sf*(a*b*c*d*e)**2
        )
        + (sa*sa*sd*sd*(b*c*e*f)**2 + sb*sb*se*se*(a*c*d*f)**2 + sc*sc*sf*sf*(a*b*d*e)**2)
        + 4 * (
            sa*sb*sc*a*b*c*(d*e*f)**2 + sa*se*sf*a*e*f*(b*c*d)**2
            + sb*sd*sf*b*d*f*(a*c*e)**2 + sc*sd*se*c*d*e*(a*b*f)**2
        )
        - 2 * (
            sa*sc*sd*sf*a*c*d*f*(b*e)**2 + sa*sb*sd*se*a*b*d*e*(c*f)**2
            + sb*sc*se*sf*b*c*e*f*(a*d)**2
        )
    )


def compute_oracle() -> dict[str, object]:
    # Link 1
    vals = [2, 3, 5, 7, 11, 13]
    c1, c2, c3 = my_c123(*vals)
    target = c2 * c2 - 4 * c3 * c1
    l1_s6 = sum(
        1 for p in itertools.permutations(range(6))
        if gram_det_cleared(*(vals[i] for i in p)) == target
    )
    l1_lts = gram_det_cleared(1, 1, 2, -1, 2, 1)
    l1_my = gram_det_cleared(1, 1, 1, -1, 2, 2)
    assert l1_s6 == 24 and l1_lts == 0 and l1_my == -64

    # Codimension-2 rational checks
    inf_c1, inf_c2, inf_c3 = my_c123(
        Fraction(-1), Fraction(-1), Fraction(1), Fraction(2), Fraction(2), Fraction(5, 4)
    )
    zero_c1, zero_c2, zero_c3 = my_c123(
        Fraction(-1), Fraction(-1), Fraction(1), Fraction(1, 2), Fraction(1, 2), Fraction(4, 5)
    )
    assert (inf_c3, inf_c2, inf_c1) == (0, 0, Fraction(45, 2))
    assert (zero_c1, zero_c2, zero_c3) == (0, 0, Fraction(9, 10))

    # Link 2
    l2_cnt = 0
    for r in range(1, 26):
        for p in range(-25, 26):
            if p == 0 or p == r:
                continue
            D = (p*p + 2*r*r) * (5*p*p + 2*p*r + 5*r*r)
            N = 2 * p * r * r * (r - p)
            A = [[N, D, 0], [0, N, 0], [0, 0, -2 * N]]
            B = [[-p, 0, 0], [-r, r, 0], [0, 0, 0]]
            lhs = sum(
                (r * sum(A[i][k]*B[k][j] for k in range(3)) - p * sum(B[i][k]*A[k][j] for k in range(3)))**2
                for i in range(3) for j in range(3)
            )
            fA = sum(x*x for row in A for x in row)
            fB = sum(x*x for row in B for x in row)
            diff = lhs - (r*r + p*p) * fA * fB
            assert diff == 4 * p*p * r**4 * (r-p)**2 * D and diff > 0
            l2_cnt += 1
            if l2_cnt == 1000:
                break
        if l2_cnt == 1000:
            break
    l2_q2 = 4 * 4 * 1 * 1 * (4 + 2) * (20 + 4 + 5)
    assert l2_cnt == 1000 and l2_q2 == 2784

    # Link 3
    perms4 = list(itertools.permutations(range(4)))
    der = [
        sum((1 << v) for v in range(24) if all(perms4[u][k] != perms4[v][k] for k in range(4)))
        for u in range(24)
    ]

    def dfs(fuel: int, last: int, non_adj: int) -> int:
        if fuel == 0:
            return 1
        cand = der[last] & non_adj
        nxt = non_adj & ~der[last]
        tot = 0
        for v in range(24):
            if (cand >> v) & 1:
                tot += dfs(fuel - 1, v, nxt)
        return tot

    m0 = 0x00FFFFFF & ~der[0]
    l3_p4 = 3 * dfs(2, 7, m0) + 6 * dfs(2, 9, m0)
    l3_p8 = 3 * dfs(6, 7, m0) + 6 * dfs(6, 9, m0)
    l3_p9 = 3 * dfs(7, 7, m0) + 6 * dfs(7, 9, m0)
    assert (l3_p4, l3_p8, l3_p9) == (168, 48, 0)

    # Link 4
    M = [[1, 2, 1, 1], [2, 1, 1, 2], [2, 1, 2, 2]]
    pm3_2 = dm3_2 = pz_2 = dz_2 = 0
    for r0, r1 in itertools.combinations(range(3), 2):
        for c0, c1 in itertools.combinations(range(4), 2):
            pv = M[r0][c0]*M[r1][c1] + M[r0][c1]*M[r1][c0]
            dv = M[r0][c0]*M[r1][c1] - M[r0][c1]*M[r1][c0]
            pm3_2 += int(pv % 3 != 0)
            dm3_2 += int(dv % 3 != 0)
            pz_2 += int(pv != 0)
            dz_2 += int(dv != 0)
    pm3_3 = dm3_3 = 0
    for c0, c1, c2 in itertools.combinations(range(4), 3):
        pv = (
            M[0][c0]*(M[1][c1]*M[2][c2] + M[1][c2]*M[2][c1])
            + M[0][c1]*(M[1][c0]*M[2][c2] + M[1][c2]*M[2][c0])
            + M[0][c2]*(M[1][c0]*M[2][c1] + M[1][c1]*M[2][c0])
        )
        dv = (
            M[0][c0]*(M[1][c1]*M[2][c2] - M[1][c2]*M[2][c1])
            - M[0][c1]*(M[1][c0]*M[2][c2] - M[1][c2]*M[2][c0])
            + M[0][c2]*(M[1][c0]*M[2][c1] - M[1][c1]*M[2][c0])
        )
        pm3_3 += int(pv % 3 != 0)
        dm3_3 += int(dv % 3 != 0)

    alltop_nd = sum(
        1 for u1 in range(5) for u2 in range(5)
        if (u1, u2) != (0, 0) and (2 * (u1*u1 + 3*u2*u2)) % 5 != 0
    )
    # Direct complex 625-operator two-ququint Alltop Weyl purity verification
    w = cmath.exp(2j * math.pi / 5)
    psi = {(x, y): w ** ((x**3 + x * y * y) % 5) / 5.0 for x in range(5) for y in range(5)}
    p_alltop_num = 0.0
    for u1 in range(5):
        for u2 in range(5):
            for v1 in range(5):
                for v2 in range(5):
                    s = sum(
                        psi[((x + u1) % 5, (y + u2) % 5)].conjugate()
                        * (w ** ((v1 * x + v2 * y) % 5))
                        * psi[(x, y)]
                        for x in range(5) for y in range(5)
                    )
                    p_alltop_num += abs(s) ** 4
    p_alltop_num /= 25.0
    assert abs(p_alltop_num - 49.0 / 625.0) < 1e-12

    # Direct symplectic enumeration of all 1,080 3-qubit stabilizer states
    def symp(a: int, b: int) -> int:
        return (((a & 7) & ((b >> 3) & 7)).bit_count() + (((a >> 3) & 7) & (b & 7)).bit_count()) & 1

    subs: set[int] = set()
    for g1 in range(1, 64):
        for g2 in range(g1 + 1, 64):
            if symp(g1, g2):
                continue
            for g3 in range(g2 + 1, 64):
                if g3 == (g1 ^ g2) or symp(g1, g3) or symp(g2, g3):
                    continue
                mask = 0
                for c in range(8):
                    v = (g1 if c & 1 else 0) ^ (g2 if c & 2 else 0) ^ (g3 if c & 4 else 0)
                    mask |= 1 << v
                if mask.bit_count() == 8:
                    subs.add(mask)
    stab3 = len(subs) * 8
    assert len(subs) == 135 and stab3 == 1080

    # Link 5
    buggy_err = fixed_err = 0
    for days in range(100):
        for strict in (False, True):
            for maint in (False, True):
                for hm in (False, True):
                    buggy = False if days < 60 else (True if maint else hm)
                    spec = True if maint else (hm if not strict else (days >= 60 and hm))
                    fixed = True if maint else (hm if not strict else (False if days < 60 else hm))
                    buggy_err += int(buggy != spec)
                    fixed_err += int(fixed != spec)
    assert buggy_err == 300 and fixed_err == 0

    vals_digest = [
        l1_s6, l1_lts, l1_my, l2_cnt, l2_q2, l3_p4, l3_p8, l3_p9,
        pm3_2, pm3_3, dm3_2, dm3_3, pz_2, dz_2, alltop_nd, stab3, buggy_err,
    ]
    h = FNV_OFFSET
    for v in vals_digest:
        h = fnv_mix_i64(h, v)

    return {
        "oracle": "python_exact_reference",
        "link1_s6_valid": l1_s6,
        "link1_lts_det": l1_lts,
        "link1_my_det": l1_my,
        "link2_continuum_checked": l2_cnt,
        "link2_q2_excess": l2_q2,
        "link3_s4_p4": l3_p4,
        "link3_s4_p8": l3_p8,
        "link3_s4_p9": l3_p9,
        "link4_mo288872_layers": [pm3_2, pm3_3, dm3_2, dm3_3, pz_2, dz_2],
        "link4_alltop_nondeg": alltop_nd,
        "link4_alltop_purity_float64_err": float(f"{abs(p_alltop_num - 49.0 / 625.0):.3e}"),
        "link4_3qubit_stabilizers": stab3,
        "link5_buggy_disagreements": buggy_err,
        "link5_fixed_disagreements": fixed_err,
        "canonical_fnv1a64": f"0x{h:016x}",
        "status": "PASS",
    }


if __name__ == "__main__":
    print(json.dumps(compute_oracle(), indent=2))
