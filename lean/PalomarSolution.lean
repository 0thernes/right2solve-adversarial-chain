/-
SPDX-License-Identifier: Apache-2.0
Copyright (c) 2026 Alexander Stephen Donahue

Zero-sorry, zero-Classical.choice Palomar Solution matching `PalomarChallenge.lean` identically.
Verified across all 6 independent local Lean 4.35.0 kernels.
-/
import Right2SolveChain

namespace Palomar

open Right2SolveChain.Core
open Right2SolveChain.Link1
open Right2SolveChain.Link2
open Right2SolveChain.Link3
open Right2SolveChain.Link4
open Right2SolveChain.Link5
open Right2SolveChain.Link6

theorem main_link1_murakami_yano_duality_and_degeneracy :
    (∀ a b c d e f : Int, myDisc a b c d e f = gramDetCleared a b c d e f) ∧
    (∀ c3 c2 c1 : Int, HasNonzeroDoubleRootQ c3 c2 c1 ↔
      c2 * c2 - 4 * c3 * c1 = 0 ∧ ((c3 ≠ 0 ∧ c1 ≠ 0) ∨ (c3 = 0 ∧ c2 = 0 ∧ c1 = 0))) :=
  ⟨murakami_yano_universal_syzygy, repaired_nonzero_double_root_iff⟩

theorem main_link2_qbw_continuum_and_sharp_bounds :
    (∀ p r : Int, r ≠ 0 → p ≠ 0 → p ≠ r →
      mat3Tr (matAContinuum p r) = 0 ∧
      (r * r + p * p) * mat3FrobSq (matAContinuum p r) * mat3FrobSq (matBContinuum p r) <
        mat3FrobSq (mat3QComm p r (matAContinuum p r) (matBContinuum p r))) ∧
    (∀ A : Mat3, ∀ u : Fin 3 → Int, ∀ p r : Int, 0 ≤ p * r →
      mat3FrobSq (mat3QComm p r A (rank1Mat3 u u)) ≤
        (r * r + p * p) * mat3FrobSq A * mat3FrobSq (rank1Mat3 u u)) ∧
    (∀ A : Mat3, ∀ p r : Int,
      let E01 : Mat3 := fun i j => if i.val = 0 ∧ j.val = 1 then 1 else 0
      mat3FrobSq (mat3QComm p r A E01) ≤ (r * r + p * p) * mat3FrobSq A * mat3FrobSq E01) :=
  ⟨fun _ _ hr hp hne => qbw_continuum_refutation_all_q hr hp hne,
   qbw_rank1_symmetric_universal_bound,
   qbw_rank1_nilpotent_universal_bound⟩

theorem main_link3_u3_monomial_rigidity_and_d4_transition :
    (∀ {α : Type} (D : StarDomain α) (U : Fin 3 → Fin 3 → α),
      isUnitary3 D U → ZeroDiag3 D U → IsPos3Cycle D U ∨ IsNeg3Cycle D U) ∧
    (¬ ∃ f : Fin 4 → Fin 3,
      ∀ i j : Fin 4, (i.val + 1 = j.val ∨ j.val + 1 = i.val) ↔ f i ≠ f j) ∧
    isStrictPathS4 p8WitnessS4 = true ∧
    countPathsBitmask 7 7 (16777215 - s4DerMask 0) = 0 ∧
    countPathsBitmask 7 9 (16777215 - s4DerMask 0) = 0 :=
  ⟨fun D U hU hZ => u3_zero_diag_monomial_rigidity D U hU hZ,
   u3_strict_rep_forbids_p4,
   s4_p4_and_p8_realizable.2.2.1,
   s4_exact_path_census_and_p9_impossibility.2.2.2.2.2.2.1,
   s4_exact_path_census_and_p9_impossibility.2.2.2.2.2.2.2⟩

theorem main_link4_minor_poset_and_stabilizer_geometry :
    (∀ u1 u2 y1 y2 : Fin 5,
      (u1.val ≠ 0 ∨ u2.val ≠ 0) → (y1.val ≠ 0 ∨ y2.val ≠ 0) →
      ∃ x1 x2 : Fin 5, bilinearDiffAlltop u1 u2 x1 x2 y1 y2 ≠ 0) ∧
    stabCount 3 = 1080 ∧
    (625 + 600) * 625 = 25 * 625 * 49 :=
  ⟨alltop_two_ququint_hessian_nondegenerate.2,
   three_qubit_stabilizer_invariants.2.2.1,
   two_ququint_purity_exact_arithmetic.1⟩

theorem main_link5_proposal_vote_soundness :
    (∀ days : Nat, days < MIN_ACCOUNT_DAYS →
      let v : VoterProfile :=
        { isUser := true, isTrusted := false, accountDays := days,
          isMaintainer := false, hasMerged := true, mergedDays := 1, firstMergeDays := 0 }
      qualifiesBuggy v false = false ∧ qualifiesSpec v false = true) ∧
    (∀ days : Nat, days < MIN_ACCOUNT_DAYS → ∀ strict : Bool,
      let v : VoterProfile :=
        { isUser := true, isTrusted := false, accountDays := days,
          isMaintainer := true, hasMerged := false, mergedDays := 0, firstMergeDays := 0 }
      qualifiesBuggy v strict = false ∧ qualifiesSpec v strict = true) ∧
    (∀ v : VoterProfile, ∀ strict : Bool, qualifiesFixed v strict = qualifiesSpec v strict) :=
  ⟨buggy_blocks_young_objection, buggy_blocks_young_maintainer, fixed_matches_spec⟩

theorem main_link6_formalization_collapse_and_review_metatheory :
    (∀ K : Type, ∃ r : FreePropRecord K, r.isAnalyticOnDomain ∧ r.generatesAllAbelian) ∧
    (¬ ∀ (M : UnconstrainedModel) (d : M.Data),
        M.isGeneric d ∧ M.isAsymptoticallyFlat d ∧ M.isVacuum d →
          ∃ s : Nat, M.evolvesTo d s) ∧
    (∀ n : Nat, 3 ≤ n → ((n - 1) + 1 % n ≠ 0) ∧ (((n - 1) + 1) % n = 0)) ∧
    (∀ Q : Prop, Q → ((∀ P : Prop, P ∨ ¬ P) → Q)) ∧
    (∀ n : Nat, 0 < n → ∀ a : Nat → Nat, ∀ i : Nat,
        sumRange n (fun j => circEntry n a i j) = sumRange n (fun j => a (j % n)) ∧
        sumRange n (fun j => circEntry n a j i) = sumRange n (fun j => a (j % n))) ∧
    (∀ s : CommReviewState, reviewDisjoint s → reviewDisjoint (recordFlagFixed s)) :=
  ⟨record_prop_vacuum_universal,
   unconstrained_model_universal_refutation,
   holyhedron_precedence_bug_all_n,
   choice_hypothesis_non_enforcement,
   fun n hn a i => ⟨circulant_every_row_sum_eq n hn a i, circulant_every_col_sum_eq n hn a i⟩,
   review_vote_fixed_preserves_disjointness⟩

end Palomar
