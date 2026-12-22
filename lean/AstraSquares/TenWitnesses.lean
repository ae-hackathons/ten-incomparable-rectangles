import AstraSquares.TenFamily

namespace AstraSquares
open AstraMath.Incomparable

/-- Explicit ten-tile witness for the 29 × 29 square. -/
def tenWitness29 : Finset Box :=
  {⟨0, 0, 0, 1, 25, 1⟩,
   ⟨0, 25, 0, 18, 4, 1⟩,
   ⟨1, 0, 0, 16, 6, 1⟩,
   ⟨1, 6, 0, 3, 19, 1⟩,
   ⟨4, 6, 0, 13, 9, 1⟩,
   ⟨4, 15, 0, 20, 2, 1⟩,
   ⟨4, 17, 0, 14, 8, 1⟩,
   ⟨17, 0, 0, 7, 15, 1⟩,
   ⟨18, 17, 0, 11, 12, 1⟩,
   ⟨24, 0, 0, 5, 17, 1⟩}

theorem tenWitness29_covers (p : Cell)
    (hp : ∀ i, p i < (![29, 29, 1] : Cell) i) :
    ∃ B ∈ tenWitness29, B.Contains p := by
  have h0 := hp 0
  have h1 := hp 1
  have h2 := hp 2
  change p 0 < 29 at h0
  change p 1 < 29 at h1
  change p 2 < 1 at h2
  simp [tenWitness29, Box.Contains, Box.corner, Box.side, Fin.forall_fin_succ]
  omega

theorem tenWitness29_card : (tenWitness29).card = 10 := by
  simp (disch := simp only [Finset.mem_insert, Finset.mem_singleton, Box.mk.injEq]; omega) only
    [tenWitness29, Finset.card_insert_of_notMem, Finset.card_singleton]

theorem tenWitness29_inside : ∀ B ∈ tenWitness29, B.Inside ![29, 29, 1] := by
  intro B hB
  simp only [tenWitness29, Finset.mem_insert, Finset.mem_singleton] at hB
  rcases hB with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    simp [Box.Inside, Box.corner, Box.side, Fin.forall_fin_succ] <;> omega

set_option maxHeartbeats 4000000 in
theorem tenWitness29_incomparable :
    ∀ A ∈ tenWitness29, ∀ B ∈ tenWitness29, A ≠ B → Incomparable A B := by
  intro A hA B hB hne
  simp only [tenWitness29, Finset.mem_insert, Finset.mem_singleton] at hA hB
  rcases hA with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    rcases hB with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    first
    | exact (hne rfl).elim
    | (simp (disch := omega) only [Incomparable, ten_fits_flat_iff]; omega)

set_option maxHeartbeats 4000000 in
theorem tenWitness29_disjoint :
    ∀ A ∈ tenWitness29, ∀ B ∈ tenWitness29, A ≠ B → A.Disjoint B := by
  intro A hA B hB hne p hp
  simp only [tenWitness29, Finset.mem_insert, Finset.mem_singleton] at hA hB
  rcases hA with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    rcases hB with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    simp_all [Box.Contains, Box.corner, Box.side, Fin.forall_fin_succ] <;> omega

theorem tenWitness29_is_tiling : IsIncomparableTilingIn ![29, 29, 1] (tenWitness29) :=
  ⟨by rw [tenWitness29_card]; decide, tenWitness29_inside, tenWitness29_incomparable,
    tenWitness29_disjoint, tenWitness29_covers⟩

/-- Explicit ten-tile witness for the 30 × 30 square. -/
def tenWitness30 : Finset Box :=
  {⟨0, 0, 0, 1, 26, 1⟩,
   ⟨0, 26, 0, 19, 4, 1⟩,
   ⟨1, 0, 0, 17, 6, 1⟩,
   ⟨1, 6, 0, 3, 20, 1⟩,
   ⟨4, 6, 0, 14, 10, 1⟩,
   ⟨4, 16, 0, 21, 2, 1⟩,
   ⟨4, 18, 0, 15, 8, 1⟩,
   ⟨18, 0, 0, 7, 16, 1⟩,
   ⟨19, 18, 0, 11, 12, 1⟩,
   ⟨25, 0, 0, 5, 18, 1⟩}

