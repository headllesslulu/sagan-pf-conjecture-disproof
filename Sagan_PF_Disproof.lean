import Mathlib

/-!
Exact coefficient model for the geometric specialization of Sagan's
Conjecture 6.2 (1992).  We use finite coefficient lists, avoiding the
noncomputable multiplication of Mathlib's Polynomial type.

The model implements the coefficientwise definition of elementary
symmetric functions and the Leibniz formula for every finite Toeplitz
minor.  Consequently a negative coefficient disproves the geometric
specialization, hence the original universal conjecture.

This source has not been compiler-checked in the execution environment.
-/

namespace SaganPF

set_option maxRecDepth 4096
set_option maxHeartbeats 0

def subsets : List Nat → List (List Nat)
  | [] => [[]]
  | x :: xs =>
    let ss := subsets xs
    ss ++ ss.map (fun s => x :: s)

def insertEverywhere (x : Nat) : List Nat → List (List Nat)
  | [] => [[x]]
  | y :: ys => (x :: y :: ys) ::
      (insertEverywhere x ys).map (fun s => y :: s)

def perms : List Nat → List (List Nat)
  | [] => [[]]
  | x :: xs => (perms xs).flatMap (insertEverywhere x)

def inversions : List Nat → Nat
  | [] => 0
  | x :: xs =>
      (xs.filter (fun y => decide (y < x))).length + inversions xs

def getOr {α : Type} (fallback : α) : List α → Nat → α
  | [], _ => fallback
  | x :: _, 0 => x
  | _ :: xs, n+1 => getOr fallback xs n

/-- [q^d] e_r(q,q^2,...,q^m). Each subset contributes its exponent sum. -/
def elementaryCoeff (m r d : Nat) : Int :=
  ((subsets ((List.range m).map (fun i => i+1))).filter
    (fun s => decide (s.length = r ∧ s.sum = d))).length

/-- Truncated multiplication in Z[q]/(q^(D+1)). -/
def mulTrunc (D : Nat) (a b : List Int) : List Int :=
  (List.range (D+1)).map (fun d =>
    ((List.range (d+1)).map (fun i =>
      getOr 0 a i * getOr 0 b (d-i))).sum)

/-- The coefficient list of f_j=e_(k-j)(q,...,q^(n+j)). -/
def sequencePoly (n k j D : Nat) : List Int :=
  (List.range (D+1)).map (fun d => elementaryCoeff (n+j) (k-j) d)

/-- Coefficient of the actual minor of [f_(column-row)].
    Negative sequence indices and indices above k are zero. -/
def minorCoeff (n k D : Nat) (rows cols : List Nat) : Int :=
  let entries := (List.range (k+1)).map (fun j => sequencePoly n k j D)
  let summand := fun p : List Nat =>
    let offsets := List.zipWith (fun i j => (j : Int) - (i : Int)) rows p
    if offsets.any (fun j => decide (j < 0 ∨ (k : Int) < j)) then 0
    else
      let factors := offsets.map (fun j => getOr [] entries j.toNat)
      let coefficient := getOr 0
        (factors.foldl (mulTrunc D) [1]) D
      if inversions p % 2 = 0 then coefficient else -coefficient
  ((perms cols).map summand).sum

def rows8 : List Nat := List.range 8
def cols8 : List Nat := (List.range 8).map (fun j => j+2)

/-- The exact coefficient is negative, not just a floating-point residual. -/
theorem explicit_counterexample :
    minorCoeff 3 3 17 rows8 cols8 = -1 := by
  native_decide

/-- The restriction of the 1992 conjecture to the standard coefficient
    order and the valid geometric sequence x_i=q^i (i starts at zero). -/
def GeometricPF : Prop :=
  ∀ (n k D : Nat) (rows cols : List Nat),
    rows.Pairwise (fun i j => i < j) →
    cols.Pairwise (fun i j => i < j) →
    rows.length = cols.length →
    0 ≤ minorCoeff n k D rows cols

theorem sagan_geometric_pf_false : ¬ GeometricPF := by
  intro h
  have bad := h 3 3 17 rows8 cols8
    (by decide) (by decide) (by decide)
  rw [explicit_counterexample] at bad
  norm_num at bad

/-- The hypothesis on the sequence holds identically in any commutative
    monoid, and in particular for q=X in the real polynomial ring. -/
theorem geometric_hypothesis {R : Type*} [CommMonoid R]
    (q : R) (a b : Nat) (ha : 0 < a) :
    q^(a-1) * q^(b+1) = q^a * q^b := by
  rw [← pow_add, ← pow_add]
  have he : a-1+(b+1) = a+b := by omega
  rw [he]

end SaganPF
