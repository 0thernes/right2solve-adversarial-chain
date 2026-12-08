/-
SPDX-License-Identifier: Apache-2.0
Copyright (c) 2026 Alexander Stephen Donahue

Link 6: Formalization-Collapse Metatheory & `tools/review_vote.py:507-514` Soundness
(Zero Mathlib, Zero `Classical.choice`, strictly `[]`/`[propext, Quot.sound]` axioms).

Local metatheorems. They are not `¬ (type_of% @OMA.S_<id>.main)` and they do not import
LTS statement modules. The 2026-12-08 recheck of `lefttosolve2/open-math-agents` at
`a88cb2ed2c11a8486f985c6999cbbbd1bc364e9c` is recorded in `refutations.json`.
  1. `wpc-hilbert-twelfth-problem`: a record with free `Prop` fields is inhabited by `True`.
     The statement on main is still that shape, and `proofs/wpc-hilbert-twelfth-problem.lean`
     is the inhabitant `⟨⟨fun z => z, True, True⟩, True.intro, True.intro⟩`.
  2. `wpc-final-state-conjecture`: this file refutes a local copy whose evolution returns `Nat`.
     The statement on main uses `FinalState`. Its disproof is the unconstrained
     `evolvesTo := fun _ _ => False` model in `proofs/wpc-final-state-conjecture.lean`.
     This file does not prove `¬ OMA.S_wp_bost_conjecture.main`. That disproof is a separate
     two-point model already in `proofs/wp-bost-conjecture.lean`.
  3. Holyhedron precedence: for every `n ≥ 3`, `j + 1 % n` and `(j + 1) % n` differ at
     `j = n - 1`. The statement on main still contains the unparenthesized clause
     `j + 1 % n`. `proofs/wp-what-is-the-lowest-number-of-faces-possible-for-a-holyhedron.lean`
     is a disproof of that formalization. This theorem is only the parse fact.
  4. `mse-2014146`: `Q → ((∀ P, P ∨ ¬P) → Q)` does not mention Euclidean domains. The file
     `proofs/mse-2014146.lean` on main is a solution that uses the excluded-middle hypothesis
     in the Euclidean argument. This theorem is not a disproof of that statement.
  5. `mo-208955`: every row sum and every column sum of the local circulant equals `∑ a`.
     That is not the operator-norm claim `‖RowCirculant a‖ = ∑ a`, and it is not a disproof.
     `proofs/mo-208955.lean` on main is a solution of the norm statement.
  6. `tools/review_vote.py`: `apply_finding` still writes `flagged` or `known` without removing
     `checked` (rechecked at `a88cb2ed`, function `apply_finding`). The fixed transition in
     this file clears `inChecked`.
-/
import Right2SolveChain.Core

namespace Right2SolveChain.Link6

