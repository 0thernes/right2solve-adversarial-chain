// SPDX-License-Identifier: Apache-2.0
// Copyright (c) 2026 Alexander Stephen Donahue
//
// Safe Rust (#![forbid(unsafe_code)], zero external crates) independent exact oracle
// for all 5 links of `right2solve-adversarial-chain`.
#![forbid(unsafe_code)]

const FNV_OFFSET: u64 = 0xcbf29ce484222325;
const FNV_PRIME: u64 = 0x100000001b3;

fn fnv_mix_u64(mut h: u64, val: u64) -> u64 {
    for b in val.to_le_bytes() {
        h ^= b as u64;
        h = h.wrapping_mul(FNV_PRIME);
    }
    h
}

fn fnv_mix_i64(h: u64, val: i64) -> u64 {
    fnv_mix_u64(h, val as u64)
}

// ---------------- Link 1: Murakami-Yano Duality & S_6 Orbit ----------------

fn my_c123(a: i128, b: i128, c: i128, d: i128, e: i128, f: i128) -> (i128, i128, i128) {
    let r = [a * b * c, b * d * f, a * e * f, c * d * e];
    let s = [a * b * d * e, a * c * d * f, b * c * e * f, 1];
    let c3 = r[0] + r[1] + r[2] + r[3] + s[0] + s[1] + s[2] + s[3];
    let c2 = (r[0] * r[1] + r[0] * r[2] + r[0] * r[3] + r[1] * r[2] + r[1] * r[3] + r[2] * r[3])
        - (s[0] * s[1] + s[0] * s[2] + s[0] * s[3] + s[1] * s[2] + s[1] * s[3] + s[2] * s[3]);
    let c1 = (r[0] * r[1] * r[2] + r[0] * r[1] * r[3] + r[0] * r[2] * r[3] + r[1] * r[2] * r[3])
        + (s[0] * s[1] * s[2] + s[0] * s[1] * s[3] + s[0] * s[2] * s[3] + s[1] * s[2] * s[3]);
    (c1, c2, c3)
}

fn my_disc(a: i128, b: i128, c: i128, d: i128, e: i128, f: i128) -> i128 {
    let (c1, c2, c3) = my_c123(a, b, c, d, e, f);
    c2 * c2 - 4 * c3 * c1
}

fn gram_det_cleared(a: i128, b: i128, c: i128, d: i128, e: i128, f: i128) -> i128 {
    let sa = -(a * a + 1);
    let sb = -(b * b + 1);
    let sc = -(c * c + 1);
    let sd = -(d * d + 1);
    let se = -(e * e + 1);
    let sf = -(f * f + 1);
    let sq = |x: i128| x * x;
    let p = a * b * c * d * e * f;
    let t_id = 16 * sq(p);
    let t2 = -4
        * (sq(sa) * sq(b * c * d * e * f)
            + sq(sb) * sq(a * c * d * e * f)
            + sq(sc) * sq(a * b * d * e * f)
            + sq(sd) * sq(a * b * c * e * f)
            + sq(se) * sq(a * b * c * d * f)
            + sq(sf) * sq(a * b * c * d * e));
    let t22 = sq(sa) * sq(sd) * sq(b * c * e * f)
        + sq(sb) * sq(se) * sq(a * c * d * f)
        + sq(sc) * sq(sf) * sq(a * b * d * e);
    let t3 = 4
        * (sa * sb * sc * a * b * c * sq(d * e * f)
            + sa * se * sf * a * e * f * sq(b * c * d)
            + sb * sd * sf * b * d * f * sq(a * c * e)
            + sc * sd * se * c * d * e * sq(a * b * f));
    let t4 = -2
        * (sa * sc * sd * sf * a * c * d * f * sq(b * e)
            + sa * sb * sd * se * a * b * d * e * sq(c * f)
            + sb * sc * se * sf * b * c * e * f * sq(a * d));
    t_id + t2 + t22 + t3 + t4
}

fn next_perm(a: &mut [usize]) -> bool {
    if a.len() < 2 {
        return false;
    }
    let mut i = a.len() - 2;
    while a[i] >= a[i + 1] {
        if i == 0 {
            return false;
        }
        i -= 1;
    }
    let mut j = a.len() - 1;
    while a[j] <= a[i] {
        j -= 1;
    }
    a.swap(i, j);
    a[i + 1..].reverse();
    true
}

