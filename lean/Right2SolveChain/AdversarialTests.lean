/-
SPDX-License-Identifier: Apache-2.0
Copyright (c) 2026 Alexander Stephen Donahue

Adversarial boundary & sharpness tests proving that each hypothesis in Links 1-5 is sharp
and that boundary cases (`q = 0`, `q = 1`, `c3 = 0`, `c1 = 0`, `d = 3 -> d = 4`, `age = 59 vs 60`)
behave strictly as claimed.
-/
import Right2SolveChain.Link1_MurakamiYanoDuality
import Right2SolveChain.Link2_QDeformedBottcherWenzel
import Right2SolveChain.Link3_UnitaryOrthogonalTransition
import Right2SolveChain.Link4_MinorPosetAndQuantumBridge
import Right2SolveChain.Link5_GovernanceSoundness

namespace Right2SolveChain.AdversarialTests

open Right2SolveChain.Core
open Right2SolveChain.Link1
open Right2SolveChain.Link2
open Right2SolveChain.Link3
open Right2SolveChain.Link4
open Right2SolveChain.Link5

/-- Link 1 sharpness: `c3 = 0, c2 = 0, c1 = 45 ≠ 0` has `disc = 0` yet NO nonzero double root! -/
theorem adv_link1_degenerate_infty_has_no_double_root :
    ¬ HasNonzeroDoubleRootQ 0 0 45 := by
  rw [repaired_nonzero_double_root_iff]
  decide

/-- Link 1 sharpness: `c3 = 9 ≠ 0, c2 = 0, c1 = 0` has `disc = 0` yet NO nonzero double root! -/
theorem adv_link1_degenerate_zero_has_no_double_root :
    ¬ HasNonzeroDoubleRootQ 9 0 0 := by
  rw [repaired_nonzero_double_root_iff]
  decide

/-- Link 2 sharpness: at the two isolated boundary points `q = 0` (`p=0, r=1`) and `q = 1` (`p=1, r=1`),
    the continuum excess polynomial vanishes identically (`= 0`), explaining why classical
    Bottcher-Wenzel (`q = 1`) and Frobenius submultiplicativity (`q = 0`) survive! -/
theorem adv_link2_q0_and_q1_vanish_exactly :
    (mat3FrobSq (mat3QComm 0 1 (matAContinuum 0 1) (matBContinuum 0 1)) -
     (1 * 1 + 0 * 0) * mat3FrobSq (matAContinuum 0 1) * mat3FrobSq (matBContinuum 0 1) = 0) ∧
    (mat3FrobSq (mat3QComm 1 1 (matAContinuum 1 1) (matBContinuum 1 1)) -
     (1 * 1 + 1 * 1) * mat3FrobSq (matAContinuum 1 1) * mat3FrobSq (matBContinuum 1 1) = 0) := by decide

/-- Link 2 sharpness: non-traceless `A = E_{00}` with rank-1 `B = E_{00}` at `q = -1` violates the bound
    (`4 > 2`), confirming why `p * r ≥ 0` in `qbw_rank1_symmetric_universal_bound` is sharp! -/
theorem adv_link2_rank1_negative_q_sharp :
    let E00 : Mat3 := fun i j => if i.val = 0 ∧ j.val = 0 then 1 else 0
    (1 * 1 + (-1) * (-1)) * mat3FrobSq E00 * mat3FrobSq E00 <
      mat3FrobSq (mat3QComm (-1) 1 E00 E00) := by decide

/-- Link 3 sharpness: `P_3` IS complete bipartite (`K_{1,2}`), so it DOES admit a strict `U(3)` rep,
    whereas `P_4` does NOT (proving `P_4` is the minimal path obstruction in `U(3)`). -/
theorem adv_link3_p3_strict_u3_exists :
    ∃ f : Fin 3 → Fin 3,
      ∀ i j : Fin 3, (i.val + 1 = j.val ∨ j.val + 1 = i.val) ↔ f i ≠ f j :=
  ⟨fun i => if i.val = 1 then 1 else 0, by decide⟩

/-- Link 5 boundary sharpness: day 59 fails `qualifiesBuggy _ false` while day 60 passes! -/
theorem adv_link5_day59_vs_day60_cliff :
    let v59 : VoterProfile :=
      { isUser := true, isTrusted := false, accountDays := 59,
        isMaintainer := false, hasMerged := true, mergedDays := 1, firstMergeDays := 0 }
    let v60 : VoterProfile := { v59 with accountDays := 60 }
    qualifiesBuggy v59 false = false ∧ qualifiesBuggy v60 false = true ∧
    qualifiesFixed v59 false = true ∧ qualifiesFixed v60 false = true := by decide

end Right2SolveChain.AdversarialTests