theorem tenWitness30_covers (p : Cell)
    (hp : ∀ i, p i < (![30, 30, 1] : Cell) i) :
    ∃ B ∈ tenWitness30, B.Contains p := by
  have h0 := hp 0
  have h1 := hp 1
  have h2 := hp 2
  change p 0 < 30 at h0
  change p 1 < 30 at h1
  change p 2 < 1 at h2
  simp [tenWitness30, Box.Contains, Box.corner, Box.side, Fin.forall_fin_succ]
  omega

theorem tenWitness30_card : (tenWitness30).card = 10 := by
  simp (disch := simp only [Finset.mem_insert, Finset.mem_singleton, Box.mk.injEq]; omega) only
    [tenWitness30, Finset.card_insert_of_notMem, Finset.card_singleton]

theorem tenWitness30_inside : ∀ B ∈ tenWitness30, B.Inside ![30, 30, 1] := by
  intro B hB
  simp only [tenWitness30, Finset.mem_insert, Finset.mem_singleton] at hB
  rcases hB with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    simp [Box.Inside, Box.corner, Box.side, Fin.forall_fin_succ] <;> omega

set_option maxHeartbeats 4000000 in
theorem tenWitness30_incomparable :
    ∀ A ∈ tenWitness30, ∀ B ∈ tenWitness30, A ≠ B → Incomparable A B := by
  intro A hA B hB hne
  simp only [tenWitness30, Finset.mem_insert, Finset.mem_singleton] at hA hB
  rcases hA with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    rcases hB with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    first
    | exact (hne rfl).elim
    | (simp (disch := omega) only [Incomparable, ten_fits_flat_iff]; omega)

set_option maxHeartbeats 4000000 in
theorem tenWitness30_disjoint :
    ∀ A ∈ tenWitness30, ∀ B ∈ tenWitness30, A ≠ B → A.Disjoint B := by
  intro A hA B hB hne p hp
  simp only [tenWitness30, Finset.mem_insert, Finset.mem_singleton] at hA hB
  rcases hA with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    rcases hB with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    simp_all [Box.Contains, Box.corner, Box.side, Fin.forall_fin_succ] <;> omega

theorem tenWitness30_is_tiling : IsIncomparableTilingIn ![30, 30, 1] (tenWitness30) :=
  ⟨by rw [tenWitness30_card]; decide, tenWitness30_inside, tenWitness30_incomparable,
    tenWitness30_disjoint, tenWitness30_covers⟩

/-- Explicit ten-tile witness for the 31 × 31 square. -/
def tenWitness31 : Finset Box :=
  {⟨0, 0, 0, 1, 27, 1⟩,
   ⟨0, 27, 0, 19, 4, 1⟩,
   ⟨1, 0, 0, 17, 6, 1⟩,
   ⟨1, 6, 0, 3, 21, 1⟩,
   ⟨4, 6, 0, 14, 10, 1⟩,
   ⟨4, 16, 0, 22, 2, 1⟩,
   ⟨4, 18, 0, 15, 9, 1⟩,
   ⟨18, 0, 0, 8, 16, 1⟩,
   ⟨19, 18, 0, 12, 13, 1⟩,
   ⟨26, 0, 0, 5, 18, 1⟩}

theorem tenWitness31_covers (p : Cell)
    (hp : ∀ i, p i < (![31, 31, 1] : Cell) i) :
    ∃ B ∈ tenWitness31, B.Contains p := by
  have h0 := hp 0
  have h1 := hp 1
  have h2 := hp 2
  change p 0 < 31 at h0
  change p 1 < 31 at h1
  change p 2 < 1 at h2
  simp [tenWitness31, Box.Contains, Box.corner, Box.side, Fin.forall_fin_succ]
  omega

theorem tenWitness31_card : (tenWitness31).card = 10 := by
  simp (disch := simp only [Finset.mem_insert, Finset.mem_singleton, Box.mk.injEq]; omega) only
    [tenWitness31, Finset.card_insert_of_notMem, Finset.card_singleton]