fn count_s6_valid() -> i64 {
    let vals: [i128; 6] = [2, 3, 5, 7, 11, 13];
    let target = my_disc(2, 3, 5, 7, 11, 13);
    let mut p = [0usize, 1, 2, 3, 4, 5];
    let mut valid = 0i64;
    let mut total = 0i64;
    loop {
        total += 1;
        let g = gram_det_cleared(
            vals[p[0]], vals[p[1]], vals[p[2]], vals[p[3]], vals[p[4]], vals[p[5]],
        );
        if g == target {
            valid += 1;
        }
        if !next_perm(&mut p) {
            break;
        }
    }
    assert_eq!(total, 720);
    valid
}

// ---------------- Link 2: q-Bottcher-Wenzel Continuum ----------------

fn qbw_check_one(p: i128, r: i128) -> i128 {
    let d = (p * p + 2 * r * r) * (5 * p * p + 2 * p * r + 5 * r * r);
    let n = 2 * p * r * r * (r - p);
    let a = [[n, d, 0], [0, n, 0], [0, 0, -2 * n]];
    let b = [[-p, 0, 0], [-r, r, 0], [0, 0, 0]];
    assert_eq!(a[0][0] + a[1][1] + a[2][2], 0);
    let mut ab = [[0i128; 3]; 3];
    let mut ba = [[0i128; 3]; 3];
    for i in 0..3 {
        for j in 0..3 {
            for k in 0..3 {
                ab[i][j] += a[i][k] * b[k][j];
                ba[i][j] += b[i][k] * a[k][j];
            }
        }
    }
    let mut lhs = 0i128;
    let mut fa = 0i128;
    let mut fb = 0i128;
    for i in 0..3 {
        for j in 0..3 {
            let c = r * ab[i][j] - p * ba[i][j];
            lhs += c * c;
            fa += a[i][j] * a[i][j];
            fb += b[i][j] * b[i][j];
        }
    }
    let diff = lhs - (r * r + p * p) * fa * fb;
    let expected = 4 * p * p * r * r * r * r * (r - p) * (r - p) * d;
    assert_eq!(diff, expected);
    assert!(diff > 0);
    diff
}

fn verify_qbw_continuum_1000() -> i64 {
    let mut count = 0i64;
    for r in 1..=25i128 {
        for p in -25..=25i128 {
            if p == 0 || p == r {
                continue;
            }
            let _ = qbw_check_one(p, r);
            count += 1;
            if count == 1000 {
                return count;
            }
        }
    }
    count
}

// ---------------- Link 3: S_4 Strict Path Census ----------------

fn s4_path_counts() -> (i64, i64, i64) {
    let mut perms = Vec::with_capacity(24);
    let mut cur = [0usize, 1, 2, 3];
    loop {
        perms.push(cur);
        if !next_perm(&mut cur) {
            break;
        }
    }
    assert_eq!(perms.len(), 24);
    let mut der = [0u32; 24];
    for u in 0..24 {
        let mut m = 0u32;
        for v in 0..24 {
            if (0..4).all(|k| perms[u][k] != perms[v][k]) {
                m |= 1u32 << v;
            }
        }
        der[u] = m;
    }
    fn dfs(fuel: usize, last: usize, non_adj: u32, der: &[u32; 24]) -> i64 {
        if fuel == 0 {
            return 1;
        }
        let cand = der[last] & non_adj;
        let next_non = non_adj & !der[last];
        let mut tot = 0i64;
        for v in 0..24 {
            if ((cand >> v) & 1) != 0 {
                tot += dfs(fuel - 1, v, next_non, der);
            }
        }
        tot
    }
    let m0 = 0x00ff_ffffu32 & !der[0];
    let p4 = 3 * dfs(2, 7, m0, &der) + 6 * dfs(2, 9, m0, &der);
    let p8 = 3 * dfs(6, 7, m0, &der) + 6 * dfs(6, 9, m0, &der);
    let p9 = 3 * dfs(7, 7, m0, &der) + 6 * dfs(7, 9, m0, &der);
    (p4, p8, p9)
}

// ---------------- Link 4: mo-288872 + Alltop F_5^2 + Direct 1080 3-Qubit Stabilizers ----------------

