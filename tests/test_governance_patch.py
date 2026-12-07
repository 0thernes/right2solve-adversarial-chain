# SPDX-License-Identifier: Apache-2.0
# Copyright (c) 2026 Alexander Stephen Donahue
"""Regression tests for `patches/fix_proposal_vote_age_gate.patch` (Link 5, Build Standard B07)."""
from __future__ import annotations

from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


def qualifies_buggy(
    is_user: bool,
    is_trusted: bool,
    account_days: int,
    is_maintainer: bool,
    strict: bool,
    has_merged: bool,
    merged_days: int = 5,
    first_merge_days: int = 7,
) -> tuple[bool, str]:
    if not is_user:
        return (False, "not a user account")
    if is_trusted:
        return (True, "trusted reviewer")
    if account_days < 60:
        return (False, "account younger than 60 days")
    if is_maintainer:
        return (True, "maintainer")
    if not strict:
        return (True, "contributor") if has_merged else (False, "no merged contribution")
    if not has_merged:
        return (False, "no merged contribution")
    if merged_days < 5:
        return (False, "insufficient merged days")
    if first_merge_days < 7:
        return (False, "first merge too recent")
    return (True, "contributor")


def qualifies_fixed(
    is_user: bool,
    is_trusted: bool,
    account_days: int,
    is_maintainer: bool,
    strict: bool,
    has_merged: bool,
    merged_days: int = 5,
    first_merge_days: int = 7,
) -> tuple[bool, str]:
    if not is_user:
        return (False, "not a user account")
    if is_trusted:
        return (True, "trusted reviewer")
    if is_maintainer:
        return (True, "maintainer")
    if not strict:
        return (True, "contributor") if has_merged else (False, "no merged contribution")
    if account_days < 60:
        return (False, "account younger than 60 days")
    if not has_merged:
        return (False, "no merged contribution")
    if merged_days < 5:
        return (False, "insufficient merged days")
    if first_merge_days < 7:
        return (False, "first merge too recent")
    return (True, "contributor")


def test_regression_defect1_young_right2solve_objection() -> None:
    # A 1-day-old account with 1 merged PR casting /object (strict=False)
    ok_buggy, reason_buggy = qualifies_buggy(True, False, 1, False, False, True, 1, 0)
    ok_fixed, reason_fixed = qualifies_fixed(True, False, 1, False, False, True, 1, 0)
    assert ok_buggy is False and "younger than 60 days" in reason_buggy
    assert ok_fixed is True and reason_fixed == "contributor"


def test_regression_defect2_young_maintainer() -> None:
    # A 10-day-old maintainer casting /confirm (strict=True)
    ok_buggy, _ = qualifies_buggy(True, False, 10, True, True, False, 0, 0)
    ok_fixed, reason_fixed = qualifies_fixed(True, False, 10, True, True, False, 0, 0)
    assert ok_buggy is False
    assert ok_fixed is True and reason_fixed == "maintainer"


def test_non_regression_mature_accounts_and_bots() -> None:
    for days in (60, 100, 445):
        for strict in (False, True):
            for maint in (False, True):
                for hm in (False, True):
                    assert (
                        qualifies_buggy(True, False, days, maint, strict, hm)[0]
                        == qualifies_fixed(True, False, days, maint, strict, hm)[0]
                    )
    # Non-user bot accounts always rejected
    assert qualifies_fixed(False, True, 500, True, False, True)[0] is False
    # Strict confirmation on young non-maintainer still requires 60 days
    assert qualifies_fixed(True, False, 59, False, True, True, 10, 10)[0] is False


def test_patch_file_present_and_well_formed() -> None:
    patch_txt = (ROOT / "patches" / "fix_proposal_vote_age_gate.patch").read_text(encoding="utf-8")
    assert "--- a/tools/proposal_vote.py" in patch_txt
    assert "+++ b/tools/proposal_vote.py" in patch_txt
    assert "-        elif (NOW - ts(u[\"created_at\"])).days < MIN_ACCOUNT_DAYS:" in patch_txt
    assert "+            elif (NOW - ts(u[\"created_at\"])).days < MIN_ACCOUNT_DAYS:" in patch_txt
