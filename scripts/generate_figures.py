#!/usr/bin/env python3
# SPDX-License-Identifier: Apache-2.0
# Copyright (c) 2026 Alexander Stephen Donahue
"""Generate all 4 publication-grade PDF figures (`paper/figures/`) and `docs/media/social-preview.png`."""
from __future__ import annotations

from pathlib import Path
import numpy as np
import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt

ROOT = Path(__file__).resolve().parents[1]
FIG_DIR = ROOT / "paper" / "figures"
MEDIA_DIR = ROOT / "docs" / "media"
FIG_DIR.mkdir(parents=True, exist_ok=True)
MEDIA_DIR.mkdir(parents=True, exist_ok=True)

plt.rcParams.update(
    {
        "font.family": "DejaVu Serif",
        "font.size": 9.5,
        "axes.titlesize": 10.5,
        "axes.labelsize": 9.5,
        "axes.edgecolor": "#333333",
        "axes.linewidth": 0.8,
        "figure.dpi": 200,
    }
)


def make_fig1_qbw() -> None:
    q = np.linspace(-2.5, 4.5, 1400)
    D = (q**2 + 2.0) * (5.0 * q**2 + 2.0 * q + 5.0)
    s_star = 2.0 * q * (1.0 - q) / D
    excess = 4.0 * q**2 * (1.0 - q) ** 2 / D
    rhs = (1.0 + q**2) * (1.0 + 6.0 * s_star**2) * (2.0 + q**2)
    rel_excess = 100.0 * excess / rhs

    # LTS PR #35899 single-point random-integer counterexample violation window: (1.998683, 2.974360)
    fig, ax = plt.subplots(figsize=(6.4, 3.3))
    ax.axvspan(1.998683, 2.974360, color="#fde2e4", alpha=0.85, label="LTS PR #35899 window (1.999, 2.974)")
    ax.plot(q, rel_excess, color="#0b3d91", lw=1.9, label=r"Link 2 analytic family $\Delta(s^*(q), q)/\mathrm{RHS}(q)$ (%)")
    ax.scatter([0.0, 1.0], [0.0, 0.0], color="#c1121f", zorder=5, s=36, label=r"Isolated zeros $q \in \{0, 1\}$ (Frobenius / classical BW)")
    ax.axvline(2.0, color="#6c757d", ls="--", lw=1.0, label=r"LTS PR #35899 point ($q = 2$)")
    ax.set_xlabel(r"Deformation parameter $q \in \mathbb{R}$")
    ax.set_ylabel(r"Relative bound violation (\%)")
    ax.set_title(r"Complete Continuum Refutation of CKOS Conjecture 1 ($\forall\, q \in \mathbb{R} \setminus \{0,1\}$)")
    ax.grid(True, ls=":", alpha=0.45)
    ax.legend(loc="upper right", fontsize=8.0, frameon=True)
    ax.set_xlim(-2.5, 4.5)
    ax.set_ylim(-0.02, max(rel_excess) * 1.18)
    fig.tight_layout()
    fig.savefig(FIG_DIR / "fig1_qbw_continuum.pdf")
    fig.savefig(FIG_DIR / "fig1_qbw_continuum.png", dpi=200)
    plt.close(fig)


