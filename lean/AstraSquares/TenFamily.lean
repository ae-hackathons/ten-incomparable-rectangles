import AstraMath.Incomparable.Defs

namespace AstraSquares
open AstraMath.Incomparable

/-- Encoding lemma for height-one boxes with positive planar sides: `Fits` (some
permutation of all three axes) holds iff the sorted planar side pairs compare
coordinatewise. Same statement and proof as `AstraSquares.fits_box_iff` in Bridge,
restated here so that the ten-tile modules depend only on the frozen definitions. -/
theorem ten_fits_flat_iff (x y a b u v c d : ℕ)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d) :
    Fits ⟨x,y,0,a,b,1⟩ ⟨u,v,0,c,d,1⟩ ↔ min a b ≤ min c d ∧ max a b ≤ max c d := by
  constructor
  · rintro ⟨σ, hσ⟩
    have h0 := hσ 0
    have h1 := hσ 1
    have h2 := hσ 2
    have h01 : σ 0 ≠ σ 1 := σ.injective.ne (by decide)
    have h02 : σ 0 ≠ σ 2 := σ.injective.ne (by decide)
    have h12 : σ 1 ≠ σ 2 := σ.injective.ne (by decide)
    generalize e0 : σ 0 = i0 at h0 h01 h02
    generalize e1 : σ 1 = i1 at h1 h01 h12
    generalize e2 : σ 2 = i2 at h2 h02 h12
    fin_cases i0 <;> fin_cases i1 <;> fin_cases i2 <;>
      simp_all [Box.side] <;> omega
  · intro h
    have h' : (a ≤ c ∧ b ≤ d) ∨ (a ≤ d ∧ b ≤ c) := by omega
    rcases h' with h' | h'
    · refine ⟨Equiv.refl _, ?_⟩
      intro i
      fin_cases i <;> simp_all [Box.side]
    · refine ⟨Equiv.swap 0 1, ?_⟩
      intro i
      fin_cases i <;> simp_all [Box.side, Equiv.swap_apply_def]

/-- The ten-tile family. The stretch parameter t is an arbitrary natural number and the
square has side 34 + t: the central tile grows in both directions, every other tile
grows along its long side only. -/
def tenFamily (t : ℕ) : Finset Box :=
  {⟨13, 14, 0, 10+t, 13+t, 1⟩,
   ⟨5, 14, 0, 8, 20+t, 1⟩,
   ⟨2, 5, 0, 3, 29+t, 1⟩,
   ⟨0, 1, 0, 2, 33+t, 1⟩,
   ⟨23+t, 5, 0, 6, 22+t, 1⟩,
   ⟨29+t, 1, 0, 5, 26+t, 1⟩,
   ⟨5, 5, 0, 18+t, 9, 1⟩,
   ⟨2, 1, 0, 27+t, 4, 1⟩,
   ⟨0, 0, 0, 34+t, 1, 1⟩,
   ⟨13, 27+t, 0, 21+t, 7, 1⟩}

theorem tenFamily_covers (t : ℕ) (p : Cell)
    (hp : ∀ i, p i < (![34+t, 34+t, 1] : Cell) i) :
    ∃ B ∈ tenFamily t, B.Contains p := by
  have h0 := hp 0
  have h1 := hp 1
  have h2 := hp 2
  change p 0 < 34+t at h0
  change p 1 < 34+t at h1
  change p 2 < 1 at h2
  simp [tenFamily, Box.Contains, Box.corner, Box.side, Fin.forall_fin_succ]
  omega

theorem tenFamily_card (t : ℕ) : (tenFamily t).card = 10 := by
  simp (disch := simp only [Finset.mem_insert, Finset.mem_singleton, Box.mk.injEq]; omega) only
    [tenFamily, Finset.card_insert_of_notMem, Finset.card_singleton]

theorem tenFamily_inside (t : ℕ) : ∀ B ∈ tenFamily t, B.Inside ![34+t, 34+t, 1] := by
  intro B hB
  simp only [tenFamily, Finset.mem_insert, Finset.mem_singleton] at hB
  rcases hB with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    simp [Box.Inside, Box.corner, Box.side, Fin.forall_fin_succ] <;> omega

set_option maxHeartbeats 4000000 in
theorem tenFamily_incomparable (t : ℕ) :
    ∀ A ∈ tenFamily t, ∀ B ∈ tenFamily t, A ≠ B → Incomparable A B := by
  intro A hA B hB hne
  simp only [tenFamily, Finset.mem_insert, Finset.mem_singleton] at hA hB
  rcases hA with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    rcases hB with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    first
    | exact (hne rfl).elim
    | (simp (disch := omega) only [Incomparable, ten_fits_flat_iff]; omega)

set_option maxHeartbeats 4000000 in
theorem tenFamily_disjoint (t : ℕ) :
    ∀ A ∈ tenFamily t, ∀ B ∈ tenFamily t, A ≠ B → A.Disjoint B := by
  intro A hA B hB hne p hp
  simp only [tenFamily, Finset.mem_insert, Finset.mem_singleton] at hA hB
  rcases hA with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    rcases hB with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    simp_all [Box.Contains, Box.corner, Box.side, Fin.forall_fin_succ] <;> omega

theorem tenFamily_is_tiling (t : ℕ) : IsIncomparableTilingIn ![34+t, 34+t, 1] (tenFamily t) :=
  ⟨by rw [tenFamily_card]; decide, tenFamily_inside t, tenFamily_incomparable t,
    tenFamily_disjoint t, tenFamily_covers t⟩

#print axioms tenFamily_is_tiling
end AstraSquares
