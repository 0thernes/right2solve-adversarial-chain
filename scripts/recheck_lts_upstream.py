#!/usr/bin/env python3
# SPDX-License-Identifier: Apache-2.0
# Copyright (c) 2026 Alexander Stephen Donahue
"""Re-check the refutation targets against a checkout of lefttosolve2/open-math-agents.

Usage: python scripts/recheck_lts_upstream.py /path/to/open-math-agents
Writes results/lts_recheck.json. Does not claim a file was fixed unless the marker is gone.
"""
from __future__ import annotations

import json
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
RESULTS = ROOT / "results"


def read(repo: Path, rel: str) -> str:
    path = repo / rel
    if not path.is_file():
        raise SystemExit(f"missing {rel}")
    return path.read_text(encoding="utf-8")


def must(text: str, needle: str, rel: str, errors: list[str]) -> None:
    if needle not in text:
        errors.append(f"{rel} does not contain {needle!r}")


def main() -> None:
    if len(sys.argv) != 2:
        raise SystemExit("usage: recheck_lts_upstream.py <open-math-agents checkout>")
    repo = Path(sys.argv[1]).resolve()
    sha = subprocess.check_output(["git", "-C", str(repo), "rev-parse", "HEAD"], text=True).strip()
    date = subprocess.check_output(
        ["git", "-C", str(repo), "log", "-1", "--format=%cI"], text=True
    ).strip()
    errors: list[str] = []
    files = {
        "proofs/mo-326021.lean": read(repo, "proofs/mo-326021.lean"),
        "statements/mo-326021.lean": read(repo, "statements/mo-326021.lean"),
        "proofs/arxiv-2202.11520.lean": read(repo, "proofs/arxiv-2202.11520.lean"),
        "statements/arxiv-2202.11520.lean": read(repo, "statements/arxiv-2202.11520.lean"),
        "proofs/mo-45330.lean": read(repo, "proofs/mo-45330.lean"),
        "proofs/mo-288872.lean": read(repo, "proofs/mo-288872.lean"),
        "statements/mo-288872.lean": read(repo, "statements/mo-288872.lean"),
        "proofs/wpc-hilbert-twelfth-problem.lean": read(repo, "proofs/wpc-hilbert-twelfth-problem.lean"),
        "statements/wpc-hilbert-twelfth-problem.lean": read(repo, "statements/wpc-hilbert-twelfth-problem.lean"),
        "proofs/wpc-final-state-conjecture.lean": read(repo, "proofs/wpc-final-state-conjecture.lean"),
        "statements/wpc-final-state-conjecture.lean": read(repo, "statements/wpc-final-state-conjecture.lean"),
        "proofs/wp-bost-conjecture.lean": read(repo, "proofs/wp-bost-conjecture.lean"),
        "statements/wp-what-is-the-lowest-number-of-faces-possible-for-a-holyhedron.lean": read(
            repo, "statements/wp-what-is-the-lowest-number-of-faces-possible-for-a-holyhedron.lean"
        ),
        "proofs/wp-what-is-the-lowest-number-of-faces-possible-for-a-holyhedron.lean": read(
            repo, "proofs/wp-what-is-the-lowest-number-of-faces-possible-for-a-holyhedron.lean"
        ),
        "proofs/mse-2014146.lean": read(repo, "proofs/mse-2014146.lean"),
        "statements/mse-2014146.lean": read(repo, "statements/mse-2014146.lean"),
        "proofs/mo-208955.lean": read(repo, "proofs/mo-208955.lean"),
        "statements/mo-208955.lean": read(repo, "statements/mo-208955.lean"),
        "tools/proposal_vote.py": read(repo, "tools/proposal_vote.py"),
        "tools/review_vote.py": read(repo, "tools/review_vote.py"),
    }
    must(files["proofs/mo-326021.lean"], "theorem OMA.disproof", "proofs/mo-326021.lean", errors)
    must(files["proofs/mo-326021.lean"], "1 1 1 (-1) 2 2", "proofs/mo-326021.lean", errors)
    must(files["statements/mo-326021.lean"], "import Mathlib", "statements/mo-326021.lean", errors)
    must(files["proofs/arxiv-2202.11520.lean"], "theorem OMA.disproof", "proofs/arxiv-2202.11520.lean", errors)
    must(files["statements/arxiv-2202.11520.lean"], "import Mathlib", "statements/arxiv-2202.11520.lean", errors)
    must(files["proofs/mo-45330.lean"], "theorem OMA.disproof", "proofs/mo-45330.lean", errors)
    must(files["proofs/mo-288872.lean"], "theorem OMA.disproof", "proofs/mo-288872.lean", errors)
    must(files["proofs/mo-288872.lean"], "![![1, 2, 1, 1], ![2, 1, 1, 2], ![2, 1, 2, 2]]", "proofs/mo-288872.lean", errors)
    must(files["proofs/wpc-hilbert-twelfth-problem.lean"], "True.intro, True.intro", "proofs/wpc-hilbert-twelfth-problem.lean", errors)
    must(files["statements/wpc-hilbert-twelfth-problem.lean"], "isAnalyticOnDomain : Prop", "statements/wpc-hilbert-twelfth-problem.lean", errors)
    must(files["proofs/wpc-final-state-conjecture.lean"], "fun _ _ => False", "proofs/wpc-final-state-conjecture.lean", errors)
    must(files["statements/wpc-final-state-conjecture.lean"], "evolvesTo : Data -> FinalState -> Prop", "statements/wpc-final-state-conjecture.lean", errors)
    must(files["proofs/wp-bost-conjecture.lean"], "theorem OMA.disproof", "proofs/wp-bost-conjecture.lean", errors)
    holy_stmt = files["statements/wp-what-is-the-lowest-number-of-faces-possible-for-a-holyhedron.lean"]
    if "j + 1 % n" not in holy_stmt:
        errors.append("holyhedron statement no longer contains the unparenthesized `j + 1 % n` clause")
    must(files["proofs/wp-what-is-the-lowest-number-of-faces-possible-for-a-holyhedron.lean"], "theorem OMA.disproof", "holyhedron proof", errors)
    must(files["proofs/mse-2014146.lean"], "theorem OMA.solution", "proofs/mse-2014146.lean", errors)
    must(files["statements/mse-2014146.lean"], "IsDomain R ∧ UniqueFactorizationMonoid R", "statements/mse-2014146.lean", errors)
    must(files["proofs/mo-208955.lean"], "theorem OMA.solution", "proofs/mo-208955.lean", errors)
    must(files["statements/mo-208955.lean"], "‖RowCirculant a‖ = ∑ j, a j", "statements/mo-208955.lean", errors)

    qbody = files["tools/proposal_vote.py"]
    i = qbody.find("def qualifies(")
    j = qbody.find("def rule_text(")
    if i < 0 or j < i:
        errors.append("proposal_vote.py: qualifies/rule_text not found")
    else:
        body = qbody[i:j]
        age = body.find("MIN_ACCOUNT_DAYS")
        perm = body.find('"admin"')
        nonstrict = body.find("not strict")
        if not (0 <= age < perm < nonstrict):
            errors.append(
                "proposal_vote.py: age check is no longer before the maintainer and objection branches"
            )
    review = files["tools/review_vote.py"]
    k = review.find("def apply_finding(")
    nxt = review.find("\ndef ", k + 1)
    apply = review[k:nxt]
    if "data.setdefault(f[\"state\"], {})[pid] = f[\"entry\"]" not in apply:
        errors.append("review_vote.py apply_finding no longer assigns the finding state")
    if "pop(\"checked\"" in apply or "del data.get(\"checked\"" in apply or "[\"checked\"]" in apply and "del " in apply:
        errors.append("review_vote.py apply_finding now removes checked; reclassify the split-brain row")

    status = {
        "repo": "lefttosolve2/open-math-agents",
        "commit": sha,
        "commit_date": date,
        "formal_conjectures_commit_in_catalog_note": "9097e2f90e66d2f6244209cb1c07f7120d17ec53",
        "lean_pin_cited_by_wpc_hilbert_statement": "leanprover/lean4:v4.33.1",
        "status": "FAIL" if errors else "PASS",
        "errors": errors,
        "markers": {
            "mo-326021": "disproof_on_main",
            "arxiv-2202.11520": "disproof_on_main",
            "mo-45330": "disproof_on_main",
            "mo-288872": "disproof_on_main",
            "wpc-hilbert-twelfth-problem": "vacuous_solution_on_main",
            "wpc-final-state-conjecture": "disproof_on_main",
            "wp-bost-conjecture": "disproof_on_main",
            "wp-what-is-the-lowest-number-of-faces-possible-for-a-holyhedron": "disproof_on_main_statement_unfixed",
            "mse-2014146": "solution_on_main",
            "mo-208955": "solution_on_main",
            "tools/proposal_vote.py": "unfixed_on_main",
            "tools/review_vote.py": "unfixed_on_main",
        },
    }
    RESULTS.mkdir(parents=True, exist_ok=True)
    (RESULTS / "lts_recheck.json").write_text(json.dumps(status, indent=2) + "\n", encoding="utf-8")
    print(f"LTS recheck {status['status']} at {sha} ({date})")
    for err in errors:
        print(f"  {err}")
    if errors:
        sys.exit(1)


if __name__ == "__main__":
    main()