def make_fig2_my_and_s4() -> None:
    fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(6.8, 3.1))

    # Panel (a): S_6 720 tetrahedral edge-labelings
    cats = ["Valid MY\n(face-consistent)", "LTS Dual\n(vertex-star)", "Other\nS_6 labelings"]
    counts = [24, 24, 672]
    colors = ["#1b4332", "#c1121f", "#adb5bd"]
    bars = ax1.bar(cats, counts, color=colors, width=0.58, edgecolor="#222222", lw=0.7)
    ax1.set_yscale("log")
    ax1.set_ylim(10, 1600)
    ax1.set_ylabel("Edge-labelings of $K_4$ (log scale)")
    ax1.set_title(r"(a) Link 1: $S_6$ Orbit Split ($|S_4| = 24 / 720$)")
    for b, c in zip(bars, counts):
        ax1.text(b.get_x() + b.get_width() / 2.0, c * 1.18, f"{c}", ha="center", va="bottom", fontsize=8.5, fontweight="bold")
    ax1.grid(True, axis="y", ls=":", alpha=0.4)

    # Panel (b): Link 3 S_4 strict path census P_4..P_9
    ms = np.arange(4, 10)
    c22 = np.array([48, 144, 144, 144, 48, 0])
    c4c = np.array([120, 192, 240, 336, 0, 0])
    ax2.bar(ms, c22, color="#1d3557", label=r"$u_1 \in (2{+}2)$-cycle class ($3\times$)", edgecolor="#222222", lw=0.6)
    ax2.bar(ms, c4c, bottom=c22, color="#457b9d", label=r"$u_1 \in 4$-cycle class ($6\times$)", edgecolor="#222222", lw=0.6)
    for m, tot in zip(ms, c22 + c4c):
        ax2.text(m, tot + 14, f"{tot}", ha="center", va="bottom", fontsize=8.2, fontweight="bold")
    ax2.set_xticks(ms)
    ax2.set_xticklabels([f"$P_{m}$" for m in ms])
    ax2.set_ylabel(r"Strict $S_4$ reps ($u_0 = \mathrm{id}$)")
    ax2.set_title(r"(b) Link 3: $S_4 \subset U(4)$ Ceiling ($P_8$ YES, $P_9$ NO)")
    ax2.set_ylim(0, 560)
    ax2.legend(loc="upper right", fontsize=7.5, frameon=True)
    ax2.grid(True, axis="y", ls=":", alpha=0.4)

    fig.tight_layout()
    fig.savefig(FIG_DIR / "fig2_murakami_yano_s6_and_s4_ceiling.pdf")
    fig.savefig(FIG_DIR / "fig2_murakami_yano_s6_and_s4_ceiling.png", dpi=200)
    plt.close(fig)


def make_fig3_link4() -> None:
    fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(6.8, 3.1))

    # Panel (a): mo-288872 layer profiles
    ks = np.arange(4)
    w = 0.20
    ax1.bar(ks - 1.5 * w, [1, 12, 12, 3], width=w, color="#c1121f", label=r"Perm mod 3 (LTS, antichain 13)")
    ax1.bar(ks - 0.5 * w, [1, 12, 6, 0], width=w, color="#1d3557", label=r"Det mod 3")
    ax1.bar(ks + 0.5 * w, [1, 12, 18, 4], width=w, color="#f4a261", label=r"Perm over $\mathbb{Q}$")
    ax1.bar(ks + 1.5 * w, [1, 12, 11, 2], width=w, color="#2a9d8f", label=r"Det over $\mathbb{Q}$")
    ax1.axhline(13, color="#c1121f", ls="--", lw=0.9, label="Isolated-entry antichain = 13")
    ax1.set_xticks(ks)
    ax1.set_xticklabels([f"$k={k}$" for k in ks])
    ax1.set_ylabel("Nonzero minor count")
    ax1.set_title(r"(a) Link 4a: `mo-288872` Minor Posets")
    ax1.legend(loc="upper left", fontsize=6.8, frameon=True)
    ax1.grid(True, axis="y", ls=":", alpha=0.4)

    # Panel (b): Hessian determinant mod 5 heatmap for Alltop f(x1,x2)=x1^3+x1*x2^2
    grid = np.zeros((5, 5), dtype=int)
    for u1 in range(5):
        for u2 in range(5):
            grid[u1, u2] = (2 * (u1 * u1 + 3 * u2 * u2)) % 5
    im = ax2.imshow(grid, cmap="YlGnBu", vmin=0, vmax=4, origin="lower")
    for u1 in range(5):
        for u2 in range(5):
            txt = f"{grid[u1, u2]}"
            col = "white" if grid[u1, u2] >= 3 else "#111111"
            ax2.text(u2, u1, txt, ha="center", va="center", color=col, fontsize=9.5, fontweight="bold")
    ax2.set_xticks(range(5))
    ax2.set_yticks(range(5))
    ax2.set_xlabel(r"$u_2 \in \mathbb{F}_5$")
    ax2.set_ylabel(r"$u_1 \in \mathbb{F}_5$")
    ax2.set_title(r"(b) Link 4b: $\det(H_u)\ \mathrm{mod}\ 5$ ($24/24$ nonzero)")
    fig.colorbar(im, ax=ax2, fraction=0.046, pad=0.04)

    fig.tight_layout()
    fig.savefig(FIG_DIR / "fig3_two_ququint_and_mo288872.pdf")
    fig.savefig(FIG_DIR / "fig3_two_ququint_and_mo288872.png", dpi=200)
    plt.close(fig)


