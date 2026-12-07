// SPDX-License-Identifier: Apache-2.0
// Copyright (c) 2026 Alexander Stephen Donahue
//
// Zig independent exact oracle for all 5 links of `right2solve-adversarial-chain`.
const std = @import("std");

const FNV_OFFSET: u64 = 0xcbf29ce484222325;
const FNV_PRIME: u64 = 0x100000001b3;

fn fnvMixI64(h_in: u64, val: i64) u64 {
    var h = h_in;
    const u: u64 = @bitCast(val);
    var i: u6 = 0;
    while (true) {
        const b: u8 = @truncate(u >> (i * 8));
        h ^= b;
        h *%= FNV_PRIME;
        if (i == 7) break;
        i += 1;
    }
    return h;
}

fn sq(x: i128) i128 {
    return x * x;
}

fn myDisc(a: i128, b: i128, c: i128, d: i128, e: i128, f: i128) i128 {
    const r = [4]i128{ a * b * c, b * d * f, a * e * f, c * d * e };
    const s = [4]i128{ a * b * d * e, a * c * d * f, b * c * e * f, 1 };
    const c3 = r[0] + r[1] + r[2] + r[3] + s[0] + s[1] + s[2] + s[3];
    const c2 = (r[0] * r[1] + r[0] * r[2] + r[0] * r[3] + r[1] * r[2] + r[1] * r[3] + r[2] * r[3]) -
        (s[0] * s[1] + s[0] * s[2] + s[0] * s[3] + s[1] * s[2] + s[1] * s[3] + s[2] * s[3]);
    const c1 = (r[0] * r[1] * r[2] + r[0] * r[1] * r[3] + r[0] * r[2] * r[3] + r[1] * r[2] * r[3]) +
        (s[0] * s[1] * s[2] + s[0] * s[1] * s[3] + s[0] * s[2] * s[3] + s[1] * s[2] * s[3]);
    return c2 * c2 - 4 * c3 * c1;
}

fn gramDetCleared(a: i128, b: i128, c: i128, d: i128, e: i128, f: i128) i128 {
    const sa = -(a * a + 1);
    const sb = -(b * b + 1);
    const sc = -(c * c + 1);
    const sd = -(d * d + 1);
    const se = -(e * e + 1);
    const sf = -(f * f + 1);
    const p = a * b * c * d * e * f;
    const t_id = 16 * sq(p);
    const t2 = -4 * (sq(sa) * sq(b * c * d * e * f) +
        sq(sb) * sq(a * c * d * e * f) +
        sq(sc) * sq(a * b * d * e * f) +
        sq(sd) * sq(a * b * c * e * f) +
        sq(se) * sq(a * b * c * d * f) +
        sq(sf) * sq(a * b * c * d * e));
    const t22 = sq(sa) * sq(sd) * sq(b * c * e * f) +
        sq(sb) * sq(se) * sq(a * c * d * f) +
        sq(sc) * sq(sf) * sq(a * b * d * e);
    const t3 = 4 * (sa * sb * sc * a * b * c * sq(d * e * f) +
        sa * se * sf * a * e * f * sq(b * c * d) +
        sb * sd * sf * b * d * f * sq(a * c * e) +
        sc * sd * se * c * d * e * sq(a * b * f));
    const t4 = -2 * (sa * sc * sd * sf * a * c * d * f * sq(b * e) +
        sa * sb * sd * se * a * b * d * e * sq(c * f) +
        sb * sc * se * sf * b * c * e * f * sq(a * d));
    return t_id + t2 + t22 + t3 + t4;
}

fn nextPerm(a: []usize) bool {
    if (a.len < 2) return false;
    var i: usize = a.len - 2;
    while (a[i] >= a[i + 1]) {
        if (i == 0) return false;
        i -= 1;
    }
    var j: usize = a.len - 1;
    while (a[j] <= a[i]) : (j -= 1) {}
    const tmp = a[i];
    a[i] = a[j];
    a[j] = tmp;
    var l = i + 1;
    var r = a.len - 1;
    while (l < r) {
        const t = a[l];
        a[l] = a[r];
        a[r] = t;
        l += 1;
        r -= 1;
    }
    return true;
}