fn mo288872_counts() -> (i64, i64, i64, i64, i64, i64) {
    let m: [[i64; 4]; 3] = [[1, 2, 1, 1], [2, 1, 1, 2], [2, 1, 2, 2]];
    let (mut pm3_2, mut dm3_2, mut pz_2, mut dz_2) = (0, 0, 0, 0);
    for r0 in 0..3 {
        for r1 in (r0 + 1)..3 {
            for c0 in 0..4 {
                for c1 in (c0 + 1)..4 {
                    let pv = m[r0][c0] * m[r1][c1] + m[r0][c1] * m[r1][c0];
                    let dv = m[r0][c0] * m[r1][c1] - m[r0][c1] * m[r1][c0];
                    if pv.rem_euclid(3) != 0 {
                        pm3_2 += 1;
                    }
                    if dv.rem_euclid(3) != 0 {
                        dm3_2 += 1;
                    }
                    if pv != 0 {
                        pz_2 += 1;
                    }
                    if dv != 0 {
                        dz_2 += 1;
                    }
                }
            }
        }
    }
    let (mut pm3_3, mut dm3_3) = (0, 0);
    for cols in [[0, 1, 2], [0, 1, 3], [0, 2, 3], [1, 2, 3]] {
        let [c0, c1, c2] = cols;
        let pv = m[0][c0] * (m[1][c1] * m[2][c2] + m[1][c2] * m[2][c1])
            + m[0][c1] * (m[1][c0] * m[2][c2] + m[1][c2] * m[2][c0])
            + m[0][c2] * (m[1][c0] * m[2][c1] + m[1][c1] * m[2][c0]);
        let dv = m[0][c0] * (m[1][c1] * m[2][c2] - m[1][c2] * m[2][c1])
            - m[0][c1] * (m[1][c0] * m[2][c2] - m[1][c2] * m[2][c0])
            + m[0][c2] * (m[1][c0] * m[2][c1] - m[1][c1] * m[2][c0]);
        if pv.rem_euclid(3) != 0 {
            pm3_3 += 1;
        }
        if dv.rem_euclid(3) != 0 {
            dm3_3 += 1;
        }
    }
    (pm3_2, pm3_3, dm3_2, dm3_3, pz_2, dz_2)
}

fn alltop_nondeg_and_null() -> (i64, i64) {
    let mut nondeg = 0i64;
    let mut degen_null = 0i64;
    for u1 in 0..5i64 {
        for u2 in 0..5i64 {
            if u1 == 0 && u2 == 0 {
                continue;
            }
            if (2 * (u1 * u1 + 3 * u2 * u2)) % 5 != 0 {
                nondeg += 1;
            }
            if (4 * (u1 * u1 + u2 * u2)) % 5 == 0 {
                degen_null += 1;
            }
        }
    }
    (nondeg, degen_null)
}

/// Direct symplectic enumeration of ALL Lagrangian subspaces of F_2^6 (= 135 maximal commuting
/// 3-qubit Pauli subgroups), each yielding 2^3 = 8 pure stabilizer projectors -> 135 * 8 = 1080.
fn enumerate_3qubit_stabilizer_states() -> i64 {
    let symp = |a: u8, b: u8| -> u8 {
        let xa = a & 7;
        let za = (a >> 3) & 7;
        let xb = b & 7;
        let zb = (b >> 3) & 7;
        (((xa & zb).count_ones() + (za & xb).count_ones()) & 1) as u8
    };
    let mut subspaces: Vec<u64> = Vec::new();
    for g1 in 1..64u8 {
        for g2 in (g1 + 1)..64u8 {
            if symp(g1, g2) != 0 {
                continue;
            }
            for g3 in (g2 + 1)..64u8 {
                if g3 == (g1 ^ g2) || symp(g1, g3) != 0 || symp(g2, g3) != 0 {
                    continue;
                }
                let mut mask = 0u64;
                for c in 0..8u8 {
                    let mut v = 0u8;
                    if (c & 1) != 0 { v ^= g1; }
                    if (c & 2) != 0 { v ^= g2; }
                    if (c & 4) != 0 { v ^= g3; }
                    mask |= 1u64 << v;
                }
                if mask.count_ones() == 8 && !subspaces.contains(&mask) {
                    subspaces.push(mask);
                }
            }
        }
    }
    assert_eq!(subspaces.len(), 135);
    (subspaces.len() as i64) * 8
}

// ---------------- Link 5: proposal_vote.py:159 Exhaustive Profile Sweep ----------------

