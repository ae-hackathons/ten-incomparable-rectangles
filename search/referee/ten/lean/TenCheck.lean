import AstraSquares.Ten

-- Referee check, written outside every namespace and with no `open`, so nothing local can shadow.
set_option pp.fullNames true
set_option pp.funBinderTypes true

#print AstraSquares.TenTilesFrom29
#check @AstraSquares.ten_tiles_from_29
#check @AstraSquares.tenTilesFrom29_proved

-- The theorem proves exactly this, spelled with fully qualified frozen definitions.
theorem referee_ten :
    ∀ n : ℕ, 29 ≤ n → ∃ T : Finset AstraMath.Incomparable.Box,
      AstraMath.Incomparable.IsIncomparableTilingIn ![n, n, 1] T ∧ T.card = 10 :=
  AstraSquares.ten_tiles_from_29

theorem referee_ten' :
    ∀ n : ℕ, 29 ≤ n → ∃ T : Finset AstraMath.Incomparable.Box,
      AstraMath.Incomparable.IsIncomparableTilingIn ![n, n, 1] T ∧ T.card = 10 :=
  AstraSquares.tenTilesFrom29_proved

#print axioms AstraSquares.ten_tiles_from_29
#print axioms AstraSquares.tenTilesFrom29_proved
#print axioms referee_ten
#print axioms referee_ten'

-- The definitions in the environment are the frozen ones.
#print AstraMath.Incomparable.IsIncomparableTilingIn
#print AstraMath.Incomparable.Incomparable
#print AstraMath.Incomparable.Fits
#print AstraMath.Incomparable.Box.Inside
#print AstraMath.Incomparable.Box.Contains
#print AstraMath.Incomparable.Box.Disjoint
#print AstraMath.Incomparable.Box.side
#print AstraMath.Incomparable.Box.corner

-- Kernel-level spot check: the family at t = 0 and t = 7 (n = 34, 41) and the n = 29 witness
-- by direct evaluation of shapes (not part of the proof; just a sanity check).
#eval (AstraSquares.tenFamily 0).card
#eval (AstraSquares.tenFamily 7).card
#eval AstraSquares.tenWitness29.card
