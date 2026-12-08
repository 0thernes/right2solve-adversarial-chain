#!/usr/bin/env python3
# SPDX-License-Identifier: Apache-2.0
# Copyright (c) 2026 Alexander Stephen Donahue
"""Write refutations.json, refutations.csv, REFUTATIONS.md, and lts4331/STATUS.md.

A row is LTS-ready only when results/lts_check_verdicts.json records an accepted
tools/check.sh verdict for that id. This tree has no such verdicts.
`lts_ready` is therefore false for every row, and no 4.33.1 proof file is emitted.
"""
from __future__ import annotations

import csv
import json
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
RECHECK_COMMIT = "a88cb2ed2c11a8486f985c6999cbbbd1bc364e9c"
RECHECK_DATE = "2026-12-08T00:22:53Z"
FC_COMMIT = "9097e2f90e66d2f6244209cb1c07f7120d17ec53"
PIN_NOTE = (
    "LTS tools/check.sh compiles a proof inside google-deepmind/formal-conjectures "
    f"at {FC_COMMIT}. The wpc-hilbert-twelfth-problem statement on main cites that pin as Lean 4.33.1. "
    "Each mathematics statement imports Mathlib. This repository did not run tools/check.sh "
    "against that checkout, so no row is marked LTS-ready."
)

MATHLIB_BLOCK = (
    "Not LTS-ready. The statement module imports Mathlib and is type-checked only inside "
    "tools/check.sh. The local theorem does not import OMAStatements and was not compiled there."
)
PYTHON_BLOCK = (
    "Not LTS-ready. tools/check.sh accepts a Lean file whose theorem is the statement's type "
    "or its negation. This target is Python, and there is no statement module to import."
)
NOT_NEGATION = (
    "Not LTS-ready. A disproof submitted to tools/check.sh must have type "
    "¬ (type_of% @<statement>.main). This theorem does not have that type."
)