theorem tenWitness31_inside : ∀ B ∈ tenWitness31, B.Inside ![31, 31, 1] := by
  intro B hB
  simp only [tenWitness31, Finset.mem_insert, Finset.mem_singleton] at hB
  rcases hB with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    simp [Box.Inside, Box.corner, Box.side, Fin.forall_fin_succ] <;> omega

set_option maxHeartbeats 4000000 in
theorem tenWitness31_incomparable :
    ∀ A ∈ tenWitness31, ∀ B ∈ tenWitness31, A ≠ B → Incomparable A B := by
  intro A hA B hB hne
  simp only [tenWitness31, Finset.mem_insert, Finset.mem_singleton] at hA hB
  rcases hA with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    rcases hB with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    first
    | exact (hne rfl).elim
    | (simp (disch := omega) only [Incomparable, ten_fits_flat_iff]; omega)

set_option maxHeartbeats 4000000 in
theorem tenWitness31_disjoint :
    ∀ A ∈ tenWitness31, ∀ B ∈ tenWitness31, A ≠ B → A.Disjoint B := by
  intro A hA B hB hne p hp
  simp only [tenWitness31, Finset.mem_insert, Finset.mem_singleton] at hA hB
  rcases hA with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    rcases hB with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    simp_all [Box.Contains, Box.corner, Box.side, Fin.forall_fin_succ] <;> omega

theorem tenWitness31_is_tiling : IsIncomparableTilingIn ![31, 31, 1] (tenWitness31) :=
  ⟨by rw [tenWitness31_card]; decide, tenWitness31_inside, tenWitness31_incomparable,
    tenWitness31_disjoint, tenWitness31_covers⟩

/-- Explicit ten-tile witness for the 32 × 32 square. -/
def tenWitness32 : Finset Box :=
  {⟨0, 0, 0, 1, 28, 1⟩,
   ⟨0, 28, 0, 20, 4, 1⟩,
   ⟨1, 0, 0, 18, 6, 1⟩,
   ⟨1, 6, 0, 3, 22, 1⟩,
   ⟨4, 6, 0, 15, 11, 1⟩,
   ⟨4, 17, 0, 23, 2, 1⟩,
   ⟨4, 19, 0, 16, 9, 1⟩,
   ⟨19, 0, 0, 8, 17, 1⟩,
   ⟨20, 19, 0, 12, 13, 1⟩,
   ⟨27, 0, 0, 5, 19, 1⟩}

theorem tenWitness32_covers (p : Cell)
    (hp : ∀ i, p i < (![32, 32, 1] : Cell) i) :
    ∃ B ∈ tenWitness32, B.Contains p := by
  have h0 := hp 0
  have h1 := hp 1
  have h2 := hp 2
  change p 0 < 32 at h0
  change p 1 < 32 at h1
  change p 2 < 1 at h2
  simp [tenWitness32, Box.Contains, Box.corner, Box.side, Fin.forall_fin_succ]
  omega

theorem tenWitness32_card : (tenWitness32).card = 10 := by
  simp (disch := simp only [Finset.mem_insert, Finset.mem_singleton, Box.mk.injEq]; omega) only
    [tenWitness32, Finset.card_insert_of_notMem, Finset.card_singleton]

theorem tenWitness32_inside : ∀ B ∈ tenWitness32, B.Inside ![32, 32, 1] := by
  intro B hB
  simp only [tenWitness32, Finset.mem_insert, Finset.mem_singleton] at hB
  rcases hB with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    simp [Box.Inside, Box.corner, Box.side, Fin.forall_fin_succ] <;> omega

set_option maxHeartbeats 4000000 in
theorem tenWitness32_incomparable :
    ∀ A ∈ tenWitness32, ∀ B ∈ tenWitness32, A ≠ B → Incomparable A B := by
  intro A hA B hB hne
  simp only [tenWitness32, Finset.mem_insert, Finset.mem_singleton] at hA hB
  rcases hA with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    rcases hB with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    first
    | exact (hne rfl).elim
    | (simp (disch := omega) only [Incomparable, ten_fits_flat_iff]; omega)

