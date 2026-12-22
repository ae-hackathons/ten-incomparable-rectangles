import Mathlib

/-! Lattice-cell definitions of axis-aligned boxes and incomparable tilings.
A box stores its lower corner and side lengths. Positivity is part of
`Inside`, so malformed input can be represented and rejected by a checker. -/
namespace AstraMath.Incomparable

abbrev Cell := Fin 3 → ℕ

structure Box where
  x : ℕ
  y : ℕ
  z : ℕ
  a : ℕ
  b : ℕ
  c : ℕ
  deriving DecidableEq, Repr

def Box.corner (B : Box) : Cell := ![B.x, B.y, B.z]
def Box.side (B : Box) : Cell := ![B.a, B.b, B.c]

def Box.Contains (B : Box) (p : Cell) : Prop :=
  ∀ i, B.corner i ≤ p i ∧ p i < B.corner i + B.side i

/-- The ambient rectangular container is based at the origin. -/
def Box.Inside (B : Box) (d : Cell) : Prop :=
  ∀ i, 0 < B.side i ∧ B.corner i + B.side i ≤ d i

/-- Translation and an arbitrary permutation of axes are allowed when fitting. -/
def Fits (A B : Box) : Prop :=
  ∃ σ : Equiv.Perm (Fin 3), ∀ i, A.side i ≤ B.side (σ i)

def Incomparable (A B : Box) : Prop := ¬ Fits A B ∧ ¬ Fits B A

def Box.Disjoint (A B : Box) : Prop :=
  ∀ p, ¬ (A.Contains p ∧ B.Contains p)

/-- A finite tiling of a rectangular container, using at least two boxes. -/
def IsIncomparableTilingIn (d : Cell) (T : Finset Box) : Prop :=
  2 ≤ T.card ∧
  (∀ B ∈ T, B.Inside d) ∧
  (∀ A ∈ T, ∀ B ∈ T, A ≠ B → Incomparable A B) ∧
  (∀ A ∈ T, ∀ B ∈ T, A ≠ B → A.Disjoint B) ∧
  (∀ p : Cell, (∀ i, p i < d i) → ∃ B ∈ T, B.Contains p)

def IsIncomparableTiling (n : ℕ) (T : Finset Box) : Prop :=
  IsIncomparableTilingIn (fun _ => n) T

def JepsenConjecture : Prop :=
  ∀ n, n < 10 → ∀ T, ¬ IsIncomparableTiling n T

/-- The known existence assertion is stated here, not assumed as an axiom. -/
def JepsenTenExists : Prop := ∃ T, IsIncomparableTiling 10 T

end AstraMath.Incomparable
