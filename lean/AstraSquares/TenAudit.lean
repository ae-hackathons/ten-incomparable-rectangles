import AstraSquares.Ten

namespace AstraSquares
open AstraMath.Incomparable

/-- The proved theorem has exactly the statement's type. -/
example : TenTilesFrom29 = (∀ n : ℕ, 29 ≤ n → ∃ T : Finset Box,
    IsIncomparableTilingIn ![n, n, 1] T ∧ T.card = 10) := rfl

set_option pp.fullNames true in
#print TenTilesFrom29

set_option pp.fullNames true in
set_option pp.funBinderTypes true in
#print TenTilesFrom29

set_option pp.fullNames true in
set_option pp.funBinderTypes true in
#check @ten_tiles_from_29

/-- The proof term of the statement is `ten_tiles_from_29`. -/
example : TenTilesFrom29 := tenTilesFrom29_proved

#print axioms ten_fits_flat_iff
#print axioms tenFamily_covers
#print axioms tenFamily_card
#print axioms tenFamily_inside
#print axioms tenFamily_incomparable
#print axioms tenFamily_disjoint
#print axioms tenFamily_is_tiling
#print axioms tenWitness29_card
#print axioms tenWitness29_is_tiling
#print axioms tenWitness30_card
#print axioms tenWitness30_is_tiling
#print axioms tenWitness31_card
#print axioms tenWitness31_is_tiling
#print axioms tenWitness32_card
#print axioms tenWitness32_is_tiling
#print axioms tenWitness33_card
#print axioms tenWitness33_is_tiling
#print axioms ten_tiles_from_29
#print axioms tenTilesFrom29_proved
end AstraSquares
