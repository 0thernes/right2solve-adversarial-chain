/-
SPDX-License-Identifier: Apache-2.0
Copyright (c) 2026 Alexander Stephen Donahue

Zero-sorry, zero-Classical.choice Solution discharging every signature in `Challenge.lean`.
-/
import Right2SolveChain

namespace Solution

open Right2SolveChain.Core
open Right2SolveChain.Link1
open Right2SolveChain.Link2
open Right2SolveChain.Link3
open Right2SolveChain.Link4
open Right2SolveChain.Link5
open Right2SolveChain.Link6
open Right2SolveChain.AdversarialTests

theorem link1_syzygy_and_codim2 :
    (∀ a b c d e f : Int, myDisc a b c d e f = gramDetCleared a b c d e f) ∧
    (gramDetClearedLTS 1 1 1 (-1) 2 2 = 0 ∧ gramDetCleared 1 1 1 (-1) 2 2 = -64) ∧
    (¬ HasNonzeroDoubleRootQ 0 0 45 ∧ ¬ HasNonzeroDoubleRootQ 9 0 0) :=
  ⟨murakami_yano_universal_syzygy,
   ⟨lts_duality_transposition_witness.1, lts_duality_transposition_witness.2.1⟩,
   ⟨adv_link1_degenerate_infty_has_no_double_root, adv_link1_degenerate_zero_has_no_double_root⟩⟩

theorem link2_qbw_complete_dichotomy :
    (∀ p r : Int, r ≠ 0 → p ≠ 0 → p ≠ r →
      mat3Tr (matAContinuum p r) = 0 ∧
      (r * r + p * p) * mat3FrobSq (matAContinuum p r) * mat3FrobSq (matBContinuum p r) <
        mat3FrobSq (mat3QComm p r (matAContinuum p r) (matBContinuum p r))) ∧
    (∀ a b c b00 b01 b10 b11 p r : Int,
      let A : Mat2 := fun i j => match i.val, j.val with | 0, 0 => a | 0, 1 => b | 1, 0 => c | _, _ => -a
      let B : Mat2 := fun i j => match i.val, j.val with | 0, 0 => b00 | 0, 1 => b01 | 1, 0 => b10 | _, _ => b11
      mat2FrobSq (mat2QComm p r A B) ≤ (r * r + p * p) * mat2FrobSq A * mat2FrobSq B) :=
  ⟨fun _ _ hr hp hne => qbw_continuum_refutation_all_q hr hp hne,
   qbw_dim2_universal_bound⟩

theorem link3_u3_rigidity_and_s4_ceiling :
    (¬ ∃ f : Fin 4 → Fin 3,
      ∀ i j : Fin 4, (i.val + 1 = j.val ∨ j.val + 1 = i.val) ↔ f i ≠ f j) ∧
    isStrictPathS4 p8WitnessS4 = true ∧
    countPathsBitmask 7 7 (16777215 - s4DerMask 0) = 0 ∧
    countPathsBitmask 7 9 (16777215 - s4DerMask 0) = 0 :=
  ⟨u3_strict_rep_forbids_p4,
   s4_p4_and_p8_realizable.2.2.1,
   s4_exact_path_census_and_p9_impossibility.2.2.2.2.2.2.1,
   s4_exact_path_census_and_p9_impossibility.2.2.2.2.2.2.2⟩

theorem link4_minor_poset_and_quantum_bridge :
    nzMod3 (matM 1 2) = true ∧
    (∀ u1 u2 : Fin 5, (u1.val ≠ 0 ∨ u2.val ≠ 0) → hessianDetMod5 u1 u2 ≠ 0) ∧
    stabCount 3 = 1080 :=
  ⟨mo288872_isolated_entry_13_antichain.1,
   alltop_two_ququint_hessian_nondegenerate.1,
   three_qubit_stabilizer_invariants.2.2.1⟩

theorem link5_governance_soundness :
    (∀ days : Nat, days < MIN_ACCOUNT_DAYS →
      let v : VoterProfile :=
        { isUser := true, isTrusted := false, accountDays := days,
          isMaintainer := false, hasMerged := true, mergedDays := 1, firstMergeDays := 0 }
      qualifiesBuggy v false = false ∧ qualifiesSpec v false = true) ∧
    (∀ v : VoterProfile, ∀ strict : Bool, qualifiesFixed v strict = qualifiesSpec v strict) :=
  ⟨buggy_blocks_young_objection, fixed_matches_spec⟩

theorem link6_formalization_collapse_metatheory :
    (∀ n : Nat, 3 ≤ n → ((n - 1) + 1 % n ≠ 0) ∧ (((n - 1) + 1) % n = 0)) ∧
    (∀ s : CommReviewState, reviewDisjoint s → reviewDisjoint (recordFlagFixed s)) :=
  ⟨holyhedron_precedence_bug_all_n, review_vote_fixed_preserves_disjointness⟩

end Solution