ROWS: list[dict[str, object]] = [
    {
        "id": "link1-transposition-witness",
        "theorem": "Right2SolveChain.Link1.lts_duality_transposition_witness",
        "kind": "statement_drift",
        "lts_id": "mo-326021",
        "lts_commit": RECHECK_COMMIT,
        "lts_file": "statements/mo-326021.lean",
        "lts_proof_file": "proofs/mo-326021.lean",
        "negates_exact_upstream_type": False,
        "upstream_status": "disproof_on_main",
        "statement_text_fixed": False,
        "summary": (
            "Proves the local cleared determinants gramDetClearedLTS 1 1 1 (-1) 2 2 = 0 and "
            "gramDetCleared = myDisc = -64. The statement on main is a Mathlib gramEntry matrix "
            "and a polynomial double-root equivalence, not this cleared integer matrix. "
            "proofs/mo-326021.lean is already a disproof of that main at the same 6-tuple."
        ),
    },
    {
        "id": "link1-codim2-infinity",
        "theorem": "Right2SolveChain.Link1.codim2_infinity_collapse",
        "kind": "degenerate_witness",
        "lts_id": "mo-326021",
        "lts_commit": RECHECK_COMMIT,
        "lts_file": "statements/mo-326021.lean",
        "lts_proof_file": "proofs/mo-326021.lean",
        "negates_exact_upstream_type": False,
        "upstream_status": "disproof_on_main",
        "statement_text_fixed": False,
        "summary": (
            "At (-1,-1,1,2,2,5/4) the local c3 and c2 vanish and c1 = 45/2, so the local "
            "polynomial has no nonzero root. This is a degeneracy witness for the repaired "
            "double-root criterion in this repository. It is not ¬ OMA.S_mo_326021.main."
        ),
    },
    {
        "id": "link1-codim2-zero",
        "theorem": "Right2SolveChain.Link1.codim2_zero_collapse",
        "kind": "degenerate_witness",
        "lts_id": "mo-326021",
        "lts_commit": RECHECK_COMMIT,
        "lts_file": "statements/mo-326021.lean",
        "lts_proof_file": "proofs/mo-326021.lean",
        "negates_exact_upstream_type": False,
        "upstream_status": "disproof_on_main",
        "statement_text_fixed": False,
        "summary": (
            "At (-1,-1,1,1/2,1/2,4/5) the local c1 and c2 vanish and c3 = 9/10, so the only "
            "root of the local polynomial is 0. Same relationship to the upstream statement as "
            "the infinity witness."
        ),
    },
    {
        "id": "link2-continuum",
        "theorem": "Right2SolveChain.Link2.qbw_continuum_refutation_all_q",
        "kind": "counterexample",
        "lts_id": "arxiv-2202.11520",
        "lts_commit": RECHECK_COMMIT,
        "lts_file": "statements/arxiv-2202.11520.lean",
        "lts_proof_file": "proofs/arxiv-2202.11520.lean",
        "negates_exact_upstream_type": False,
        "upstream_status": "disproof_on_main",
        "statement_text_fixed": False,
        "summary": (
            "For every integers p, r with r ≠ 0, p ≠ 0, and p ≠ r, an explicit traceless integer "
            "3×3 pair makes the cleared Frobenius excess strictly positive. That is a counterexample "
            "to the rational form of the CKOS inequality. It does not import the Mathlib statement, "
            "whose quantifiers are complex n×n matrices and q > 0. proofs/arxiv-2202.11520.lean is "
            "already a disproof of that statement at one q = 2 pair, with different matrices."
        ),
    },
    {
        "id": "link2-q2-witness",
        "theorem": "Right2SolveChain.Link2.qbw_q2_concrete_witness",
        "kind": "counterexample",
        "lts_id": "arxiv-2202.11520",
        "lts_commit": RECHECK_COMMIT,
        "lts_file": "statements/arxiv-2202.11520.lean",
        "lts_proof_file": "proofs/arxiv-2202.11520.lean",
        "negates_exact_upstream_type": False,
        "upstream_status": "disproof_on_main",
        "statement_text_fixed": False,
        "summary": (
            "Specializes the local family at p = 2, r = 1 and records excess 2784. "
            "The upstream disproof uses a different integer pair and the excess 106482 > 106480."
        ),
    },
    {
        "id": "link3-p4-local",
        "theorem": "Right2SolveChain.Link3.u3_strict_rep_forbids_p4",
        "kind": "statement_drift",
        "lts_id": "mo-45330",
        "lts_commit": RECHECK_COMMIT,
        "lts_file": "statements/mo-45330.lean",
        "lts_proof_file": "proofs/mo-45330.lean",
        "negates_exact_upstream_type": False,
        "upstream_status": "disproof_on_main",
        "statement_text_fixed": False,
        "summary": (
            "Proves there is no map Fin 4 → Fin 3 whose inequality graph is the path P4. "
            "OMA.S_mo_45330.main says an orthogonal representation in ℂ^d yields an orthogonal "
            "matrix representation in the same dimension. proofs/mo-45330.lean is already a "
            "disproof of that implication for P4. This theorem does not mention unitary matrices."
        ),
    },
    {
        "id": "link4-f3-antichain",
        "theorem": "Right2SolveChain.Link4.mo288872_isolated_entry_13_antichain",
        "kind": "counterexample",
        "lts_id": "mo-288872",
        "lts_commit": RECHECK_COMMIT,
        "lts_file": "statements/mo-288872.lean",
        "lts_proof_file": "proofs/mo-288872.lean",
        "negates_exact_upstream_type": False,
        "upstream_status": "disproof_on_main",
        "statement_text_fixed": False,
        "summary": (
            "On the shared 3×4 matrix over ℤ/3ℤ, the entry (1,2) is nonzero and every 2×2 "
            "permanent containing it vanishes, which is the local 13-element antichain mechanism. "
            "The upstream disproof proves ¬ main for that matrix. This theorem does not quantify "
            "over fields and does not use the upstream minorPermanent definition."
        ),
    },
    {
        "id": "link5-young-objection",
        "theorem": "Right2SolveChain.Link5.buggy_blocks_young_objection",
        "kind": "counterexample",
        "lts_id": "tools/proposal_vote.py",
        "lts_commit": RECHECK_COMMIT,
        "lts_file": "tools/proposal_vote.py",
        "lts_proof_file": "",
        "negates_exact_upstream_type": False,
        "upstream_status": "unfixed_on_main",
        "statement_text_fixed": False,
        "summary": (
            "In the local model, a user younger than 60 days with one merged pull request is "
            "rejected by qualifiesBuggy for an objection and accepted by qualifiesSpec. "
            "At a88cb2ed, qualifies still takes the age branch (line 153) before the "
            "not-strict branch (line 163). rule_text() still counts one merged pull request "
            "as enough for an objection."
        ),
    },
    {
        "id": "link5-young-maintainer",
        "theorem": "Right2SolveChain.Link5.buggy_blocks_young_maintainer",
        "kind": "counterexample",
        "lts_id": "tools/proposal_vote.py",
        "lts_commit": RECHECK_COMMIT,
        "lts_file": "tools/proposal_vote.py",
        "lts_proof_file": "",
        "negates_exact_upstream_type": False,
        "upstream_status": "unfixed_on_main",
        "statement_text_fixed": False,
        "summary": (
            "In the local model, a maintainer younger than 60 days is rejected by qualifiesBuggy "
            "and accepted by qualifiesSpec. At a88cb2ed the age branch still precedes the "
            "permission read (lines 153–161)."
        ),
    },
    {
        "id": "link6-hilbert-prop-vacuum",
        "theorem": "Right2SolveChain.Link6.record_prop_vacuum_universal",
        "kind": "vacuous_hypothesis",
        "lts_id": "wpc-hilbert-twelfth-problem",
        "lts_commit": RECHECK_COMMIT,
        "lts_file": "statements/wpc-hilbert-twelfth-problem.lean",
        "lts_proof_file": "proofs/wpc-hilbert-twelfth-problem.lean",
        "negates_exact_upstream_type": False,
        "upstream_status": "vacuous_solution_on_main",
        "statement_text_fixed": False,
        "summary": (
            "A record whose two mathematical fields are bare Prop is inhabited by True. "
            "The statement on main still uses isAnalyticOnDomain : Prop and "
            "specialValuesGenerateAllAbelianExtensions : Prop. The merged solution is "
            "⟨⟨fun z => z, True, True⟩, True.intro, True.intro⟩. The negation of main is false "
            "for that encoding; the gap is that the encoding does not state the analytic claim."
        ),
    },
    {
        "id": "link6-final-state-copy",
        "theorem": "Right2SolveChain.Link6.unconstrained_model_universal_refutation",
        "kind": "vacuous_hypothesis",
        "lts_id": "wpc-final-state-conjecture",
        "lts_commit": RECHECK_COMMIT,
        "lts_file": "statements/wpc-final-state-conjecture.lean",
        "lts_proof_file": "proofs/wpc-final-state-conjecture.lean",
        "negates_exact_upstream_type": False,
        "upstream_status": "disproof_on_main",
        "statement_text_fixed": False,
        "summary": (
            "Refutes a local record whose evolvesTo returns Nat, by the model that never evolves. "
            "The statement on main uses evolvesTo : Data → FinalState → Prop. Its disproof is the "
            "same unconstrained pattern, already merged. This theorem is not that negation."
        ),
    },
    {
        "id": "link6-bost-not-proved-here",
        "theorem": "",
        "kind": "statement_drift",
        "lts_id": "wp-bost-conjecture",
        "lts_commit": RECHECK_COMMIT,
        "lts_file": "statements/wp-bost-conjecture.lean",
        "lts_proof_file": "proofs/wp-bost-conjecture.lean",
        "negates_exact_upstream_type": False,
        "upstream_status": "disproof_on_main",
        "statement_text_fixed": False,
        "summary": (
            "No theorem in this repository proves ¬ OMA.S_wp_bost_conjecture.main. "
            "The earlier write-up grouped this id with the final-state record. The file on main "
            "is a separate disproof: a two-point model on which the assembly map in that "
            "formalization fails to be injective."
        ),
    },
    {
        "id": "link6-holyhedron-precedence",
        "theorem": "Right2SolveChain.Link6.holyhedron_precedence_bug_all_n",
        "kind": "statement_drift",
        "lts_id": "wp-what-is-the-lowest-number-of-faces-possible-for-a-holyhedron",
        "lts_commit": RECHECK_COMMIT,
        "lts_file": "statements/wp-what-is-the-lowest-number-of-faces-possible-for-a-holyhedron.lean",
        "lts_proof_file": "proofs/wp-what-is-the-lowest-number-of-faces-possible-for-a-holyhedron.lean",
        "negates_exact_upstream_type": False,
        "upstream_status": "disproof_on_main",
        "statement_text_fixed": False,
        "summary": (
            "Proves that for every n ≥ 3, (n - 1) + 1 % n ≠ 0 while ((n - 1) + 1) % n = 0. "
            "The statement on main still contains the clause `j + 1 % n`. The merged proof is a "
            "disproof of that formalization and says it does not answer the geometric question. "
            "This theorem is the precedence identity, not ¬ main."
        ),
    },
    {
        "id": "link6-mse-not-a-disproof",
        "theorem": "Right2SolveChain.Link6.choice_hypothesis_non_enforcement",
        "kind": "statement_drift",
        "lts_id": "mse-2014146",
        "lts_commit": RECHECK_COMMIT,
        "lts_file": "statements/mse-2014146.lean",
        "lts_proof_file": "proofs/mse-2014146.lean",
        "negates_exact_upstream_type": False,
        "upstream_status": "solution_on_main",
        "statement_text_fixed": False,
        "summary": (
            "Proves Q → ((∀ P, P ∨ ¬P) → Q) for an arbitrary proposition Q. "
            "OMA.S_mse_2014146.main says a Euclidean domain satisfying excluded middle is a UFD. "
            "proofs/mse-2014146.lean is a solution that uses the excluded-middle argument in "
            "the division and factorization steps. This theorem does not refute that statement."
        ),
    },
    {
        "id": "link6-circulant-row-sums",
        "theorem": "Right2SolveChain.Link6.circulant_every_row_sum_eq",
        "kind": "statement_drift",
        "lts_id": "mo-208955",
        "lts_commit": RECHECK_COMMIT,
        "lts_file": "statements/mo-208955.lean",
        "lts_proof_file": "proofs/mo-208955.lean",
        "negates_exact_upstream_type": False,
        "upstream_status": "solution_on_main",
        "statement_text_fixed": False,
        "summary": (
            "Proves that every row sum and, with circulant_every_col_sum_eq, every column sum "
            "of the local circulant equals ∑ a (j % n). The statement on main is the L2 operator "
            "norm identity ‖RowCirculant a‖ = ∑ a j. proofs/mo-208955.lean is a solution of that "
            "identity. These two theorems are not a proof or a disproof of it."
        ),
    },
    {
        "id": "link6-review-split-brain",
        "theorem": "Right2SolveChain.Link6.review_vote_buggy_creates_split_brain",
        "kind": "counterexample",
        "lts_id": "tools/review_vote.py",
        "lts_commit": RECHECK_COMMIT,
        "lts_file": "tools/review_vote.py",
        "lts_proof_file": "",
        "negates_exact_upstream_type": False,
        "upstream_status": "unfixed_on_main",
        "statement_text_fixed": False,
        "summary": (
            "The local transition recordFlagBuggy sets inFlagged on a checked state and leaves "
            "inChecked true. At a88cb2ed, apply_finding writes data[state][pid] for state "
            "flagged or known and does not remove an existing checked entry."
        ),
    },
]


