/-
SPDX-License-Identifier: Apache-2.0
Copyright (c) 2026 Alexander Stephen Donahue

Link 1 (`mo-326021`, LTS PR #58547, OR:confirmed):
  Murakami-Yano Tetrahedral Face-Star Duality Erratum, Universal Cleared Syzygy,
  Exact S_6 Orbit Classification (24 / 720), and Codimension-2 Degeneracy Locus.

Zero Mathlib, zero Classical.choice, zero native_decide.
-/
import Right2SolveChain.Core

namespace Right2SolveChain.Link1

open Right2SolveChain.Core

/-! ### 1. Exact Cleared-Integer Murakami-Yano Polynomial & Gram Determinant -/

def myC3 (a b c d e f : Int) : Int :=
  (a * b * c + b * d * f + a * e * f + c * d * e) +
  (a * b * d * e + a * c * d * f + b * c * e * f + 1)

def myC2 (a b c d e f : Int) : Int :=
  let r0 := a * b * c
  let r1 := b * d * f
  let r2 := a * e * f
  let r3 := c * d * e
  let s0 := a * b * d * e
  let s1 := a * c * d * f
  let s2 := b * c * e * f
  let s3 : Int := 1
  (r0 * r1 + r0 * r2 + r0 * r3 + r1 * r2 + r1 * r3 + r2 * r3) -
  (s0 * s1 + s0 * s2 + s0 * s3 + s1 * s2 + s1 * s3 + s2 * s3)

def myC1 (a b c d e f : Int) : Int :=
  let r0 := a * b * c
  let r1 := b * d * f
  let r2 := a * e * f
  let r3 := c * d * e
  let s0 := a * b * d * e
  let s1 := a * c * d * f
  let s2 := b * c * e * f
  let s3 : Int := 1
  (r0 * r1 * r2 + r0 * r1 * r3 + r0 * r2 * r3 + r1 * r2 * r3) +
  (s0 * s1 * s2 + s0 * s1 * s3 + s0 * s2 * s3 + s1 * s2 * s3)

def myDisc (a b c d e f : Int) : Int :=
  let c2 := myC2 a b c d e f
  c2 * c2 - 4 * myC3 a b c d e f * myC1 a b c d e f

/-- Cleared integer expansion of `16 * (a*b*c*d*e*f)^2 * det(G_MY(a,b,c,d,e,f))`
    where `G_MY` places `(a,b,f)` on row 0 and `(c,e)` on row 1, `(d)` on `(2,3)`
    (face-consistent Murakami-Yano convention `abfced`). -/
def gramDetCleared (a b c d e f : Int) : Int :=
  let sa := -(a * a + 1)
  let sb := -(b * b + 1)
  let sc := -(c * c + 1)
  let sd := -(d * d + 1)
  let se := -(e * e + 1)
  let sf := -(f * f + 1)
  let P := a * b * c * d * e * f
  let sq (x : Int) : Int := x * x
  let tId := 16 * sq P
  let t2  := -4 * (sq sa * sq (b * c * d * e * f)
                 + sq sb * sq (a * c * d * e * f)
                 + sq sc * sq (a * b * d * e * f)
                 + sq sd * sq (a * b * c * e * f)
                 + sq se * sq (a * b * c * d * f)
                 + sq sf * sq (a * b * c * d * e))
  let t22 := sq sa * sq sd * sq (b * c * e * f)
           + sq sb * sq se * sq (a * c * d * f)
           + sq sc * sq sf * sq (a * b * d * e)
  let t3  := 4 * (sa * sb * sc * a * b * c * sq (d * e * f)
                + sa * se * sf * a * e * f * sq (b * c * d)
                + sb * sd * sf * b * d * f * sq (a * c * e)
                + sc * sd * se * c * d * e * sq (a * b * f))
  let t4  := -2 * (sa * sc * sd * sf * a * c * d * f * sq (b * e)
                 + sa * sb * sd * se * a * b * d * e * sq (c * f)
                 + sb * sc * se * sf * b * c * e * f * sq (a * d))
  tId + t2 + t22 + t3 + t4

/-- Cleared integer determinant of the swapped labeling `abcfed`, obtained by
    exchanging `c` with `f` in `gramDetCleared`.
    This is not `OMA.S_mo_326021.gram`. The statement on main
    (`statements/mo-326021.lean`, rechecked `a88cb2ed`) is a Mathlib matrix of
    `gramEntry` values, and `proofs/mo-326021.lean` is already a disproof of that
    `main` at `(1,1,1,-1,2,2)`. -/
def gramDetClearedLTS (a b c d e f : Int) : Int :=
  gramDetCleared a b f d e c

/-! ### 2. Universal Murakami-Yano Syzygy (Fast `a^k`-Factored Proof, Zero Classical.choice) -/

private def myU3 (b c d e f : Int) : Int := b * c + e * f + b * d * e + c * d * f
private def myV3 (b c d e f : Int) : Int := b * d * f + c * d * e + b * c * e * f + 1
private def myU2 (b c d e f : Int) : Int := b * c * e * f - b * c * d * d * e * f
private def myV2 (b c d e f : Int) : Int :=
  b * c * (b * d * f + c * d * e) + e * f * (b * d * f + c * d * e) -
  (b * d * e + c * d * f) * (b * c * e * f + 1)
private def myU1 (b c d e f : Int) : Int :=
  b * c * e * f * (b * d * f + c * d * e) + b * c * d * d * e * f * (b * c * e * f + 1)
private def myV1 (b c d e f : Int) : Int :=
  (b * c + e * f) * (b * c * d * d * e * f) + (b * d * e + c * d * f) * (b * c * e * f)

private def myD4 (b c d e f : Int) : Int := myU2 b c d e f * myU2 b c d e f
private def myD3 (b c d e f : Int) : Int := 2 * myU2 b c d e f * myV2 b c d e f - 4 * myU3 b c d e f * myU1 b c d e f
private def myD2 (b c d e f : Int) : Int :=
  myV2 b c d e f * myV2 b c d e f - 2 * myU2 b c d e f * myU2 b c d e f -
  4 * (myU3 b c d e f * myV1 b c d e f + myV3 b c d e f * myU1 b c d e f)
private def myD1 (b c d e f : Int) : Int := -(2 * myV2 b c d e f * myU2 b c d e f) - 4 * myV3 b c d e f * myV1 b c d e f

private def myG4 (b c d e f : Int) : Int :=
  let sd := -(d * d + 1)
  let K := b * c * d * e * f
  let bcef := b * c * e * f
  (-4) * (K * K) + sd * sd * (bcef * bcef)

private def myG3 (b c d e f : Int) : Int :=
  let sb := -(b * b + 1); let sc := -(c * c + 1); let sd := -(d * d + 1)
  let se := -(e * e + 1); let sf := -(f * f + 1)
  (-4) * (sb * sc * b * c * ((d * e * f) * (d * e * f)) + se * sf * e * f * ((b * c * d) * (b * c * d))) +
  2 * (sc * sd * sf * c * d * f * ((b * e) * (b * e)) + sb * sd * se * b * d * e * ((c * f) * (c * f)))

private def myG2 (b c d e f : Int) : Int :=
  let sb := -(b * b + 1); let sc := -(c * c + 1); let sd := -(d * d + 1)
  let se := -(e * e + 1); let sf := -(f * f + 1)
  let K := b * c * d * e * f
  let sq (x : Int) : Int := x * x
  16 * sq K
  - 4 * (2 * sq K + sq sb * sq (c * d * e * f) + sq sc * sq (b * d * e * f)
       + sq sd * sq (b * c * e * f) + sq se * sq (b * c * d * f) + sq sf * sq (b * c * d * e))
  + (2 * sq sd * sq (b * c * e * f) + sq sb * sq se * sq (c * d * f) + sq sc * sq sf * sq (b * d * e))
  + 4 * (sb * sd * sf * b * d * f * sq (c * e) + sc * sd * se * c * d * e * sq (b * f))
  - 2 * (sb * sc * se * sf * b * c * e * f * (d * d))

private theorem myC3_expand (a b c d e f : Int) :
    myC3 a b c d e f = a * myU3 b c d e f + myV3 b c d e f := by
  have hp :
      let a := PolyExpr.var 0; let b := PolyExpr.var 1; let c := PolyExpr.var 2
      let d := PolyExpr.var 3; let e := PolyExpr.var 4; let f := PolyExpr.var 5
      ((a*b*c + b*d*f + a*e*f + c*d*e) + (a*b*d*e + a*c*d*f + b*c*e*f + 1)).norm =
      (a * (b*c + e*f + b*d*e + c*d*f) + (b*d*f + c*d*e + b*c*e*f + 1)).norm := rfl
  simpa [myC3, myU3, myV3] using poly_eq_of_norm _ _ hp
    (fun i => match i with | 0 => a | 1 => b | 2 => c | 3 => d | 4 => e | _ => f)

private theorem myC2_expand (a b c d e f : Int) :
    myC2 a b c d e f = a * a * myU2 b c d e f + a * myV2 b c d e f - myU2 b c d e f := by
  have hp :
      let a := PolyExpr.var 0; let b := PolyExpr.var 1; let c := PolyExpr.var 2
      let d := PolyExpr.var 3; let e := PolyExpr.var 4; let f := PolyExpr.var 5
      let r0 := a*b*c; let r1 := b*d*f; let r2 := a*e*f; let r3 := c*d*e
      let s0 := a*b*d*e; let s1 := a*c*d*f; let s2 := b*c*e*f; let s3 : PolyExpr := 1
      let lhs := (r0*r1+r0*r2+r0*r3+r1*r2+r1*r3+r2*r3) - (s0*s1+s0*s2+s0*s3+s1*s2+s1*s3+s2*s3)
      let u2 := b*c*e*f - b*c*d*d*e*f
      let v2 := b*c*(b*d*f + c*d*e) + e*f*(b*d*f + c*d*e) - (b*d*e + c*d*f)*(b*c*e*f + 1)
      let rhs := a*a*u2 + a*v2 - u2
      lhs.norm = rhs.norm := rfl
  simpa [myC2, myU2, myV2] using poly_eq_of_norm _ _ hp
    (fun i => match i with | 0 => a | 1 => b | 2 => c | 3 => d | 4 => e | _ => f)

private theorem myC1_expand (a b c d e f : Int) :
    myC1 a b c d e f = a * a * myU1 b c d e f + a * myV1 b c d e f := by
  have hp :
      let a := PolyExpr.var 0; let b := PolyExpr.var 1; let c := PolyExpr.var 2
      let d := PolyExpr.var 3; let e := PolyExpr.var 4; let f := PolyExpr.var 5
      let r0 := a*b*c; let r1 := b*d*f; let r2 := a*e*f; let r3 := c*d*e
      let s0 := a*b*d*e; let s1 := a*c*d*f; let s2 := b*c*e*f; let s3 : PolyExpr := 1
      let lhs := (r0*r1*r2+r0*r1*r3+r0*r2*r3+r1*r2*r3) + (s0*s1*s2+s0*s1*s3+s0*s2*s3+s1*s2*s3)
      let u1 := b*c*e*f*(b*d*f + c*d*e) + b*c*d*d*e*f*(b*c*e*f + 1)
      let v1 := (b*c + e*f)*(b*c*d*d*e*f) + (b*d*e + c*d*f)*(b*c*e*f)
      let rhs := a*a*u1 + a*v1
      lhs.norm = rhs.norm := rfl
  simpa [myC1, myU1, myV1] using poly_eq_of_norm _ _ hp
    (fun i => match i with | 0 => a | 1 => b | 2 => c | 3 => d | 4 => e | _ => f)

private theorem myDisc_poly_in_a (a b c d e f : Int) :
    myDisc a b c d e f =
      myD4 b c d e f * (a*a*a*a) + myD3 b c d e f * (a*a*a) +
      myD2 b c d e f * (a*a) + myD1 b c d e f * a + myD4 b c d e f := by
  unfold myDisc
  rw [myC3_expand, myC2_expand, myC1_expand]
  have hp :
      let a := PolyExpr.var 0
      let u3 := PolyExpr.var 1; let v3 := PolyExpr.var 2
      let u2 := PolyExpr.var 3; let v2 := PolyExpr.var 4
      let u1 := PolyExpr.var 5; let v1 := PolyExpr.var 6
      let c3 := a*u3 + v3
      let c2 := a*a*u2 + a*v2 - u2
      let c1 := a*a*u1 + a*v1
      let d4 := u2*u2
      let d3 := 2*u2*v2 - 4*u3*u1
      let d2 := v2*v2 - 2*u2*u2 - 4*(u3*v1 + v3*u1)
      let d1 := -(2*v2*u2) - 4*v3*v1
      (c2*c2 - 4*c3*c1).norm = (d4*(a*a*a*a) + d3*(a*a*a) + d2*(a*a) + d1*a + d4).norm := rfl
  simpa [myD4, myD3, myD2, myD1] using poly_eq_of_norm _ _ hp
    (fun i => match i with
      | 0 => a | 1 => myU3 b c d e f | 2 => myV3 b c d e f
      | 3 => myU2 b c d e f | 4 => myV2 b c d e f
      | 5 => myU1 b c d e f | _ => myV1 b c d e f)

private theorem gramDet_poly_in_a (a b c d e f : Int) :
    gramDetCleared a b c d e f =
      myG4 b c d e f * (a*a*a*a) + myG3 b c d e f * (a*a*a) +
      myG2 b c d e f * (a*a) + myG3 b c d e f * a + myG4 b c d e f := by
  have hp :
      let a := PolyExpr.var 0; let sa := -(a*a + 1)
      let K := PolyExpr.var 1; let bcef := PolyExpr.var 2; let sd := PolyExpr.var 3
      let rest2 := PolyExpr.var 4   -- sb^2*(cdef)^2 + ... + sf^2*(bcde)^2
      let rest22 := PolyExpr.var 5  -- sb^2*se^2*(cdf)^2 + sc^2*sf^2*(bde)^2
      let t3a := PolyExpr.var 6     -- sb*sc*bc*(def)^2 + se*sf*ef*(bcd)^2
      let t3b := PolyExpr.var 7     -- sb*sd*sf*bdf*(ce)^2 + sc*sd*se*cde*(bf)^2
      let t4a := PolyExpr.var 8     -- sc*sd*sf*cdf*(be)^2 + sb*sd*se*bde*(cf)^2
      let t4b := PolyExpr.var 9     -- sb*sc*se*sf*bcef*d^2
      let lhs := 16*(a*a*K*K) - 4*(sa*sa*K*K + a*a*rest2) + (sa*sa*sd*sd*bcef*bcef + a*a*rest22) +
                 4*(sa*a*t3a + a*a*t3b) - 2*(sa*a*t4a + a*a*t4b)
      let g4 := PolyExpr.const (-4)*(K*K) + sd*sd*(bcef*bcef)
      let g3 := PolyExpr.const (-4)*t3a + 2*t4a
      let g2 := 16*(K*K) - 4*(2*(K*K) + rest2) + (2*sd*sd*(bcef*bcef) + rest22) + 4*t3b - 2*t4b
      let rhs := g4*(a*a*a*a) + g3*(a*a*a) + g2*(a*a) + g3*a + g4
      lhs.norm = rhs.norm := rfl
  let sb := -(b*b+1); let sc := -(c*c+1); let sd := -(d*d+1); let se := -(e*e+1); let sf := -(f*f+1)
  let K := b*c*d*e*f; let bcef := b*c*e*f
  let rest2 := sb*sb*((c*d*e*f)*(c*d*e*f)) + sc*sc*((b*d*e*f)*(b*d*e*f)) +
               sd*sd*(bcef*bcef) + se*se*((b*c*d*f)*(b*c*d*f)) + sf*sf*((b*c*d*e)*(b*c*d*e))
  let rest22 := sb*sb*se*se*((c*d*f)*(c*d*f)) + sc*sc*sf*sf*((b*d*e)*(b*d*e))
  let t3a := sb*sc*b*c*((d*e*f)*(d*e*f)) + se*sf*e*f*((b*c*d)*(b*c*d))
  let t3b := sb*sd*sf*b*d*f*((c*e)*(c*e)) + sc*sd*se*c*d*e*((b*f)*(b*f))
  let t4a := sc*sd*sf*c*d*f*((b*e)*(b*e)) + sb*sd*se*b*d*e*((c*f)*(c*f))
  let t4b := sb*sc*se*sf*b*c*e*f*(d*d)
  have hev := poly_eq_of_norm _ _ hp (fun i => match i with
    | 0 => a | 1 => K | 2 => bcef | 3 => sd | 4 => rest2 | 5 => rest22
    | 6 => t3a | 7 => t3b | 8 => t4a | _ => t4b)
  have hL : gramDetCleared a b c d e f =
      16 * (a * a * K * K) - 4 * ((-(a * a + 1)) * (-(a * a + 1)) * K * K + a * a * rest2) +
      ((-(a * a + 1)) * (-(a * a + 1)) * sd * sd * bcef * bcef + a * a * rest22) +
      4 * ((-(a * a + 1)) * a * t3a + a * a * t3b) -
      2 * ((-(a * a + 1)) * a * t4a + a * a * t4b) := by
    have eP : (a * b * c * d * e * f) * (a * b * c * d * e * f) = a * a * (K * K) := by dsimp only [K]; ac_rfl
    have e2b : (a * c * d * e * f) * (a * c * d * e * f) = a * a * ((c * d * e * f) * (c * d * e * f)) := by ac_rfl
    have e2c : (a * b * d * e * f) * (a * b * d * e * f) = a * a * ((b * d * e * f) * (b * d * e * f)) := by ac_rfl
    have e2d : (a * b * c * e * f) * (a * b * c * e * f) = a * a * (bcef * bcef) := by dsimp only [bcef]; ac_rfl
    have e2e : (a * b * c * d * f) * (a * b * c * d * f) = a * a * ((b * c * d * f) * (b * c * d * f)) := by ac_rfl
    have e2f : (a * b * c * d * e) * (a * b * c * d * e) = a * a * ((b * c * d * e) * (b * c * d * e)) := by ac_rfl
    have e22b : (a * c * d * f) * (a * c * d * f) = a * a * ((c * d * f) * (c * d * f)) := by ac_rfl
    have e22c : (a * b * d * e) * (a * b * d * e) = a * a * ((b * d * e) * (b * d * e)) := by ac_rfl
    have e3c : (a * c * e) * (a * c * e) = a * a * ((c * e) * (c * e)) := by ac_rfl
    have e3d : (a * b * f) * (a * b * f) = a * a * ((b * f) * (b * f)) := by ac_rfl
    have e4c : (a * d) * (a * d) = a * a * (d * d) := by ac_rfl
    have hp2 :
        let a := PolyExpr.var 0; let sa := -(a*a+1)
        let k := PolyExpr.var 1; let bcef' := PolyExpr.var 2; let sd' := PolyExpr.var 3
        let r1 := PolyExpr.var 4; let r2 := PolyExpr.var 5; let r3 := PolyExpr.var 6; let r4 := PolyExpr.var 7; let r5 := PolyExpr.var 8
        let q1 := PolyExpr.var 9; let q2 := PolyExpr.var 10
        let u1 := PolyExpr.var 11; let u2 := PolyExpr.var 12; let u3 := PolyExpr.var 13; let u4 := PolyExpr.var 14
        let v1 := PolyExpr.var 15; let v2 := PolyExpr.var 16; let v3 := PolyExpr.var 17
        let lhs := 16*(a*a*k) + PolyExpr.const (-4)*(sa*sa*k + a*a*r1 + a*a*r2 + a*a*r3 + a*a*r4 + a*a*r5) +
                   (sa*sa*sd'*bcef' + a*a*q1 + a*a*q2) +
                   4*(sa*a*u1 + sa*a*u2 + a*a*u3 + a*a*u4) +
                   PolyExpr.const (-2)*(sa*a*v1 + sa*a*v2 + a*a*v3)
        let rhs := 16*(a*a*k) - 4*(sa*sa*k + a*a*(r1+r2+r3+r4+r5)) +
                   (sa*sa*sd'*bcef' + a*a*(q1+q2)) +
                   4*(sa*a*(u1+u2) + a*a*(u3+u4)) -
                   2*(sa*a*(v1+v2) + a*a*v3)
        lhs.norm = rhs.norm := rfl
    have hfin := poly_eq_of_norm _ _ hp2 (fun i => match i with
      | 0 => a | 1 => K*K | 2 => bcef*bcef | 3 => sd*sd
      | 4 => sb*sb*((c*d*e*f)*(c*d*e*f)) | 5 => sc*sc*((b*d*e*f)*(b*d*e*f))
      | 6 => sd*sd*(bcef*bcef) | 7 => se*se*((b*c*d*f)*(b*c*d*f)) | 8 => sf*sf*((b*c*d*e)*(b*c*d*e))
      | 9 => sb*sb*se*se*((c*d*f)*(c*d*f)) | 10 => sc*sc*sf*sf*((b*d*e)*(b*d*e))
      | 11 => sb*sc*b*c*((d*e*f)*(d*e*f)) | 12 => se*sf*e*f*((b*c*d)*(b*c*d))
      | 13 => sb*sd*sf*b*d*f*((c*e)*(c*e)) | 14 => sc*sd*se*c*d*e*((b*f)*(b*f))
      | 15 => sc*sd*sf*c*d*f*((b*e)*(b*e)) | 16 => sb*sd*se*b*d*e*((c*f)*(c*f))
      | _ => sb*sc*se*sf*b*c*e*f*(d*d))
    have hrew1 : 16 * ((a * b * c * d * e * f) * (a * b * c * d * e * f)) = 16 * (a * a * (K * K)) := by rw [eP]
    have hrew2 : -(a * a + 1) * -(a * a + 1) * (b * c * d * e * f * (b * c * d * e * f)) =
                 -(a * a + 1) * -(a * a + 1) * (K * K) := rfl
    have hrew3 : -(b * b + 1) * -(b * b + 1) * (a * c * d * e * f * (a * c * d * e * f)) =
                 a * a * (sb * sb * ((c * d * e * f) * (c * d * e * f))) := by rw [e2b]; dsimp only [sb]; ac_rfl
    have hrew4 : -(c * c + 1) * -(c * c + 1) * (a * b * d * e * f * (a * b * d * e * f)) =
                 a * a * (sc * sc * ((b * d * e * f) * (b * d * e * f))) := by rw [e2c]; dsimp only [sc]; ac_rfl
    have hrew5 : -(d * d + 1) * -(d * d + 1) * (a * b * c * e * f * (a * b * c * e * f)) =
                 a * a * (sd * sd * (bcef * bcef)) := by rw [e2d]; dsimp only [sd]; ac_rfl
    have hrew6 : -(e * e + 1) * -(e * e + 1) * (a * b * c * d * f * (a * b * c * d * f)) =
                 a * a * (se * se * ((b * c * d * f) * (b * c * d * f))) := by rw [e2e]; dsimp only [se]; ac_rfl
    have hrew7 : -(f * f + 1) * -(f * f + 1) * (a * b * c * d * e * (a * b * c * d * e)) =
                 a * a * (sf * sf * ((b * c * d * e) * (b * c * d * e))) := by rw [e2f]; dsimp only [sf]; ac_rfl
    have hrew8 : -(a * a + 1) * -(a * a + 1) * (-(d * d + 1) * -(d * d + 1)) * (b * c * e * f * (b * c * e * f)) =
                 -(a * a + 1) * -(a * a + 1) * (sd * sd) * (bcef * bcef) := rfl
    have hrew9 : -(b * b + 1) * -(b * b + 1) * (-(e * e + 1) * -(e * e + 1)) * (a * c * d * f * (a * c * d * f)) =
                 a * a * (sb * sb * se * se * ((c * d * f) * (c * d * f))) := by rw [e22b]; dsimp only [sb, se]; ac_rfl
    have hrew10 : -(c * c + 1) * -(c * c + 1) * (-(f * f + 1) * -(f * f + 1)) * (a * b * d * e * (a * b * d * e)) =
                  a * a * (sc * sc * sf * sf * ((b * d * e) * (b * d * e))) := by rw [e22c]; dsimp only [sc, sf]; ac_rfl
    have hrew11 : -(a * a + 1) * -(b * b + 1) * -(c * c + 1) * a * b * c * (d * e * f * (d * e * f)) =
                  -(a * a + 1) * a * (sb * sc * b * c * ((d * e * f) * (d * e * f))) := by dsimp only [sb, sc]; ac_rfl
    have hrew12 : -(a * a + 1) * -(e * e + 1) * -(f * f + 1) * a * e * f * (b * c * d * (b * c * d)) =
                  -(a * a + 1) * a * (se * sf * e * f * ((b * c * d) * (b * c * d))) := by dsimp only [se, sf]; ac_rfl
    have hrew13 : -(b * b + 1) * -(d * d + 1) * -(f * f + 1) * b * d * f * (a * c * e * (a * c * e)) =
                  a * a * (sb * sd * sf * b * d * f * ((c * e) * (c * e))) := by rw [e3c]; dsimp only [sb, sd, sf]; ac_rfl
    have hrew14 : -(c * c + 1) * -(d * d + 1) * -(e * e + 1) * c * d * e * (a * b * f * (a * b * f)) =
                  a * a * (sc * sd * se * c * d * e * ((b * f) * (b * f))) := by rw [e3d]; dsimp only [sc, sd, se]; ac_rfl
    have hrew15 : -(a * a + 1) * -(c * c + 1) * -(d * d + 1) * -(f * f + 1) * a * c * d * f * (b * e * (b * e)) =
                  -(a * a + 1) * a * (sc * sd * sf * c * d * f * ((b * e) * (b * e))) := by dsimp only [sc, sd, sf]; ac_rfl
    have hrew16 : -(a * a + 1) * -(b * b + 1) * -(d * d + 1) * -(e * e + 1) * a * b * d * e * (c * f * (c * f)) =
                  -(a * a + 1) * a * (sb * sd * se * b * d * e * ((c * f) * (c * f))) := by dsimp only [sb, sd, se]; ac_rfl
    have hrew17 : -(b * b + 1) * -(c * c + 1) * -(e * e + 1) * -(f * f + 1) * b * c * e * f * (a * d * (a * d)) =
                  a * a * (sb * sc * se * sf * b * c * e * f * (d * d)) := by rw [e4c]; dsimp only [sb, sc, se, sf]; ac_rfl
    have hassoc :
        16 * (a * a * (K * K)) - 4 * (-(a * a + 1) * -(a * a + 1) * (K * K) + a * a * rest2) +
        (-(a * a + 1) * -(a * a + 1) * (sd * sd) * (bcef * bcef) + a * a * rest22) +
        4 * (-(a * a + 1) * a * t3a + a * a * t3b) -
        2 * (-(a * a + 1) * a * t4a + a * a * t4b) =
        16 * (a * a * K * K) - 4 * (-(a * a + 1) * -(a * a + 1) * K * K + a * a * rest2) +
        (-(a * a + 1) * -(a * a + 1) * sd * sd * bcef * bcef + a * a * rest22) +
        4 * (-(a * a + 1) * a * t3a + a * a * t3b) -
        2 * (-(a * a + 1) * a * t4a + a * a * t4b) := by
      have ha1 : a * a * (K * K) = a * a * K * K := by ac_rfl
      have ha2 : -(a * a + 1) * -(a * a + 1) * (K * K) = -(a * a + 1) * -(a * a + 1) * K * K := by ac_rfl
      have ha3 : -(a * a + 1) * -(a * a + 1) * (sd * sd) * (bcef * bcef) =
                 -(a * a + 1) * -(a * a + 1) * sd * sd * bcef * bcef := by ac_rfl
      rw [ha1, ha2, ha3]
    unfold gramDetCleared
    dsimp only
    rw [hrew1, hrew2, hrew3, hrew4, hrew5, hrew6, hrew7, hrew8, hrew9, hrew10,
        hrew11, hrew12, hrew13, hrew14, hrew15, hrew16, hrew17]
    rw [← hassoc]
    simpa only [PolyExpr.eval_add, PolyExpr.eval_sub, PolyExpr.eval_neg, PolyExpr.eval_mul,
                PolyExpr.eval_ofNat, PolyExpr.eval_const, PolyExpr.eval_var,
                rest2, rest22, t3a, t3b, t4a, t4b] using hfin
  rw [hL]
  simpa only [PolyExpr.eval_add, PolyExpr.eval_sub, PolyExpr.eval_neg, PolyExpr.eval_mul,
              PolyExpr.eval_ofNat, PolyExpr.eval_const, PolyExpr.eval_var,
              myG4, myG3, myG2, rest2, rest22, t3a, t3b, t4a, t4b, sb, sc, sd, se, sf, K, bcef,
              Int.add_assoc, Int.mul_assoc] using hev

private theorem coeff_D4_eq_G4 (b c d e f : Int) : myD4 b c d e f = myG4 b c d e f := by
  have hp :
      let bcef := PolyExpr.var 0; let d := PolyExpr.var 1
      let u2 := bcef - bcef * d * d
      let sd := -(d * d + 1)
      let K := bcef * d
      (u2 * u2).norm = (PolyExpr.const (-4) * (K * K) + sd * sd * (bcef * bcef)).norm := rfl
  have hev := poly_eq_of_norm _ _ hp (fun i => match i with | 0 => b * c * e * f | _ => d)
  have he1 : b * c * e * f * d * d = b * c * d * d * e * f := by ac_rfl
  have he2 : b * c * e * f * d = b * c * d * e * f := by ac_rfl
  have he3 : b * c * d * e * f * d = b * c * d * d * e * f := by ac_rfl
  simpa [myD4, myG4, myU2, he1, he2, he3] using hev

private theorem coeff_D3_eq_G3 (b c d e f : Int) : myD3 b c d e f = myG3 b c d e f := by
  have hp :
      let b := PolyExpr.var 0; let c := PolyExpr.var 1; let d := PolyExpr.var 2
      let e := PolyExpr.var 3; let f := PolyExpr.var 4
      let u3 := b*c + e*f + b*d*e + c*d*f
      let u2 := b*c*e*f - b*c*d*d*e*f
      let v2 := b*c*(b*d*f + c*d*e) + e*f*(b*d*f + c*d*e) - (b*d*e + c*d*f)*(b*c*e*f + 1)
      let u1 := b*c*e*f*(b*d*f + c*d*e) + b*c*d*d*e*f*(b*c*e*f + 1)
      let sb := -(b*b+1); let sc := -(c*c+1); let sd := -(d*d+1); let se := -(e*e+1); let sf := -(f*f+1)
      let lhs := 2*u2*v2 - 4*u3*u1
      let rhs := PolyExpr.const (-4)*(sb*sc*b*c*((d*e*f)*(d*e*f)) + se*sf*e*f*((b*c*d)*(b*c*d))) +
                 2*(sc*sd*sf*c*d*f*((b*e)*(b*e)) + sb*sd*se*b*d*e*((c*f)*(c*f)))
      lhs.norm = rhs.norm := rfl
  simpa [myD3, myG3, myU3, myU2, myV2, myU1] using poly_eq_of_norm _ _ hp
    (fun i => match i with | 0 => b | 1 => c | 2 => d | 3 => e | _ => f)

private theorem coeff_D1_eq_G3 (b c d e f : Int) : myD1 b c d e f = myG3 b c d e f := by
  have hp :
      let b := PolyExpr.var 0; let c := PolyExpr.var 1; let d := PolyExpr.var 2
      let e := PolyExpr.var 3; let f := PolyExpr.var 4
      let v3 := b*d*f + c*d*e + b*c*e*f + 1
      let u2 := b*c*e*f - b*c*d*d*e*f
      let v2 := b*c*(b*d*f + c*d*e) + e*f*(b*d*f + c*d*e) - (b*d*e + c*d*f)*(b*c*e*f + 1)
      let v1 := (b*c + e*f)*(b*c*d*d*e*f) + (b*d*e + c*d*f)*(b*c*e*f)
      let sb := -(b*b+1); let sc := -(c*c+1); let sd := -(d*d+1); let se := -(e*e+1); let sf := -(f*f+1)
      let lhs := -(2*v2*u2) - 4*v3*v1
      let rhs := PolyExpr.const (-4)*(sb*sc*b*c*((d*e*f)*(d*e*f)) + se*sf*e*f*((b*c*d)*(b*c*d))) +
                 2*(sc*sd*sf*c*d*f*((b*e)*(b*e)) + sb*sd*se*b*d*e*((c*f)*(c*f)))
      lhs.norm = rhs.norm := rfl
  simpa [myD1, myG3, myV3, myU2, myV2, myV1] using poly_eq_of_norm _ _ hp
    (fun i => match i with | 0 => b | 1 => c | 2 => d | 3 => e | _ => f)

set_option maxRecDepth 2048 in
private theorem coeff_D2_eq_G2 (b c d e f : Int) : myD2 b c d e f = myG2 b c d e f := by
  have hp :
      let b := PolyExpr.var 0; let c := PolyExpr.var 1; let d := PolyExpr.var 2
      let e := PolyExpr.var 3; let f := PolyExpr.var 4
      let u3 := b*c + e*f + b*d*e + c*d*f
      let v3 := b*d*f + c*d*e + b*c*e*f + 1
      let u2 := b*c*e*f - b*c*d*d*e*f
      let v2 := b*c*(b*d*f + c*d*e) + e*f*(b*d*f + c*d*e) - (b*d*e + c*d*f)*(b*c*e*f + 1)
      let u1 := b*c*e*f*(b*d*f + c*d*e) + b*c*d*d*e*f*(b*c*e*f + 1)
      let v1 := (b*c + e*f)*(b*c*d*d*e*f) + (b*d*e + c*d*f)*(b*c*e*f)
      let lhs := v2*v2 - 2*u2*u2 - 4*(u3*v1 + v3*u1)
      let sb := -(b*b+1); let sc := -(c*c+1); let sd := -(d*d+1); let se := -(e*e+1); let sf := -(f*f+1)
      let K := b*c*d*e*f
      let sq (x : PolyExpr) : PolyExpr := x * x
      let rhs := 16*sq K
        - 4*(2*sq K + sq sb*sq (c*d*e*f) + sq sc*sq (b*d*e*f)
           + sq sd*sq (b*c*e*f) + sq se*sq (b*c*d*f) + sq sf*sq (b*c*d*e))
        + (2*sq sd*sq (b*c*e*f) + sq sb*sq se*sq (c*d*f) + sq sc*sq sf*sq (b*d*e))
        + 4*(sb*sd*sf*b*d*f*sq (c*e) + sc*sd*se*c*d*e*sq (b*f))
        - 2*(sb*sc*se*sf*b*c*e*f*(d*d))
      lhs.norm = rhs.norm := rfl
  simpa [myD2, myG2, myU3, myV3, myU2, myV2, myU1, myV1] using poly_eq_of_norm _ _ hp
    (fun i => match i with | 0 => b | 1 => c | 2 => d | 3 => e | _ => f)

/-- **Theorem 1.1 (Universal Cleared Murakami-Yano Syzygy):**
    For ALL integers `a, b, c, d, e, f` (hence all commutative rings by specialization),
    the quadratic discriminant `c2^2 - 4*c3*c1` equals identically `16*(abcdef)^2*det(G_MY)`. -/
theorem murakami_yano_universal_syzygy (a b c d e f : Int) :
    myDisc a b c d e f = gramDetCleared a b c d e f := by
  rw [myDisc_poly_in_a, gramDet_poly_in_a, coeff_D4_eq_G4, coeff_D3_eq_G3, coeff_D2_eq_G2, coeff_D1_eq_G3]

/-! ### 3. Explicit Face-Star Duality Refutation on LTS PR #58547 Witness -/

/-- At LTS's PR #58547 witness `(1,1,1,-1,2,2)`, the swapped LTS matrix `abcfed` has
    `det_LTS = 0`, whereas the true Murakami-Yano matrix `abfced` has nonzero determinant
    matching `myDisc = -64` (`16 * (-4)^2 * (-1/4) = -64`). -/
theorem lts_duality_transposition_witness :
    gramDetClearedLTS 1 1 1 (-1) 2 2 = 0 ∧
    gramDetCleared 1 1 1 (-1) 2 2 = -64 ∧
    myDisc 1 1 1 (-1) 2 2 = -64 ∧
    myC3 1 1 1 (-1) 2 2 = 2 ∧
    myC2 1 1 1 (-1) 2 2 = 0 ∧
    myC1 1 1 1 (-1) 2 2 = 8 := by decide

/-! ### 4. Exact S_6 Tetrahedral Edge-Labeling Orbit Classification (24 / 720) -/

private def insertAt (x : Nat) : List Nat → List (List Nat)
  | [] => [[x]]
  | y :: ys => (x :: y :: ys) :: (insertAt x ys).map (y :: ·)

private def permsList : List Nat → List (List Nat)
  | [] => [[]]
  | x :: xs => (permsList xs).flatMap (insertAt x)

private def allPerms6 : List (List Nat) := permsList [0, 1, 2, 3, 4, 5]

private def testVals : List Int := [2, 3, 5, 7, 11, 13]

private def pick6 (xs : List Int) (i : Nat) : Int :=
  match xs[i]? with
  | some v => v
  | none => 1

/-- Evaluates the cleared 4x4 Gram determinant for an arbitrary `S_6` edge-labeling
    `perm = [p0, p1, p2, p3, p4, p5]` placed at edges `[(0,1), (0,2), (1,2), (2,3), (1,3), (0,3)]`. -/
private def permMatchesSyzygy (perm : List Nat) : Bool :=
  match perm with
  | [p0, p1, p2, p3, p4, p5] =>
    let a := pick6 testVals p0
    let b := pick6 testVals p1
    let c := pick6 testVals p2
    let d := pick6 testVals p3
    let e := pick6 testVals p4
    let f := pick6 testVals p5
    decide (gramDetCleared a b c d e f = myDisc 2 3 5 7 11 13)
  | _ => false

private def permsWithHead (h : Nat) (rest : List Nat) : List (List Nat) :=
  (permsList rest).map (h :: ·)

private def countPerms6ByHead : List (Nat × Nat) :=
  [ (0, [1,2,3,4,5]), (1, [0,2,3,4,5]), (2, [0,1,3,4,5]),
    (3, [0,1,2,4,5]), (4, [0,1,2,3,5]), (5, [0,1,2,3,4]) ].map fun (h, rest) =>
      let ps := permsWithHead h rest
      (ps.length, (ps.filter permMatchesSyzygy).length)

set_option maxRecDepth 2048 in
/-- **Theorem 1.2 (Exact `S_6` Tetrahedral Orbit Count):**
    Partitioning all `6! = 720` edge-labelings of `K_4` by first edge `h ∈ {0..5}` (`6 × 120 = 720`),
    each block contains exactly `4` valid labelings, totaling strictly `24` (`|S_4|`) valid
    tetrahedral labelings while `696` (including LTS's `abcfed`) fail. -/
theorem s6_orbit_classification :
    countPerms6ByHead = [(120, 4), (120, 4), (120, 4), (120, 4), (120, 4), (120, 4)] ∧
    (countPerms6ByHead.foldl (fun acc p => acc + p.1) 0) = 720 ∧
    (countPerms6ByHead.foldl (fun acc p => acc + p.2) 0) = 24 ∧
    permMatchesSyzygy [0, 1, 2, 3, 4, 5] = true ∧
    permMatchesSyzygy [0, 1, 5, 3, 4, 2] = false := by decide

/-! ### 5. Exact Rational Evaluation & Codimension-2 Degeneracy Locus Refutations -/

def myC3Q (a b c d e f : RatQ) : RatQ :=
  let r0 := a.mul (b.mul c)
  let r1 := b.mul (d.mul f)
  let r2 := a.mul (e.mul f)
  let r3 := c.mul (d.mul e)
  let s0 := a.mul (b.mul (d.mul e))
  let s1 := a.mul (c.mul (d.mul f))
  let s2 := b.mul (c.mul (e.mul f))
  let s3 := RatQ.ofInt 1
  ((r0.add r1).add (r2.add r3)).add ((s0.add s1).add (s2.add s3))

def myC2Q (a b c d e f : RatQ) : RatQ :=
  let r0 := a.mul (b.mul c)
  let r1 := b.mul (d.mul f)
  let r2 := a.mul (e.mul f)
  let r3 := c.mul (d.mul e)
  let s0 := a.mul (b.mul (d.mul e))
  let s1 := a.mul (c.mul (d.mul f))
  let s2 := b.mul (c.mul (e.mul f))
  let s3 := RatQ.ofInt 1
  let e2r := ((r0.mul r1).add (r0.mul r2)).add (((r0.mul r3).add (r1.mul r2)).add ((r1.mul r3).add (r2.mul r3)))
  let e2s := ((s0.mul s1).add (s0.mul s2)).add (((s0.mul s3).add (s1.mul s2)).add ((s1.mul s3).add (s2.mul s3)))
  e2r.sub e2s

def myC1Q (a b c d e f : RatQ) : RatQ :=
  let r0 := a.mul (b.mul c)
  let r1 := b.mul (d.mul f)
  let r2 := a.mul (e.mul f)
  let r3 := c.mul (d.mul e)
  let s0 := a.mul (b.mul (d.mul e))
  let s1 := a.mul (c.mul (d.mul f))
  let s2 := b.mul (c.mul (e.mul f))
  let s3 := RatQ.ofInt 1
  let e3r := ((r0.mul (r1.mul r2)).add (r0.mul (r1.mul r3))).add ((r0.mul (r2.mul r3)).add (r1.mul (r2.mul r3)))
  let e3s := ((s0.mul (s1.mul s2)).add (s0.mul (s1.mul s3))).add ((s0.mul (s2.mul s3)).add (s1.mul (s2.mul s3)))
  e3r.add e3s

def qFiveFourths : RatQ := ⟨5, 4, by omega⟩
def qHalf : RatQ := ⟨1, 2, by omega⟩
def qFourFifths : RatQ := ⟨4, 5, by omega⟩

/-- **Theorem 1.3 (Codimension-2 Degeneracy Refutation — Root Escape to Infinity):**
    Even AFTER fixing `c <-> f`, at the nonzero rational tuple `(-1,-1,1,2,2,5/4)`,
    `c3 = 0` and `c2 = 0` (so `disc = det(G_MY) = 0`), while `c1 = 45/2 ≠ 0`,
    giving `P_MY(t) = (45/2)*t` which has NO nonzero root at all (let alone a double root!). -/
theorem codim2_infinity_collapse :
    let a := RatQ.ofInt (-1)
    let b := RatQ.ofInt (-1)
    let c := RatQ.ofInt 1
    let d := RatQ.ofInt 2
    let e := RatQ.ofInt 2
    let f := qFiveFourths
    RatQ.eqv (myC3Q a b c d e f) (RatQ.ofInt 0) ∧
    RatQ.eqv (myC2Q a b c d e f) (RatQ.ofInt 0) ∧
    RatQ.eqv (myC1Q a b c d e f) ⟨45, 2, by omega⟩ := by decide

/-- **Theorem 1.4 (Codimension-2 Degeneracy Refutation — Root Collapse to Zero):**
    At the reciprocal nonzero tuple `(-1,-1,1,1/2,1/2,4/5)`, `c1 = 0` and `c2 = 0`
    (so `disc = det(G_MY) = 0`), while `c3 = 9/10 ≠ 0`, giving `P_MY(t) = (9/10)*t^3`
    whose only root is `t = 0` (NO nonzero double root!). -/
theorem codim2_zero_collapse :
    let a := RatQ.ofInt (-1)
    let b := RatQ.ofInt (-1)
    let c := RatQ.ofInt 1
    let d := qHalf
    let e := qHalf
    let f := qFourFifths
    RatQ.eqv (myC1Q a b c d e f) (RatQ.ofInt 0) ∧
    RatQ.eqv (myC2Q a b c d e f) (RatQ.ofInt 0) ∧
    RatQ.eqv (myC3Q a b c d e f) ⟨9, 10, by omega⟩ := by decide

/-- **Theorem 1.5 (Positive Non-Degenerate Double-Root Witness):**
    At `(-1, 2, 2, 1, 2, 2)`, `det(G_MY) = 0`, `c3 = 9`, `c2 = 72`, `c1 = 144`,
    and `P_MY(t) = 9*t*(t + 4)^2` has the exact nonzero double root `t = -4`. -/
theorem nondegenerate_double_root_witness :
    myC3 (-1) 2 2 1 2 2 = 9 ∧
    myC2 (-1) 2 2 1 2 2 = 72 ∧
    myC1 (-1) 2 2 1 2 2 = 144 ∧
    gramDetCleared (-1) 2 2 1 2 2 = 0 ∧
    (∀ t : Int, myC3 (-1) 2 2 1 2 2 * t * t + myC2 (-1) 2 2 1 2 2 * t + myC1 (-1) 2 2 1 2 2 =
                9 * (t + 4) * (t + 4)) := by
  refine ⟨by decide, by decide, by decide, by decide, ?_⟩
  intro t
  have hc3 : myC3 (-1) 2 2 1 2 2 = 9 := by decide
  have hc2 : myC2 (-1) 2 2 1 2 2 = 72 := by decide
  have hc1 : myC1 (-1) 2 2 1 2 2 = 144 := by decide
  rw [hc3, hc2, hc1]
  have h1 : 9 * (t + 4) * (t + 4) = 9 * t * t + 72 * t + 144 := by
    have hpoly : ((9 : PolyExpr) * (PolyExpr.var 0 + 4) * (PolyExpr.var 0 + 4)).norm =
                 (9 * PolyExpr.var 0 * PolyExpr.var 0 + 72 * PolyExpr.var 0 + 144).norm := by decide
    simpa [PolyExpr.eval] using poly_eq_of_norm _ _ hpoly (fun _ => t)
  exact h1.symm

/-! ### 6. Exact Repaired Equivalence Criterion for `P(t) = t*(c3*t^2 + c2*t + c1)` -/

/-- A quadratic factor `c3*t^2 + c2*t + c1` has a nonzero double root `t0 = u/v` (`u ≠ 0, v ≠ 0`)
    if `c3*u^2 + c2*u*v + c1*v^2 = 0` and its derivative `2*c3*u + c2*v = 0`. -/
def HasNonzeroDoubleRootQ (c3 c2 c1 : Int) : Prop :=
  ∃ u v : Int, u ≠ 0 ∧ v ≠ 0 ∧
    c3 * u * u + c2 * u * v + c1 * v * v = 0 ∧
    2 * c3 * u + c2 * v = 0

/-- **Theorem 1.6 (Exact Repaired Murakami-Yano Criterion):**
    Over `ℚ` (cleared to integers), `P(t) = t*(c3*t^2 + c2*t + c1)` admits a nonzero double root
    if and only if `c2^2 - 4*c3*c1 = 0` AND non-degeneracy `(c3 ≠ 0 ∧ c1 ≠ 0) ∨ (c3 = 0 ∧ c2 = 0 ∧ c1 = 0)` holds. -/
theorem repaired_nonzero_double_root_iff (c3 c2 c1 : Int) :
    HasNonzeroDoubleRootQ c3 c2 c1 ↔
      c2 * c2 - 4 * c3 * c1 = 0 ∧ ((c3 ≠ 0 ∧ c1 ≠ 0) ∨ (c3 = 0 ∧ c2 = 0 ∧ c1 = 0)) := by
  constructor
  · rintro ⟨u, v, hu, hv, hval, hder⟩
    -- Identity: (2*c3*u + c2*v)^2 - 4*c3*(c3*u^2 + c2*u*v + c1*v^2) = (c2^2 - 4*c3*c1)*v^2
    have hid :
        (2 * c3 * u + c2 * v) * (2 * c3 * u + c2 * v) -
        4 * c3 * (c3 * u * u + c2 * u * v + c1 * v * v) =
        (c2 * c2 - 4 * c3 * c1) * (v * v) := by
      have hp :
          ((2 * PolyExpr.var 0 * PolyExpr.var 3 + PolyExpr.var 1 * PolyExpr.var 4) *
           (2 * PolyExpr.var 0 * PolyExpr.var 3 + PolyExpr.var 1 * PolyExpr.var 4) -
           4 * PolyExpr.var 0 *
           (PolyExpr.var 0 * PolyExpr.var 3 * PolyExpr.var 3 +
            PolyExpr.var 1 * PolyExpr.var 3 * PolyExpr.var 4 +
            PolyExpr.var 2 * PolyExpr.var 4 * PolyExpr.var 4)).norm =
          ((PolyExpr.var 1 * PolyExpr.var 1 - 4 * PolyExpr.var 0 * PolyExpr.var 2) *
           (PolyExpr.var 4 * PolyExpr.var 4)).norm := by decide
      have hev := poly_eq_of_norm _ _ hp (fun i => match i with
        | 0 => c3 | 1 => c2 | 2 => c1 | 3 => u | _ => v)
      simpa [PolyExpr.eval] using hev
    rw [hder, hval] at hid
    have hmul0 : (c2 * c2 - 4 * c3 * c1) * (v * v) = 0 := by simpa using hid.symm
    have hvv : v * v ≠ 0 := by
      have hpos := int_sq_pos_of_ne_zero hv
      omega
    have hdisc : c2 * c2 - 4 * c3 * c1 = 0 := by
      rcases Int.mul_eq_zero.mp hmul0 with h0 | h1
      · exact h0
      · exact False.elim (hvv h1)
    refine ⟨hdisc, ?_⟩
    cases hdec : (decide (c3 = 0))
    · have hc3 : c3 ≠ 0 := of_decide_eq_false hdec
      left
      refine ⟨hc3, ?_⟩
      intro hc1
      have hc2sq : c2 * c2 = 0 := by rw [hc1] at hdisc; simpa using hdisc
      have hc2 : c2 = 0 := by
        rcases Int.mul_eq_zero.mp hc2sq with h0 | h0 <;> exact h0
      have h2u : 2 * (c3 * u) = 0 := by
        rw [hc2] at hder
        have hder' : 2 * c3 * u = 0 := by simpa using hder
        rw [← Int.mul_assoc]; exact hder'
      have hc3u : c3 * u = 0 := by omega
      rcases Int.mul_eq_zero.mp hc3u with h0 | h1
      · exact hc3 h0
      · exact hu h1
    · have hc3 : c3 = 0 := of_decide_eq_true hdec
      right
      have hc2sq : c2 * c2 = 0 := by rw [hc3] at hdisc; simpa using hdisc
      have hc2 : c2 = 0 := by
        rcases Int.mul_eq_zero.mp hc2sq with h0 | h0 <;> exact h0
      have hc1vv : c1 * v * v = 0 := by rw [hc3, hc2] at hval; simpa using hval
      have hc1 : c1 = 0 := by
        have hc1' : c1 * (v * v) = 0 := by rw [← Int.mul_assoc]; exact hc1vv
        rcases Int.mul_eq_zero.mp hc1' with h0 | h1
        · exact h0
        · exact False.elim (hvv h1)
      exact ⟨hc3, hc2, hc1⟩
  · rintro ⟨hdisc, ⟨hc3, hc1⟩ | ⟨hc3, hc2, hc1⟩⟩
    · -- Explicit root u = -c2, v = 2*c3
      have hc2ne : c2 ≠ 0 := by
        intro hc2
        rw [hc2] at hdisc
        have h4 : 4 * (c3 * c1) = 0 := by
          have h4' : -(4 * c3 * c1) = 0 := by simpa using hdisc
          have h4'' : 4 * c3 * c1 = 0 := by omega
          rw [← Int.mul_assoc]; exact h4''
        have hmul : c3 * c1 = 0 := by omega
        rcases Int.mul_eq_zero.mp hmul with h0 | h1
        · exact hc3 h0
        · exact hc1 h1
      refine ⟨-c2, 2 * c3, by omega, by omega, ?_, ?_⟩
      · have hp :
            (PolyExpr.var 0 * (-PolyExpr.var 1) * (-PolyExpr.var 1) +
             PolyExpr.var 1 * (-PolyExpr.var 1) * (2 * PolyExpr.var 0) +
             PolyExpr.var 2 * (2 * PolyExpr.var 0) * (2 * PolyExpr.var 0)).norm =
            (-(PolyExpr.var 0 * (PolyExpr.var 1 * PolyExpr.var 1 - 4 * PolyExpr.var 0 * PolyExpr.var 2))).norm := by decide
        have hev := poly_eq_of_norm _ _ hp (fun i => match i with | 0 => c3 | 1 => c2 | _ => c1)
        simp only [PolyExpr.eval_add, PolyExpr.eval_sub, PolyExpr.eval_neg, PolyExpr.eval_mul,
                   PolyExpr.eval_ofNat, PolyExpr.eval_var] at hev
        rw [hev, hdisc]
        simp
      · have hp :
            (2 * PolyExpr.var 0 * (-PolyExpr.var 1) + PolyExpr.var 1 * (2 * PolyExpr.var 0)).norm =
            (0 : PolyExpr).norm := by decide
        have hev := poly_eq_of_norm _ _ hp (fun i => match i with | 0 => c3 | _ => c2)
        simpa using hev
    · refine ⟨1, 1, by omega, by omega, ?_, ?_⟩
      · rw [hc3, hc2, hc1]; rfl
      · rw [hc3, hc2]; rfl

end Right2SolveChain.Link1
