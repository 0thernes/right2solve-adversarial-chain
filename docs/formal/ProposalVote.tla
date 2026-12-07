--------------------------- MODULE ProposalVote ---------------------------
(* SPDX-License-Identifier: Apache-2.0
 * Copyright (c) 2026 Alexander Stephen Donahue
 *
 * Formal TLA+ state-machine model of lefttosolve2/open-math-agents
 * `tools/proposal_vote.py:146-171` (commit dc3db4bb, 2026-12-07).
 * Demonstrates both ordering defects at line 159 vs rule_text() lines 190-193.
 *)
EXTENDS Naturals

CONSTANTS MinAccountDays, MinMergedDays, MinFirstMergeDays

(* Upstream buggy predicate from proposal_vote.py:155-181 *)
QualifiesBuggy(isUser, isTrusted, acctDays, isMaintainer, strict, hasMerged, mergedDays, firstMergeDays) ==
    IF ~isUser THEN FALSE
    ELSE IF isTrusted THEN TRUE
    ELSE IF acctDays < MinAccountDays THEN FALSE
    ELSE IF isMaintainer THEN TRUE
    ELSE IF ~strict THEN hasMerged
    ELSE hasMerged /\ (mergedDays >= MinMergedDays) /\ (firstMergeDays >= MinFirstMergeDays)

(* Spec-faithful repaired predicate matching rule_text() lines 190-193 *)
QualifiesFixed(isUser, isTrusted, acctDays, isMaintainer, strict, hasMerged, mergedDays, firstMergeDays) ==
    IF ~isUser THEN FALSE
    ELSE IF isTrusted \/ isMaintainer THEN TRUE
    ELSE IF ~strict THEN hasMerged
    ELSE (acctDays >= MinAccountDays) /\ hasMerged
         /\ (mergedDays >= MinMergedDays) /\ (firstMergeDays >= MinFirstMergeDays)

(* Counterexample 1: young account with merged PR casting /object (strict = FALSE) *)
BuggyRejectsObjection ==
    ~QualifiesBuggy(TRUE, FALSE, 10, FALSE, FALSE, TRUE, 1, 1)
    /\ QualifiesFixed(TRUE, FALSE, 10, FALSE, FALSE, TRUE, 1, 1)

(* Counterexample 2: young account maintainer casting /confirm (strict = TRUE) *)
BuggyRejectsMaintainer ==
    ~QualifiesBuggy(TRUE, FALSE, 10, TRUE, TRUE, FALSE, 0, 0)
    /\ QualifiesFixed(TRUE, FALSE, 10, TRUE, TRUE, FALSE, 0, 0)

=============================================================================
