import AstraSquares
open AstraMath.Incomparable
set_option pp.fullNames true
set_option pp.notation false
#check @AstraSquares.nine_tiles_from_28
#print AstraSquares.NineTilesFrom28
#print AstraMath.Incomparable.IsIncomparableTilingIn
#print AstraMath.Incomparable.Fits
#print AstraMath.Incomparable.Box.Contains
#print AstraMath.Incomparable.Box.Inside
#print axioms AstraSquares.nine_tiles_from_28
#print axioms AstraSquares.nineTilesFrom28_proved
-- sanity: the family at t=0 equals what the report says
#eval (AstraSquares.family 0)
-- concrete check t=0 by decide on a reduced statement: number of tiles
example : (AstraSquares.family 5).card = 9 := AstraSquares.family_card 5
-- independent kernel check: the statement type is literally the claimed one
example : (∀ n : ℕ, 28 ≤ n → ∃ T : Finset Box, IsIncomparableTilingIn ![n, n, 1] T ∧ T.card = 9) := AstraSquares.nine_tiles_from_28
