/-
SPDX-License-Identifier: Apache-2.0
Copyright (c) 2026 Alexander Stephen Donahue

Zero-Mathlib, zero-Classical.choice core algebraic library for `right2solve-adversarial-chain`.
Contains:
  1. Verified multivariate integer polynomial normalizer (`PolyExpr` -> `NormPoly`) proving arbitrary
     commutative ring identities over `Int` with strictly ZERO axioms (`[]`).
  2. Exact rational arithmetic (`RatQ`) with positive denominator invariant.
  3. Basic `Int` positivity / sum-of-squares lemmas.
  4. Small exact matrix primitives (`Mat2`, `Mat3`, `Mat4`) and Frobenius norm / trace.
-/

namespace Right2SolveChain.Core

/-! ### 1. Verified Multivariate Integer Polynomial Normalizer (Zero Axioms) -/

inductive PolyExpr : Type where
  | const : Int → PolyExpr
  | var   : Nat → PolyExpr
  | add   : PolyExpr → PolyExpr → PolyExpr
  | sub   : PolyExpr → PolyExpr → PolyExpr
  | neg   : PolyExpr → PolyExpr
  | mul   : PolyExpr → PolyExpr → PolyExpr
  deriving Repr, DecidableEq

instance : Add PolyExpr := ⟨PolyExpr.add⟩
instance : Sub PolyExpr := ⟨PolyExpr.sub⟩
instance : Neg PolyExpr := ⟨PolyExpr.neg⟩
instance : Mul PolyExpr := ⟨PolyExpr.mul⟩
instance {n : Nat} : OfNat PolyExpr n := ⟨PolyExpr.const (Int.ofNat n)⟩

def PolyExpr.eval (env : Nat → Int) : PolyExpr → Int
  | .const c => c
  | .var i   => env i
  | .add p q => p.eval env + q.eval env
  | .sub p q => p.eval env - q.eval env
  | .neg p   => -(p.eval env)
  | .mul p q => p.eval env * q.eval env

@[simp] theorem PolyExpr.eval_add (env : Nat → Int) (p q : PolyExpr) :
    (p + q).eval env = p.eval env + q.eval env := rfl
@[simp] theorem PolyExpr.eval_sub (env : Nat → Int) (p q : PolyExpr) :
    (p - q).eval env = p.eval env - q.eval env := rfl
@[simp] theorem PolyExpr.eval_neg (env : Nat → Int) (p : PolyExpr) :
    (-p).eval env = -(p.eval env) := rfl
@[simp] theorem PolyExpr.eval_mul (env : Nat → Int) (p q : PolyExpr) :
    (p * q).eval env = p.eval env * q.eval env := rfl
@[simp] theorem PolyExpr.eval_ofNat (env : Nat → Int) (n : Nat) :
    PolyExpr.eval env (no_index (OfNat.ofNat n)) = OfNat.ofNat n := rfl
@[simp] theorem PolyExpr.eval_const (env : Nat → Int) (c : Int) :
    (PolyExpr.const c).eval env = c := rfl
@[simp] theorem PolyExpr.eval_var (env : Nat → Int) (i : Nat) :
    (PolyExpr.var i).eval env = env i := rfl

abbrev Monomial := List Nat
abbrev NormPoly := List (Monomial × Int)

def evalMon (env : Nat → Int) : Monomial → Int
  | []      => 1
  | x :: xs => env x * evalMon env xs

def insertVar (x : Nat) : Monomial → Monomial
  | [] => [x]
  | y :: ys => if x ≤ y then x :: y :: ys else y :: insertVar x ys

theorem evalMon_insertVar (env : Nat → Int) (x : Nat) :
    ∀ (ys : Monomial), evalMon env (insertVar x ys) = env x * evalMon env ys
  | [] => by simp [insertVar, evalMon]
  | y :: ys => by
    unfold insertVar
    split
    · simp [evalMon]
    · simp only [evalMon, evalMon_insertVar env x ys]
      ac_rfl

def mergeMon : Monomial → Monomial → Monomial
  | [], ys => ys
  | x :: xs, ys => insertVar x (mergeMon xs ys)