set_option maxHeartbeats 4000000 in
theorem tenWitness32_disjoint :
    ∀ A ∈ tenWitness32, ∀ B ∈ tenWitness32, A ≠ B → A.Disjoint B := by
  intro A hA B hB hne p hp
  simp only [tenWitness32, Finset.mem_insert, Finset.mem_singleton] at hA hB
  rcases hA with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    rcases hB with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    simp_all [Box.Contains, Box.corner, Box.side, Fin.forall_fin_succ] <;> omega

theorem tenWitness32_is_tiling : IsIncomparableTilingIn ![32, 32, 1] (tenWitness32) :=
  ⟨by rw [tenWitness32_card]; decide, tenWitness32_inside, tenWitness32_incomparable,
    tenWitness32_disjoint, tenWitness32_covers⟩

/-- Explicit ten-tile witness for the 33 × 33 square. -/
def tenWitness33 : Finset Box :=
  {⟨0, 0, 0, 1, 28, 1⟩,
   ⟨0, 28, 0, 20, 5, 1⟩,
   ⟨1, 0, 0, 18, 7, 1⟩,
   ⟨1, 7, 0, 3, 21, 1⟩,
   ⟨4, 7, 0, 15, 10, 1⟩,
   ⟨4, 17, 0, 23, 2, 1⟩,
   ⟨4, 19, 0, 16, 9, 1⟩,
   ⟨19, 0, 0, 8, 17, 1⟩,
   ⟨20, 19, 0, 13, 14, 1⟩,
   ⟨27, 0, 0, 6, 19, 1⟩}

theorem tenWitness33_covers (p : Cell)
    (hp : ∀ i, p i < (![33, 33, 1] : Cell) i) :
    ∃ B ∈ tenWitness33, B.Contains p := by
  have h0 := hp 0
  have h1 := hp 1
  have h2 := hp 2
  change p 0 < 33 at h0
  change p 1 < 33 at h1
  change p 2 < 1 at h2
  simp [tenWitness33, Box.Contains, Box.corner, Box.side, Fin.forall_fin_succ]
  omega

theorem tenWitness33_card : (tenWitness33).card = 10 := by
  simp (disch := simp only [Finset.mem_insert, Finset.mem_singleton, Box.mk.injEq]; omega) only
    [tenWitness33, Finset.card_insert_of_notMem, Finset.card_singleton]

theorem tenWitness33_inside : ∀ B ∈ tenWitness33, B.Inside ![33, 33, 1] := by
  intro B hB
  simp only [tenWitness33, Finset.mem_insert, Finset.mem_singleton] at hB
  rcases hB with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    simp [Box.Inside, Box.corner, Box.side, Fin.forall_fin_succ] <;> omega

set_option maxHeartbeats 4000000 in
theorem tenWitness33_incomparable :
    ∀ A ∈ tenWitness33, ∀ B ∈ tenWitness33, A ≠ B → Incomparable A B := by
  intro A hA B hB hne
  simp only [tenWitness33, Finset.mem_insert, Finset.mem_singleton] at hA hB
  rcases hA with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    rcases hB with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    first
    | exact (hne rfl).elim
    | (simp (disch := omega) only [Incomparable, ten_fits_flat_iff]; omega)

set_option maxHeartbeats 4000000 in
theorem tenWitness33_disjoint :
    ∀ A ∈ tenWitness33, ∀ B ∈ tenWitness33, A ≠ B → A.Disjoint B := by
  intro A hA B hB hne p hp
  simp only [tenWitness33, Finset.mem_insert, Finset.mem_singleton] at hA hB
  rcases hA with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    rcases hB with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    simp_all [Box.Contains, Box.corner, Box.side, Fin.forall_fin_succ] <;> omega

theorem tenWitness33_is_tiling : IsIncomparableTilingIn ![33, 33, 1] (tenWitness33) :=
  ⟨by rw [tenWitness33_card]; decide, tenWitness33_inside, tenWitness33_incomparable,
    tenWitness33_disjoint, tenWitness33_covers⟩

end AstraSquares
