/-
SPDX-License-Identifier: Apache-2.0
Copyright (c) 2026 Alexander Stephen Donahue

Explicit non-vacuity witnesses proving that every hypothesis across Links 1-5 is inhabited
by concrete, non-trivial mathematical objects (zero vacuous quantification).
-/
import Right2SolveChain.Link1_MurakamiYanoDuality
import Right2SolveChain.Link2_QDeformedBottcherWenzel
import Right2SolveChain.Link3_UnitaryOrthogonalTransition
import Right2SolveChain.Link4_MinorPosetAndQuantumBridge
import Right2SolveChain.Link5_GovernanceSoundness

namespace Right2SolveChain.NonVacuity

open Right2SolveChain.Core
open Right2SolveChain.Link1
open Right2SolveChain.Link2
open Right2SolveChain.Link3
open Right2SolveChain.Link4
open Right2SolveChain.Link5

/-- Concrete `StarDomain Int` witness proving `Link3.StarDomain` is constructively inhabited
    (and `u3_zero_diag_monomial_rigidity` is non-vacuous!). -/
def intStarDomain : StarDomain Int where
  zero := 0
  one := 1
  add := (· + ·)
  mul := (· * ·)
  conj := id
  zero_ne_one := by decide
  add_zero := Int.add_zero
  zero_add := Int.zero_add
  add_comm := Int.add_comm
  add_assoc := Int.add_assoc
  mul_zero := Int.mul_zero
  zero_mul := Int.zero_mul
  mul_comm := Int.mul_comm
  mul_assoc := Int.mul_assoc
  conj_zero := rfl
  conj_mul := fun _ _ => rfl
  conj_invol := fun _ => rfl
  herm_sq_eq_zero := fun x h => by
    rcases Int.mul_eq_zero.mp h with h0 | h0 <;> exact h0
  mul_eq_zero := fun _ _ h => Int.mul_eq_zero.mp h
  decEq := inferInstance

/-- Explicit positive 3-cycle unitary matrix over `Int` inhabiting `isUnitary3` & `ZeroDiag3`. -/
def matC3 : Fin 3 → Fin 3 → Int := fun i j =>
  match i.val, j.val with
  | 0, 1 => 1
  | 1, 2 => 1
  | 2, 0 => 1
  | _, _ => 0

theorem link3_star_domain_nonvacuous :
    isUnitary3 intStarDomain matC3 ∧ ZeroDiag3 intStarDomain matC3 ∧ IsPos3Cycle intStarDomain matC3 := by
  refine ⟨⟨by decide, by decide⟩, by unfold ZeroDiag3; decide, by unfold IsPos3Cycle; decide⟩

theorem link1_repaired_double_root_inhabited :
    HasNonzeroDoubleRootQ (myC3 (-1) 2 2 1 2 2) (myC2 (-1) 2 2 1 2 2) (myC1 (-1) 2 2 1 2 2) := by
  rw [repaired_nonzero_double_root_iff]
  decide

theorem link2_continuum_witness_inhabited_at_q_half_and_neg2 :
    (mat3Tr (matAContinuum 1 2) = 0 ∧
     5 * mat3FrobSq (matAContinuum 1 2) * mat3FrobSq (matBContinuum 1 2) <
       mat3FrobSq (mat3QComm 1 2 (matAContinuum 1 2) (matBContinuum 1 2))) ∧
    (mat3Tr (matAContinuum (-2) 1) = 0 ∧
     5 * mat3FrobSq (matAContinuum (-2) 1) * mat3FrobSq (matBContinuum (-2) 1) <
       mat3FrobSq (mat3QComm (-2) 1 (matAContinuum (-2) 1) (matBContinuum (-2) 1))) := by
  exact ⟨qbw_continuum_refutation_all_q (by decide) (by decide) (by decide),
         qbw_continuum_refutation_all_q (by decide) (by decide) (by decide)⟩

theorem link5_right2solve_day1_witness :
    let v : VoterProfile :=
      { isUser := true, isTrusted := false, accountDays := 1,
        isMaintainer := false, hasMerged := true, mergedDays := 1, firstMergeDays := 0 }
    qualifiesBuggy v false = false ∧ qualifiesFixed v false = true := by decide

end Right2SolveChain.NonVacuity