def lts_block(row: dict[str, object]) -> str:
    if str(row["lts_file"]).endswith(".py"):
        return PYTHON_BLOCK
    if row["upstream_status"] == "solution_on_main" or row["theorem"] == "":
        return NOT_NEGATION
    return MATHLIB_BLOCK


def verdicts() -> dict[str, str]:
    path = ROOT / "results" / "lts_check_verdicts.json"
    if not path.is_file():
        return {}
    data = json.loads(path.read_text(encoding="utf-8"))
    if not isinstance(data, dict):
        raise SystemExit("results/lts_check_verdicts.json must be an object")
    return {str(k): str(v) for k, v in data.items()}


def annotate(rows: list[dict[str, object]]) -> list[dict[str, object]]:
    accepted = verdicts()
    out = []
    for row in rows:
        item = dict(row)
        vid = str(item["id"])
        ready = accepted.get(vid) == "accepted"
        item["lts_ready"] = ready
        item["lts_block"] = "Accepted by tools/check.sh; see results/lts_check_verdicts.json." if ready else lts_block(item)
        if ready and not (ROOT / "lts4331" / "proofs" / f"{vid}.lean").is_file():
            raise SystemExit(f"{vid} is marked accepted but lts4331/proofs/{vid}.lean is missing")
        out.append(item)
    return out


