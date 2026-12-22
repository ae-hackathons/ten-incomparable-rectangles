import AstraSquares.Statement

namespace AstraSquares
open AstraMath.Incomparable

/-- The stretch parameter t is arbitrary: side length is 28 + t. -/
def family (t : ℕ) : Finset Box :=
  {⟨0, 0, 0, 1, 28+t, 1⟩,
   ⟨1, 0, 0, 2, 25+t, 1⟩,
   ⟨3, 0, 0, 7, 17+t, 1⟩,
   ⟨10, 0, 0, 18+t, 6, 1⟩,
   ⟨10, 6, 0, 9+t, 11+t, 1⟩,
   ⟨19+t, 6, 0, 5, 19+t, 1⟩,
   ⟨24+t, 6, 0, 4, 22+t, 1⟩,
   ⟨3, 17+t, 0, 16+t, 8, 1⟩,
   ⟨1, 25+t, 0, 23+t, 3, 1⟩}

/-- Symbolic coverage prototype: no finite testing of the stretch parameter. -/
theorem family_covers (t : ℕ) (p : Cell)
    (hp : ∀ i, p i < (![28+t, 28+t, 1] : Cell) i) :
    ∃ B ∈ family t, B.Contains p := by
  have h0 := hp 0
  have h1 := hp 1
  have h2 := hp 2
  change p 0 < 28+t at h0
  change p 1 < 28+t at h1
  change p 2 < 1 at h2
  simp [family, Box.Contains, Box.corner, Box.side, Fin.forall_fin_succ]
  omega

theorem family_card (t : ℕ) : (family t).card = 9 := by
  simp (disch := simp only [Finset.mem_insert, Finset.mem_singleton, Box.mk.injEq]; omega) only
    [family, Finset.card_insert_of_notMem, Finset.card_singleton]

theorem family_inside (t : ℕ) : ∀ B ∈ family t, B.Inside ![28+t,28+t,1] := by
  intro B hB
  simp only [family, Finset.mem_insert, Finset.mem_singleton] at hB
  rcases hB with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    simp [Box.Inside, Box.corner, Box.side, Fin.forall_fin_succ] <;> omega

theorem fits_flat_iff (x y a b u v c d : ℕ)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d) :
    Fits ⟨x,y,0,a,b,1⟩ ⟨u,v,0,c,d,1⟩ ↔ min a b ≤ min c d ∧ max a b ≤ max c d :=
  fits_box_iff ⟨x,y,a,b⟩ ⟨u,v,c,d⟩ ha hb hc hd

set_option maxHeartbeats 2000000 in
 theorem family_incomparable (t : ℕ) :
    ∀ A ∈ family t, ∀ B ∈ family t, A ≠ B → Incomparable A B := by
  intro A hA B hB hne
  simp only [family, Finset.mem_insert, Finset.mem_singleton] at hA hB
  rcases hA with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    rcases hB with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    first
    | exact (hne rfl).elim
    | (simp (disch := omega) only [Incomparable, fits_flat_iff]; omega)

set_option maxHeartbeats 2000000 in
 theorem family_disjoint (t : ℕ) :
    ∀ A ∈ family t, ∀ B ∈ family t, A ≠ B → A.Disjoint B := by
  intro A hA B hB hne p hp
  simp only [family, Finset.mem_insert, Finset.mem_singleton] at hA hB
  rcases hA with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    rcases hB with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    simp_all [Box.Contains, Box.corner, Box.side, Fin.forall_fin_succ] <;> omega

theorem family_is_tiling (t : ℕ) : IsIncomparableTilingIn ![28+t,28+t,1] (family t) := by
  exact ⟨by rw [family_card]; decide, family_inside t, family_incomparable t,
    family_disjoint t, family_covers t⟩

/-- Positive half, with exactly the requested frozen tiling predicate. -/
theorem nine_tiles_from_28 :
    ∀ n : ℕ, 28 ≤ n → ∃ T : Finset Box, IsIncomparableTilingIn ![n,n,1] T ∧ T.card = 9 := by
  intro n hn
  obtain ⟨t, rfl⟩ := Nat.exists_eq_add_of_le hn
  exact ⟨family t, family_is_tiling t, family_card t⟩

theorem nineTilesFrom28_proved : NineTilesFrom28 := nine_tiles_from_28

#print axioms family_covers
#print axioms family_is_tiling
#print axioms nine_tiles_from_28
end AstraSquares
