import AstraMath.Incomparable.Defs

namespace AstraSquares
open AstraMath.Incomparable

/-- Positive half of the ten-tile square assertion: for every n ≥ 29 the n × n square
(encoded as the container `![n, n, 1]` of height-one boxes) has a tiling by exactly ten
pairwise incomparable boxes. This is a proposition, not an axiom; its proof is
`AstraSquares.tenTilesFrom29_proved` in `AstraSquares.Ten`. The negative half (no such
tiling for n ≤ 28) is external computation and is not asserted here. -/
def TenTilesFrom29 : Prop :=
  ∀ n : ℕ, 29 ≤ n → ∃ T : Finset Box, IsIncomparableTilingIn ![n, n, 1] T ∧ T.card = 10

end AstraSquares
