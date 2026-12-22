import AstraSquares.Bridge

namespace AstraSquares
open AstraMath.Incomparable

/-- Positive half of the nine-tile square assertion. This is a proposition,
not an axiom; its proof is supplied by the family module. The negative half
is external computation/literature and is not asserted here. -/
def NineTilesFrom28 : Prop :=
  ∀ n : ℕ, 28 ≤ n → ∃ T : Finset Box, IsIncomparableTilingIn ![n, n, 1] T ∧ T.card = 9

end AstraSquares