fn countS6Valid() i64 {
    const vals = [6]i128{ 2, 3, 5, 7, 11, 13 };
    const target = myDisc(2, 3, 5, 7, 11, 13);
    var p = [6]usize{ 0, 1, 2, 3, 4, 5 };
    var valid: i64 = 0;
    while (true) {
        if (gramDetCleared(vals[p[0]], vals[p[1]], vals[p[2]], vals[p[3]], vals[p[4]], vals[p[5]]) == target) {
            valid += 1;
        }
        if (!nextPerm(&p)) break;
    }
    return valid;
}

fn qbwCheckOne(p: i128, r: i128) i128 {
    const d = (p * p + 2 * r * r) * (5 * p * p + 2 * p * r + 5 * r * r);
    const n = 2 * p * r * r * (r - p);
    const a = [3][3]i128{ .{ n, d, 0 }, .{ 0, n, 0 }, .{ 0, 0, -2 * n } };
    const b = [3][3]i128{ .{ -p, 0, 0 }, .{ -r, r, 0 }, .{ 0, 0, 0 } };
    var lhs: i128 = 0;
    var fa: i128 = 0;
    var fb: i128 = 0;
    for (0..3) |i| {
        for (0..3) |j| {
            var ab: i128 = 0;
            var ba: i128 = 0;
            for (0..3) |k| {
                ab += a[i][k] * b[k][j];
                ba += b[i][k] * a[k][j];
            }
            const c = r * ab - p * ba;
            lhs += c * c;
            fa += a[i][j] * a[i][j];
            fb += b[i][j] * b[i][j];
        }
    }
    const diff = lhs - (r * r + p * p) * fa * fb;
    const expected = 4 * p * p * r * r * r * r * (r - p) * (r - p) * d;
    std.debug.assert(diff == expected and diff > 0);
    return diff;
}

fn verifyQbw1000() i64 {
    var count: i64 = 0;
    var r: i128 = 1;
    while (r <= 25) : (r += 1) {
        var p: i128 = -25;
        while (p <= 25) : (p += 1) {
            if (p == 0 or p == r) continue;
            _ = qbwCheckOne(p, r);
            count += 1;
            if (count == 1000) return count;
        }
    }
    return count;
}

fn dfsS4(fuel: usize, last: usize, non_adj: u32, der: *const [24]u32) i64 {
    if (fuel == 0) return 1;
    const cand = der[last] & non_adj;
    const next_non = non_adj & ~der[last];
    var tot: i64 = 0;
    for (0..24) |v| {
        if (((cand >> @intCast(v)) & 1) != 0) {
            tot += dfsS4(fuel - 1, v, next_non, der);
        }
    }
    return tot;
}

fn s4Counts() [3]i64 {
    var perms: [24][4]usize = undefined;
    var cur = [4]usize{ 0, 1, 2, 3 };
    var idx: usize = 0;
    while (true) {
        perms[idx] = cur;
        idx += 1;
        if (!nextPerm(&cur)) break;
    }
    var der = std.mem.zeroes([24]u32);
    for (0..24) |u| {
        var m: u32 = 0;
        for (0..24) |v| {
            var ok = true;
            for (0..4) |k| {
                if (perms[u][k] == perms[v][k]) ok = false;
            }
            if (ok) m |= (@as(u32, 1) << @intCast(v));
        }
        der[u] = m;
    }
    const m0 = 0x00ff_ffff & ~der[0];
    return .{
        3 * dfsS4(2, 7, m0, &der) + 6 * dfsS4(2, 9, m0, &der),
        3 * dfsS4(6, 7, m0, &der) + 6 * dfsS4(6, 9, m0, &der),
        3 * dfsS4(7, 7, m0, &der) + 6 * dfsS4(7, 9, m0, &der),
    };
}

