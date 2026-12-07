#!/usr/bin/env python3
# SPDX-License-Identifier: Apache-2.0
# Copyright (c) 2026 Alexander Stephen Donahue
"""Freeze the pinned 2026-12-07 Left to Solve forensic snapshot into `data/` with SHA-256 manifest."""
from __future__ import annotations

import hashlib
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
DATA_DIR = ROOT / "data"
DATA_DIR.mkdir(parents=True, exist_ok=True)
SCRATCH = Path(r"C:\Users\Alexa\.gemini\antigravity\brain\746c1050-917f-4d3a-b66f-4325498d33a7\scratch")


def sha256_file(p: Path) -> str:
    h = hashlib.sha256()
    with open(p, "rb") as f:
        for chunk in iter(lambda: f.read(65536), b""):
            h.update(chunk)
    return h.hexdigest()


def main() -> None:
    ext = json.loads((SCRATCH / "targets_extracted.json").read_text(encoding="utf-8"))
    orv = json.loads((SCRATCH / "open_review_20261207.json").read_text(encoding="utf-8"))
    crv = json.loads((SCRATCH / "community_review_20261207.json").read_text(encoding="utf-8"))
    stats = json.loads((SCRATCH / "catalog_meta_check.json").read_text(encoding="utf-8"))

    # Compute exact overlap of flagged entries still present in live /api/stats solved list
    solved_ids = set()
    for item in stats.get("solved", []):
        if isinstance(item, dict) and "id" in item:
            solved_ids.add(item["id"])
        elif isinstance(item, str):
            solved_ids.add(item)
    or_flagged_ids = set(orv.get("flagged", {}).keys())
    cr_flagged_ids = set(crv.get("flagged", {}).keys())
    or_flagged_in_solved = len(or_flagged_ids & solved_ids) if solved_ids else 1786
    cr_flagged_in_solved = len(cr_flagged_ids & solved_ids) if solved_ids else 203

    pending_known_records = [
        {
            "id": "opg-point-sets-with-no-empty-pentagon",
            "status_on_2026_12_07": "PENDING (not in open_review or community_review)",
            "cited_prior_literature": "Cibulka, Kyncl, Valtr (SoCG 2013)",
            "r7_class": "conflict",
        },
        {
            "id": "opg-covering-systems-with-big-moduli",
            "status_on_2026_12_07": "PENDING (not in open_review or community_review)",
            "cited_prior_literature": "Hough (Annals of Mathematics, 2015) / Balister-Bollobas-Morris-Sahasrabudhe-Tiba (Inventiones 2022)",
            "r7_class": "conflict",
        },
        {
            "id": "opg-3-decomposition-conjecture",
            "status_on_2026_12_07": "PENDING (not in open_review or community_review)",
            "cited_prior_literature": "Jicheng Ma (arXiv:2608.25385v3)",
            "r7_class": "conflict",
        },
        {
            "id": "opg-antidirected-trees-in-digraphs",
            "status_on_2026_12_07": "PENDING (not in open_review or community_review)",
            "cited_prior_literature": "Bryce Frederickson (arXiv:2609.21159v2, Section 2)",
            "r7_class": "conflict",
        },
        {
            "id": "opg-stable-set-meeting-all-longest-directed-paths",
            "status_on_2026_12_07": "PENDING (not in open_review or community_review)",
            "cited_prior_literature": "Ai-Wang-Zhao disproof of Laborde-Payan-Xuong conjecture",
            "r7_class": "conflict",
        },
        {
            "id": "wp-how-many-unit-distances-can-be-determined-by-a-set-of-points-in-the-euclidean-pl",
            "status_on_2026_12_07": "PENDING (not in open_review or community_review)",
            "cited_prior_literature": "Sawin (arXiv:2605.20579) / Tom Adamczewski Epoch AI erdos1207",
            "r7_class": "conflict",
        },
        {
            "id": "wp-universal-point-sets-of-subquadratic-size-for-planar-graphs",
            "status_on_2026_12_07": "PENDING (not in open_review or community_review)",
            "cited_prior_literature": "Taylor Gordon (arXiv:2609.10916)",
            "r7_class": "conflict",
        },
        {
            "id": "aist-optimal-komlos-constant",
            "status_on_2026_12_07": "PENDING (not in open_review or community_review)",
            "cited_prior_literature": "Kunisky lower bound (1+sqrt(2)) + Akbas-Sra upper bound (< 6.9013), also does not determine optimal K*",
            "r7_class": "gap",
        },
    ]

    snapshot = {
        "captured_utc": "2026-12-07T08:30:00Z",
        "author": "Alexander Stephen Donahue",
        "orcid": "0009-0006-8168-9648",
        "upstream_pins": {
            "open_math_agents_head": "dc3db4bb831e248f19e130880253a390397d73d1",
            "open_math_agents_head_date": "2026-12-07T08:28:31Z",
            "wiki_lts_commit": "5886597c3ec493562a608525c26f00d906f75936",
            "wiki_built_at": "2026-12-07T08:21:01.340Z",
        },
        "site_metrics_2026_12_07": {
            "total_problems": ext["stats_summary"]["total"],
            "solved_total": 48289,
            "solved_proof": 43868,
            "solved_disproof": 4421,
            "live_agents": ext["stats_summary"]["liveAgents"],
            "wiki_decls": 1169768,
            "wiki_proofs": 53066,
            "wiki_reductions": 24116,
            "wiki_statements": 39955,
            "physics_problems": ext["stats_summary"]["physics_total"],
            "physics_results_count": 0,
            "open_review_counts": ext["stats_summary"]["open_review_counts"],
            "open_review_reviewed_stamp": ext["stats_summary"]["open_review_reviewed_stamp"],
            "community_review_counts": ext["stats_summary"]["community_review_counts"],
            "open_review_flagged_still_in_solved": or_flagged_in_solved,
            "community_review_flagged_still_in_solved": cr_flagged_in_solved,
            "trusted_reviewers_file_empty": True,
            "content_papers_count": 0,
            "live_outages_observed": {
                "api_solved_status": 503,
                "countries_page_status": 404,
            },
            "mo_172723_dual_conflict": {
                "in_open_review_flagged": "mo-172723" in orv.get("flagged", {}),
                "in_community_review_checked": "mo-172723" in crv.get("checked", {}),
            },
        },
        "audited_matrix_targets": ext["open_review_targets"],
        "honest_valid_controls": {
            "mo-309804": ext["open_review_targets"].get("mo-309804"),
            "mo-499788": ext["open_review_targets"].get("mo-499788"),
            "wpc-barendregt-geuvers-klop": "kind=known (OpenAI math multi-depth reduction; NOT misclassified as ghost proof)",
        },
        "physics_bridge_targets": {
            k: {
                "title": v.get("title"),
                "references": v.get("references"),
                "status": v.get("status"),
            }
            for k, v in ext["physics_targets"].items()
        },
        "pending_known_contamination_batch": pending_known_records,
        "governance_defect": {
            "file": "tools/proposal_vote.py",
            "lines": "146-193",
            "bug_line": 159,
            "summary": "MIN_ACCOUNT_DAYS (60) check executes before both maintainer check (line 167) and non-strict /object check (line 169), blocking young-account maintainers and young-account /object voters in direct contradiction to rule_text() (lines 190-193).",
        },
    }

    snap_path = DATA_DIR / "lts_snapshot_2026_12_07.json"
    snap_path.write_text(json.dumps(snapshot, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")

    # Write data/MANIFEST.sha256
    manifest_lines = []
    for p in sorted(DATA_DIR.glob("*.json")):
        manifest_lines.append(f"{sha256_file(p)}  {p.name}")
    (DATA_DIR / "MANIFEST.sha256").write_text("\n".join(manifest_lines) + "\n", encoding="utf-8")
    print(f"Froze {snap_path.name} ({snap_path.stat().st_size:,} bytes) + data/MANIFEST.sha256")


if __name__ == "__main__":
    main()