def markdown(rows: list[dict[str, object]], counts: dict[str, int], status_counts: dict[str, int]) -> str:
    ready = sum(1 for r in rows if r["lts_ready"])
    lines = [
        "# Refutations",
        "",
        "Each row is one claim this repository has treated as a refutation of a Left to Solve target.",
        "The local Lean theorem is named when there is one. `negates exact type` means the theorem",
        "is `¬ (type_of% @OMA.S_<id>.main)` for the statement file on the recorded commit.",
        "No row in this tree has that type.",
        "",
        f"Rechecked against `lefttosolve2/open-math-agents` `{RECHECK_COMMIT}` ({RECHECK_DATE}).",
        "Regenerate with `python scripts/build_refutation_catalog.py`.",
        "The marker script is `python scripts/recheck_lts_upstream.py <checkout>`.",
        "",
        f"Kind counts: " + ", ".join(f"`{k}` {counts[k]}" for k in sorted(counts)) + f". Total {len(rows)}.",
        "Upstream status counts: " + ", ".join(f"`{k}` {status_counts[k]}" for k in sorted(status_counts)) + ".",
        f"LTS-ready (`tools/check.sh` on Lean 4.33.1, importing the statement module): {ready}.",
        f"Not LTS-ready: {len(rows) - ready}.",
        "",
        PIN_NOTE,
        "",
        "| Id | Kind | LTS id | File | Upstream | Exact negation | LTS-ready |",
        "|---|---|---|---|---|---|---|",
    ]
    for r in rows:
        proof = f" `{r['lts_proof_file']}`" if r["lts_proof_file"] else ""
        lines.append(
            f"| `{r['id']}` | {r['kind']} | `{r['lts_id']}` | `{r['lts_file']}`{proof} | "
            f"{r['upstream_status']} | {str(r['negates_exact_upstream_type']).lower()} | "
            f"{str(r['lts_ready']).lower()} |"
        )
    lines.append("")
    lines.append("## Notes")
    lines.append("")
    for r in rows:
        thm = f"`{r['theorem']}`" if r["theorem"] else "(no local theorem)"
        lines.append(f"### `{r['id']}`")
        lines.append("")
        lines.append(f"Theorem: {thm}. Kind: `{r['kind']}`.")
        lines.append("")
        lines.append(str(r["summary"]))
        lines.append("")
        lines.append(str(r["lts_block"]))
        lines.append("")
    return "\n".join(lines)