fn symp(a: u8, b: u8) u8 {
    const xa = a & 7;
    const za = (a >> 3) & 7;
    const xb = b & 7;
    const zb = (b >> 3) & 7;
    return @intCast((@popCount(xa & zb) + @popCount(za & xb)) & 1);
}

fn count3QubitStabs() i64 {
    var subs: [200]u64 = undefined;
    var n_subs: usize = 0;
    var g1: u8 = 1;
    while (g1 < 64) : (g1 += 1) {
        var g2: u8 = g1 + 1;
        while (g2 < 64) : (g2 += 1) {
            if (symp(g1, g2) != 0) continue;
            var g3: u8 = g2 + 1;
            while (g3 < 64) : (g3 += 1) {
                if (g3 == (g1 ^ g2) or symp(g1, g3) != 0 or symp(g2, g3) != 0) continue;
                var mask: u64 = 0;
                for (0..8) |c| {
                    var v: u8 = 0;
                    if ((c & 1) != 0) v ^= g1;
                    if ((c & 2) != 0) v ^= g2;
                    if ((c & 4) != 0) v ^= g3;
                    mask |= (@as(u64, 1) << @intCast(v));
                }
                if (@popCount(mask) == 8) {
                    var seen = false;
                    for (0..n_subs) |i| {
                        if (subs[i] == mask) {
                            seen = true;
                            break;
                        }
                    }
                    if (!seen) {
                        subs[n_subs] = mask;
                        n_subs += 1;
                    }
                }
            }
        }
    }
    return @as(i64, @intCast(n_subs)) * 8;
}

