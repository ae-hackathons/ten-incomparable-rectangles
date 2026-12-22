import AstraSquares.Family
import AstraSquares.Geometry

namespace AstraSquares
open AstraMath.Incomparable

example : ∀ n : ℕ, 28 ≤ n → ∃ T : Finset Box,
    IsIncomparableTilingIn ![n,n,1] T ∧ T.card = 9 := nine_tiles_from_28

#print axioms fits_box_iff
#print axioms planar_tiling_iff
#print axioms tiling_has_planar_preimage
#print axioms geometric_box_iff
#print axioms family_card
#print axioms family_covers
#print axioms family_inside
#print axioms family_disjoint
#print axioms family_incomparable
#print axioms family_is_tiling
#print axioms nine_tiles_from_28
#print axioms nineTilesFrom28_proved
end AstraSquares