def status_md(rows: list[dict[str, object]]) -> str:
    ready = [r for r in rows if r["lts_ready"]]
    lines = [
        "# Lean 4.33.1 LTS lane",
        "",
        "Toolchain pin, taken from the `wpc-hilbert-twelfth-problem` statement's description of",
        f"formal-conjectures `{FC_COMMIT}`: `leanprover/lean4:v4.33.1` (`lts4331/lean-toolchain`).",
        "",
        "An entry is ready when a file under `lts4331/proofs/` imports the LTS statement module",
        "(`OMAStatements.S_…` or `FormalConjectures.…`) and `results/lts_check_verdicts.json`",
        "records `accepted` from `tools/check.sh`.",
        "",
        f"Ready: {len(ready)}. Not ready: {len(rows) - len(ready)}.",
        "",
        "| Id | LTS id | Ready | Why |",
        "|---|---|---|---|",
    ]
    for r in rows:
        lines.append(
            f"| `{r['id']}` | `{r['lts_id']}` | {str(r['lts_ready']).lower()} | {r['lts_block']} |"
        )
    lines.append("")
    return "\n".join(lines)


def main() -> None:
    rows = annotate(ROWS)
    kinds = Counter(str(r["kind"]) for r in rows)
    statuses = Counter(str(r["upstream_status"]) for r in rows)
    allowed_kinds = {"counterexample", "vacuous_hypothesis", "degenerate_witness", "statement_drift"}
    unknown = set(kinds) - allowed_kinds
    if unknown:
        raise SystemExit(f"unknown kinds: {unknown}")
    payload = {
        "lts_repo": "lefttosolve2/open-math-agents",
        "lts_commit": RECHECK_COMMIT,
        "lts_commit_date": RECHECK_DATE,
        "formal_conjectures_commit": FC_COMMIT,
        "lts_lean_pin": "leanprover/lean4:v4.33.1",
        "count": len(rows),
        "by_kind": dict(sorted(kinds.items())),
        "by_upstream_status": dict(sorted(statuses.items())),
        "lts_ready": sum(1 for r in rows if r["lts_ready"]),
        "negates_exact_upstream_type": sum(1 for r in rows if r["negates_exact_upstream_type"]),
        "rows": rows,
    }
    (ROOT / "refutations.json").write_text(json.dumps(payload, indent=2) + "\n", encoding="utf-8")
    fields = [
        "id", "theorem", "kind", "lts_id", "lts_commit", "lts_file", "lts_proof_file",
        "negates_exact_upstream_type", "upstream_status", "statement_text_fixed",
        "lts_ready", "summary", "lts_block",
    ]
    with (ROOT / "refutations.csv").open("w", encoding="utf-8", newline="") as fh:
        writer = csv.DictWriter(fh, fieldnames=fields, extrasaction="ignore")
        writer.writeheader()
        for r in rows:
            writer.writerow(r)
    (ROOT / "REFUTATIONS.md").write_text(markdown(rows, dict(kinds), dict(statuses)), encoding="utf-8")
    lane = ROOT / "lts4331"
    lane.mkdir(exist_ok=True)
    (lane / "lean-toolchain").write_text("leanprover/lean4:v4.33.1\n", encoding="utf-8")
    (lane / "STATUS.md").write_text(status_md(rows), encoding="utf-8")
    readme = lane / "README.md"
    if not readme.is_file():
        readme.write_text(
            "# LTS 4.33.1 lane\n\n"
            "This directory pins the Lean version cited for the LTS checker.\n"
            "It contains no proof files. See `STATUS.md`.\n",
            encoding="utf-8",
        )
    print(
        f"refutations: {len(rows)} rows, kinds={dict(kinds)}, "
        f"lts_ready={payload['lts_ready']}, exact_negations={payload['negates_exact_upstream_type']}"
    )


if __name__ == "__main__":
    main()
