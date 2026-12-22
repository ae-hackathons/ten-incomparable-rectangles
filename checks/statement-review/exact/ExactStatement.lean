import AstraMath.Incomparable.Defs

namespace AstraSquares
open AstraMath.Incomparable

/-- Exact answer for ten tiles: the n × n square (encoded as the container `![n, n, 1]`
of height-one boxes) has a tiling by exactly ten pairwise incomparable boxes if and only
if n ≥ 29. A proposition, not an axiom. -/
def TenTilesExactly : Prop :=
  ∀ n : ℕ, (∃ T : Finset Box, IsIncomparableTilingIn ![n, n, 1] T ∧ T.card = 10) ↔ 29 ≤ n

/-- Exact answer for nine tiles: the same with exactly nine boxes, if and only if n ≥ 28. -/
def NineTilesExactly : Prop :=
  ∀ n : ℕ, (∃ T : Finset Box, IsIncomparableTilingIn ![n, n, 1] T ∧ T.card = 9) ↔ 28 ≤ n

end AstraSquares
