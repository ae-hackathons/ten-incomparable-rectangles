import AstraSquares.TenStatement
import AstraSquares.TenWitnesses

namespace AstraSquares
open AstraMath.Incomparable

/-- Positive half for ten tiles, with exactly the frozen tiling predicate: the family
`tenFamily` for n ≥ 34 and the explicit witnesses for 29 ≤ n ≤ 33. -/
theorem ten_tiles_from_29 :
    ∀ n : ℕ, 29 ≤ n → ∃ T : Finset Box, IsIncomparableTilingIn ![n, n, 1] T ∧ T.card = 10 := by
  intro n hn
  by_cases h : 34 ≤ n
  · obtain ⟨t, rfl⟩ := Nat.exists_eq_add_of_le h
    exact ⟨tenFamily t, tenFamily_is_tiling t, tenFamily_card t⟩
  · have h' : n = 29 ∨ n = 30 ∨ n = 31 ∨ n = 32 ∨ n = 33 := by omega
    rcases h' with rfl | rfl | rfl | rfl | rfl
    · exact ⟨tenWitness29, tenWitness29_is_tiling, tenWitness29_card⟩
    · exact ⟨tenWitness30, tenWitness30_is_tiling, tenWitness30_card⟩
    · exact ⟨tenWitness31, tenWitness31_is_tiling, tenWitness31_card⟩
    · exact ⟨tenWitness32, tenWitness32_is_tiling, tenWitness32_card⟩
    · exact ⟨tenWitness33, tenWitness33_is_tiling, tenWitness33_card⟩

theorem tenTilesFrom29_proved : TenTilesFrom29 := ten_tiles_from_29

#print axioms ten_tiles_from_29
#print axioms tenTilesFrom29_proved
end AstraSquares