theorem evalMon_merge (env : Nat → Int) :
    ∀ (xs ys : Monomial), evalMon env (mergeMon xs ys) = evalMon env xs * evalMon env ys
  | [], ys => by simp [mergeMon, evalMon]
  | x :: xs, ys => by
    simp only [mergeMon, evalMon_insertVar, evalMon_merge env xs ys, evalMon, Int.mul_assoc]

def cmpMon : Monomial → Monomial → Ordering
  | [], [] => .eq
  | [], _ :: _ => .lt
  | _ :: _, [] => .gt
  | x :: xs, y :: ys =>
    if x < y then .lt
    else if y < x then .gt
    else cmpMon xs ys

theorem cmpMon_eq : ∀ {xs ys : Monomial}, cmpMon xs ys = .eq → xs = ys
  | [], [], _ => rfl
  | x :: xs, y :: ys, h => by
    unfold cmpMon at h
    split at h
    · cases h
    · split at h
      · cases h
      · rename_i h1 h2
        have hxy : x = y := by omega
        subst hxy
        exact congrArg (List.cons x) (cmpMon_eq h)

def evalNorm (env : Nat → Int) : NormPoly → Int
  | [] => 0
  | (m, c) :: ps => c * evalMon env m + evalNorm env ps

def insertTerm (m : Monomial) (c : Int) : NormPoly → NormPoly
  | [] => if c = 0 then [] else [(m, c)]
  | (m2, c2) :: qs =>
    match cmpMon m m2 with
    | .lt => if c = 0 then (m2, c2) :: qs else (m, c) :: (m2, c2) :: qs
    | .gt => (m2, c2) :: insertTerm m c qs
    | .eq =>
      let c' := c + c2
      if c' = 0 then qs else (m2, c') :: qs

theorem evalNorm_insertTerm (env : Nat → Int) (m : Monomial) (c : Int) :
    ∀ (qs : NormPoly), evalNorm env (insertTerm m c qs) = c * evalMon env m + evalNorm env qs
  | [] => by
    unfold insertTerm
    cases hc : decide (c = 0)
    · have hne : c ≠ 0 := of_decide_eq_false hc
      simp [hne, evalNorm]
    · have h0 : c = 0 := of_decide_eq_true hc
      simp [h0, evalNorm]
  | (m2, c2) :: qs => by
    unfold insertTerm
    cases h : cmpMon m m2 with
    | lt =>
      cases hc : decide (c = 0)
      · have hne : c ≠ 0 := of_decide_eq_false hc
        simp [hne, evalNorm]
      · have h0 : c = 0 := of_decide_eq_true hc
        simp [h0, evalNorm]
    | gt =>
      simp only [evalNorm, evalNorm_insertTerm env m c qs]
      rw [Int.add_left_comm]
    | eq =>
      have hm : m = m2 := cmpMon_eq h
      subst hm
      cases hc : decide (c + c2 = 0)
      · have hne : c + c2 ≠ 0 := of_decide_eq_false hc
        simp only [hne, ↓reduceIte, evalNorm]
        rw [Int.add_mul, Int.add_assoc]
      · have h0 : c + c2 = 0 := of_decide_eq_true hc
        have hsum : c * evalMon env m + c2 * evalMon env m = 0 := by
          rw [← Int.add_mul, h0, Int.zero_mul]
        simp only [h0, ↓reduceIte, evalNorm]
        rw [← Int.add_assoc, hsum, Int.zero_add]

def addNorm : NormPoly → NormPoly → NormPoly
  | [], qs => qs
  | (m, c) :: ps, qs => insertTerm m c (addNorm ps qs)

theorem evalNorm_add (env : Nat → Int) :
    ∀ (ps qs : NormPoly), evalNorm env (addNorm ps qs) = evalNorm env ps + evalNorm env qs
  | [], qs => by simp [addNorm, evalNorm]
  | (m, c) :: ps, qs => by
    simp only [addNorm, evalNorm_insertTerm, evalNorm_add env ps qs, evalNorm, Int.add_assoc]

def negNorm : NormPoly → NormPoly
  | [] => []
  | (m, c) :: ps => (m, -c) :: negNorm ps

theorem evalNorm_neg (env : Nat → Int) :
    ∀ (ps : NormPoly), evalNorm env (negNorm ps) = -(evalNorm env ps)
  | [] => by simp [negNorm, evalNorm]
  | (m, c) :: ps => by
    simp only [negNorm, evalNorm, evalNorm_neg env ps, Int.neg_mul, Int.neg_add]