def make_fig4_governance_and_social() -> None:
    fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(6.8, 3.0))

    # Panel (a): Live 2026-12-07 LTS audit breakdown
    labels = ["OR Confirmed", "OR Known", "OR Flagged", "Flagged Still\nin /api/stats", "Pending Known\n(This Batch)"]
    vals = [3099, 4569, 2167, 1989, 8]
    cols = ["#2a9d8f", "#457b9d", "#e76f51", "#c1121f", "#6a4c93"]
    y = np.arange(len(labels))
    bars = ax1.barh(y, vals, color=cols, edgecolor="#222222", lw=0.6)
    ax1.set_yticks(y)
    ax1.set_yticklabels(labels, fontsize=8.2)
    ax1.set_xscale("log")
    ax1.set_xlim(1, 14000)
    ax1.invert_yaxis()
    ax1.set_xlabel("Problem count (log scale, 2026-12-07)")
    ax1.set_title("(a) Live 2026-12-07 LTS Ledger Audit")
    for b, v in zip(bars, vals):
        ax1.text(v * 1.15, b.get_y() + b.get_height() / 2.0, f"{v:,}", va="center", fontsize=8.0, fontweight="bold")
    ax1.grid(True, axis="x", ls=":", alpha=0.4)

    # Panel (b): proposal_vote.py:159 day-59 -> day-60 defect cliff
    days = np.arange(0, 91)
    buggy_obj = (days >= 60).astype(int)
    fixed_obj = np.ones_like(days)
    ax2.step(days, buggy_obj, where="post", color="#c1121f", lw=2.0, label="Upstream `proposal_vote.py:159`")
    ax2.step(days, fixed_obj + 0.04, where="post", color="#1b4332", ls="--", lw=1.8, label="Patched & `rule_text()` spec")
    ax2.axvspan(0, 60, color="#fde2e4", alpha=0.55, label="Blocked window (days 0..59)")
    ax2.set_yticks([0, 1])
    ax2.set_yticklabels(["Rejected", "Counted"])
    ax2.set_xlabel("GitHub account age (days)")
    ax2.set_title(r"(b) Link 5: `/object` & Maintainer Age-Gate Bug")
    ax2.set_ylim(-0.15, 1.35)
    ax2.legend(loc="lower right", fontsize=7.2, frameon=True)
    ax2.grid(True, ls=":", alpha=0.4)

    fig.tight_layout()
    fig.savefig(FIG_DIR / "fig4_lts_forensic_dashboard_20261207.pdf")
    fig.savefig(FIG_DIR / "fig4_lts_forensic_dashboard_20261207.png", dpi=200)
    plt.close(fig)

    # Social preview image (1280 x 640) for Build Standard A26
    sfig, sax = plt.subplots(figsize=(6.4, 3.2), dpi=200)
    sfig.patch.set_facecolor("#0f172a")
    sax.set_facecolor("#0f172a")
    sax.axis("off")
    sax.text(0.05, 0.80, "right2solve-adversarial-chain (v1.0.0)", color="#f8fafc", fontsize=16, fontweight="bold")
    sax.text(0.05, 0.65, "Zero-Mathlib Six-Kernel Lean 4.35.0 Refutations, Continuum Bounds & Live LTS Errata", color="#93c5fd", fontsize=9.8)
    bullets = [
        "Link 1 (mo-326021): Murakami-Yano c<->f duality swap, 24/720 S_6 orbit & codim-2 degeneracy",
        "Link 2 (arXiv:2202.11520): Continuum q-Bottcher-Wenzel refutation (all q != 0,1) + n=2 5-sq SOS",
        "Link 3 (mo-45330): Universal U(3) monomial rigidity & sharp S_4 ceiling (P_8 YES, P_9 NO)",
        "Link 4 (mo-288872 + /api/physics): Permanent-vs-det posets & exact 49/625 two-ququint purity",
        "Link 5 (proposal_vote.py:159): Dual 60-day gate defect proof, patch & 8 pending-known filings",
    ]
    for i, line in enumerate(bullets):
        sax.text(0.06, 0.50 - i * 0.085, f"• {line}", color="#e2e8f0", fontsize=7.6)
    sax.text(0.05, 0.05, "Alexander Stephen Donahue  |  ORCID 0009-0006-8168-9648  |  6 Lean Kernels  |  6 Polyglot Oracles (FNV-1a64 0xe555d9d202f05412)", color="#38bdf8", fontsize=7.2)
    sfig.subplots_adjust(left=0, right=1, top=1, bottom=0)
    sfig.savefig(MEDIA_DIR / "social-preview.png", dpi=200)
    plt.close(sfig)


def main() -> None:
    make_fig1_qbw()
    make_fig2_my_and_s4()
    make_fig3_link4()
    make_fig4_governance_and_social()
    print("Generated 4 PDF/PNG publication figures + docs/media/social-preview.png")


if __name__ == "__main__":
    main()