-- ============================================================================
-- 1. Record-Field Prop Vacuum (`wpc-hilbert-twelfth-problem`, PR #171287)
-- ============================================================================

structure FreePropRecord (K : Type) where
  witness : Nat
  isAnalyticOnDomain : Prop
  generatesAllAbelian : Prop

theorem record_prop_vacuum_universal (K : Type) :
    ∃ r : FreePropRecord K, r.isAnalyticOnDomain ∧ r.generatesAllAbelian :=
  ⟨⟨0, True, True⟩, True.intro, True.intro⟩

-- ============================================================================
-- 2. Unconstrained Model Refutation (`wpc-final-state-conjecture`, PR #204181)
-- ============================================================================

structure UnconstrainedModel where
  Data : Type
  isGeneric : Data → Prop
  isAsymptoticallyFlat : Data → Prop
  isVacuum : Data → Prop
  evolvesTo : Data → Nat → Prop

theorem unconstrained_model_universal_refutation :
    ¬ (∀ (M : UnconstrainedModel) (d : M.Data),
        M.isGeneric d ∧ M.isAsymptoticallyFlat d ∧ M.isVacuum d →
          ∃ s : Nat, M.evolvesTo d s) := by
  intro h
  have ⟨_, hs⟩ :=
    h ⟨Unit, fun _ => True, fun _ => True, fun _ => True, fun _ _ => False⟩ ()
      ⟨True.intro, True.intro, True.intro⟩
  exact hs

theorem valid_physical_model_inhabited :
    ∃ (M : UnconstrainedModel),
      (∃ d : M.Data, M.isGeneric d ∧ M.isAsymptoticallyFlat d ∧ M.isVacuum d) ∧
      (∀ d : M.Data, M.isGeneric d ∧ M.isAsymptoticallyFlat d ∧ M.isVacuum d →
        ∃ s : Nat, M.evolvesTo d s) :=
  ⟨⟨Unit, fun _ => True, fun _ => True, fun _ => True, fun _ s => s = 0⟩,
   ⟨(), True.intro, True.intro, True.intro⟩,
   fun _ _ => ⟨0, rfl⟩⟩

-- ============================================================================
-- 3. Operator-Precedence Collapse (`holyhedron`, PR #182329)
-- ============================================================================

theorem holyhedron_precedence_bug_all_n (n : Nat) (hn : 3 ≤ n) :
    let i : Nat := 0
    let j : Nat := n - 1
    (j + 1 % n ≠ i) ∧ ((j + 1) % n = i) := by
  dsimp
  have h1 : 1 % n = 1 := Nat.mod_eq_of_lt (by omega)
  constructor
  · rw [h1]; omega
  · have h2 : n - 1 + 1 = n := by omega
    rw [h2, Nat.mod_self]

-- ============================================================================
-- 4. Choice-Hypothesis Non-Enforcement (`mse-2014146`)
-- ============================================================================

theorem choice_hypothesis_non_enforcement (Q : Prop) :
    Q → ((∀ P : Prop, P ∨ ¬ P) → Q) :=
  fun hQ _ => hQ

-- ============================================================================
-- 5. General-Dimension Circulant Row & Column Sum Invariance (`mo-208955`)
-- ============================================================================

def sumRange : Nat → (Nat → Nat) → Nat
  | 0, _ => 0
  | m + 1, f => sumRange m f + f m

theorem sumRange_congr (m : Nat) (f g : Nat → Nat)
    (h : ∀ k, k < m → f k = g k) : sumRange m f = sumRange m g := by
  induction m with
  | zero => rfl
  | succ k ih =>
    simp only [sumRange]
    rw [ih (fun j hj => h j (by omega)), h k (by omega)]

theorem sumRange_shift_aux (m : Nat) (f : Nat → Nat) :
    sumRange m (fun j => f (j + 1)) + f 0 = f m + sumRange m f := by
  induction m with
  | zero => simp [sumRange]
  | succ k ih =>
    simp only [sumRange]
    omega

theorem sumRange_periodic_shift_one (n : Nat) (f : Nat → Nat) (hper : f n = f 0) :
    sumRange n (fun j => f (j + 1)) = sumRange n f := by
  have h := sumRange_shift_aux n f
  rw [hper] at h
  omega

theorem sumRange_periodic_shift (n : Nat) (f : Nat → Nat)
    (hper : ∀ k, f (k + n) = f k) (s : Nat) :
    sumRange n (fun j => f (j + s)) = sumRange n f := by
  induction s with
  | zero =>
    exact sumRange_congr n (fun j => f (j + 0)) f (fun k _ => by simp)
  | succ s ih =>
    have hstep : sumRange n (fun j => f (j + (s + 1))) =
        sumRange n (fun j => f ((j + 1) + s)) :=
      sumRange_congr n _ _ (fun k _ => by
        have : k + (s + 1) = (k + 1) + s := by omega
        rw [this])
    rw [hstep]
    have hp : f (n + s) = f (0 + s) := by
      have : n + s = s + n := by omega
      rw [this, hper s, Nat.zero_add]
    rw [sumRange_periodic_shift_one n (fun j => f (j + s)) hp, ih]

theorem sumRange_reverse (m : Nat) (f : Nat → Nat) :
    sumRange m (fun j => f (m - 1 - j)) = sumRange m f := by
  induction m generalizing f with
  | zero => rfl
  | succ k ih =>
    have hsplit : sumRange (k + 1) (fun j => f (k - j)) =
        sumRange k (fun j => f (k - j)) + f 0 := by
      simp [sumRange]
    have hshift : sumRange k (fun j => f (k - j)) =
        sumRange k (fun j => f ((k - 1 - j) + 1)) :=
      sumRange_congr k _ _ (fun j hj => by
        have : k - j = (k - 1 - j) + 1 := by omega
        rw [this])
    have hrev := ih (fun t => f (t + 1))
    have haux := sumRange_shift_aux k f
    have hgoal : sumRange (k + 1) (fun j => f (k + 1 - 1 - j)) =
        sumRange (k + 1) (fun j => f (k - j)) :=
      sumRange_congr (k + 1) _ _ (fun j _ => by
        have : k + 1 - 1 - j = k - j := by omega
        rw [this])
    rw [hgoal, hsplit, hshift, hrev]
    simp only [sumRange]
    omega

/-- Row-circulant entry `C(a)_{i,j} = a((j + n - i % n) % n)` for nonnegative integer vector `a`. -/
def circEntry (n : Nat) (a : Nat → Nat) (i j : Nat) : Nat :=
  a ((j + (n - i % n)) % n)

theorem circulant_every_row_sum_eq (n : Nat) (_hn : 0 < n) (a : Nat → Nat) (i : Nat) :
    sumRange n (fun j => circEntry n a i j) = sumRange n (fun j => a (j % n)) := by
  have hper : ∀ k, a ((k + n) % n) = a (k % n) := fun k => by
    rw [Nat.add_mod_right]
  exact sumRange_periodic_shift n (fun k => a (k % n)) hper (n - i % n)

theorem circulant_every_col_sum_eq (n : Nat) (_hn : 0 < n) (a : Nat → Nat) (j : Nat) :
    sumRange n (fun i => circEntry n a i j) = sumRange n (fun k => a (k % n)) := by
  have hcongr : sumRange n (fun i => circEntry n a i j) =
      sumRange n (fun i => a (((n - 1 - i) + (j + 1)) % n)) := by
    refine sumRange_congr n _ _ (fun i hi => ?_)
    unfold circEntry
    have hmod : i % n = i := Nat.mod_eq_of_lt hi
    rw [hmod]
    have heq : j + (n - i) = (n - 1 - i) + (j + 1) := by omega
    rw [heq]
  rw [hcongr]
  have hrev := sumRange_reverse n (fun t => a ((t + (j + 1)) % n))
  rw [hrev]
  have hper : ∀ k, a ((k + n) % n) = a (k % n) := fun k => by
    rw [Nat.add_mod_right]
  exact sumRange_periodic_shift n (fun k => a (k % n)) hper (j + 1)

-- ============================================================================
-- 6. `tools/review_vote.py:507-514` Split-Brain State Machine
-- ============================================================================

structure CommReviewState where
  inChecked : Bool
  inFlagged : Bool
  inKnown : Bool
  deriving DecidableEq, Repr

/-- Exact model of `tools/review_vote.py:507-514`: writes `flagged` without clearing `checked`. -/
def recordFlagBuggy (s : CommReviewState) : CommReviewState :=
  if s.inFlagged || s.inKnown then s
  else { s with inFlagged := true }

/-- Repaired transition: clears `checked` when recording `flagged`. -/
def recordFlagFixed (s : CommReviewState) : CommReviewState :=
  if s.inFlagged || s.inKnown then s
  else { inChecked := false, inFlagged := true, inKnown := false }

def reviewDisjoint (s : CommReviewState) : Prop :=
  ¬ (s.inChecked = true ∧ (s.inFlagged = true ∨ s.inKnown = true))

theorem review_vote_buggy_creates_split_brain :
    let s0 : CommReviewState := { inChecked := true, inFlagged := false, inKnown := false }
    (recordFlagBuggy s0).inChecked = true ∧ (recordFlagBuggy s0).inFlagged = true := by
  decide

theorem review_vote_fixed_preserves_disjointness (s : CommReviewState)
    (h : reviewDisjoint s) : reviewDisjoint (recordFlagFixed s) := by
  cases s with
  | mk c f k =>
    cases c <;> cases f <;> cases k <;> simp [recordFlagFixed, reviewDisjoint] at h ⊢

end Right2SolveChain.Link6