fn governance_sweep() -> (i64, i64) {
    let mut buggy_err = 0i64;
    let mut fixed_err = 0i64;
    for days in 0..100i64 {
        for strict in [false, true] {
            for is_maint in [false, true] {
                for has_merged in [false, true] {
                    let buggy = if days < 60 {
                        false
                    } else if is_maint {
                        true
                    } else if !strict {
                        has_merged
                    } else {
                        has_merged
                    };
                    let spec = if is_maint {
                        true
                    } else if !strict {
                        has_merged
                    } else {
                        days >= 60 && has_merged
                    };
                    let fixed = if is_maint {
                        true
                    } else if !strict {
                        has_merged
                    } else if days < 60 {
                        false
                    } else {
                        has_merged
                    };
                    if buggy != spec {
                        buggy_err += 1;
                    }
                    if fixed != spec {
                        fixed_err += 1;
                    }
                }
            }
        }
    }
    (buggy_err, fixed_err)
}

fn main() {
    let l1_s6 = count_s6_valid();
    let l1_lts = gram_det_cleared(1, 1, 2, -1, 2, 1) as i64; // swap c <-> f on (1,1,1,-1,2,2)
    let l1_my = gram_det_cleared(1, 1, 1, -1, 2, 2) as i64;
    assert_eq!(l1_s6, 24);
    assert_eq!(l1_lts, 0);
    assert_eq!(l1_my, -64);

    let l2_cnt = verify_qbw_continuum_1000();
    let l2_q2 = qbw_check_one(2, 1) as i64;
    assert_eq!(l2_cnt, 1000);
    assert_eq!(l2_q2, 2784);

    let (l3_p4, l3_p8, l3_p9) = s4_path_counts();
    assert_eq!((l3_p4, l3_p8, l3_p9), (168, 48, 0));

    let (pm3_2, pm3_3, dm3_2, dm3_3, pz_2, dz_2) = mo288872_counts();
    assert_eq!((pm3_2, pm3_3, dm3_2, dm3_3, pz_2, dz_2), (12, 3, 6, 0, 18, 11));
    let (alltop_nd, degen_null) = alltop_nondeg_and_null();
    assert_eq!((alltop_nd, degen_null), (24, 8));
    let stab3 = enumerate_3qubit_stabilizer_states();
    assert_eq!(stab3, 1080);

    let (buggy_err, fixed_err) = governance_sweep();
    assert_eq!(buggy_err, 300);
    assert_eq!(fixed_err, 0);

    let vals: [i64; 17] = [
        l1_s6, l1_lts, l1_my, l2_cnt, l2_q2, l3_p4, l3_p8, l3_p9, pm3_2, pm3_3, dm3_2, dm3_3,
        pz_2, dz_2, alltop_nd, stab3, buggy_err,
    ];
    let mut h = FNV_OFFSET;
    for &v in &vals {
        h = fnv_mix_i64(h, v);
    }

    println!("{{");
    println!("  \"oracle\": \"safe_rust_forbid_unsafe\",");
    println!("  \"link1_s6_valid\": {},", l1_s6);
    println!("  \"link1_lts_det\": {},", l1_lts);
    println!("  \"link1_my_det\": {},", l1_my);
    println!("  \"link2_continuum_checked\": {},", l2_cnt);
    println!("  \"link2_q2_excess\": {},", l2_q2);
    println!("  \"link3_s4_p4\": {},", l3_p4);
    println!("  \"link3_s4_p8\": {},", l3_p8);
    println!("  \"link3_s4_p9\": {},", l3_p9);
    println!("  \"link4_mo288872_layers\": [{}, {}, {}, {}, {}, {}],", pm3_2, pm3_3, dm3_2, dm3_3, pz_2, dz_2);
    println!("  \"link4_alltop_nondeg\": {},", alltop_nd);
    println!("  \"link4_3qubit_stabilizers\": {},", stab3);
    println!("  \"link5_buggy_disagreements\": {},", buggy_err);
    println!("  \"link5_fixed_disagreements\": {},", fixed_err);
    println!("  \"canonical_fnv1a64\": \"0x{:016x}\",", h);
    println!("  \"status\": \"PASS\"");
    println!("}}");
}

#[cfg(kani)]
mod kani_proofs {
    #[kani::proof]
    fn prove_link5_proposal_vote_patch_equivalence() {
        let days: u8 = kani::any();
        let strict: bool = kani::any();
        let is_maint: bool = kani::any();
        let has_merged: bool = kani::any();
        let spec = if is_maint {
            true
        } else if !strict {
            has_merged
        } else {
            days >= 60 && has_merged
        };
        let fixed = if is_maint {
            true
        } else if !strict {
            has_merged
        } else if days < 60 {
            false
        } else {
            has_merged
        };
        assert_eq!(fixed, spec);
    }
}