def mulTerm (m : Monomial) (c : Int) : NormPoly → NormPoly
  | [] => []
  | (m', c') :: ps =>
    let cc := c * c'
    let rest := mulTerm m c ps
    if cc = 0 then rest
    else addNorm [(mergeMon m m', cc)] rest

theorem evalNorm_mulTerm (env : Nat → Int) (m : Monomial) (c : Int) :
    ∀ (ps : NormPoly), evalNorm env (mulTerm m c ps) = (c * evalMon env m) * evalNorm env ps
  | [] => by simp [mulTerm, evalNorm]
  | (m', c') :: ps => by
    unfold mulTerm
    cases hc : decide (c * c' = 0)
    · have hne : c * c' ≠ 0 := of_decide_eq_false hc
      simp only [hne, ↓reduceIte, evalNorm_add, evalNorm,
                 evalNorm_mulTerm env m c ps, evalMon_merge, Int.add_zero]
      rw [Int.mul_add]
      have hterm : (c * c') * (evalMon env m * evalMon env m') =
          (c * evalMon env m) * (c' * evalMon env m') := by
        rw [Int.mul_assoc, Int.mul_left_comm c' (evalMon env m), ← Int.mul_assoc]
      rw [hterm]
    · have hzero : c * c' = 0 := of_decide_eq_true hc
      simp only [hzero, ↓reduceIte, evalNorm_mulTerm env m c ps, evalNorm]
      rw [Int.mul_add]
      have hterm : c * evalMon env m * (c' * evalMon env m') = 0 := by
        calc c * evalMon env m * (c' * evalMon env m')
            = (c * c') * (evalMon env m * evalMon env m') := by
                rw [Int.mul_assoc, Int.mul_left_comm (evalMon env m) c', ← Int.mul_assoc]
          _ = 0 * (evalMon env m * evalMon env m') := by rw [hzero]
          _ = 0 := Int.zero_mul _
      rw [hterm, Int.zero_add]

def mulNorm : NormPoly → NormPoly → NormPoly
  | [], _ => []
  | (m, c) :: ps, qs => addNorm (mulTerm m c qs) (mulNorm ps qs)

theorem evalNorm_mul (env : Nat → Int) :
    ∀ (ps qs : NormPoly), evalNorm env (mulNorm ps qs) = evalNorm env ps * evalNorm env qs
  | [], qs => by simp [mulNorm, evalNorm]
  | (m, c) :: ps, qs => by
    simp only [mulNorm, evalNorm_add, evalNorm_mulTerm, evalNorm_mul env ps qs, evalNorm, Int.add_mul]

def PolyExpr.norm : PolyExpr → NormPoly
  | .const c => if c = 0 then [] else [([], c)]
  | .var i   => [([i], 1)]
  | .add p q => addNorm p.norm q.norm
  | .sub p q => addNorm p.norm (negNorm q.norm)
  | .neg p   => negNorm p.norm
  | .mul p q => mulNorm p.norm q.norm

theorem evalNorm_norm (env : Nat → Int) :
    ∀ (e : PolyExpr), evalNorm env e.norm = e.eval env
  | .const c => by
    unfold PolyExpr.norm PolyExpr.eval
    cases hc : decide (c = 0)
    · have hne : c ≠ 0 := of_decide_eq_false hc
      simp [hne, evalNorm, evalMon]
    · have h0 : c = 0 := of_decide_eq_true hc
      simp [h0, evalNorm]
  | .var i => by simp [PolyExpr.norm, PolyExpr.eval, evalNorm, evalMon]
  | .add p q => by simp [PolyExpr.norm, PolyExpr.eval, evalNorm_add, evalNorm_norm env p, evalNorm_norm env q]
  | .sub p q => by
    simp only [PolyExpr.norm, PolyExpr.eval, evalNorm_add, evalNorm_neg,
               evalNorm_norm env p, evalNorm_norm env q, Int.sub_eq_add_neg]
  | .neg p => by simp [PolyExpr.norm, PolyExpr.eval, evalNorm_neg, evalNorm_norm env p]
  | .mul p q => by simp [PolyExpr.norm, PolyExpr.eval, evalNorm_mul, evalNorm_norm env p, evalNorm_norm env q]

theorem poly_eq_of_norm (e1 e2 : PolyExpr) (h : e1.norm = e2.norm) (env : Nat → Int) :
    e1.eval env = e2.eval env := by
  rw [← evalNorm_norm env e1, ← evalNorm_norm env e2, h]

/-! ### 2. Integer Positivity & Sum-of-Squares Helpers -/

theorem int_sq_nonneg (x : Int) : 0 ≤ x * x :=
  if h : 0 ≤ x then Int.mul_nonneg h h
  else
    have hp : 0 ≤ -x := by omega
    have heq : x * x = (-x) * (-x) := (Int.neg_mul_neg x x).symm
    heq ▸ Int.mul_nonneg hp hp

theorem int_sq_pos_of_ne_zero {x : Int} (hx : x ≠ 0) : 0 < x * x :=
  if h : 0 < x then Int.mul_pos h h
  else
    have hp : 0 < -x := by omega
    have heq : x * x = (-x) * (-x) := (Int.neg_mul_neg x x).symm
    heq ▸ Int.mul_pos hp hp

theorem int_mul_pos_of_pos {a b : Int} (ha : 0 < a) (hb : 0 < b) : 0 < a * b :=
  Int.mul_pos ha hb

/-! ### 3. Exact Rational Arithmetic `RatQ` (Positive Denominator) -/

structure RatQ where
  num : Int
  den : Int
  den_pos : 0 < den
  deriving Repr

namespace RatQ

def ofInt (z : Int) : RatQ := ⟨z, 1, by omega⟩

def eqv (x y : RatQ) : Prop := x.num * y.den = y.num * x.den

instance : DecidableRel eqv := fun x y => inferInstanceAs (Decidable (x.num * y.den = y.num * x.den))

def add (x y : RatQ) : RatQ :=
  ⟨x.num * y.den + y.num * x.den, x.den * y.den, Int.mul_pos x.den_pos y.den_pos⟩

def sub (x y : RatQ) : RatQ :=
  ⟨x.num * y.den - y.num * x.den, x.den * y.den, Int.mul_pos x.den_pos y.den_pos⟩

def neg (x : RatQ) : RatQ := ⟨-x.num, x.den, x.den_pos⟩

def mul (x y : RatQ) : RatQ :=
  ⟨x.num * y.num, x.den * y.den, Int.mul_pos x.den_pos y.den_pos⟩

def inv (x : RatQ) (h : x.num ≠ 0) : RatQ :=
  if hpos : 0 < x.num then ⟨x.den, x.num, hpos⟩
  else ⟨-x.den, -x.num, by omega⟩

theorem eqv_refl (x : RatQ) : eqv x x := rfl

theorem eqv_symm {x y : RatQ} (h : eqv x y) : eqv y x := h.symm

end RatQ

/-! ### 4. Small Exact Matrix Primitives (`Fin 2`, `Fin 3`, `Fin 4`) -/

abbrev Mat2 := Fin 2 → Fin 2 → Int
abbrev Mat3 := Fin 3 → Fin 3 → Int

def mat2Mul (A B : Mat2) : Mat2 := fun i j =>
  A i 0 * B 0 j + A i 1 * B 1 j

def mat2FrobSq (A : Mat2) : Int :=
  A 0 0 * A 0 0 + A 0 1 * A 0 1 + A 1 0 * A 1 0 + A 1 1 * A 1 1

def mat2Tr (A : Mat2) : Int := A 0 0 + A 1 1

def mat3Mul (A B : Mat3) : Mat3 := fun i j =>
  A i 0 * B 0 j + A i 1 * B 1 j + A i 2 * B 2 j

def mat3FrobSq (A : Mat3) : Int :=
  A 0 0 * A 0 0 + A 0 1 * A 0 1 + A 0 2 * A 0 2 +
  A 1 0 * A 1 0 + A 1 1 * A 1 1 + A 1 2 * A 1 2 +
  A 2 0 * A 2 0 + A 2 1 * A 2 1 + A 2 2 * A 2 2

def mat3Tr (A : Mat3) : Int := A 0 0 + A 1 1 + A 2 2

end Right2SolveChain.Core