pub fn main(init: std.process.Init) !void {
    const l1_s6 = countS6Valid();
    const l1_lts: i64 = @intCast(gramDetCleared(1, 1, 2, -1, 2, 1));
    const l1_my: i64 = @intCast(gramDetCleared(1, 1, 1, -1, 2, 2));
    const l2_cnt = verifyQbw1000();
    const l2_q2: i64 = @intCast(qbwCheckOne(2, 1));
    const s4 = s4Counts();

    const m = [3][4]i64{ .{ 1, 2, 1, 1 }, .{ 2, 1, 1, 2 }, .{ 2, 1, 2, 2 } };
    var pm3_2: i64 = 0;
    var dm3_2: i64 = 0;
    var pz_2: i64 = 0;
    var dz_2: i64 = 0;
    for (0..3) |r0| {
        for (r0 + 1..3) |r1| {
            for (0..4) |c0| {
                for (c0 + 1..4) |c1| {
                    const pv = m[r0][c0] * m[r1][c1] + m[r0][c1] * m[r1][c0];
                    const dv = m[r0][c0] * m[r1][c1] - m[r0][c1] * m[r1][c0];
                    if (@mod(pv, 3) != 0) pm3_2 += 1;
                    if (@mod(dv, 3) != 0) dm3_2 += 1;
                    if (pv != 0) pz_2 += 1;
                    if (dv != 0) dz_2 += 1;
                }
            }
        }
    }
    const cols3 = [4][3]usize{ .{ 0, 1, 2 }, .{ 0, 1, 3 }, .{ 0, 2, 3 }, .{ 1, 2, 3 } };
    var pm3_3: i64 = 0;
    var dm3_3: i64 = 0;
    for (cols3) |cs| {
        const pv = m[0][cs[0]] * (m[1][cs[1]] * m[2][cs[2]] + m[1][cs[2]] * m[2][cs[1]]) +
            m[0][cs[1]] * (m[1][cs[0]] * m[2][cs[2]] + m[1][cs[2]] * m[2][cs[0]]) +
            m[0][cs[2]] * (m[1][cs[0]] * m[2][cs[1]] + m[1][cs[1]] * m[2][cs[0]]);
        const dv = m[0][cs[0]] * (m[1][cs[1]] * m[2][cs[2]] - m[1][cs[2]] * m[2][cs[1]]) -
            m[0][cs[1]] * (m[1][cs[0]] * m[2][cs[2]] - m[1][cs[2]] * m[2][cs[0]]) +
            m[0][cs[2]] * (m[1][cs[0]] * m[2][cs[1]] - m[1][cs[1]] * m[2][cs[0]]);
        if (@mod(pv, 3) != 0) pm3_3 += 1;
        if (@mod(dv, 3) != 0) dm3_3 += 1;
    }

    var alltop_nd: i64 = 0;
    for (0..5) |a1| {
        for (0..5) |a2| {
            if (a1 == 0 and a2 == 0) continue;
            if ((2 * (a1 * a1 + 3 * a2 * a2)) % 5 != 0) alltop_nd += 1;
        }
    }
    const stab3 = count3QubitStabs();

    var buggy_err: i64 = 0;
    var fixed_err: i64 = 0;
    var days: i64 = 0;
    while (days < 100) : (days += 1) {
        for ([2]bool{ false, true }) |strict| {
            for ([2]bool{ false, true }) |is_maint| {
                for ([2]bool{ false, true }) |has_merged| {
                    const buggy = if (days < 60) false else if (is_maint) true else has_merged;
                    const spec = if (is_maint) true else if (!strict) has_merged else (days >= 60 and has_merged);
                    const fixed = if (is_maint) true else if (!strict) has_merged else if (days < 60) false else has_merged;
                    if (buggy != spec) buggy_err += 1;
                    if (fixed != spec) fixed_err += 1;
                }
            }
        }
    }

    const vals = [_]i64{
        l1_s6, l1_lts, l1_my, l2_cnt, l2_q2, s4[0], s4[1], s4[2],
        pm3_2, pm3_3, dm3_2, dm3_3, pz_2, dz_2, alltop_nd, stab3, buggy_err,
    };
    var h: u64 = FNV_OFFSET;
    for (vals) |v| h = fnvMixI64(h, v);

    std.debug.assert(l1_s6 == 24 and l1_lts == 0 and l1_my == -64);
    std.debug.assert(l2_cnt == 1000 and l2_q2 == 2784);
    std.debug.assert(s4[0] == 168 and s4[1] == 48 and s4[2] == 0);
    std.debug.assert(alltop_nd == 24 and stab3 == 1080);
    std.debug.assert(buggy_err == 300 and fixed_err == 0);

    var buf: [2048]u8 = undefined;
    var out = std.Io.File.stdout().writer(init.io, &buf);
    try out.interface.print(
        \\{{
        \\  "oracle": "zig_release_safe",
        \\  "link1_s6_valid": {d},
        \\  "link1_lts_det": {d},
        \\  "link1_my_det": {d},
        \\  "link2_continuum_checked": {d},
        \\  "link2_q2_excess": {d},
        \\  "link3_s4_p4": {d},
        \\  "link3_s4_p8": {d},
        \\  "link3_s4_p9": {d},
        \\  "link4_mo288872_layers": [{d}, {d}, {d}, {d}, {d}, {d}],
        \\  "link4_alltop_nondeg": {d},
        \\  "link4_3qubit_stabilizers": {d},
        \\  "link5_buggy_disagreements": {d},
        \\  "link5_fixed_disagreements": {d},
        \\  "canonical_fnv1a64": "0x{x:0>16}",
        \\  "status": "PASS"
        \\}}
        \\
    , .{
        l1_s6, l1_lts, l1_my, l2_cnt, l2_q2, s4[0], s4[1], s4[2],
        pm3_2, pm3_3, dm3_2, dm3_3, pz_2, dz_2, alltop_nd, stab3, buggy_err, fixed_err, h,
    });
    try out.interface.flush();
}
