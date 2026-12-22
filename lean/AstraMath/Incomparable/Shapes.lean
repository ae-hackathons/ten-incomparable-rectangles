import AstraMath.Incomparable.Check

namespace AstraMath.Incomparable

abbrev Shape := ℕ × ℕ × ℕ

def Shape.volume (s : Shape) : ℕ := s.1 * s.2.1 * s.2.2

def shape (B : Box) : Shape := (sortedSides B 0, sortedSides B 1, sortedSides B 2)

def Shape.LE (s t : Shape) : Prop := s.1 ≤ t.1 ∧ s.2.1 ≤ t.2.1 ∧ s.2.2 ≤ t.2.2
instance (s t : Shape) : Decidable (s.LE t) := inferInstanceAs (Decidable (_ ∧ _ ∧ _))

def Shape.Compatible (s t : Shape) : Prop := ¬ s.LE t ∧ ¬ t.LE s
instance (s t : Shape) : Decidable (s.Compatible t) := inferInstanceAs (Decidable (_ ∧ _))

theorem fits_iff_shape (A B : Box) : Fits A B ↔ (shape A).LE (shape B) := by
  rw [fits_iff_sorted]
  simp [Shape.LE, shape, Fin.forall_fin_succ]

theorem incomparable_iff_shape (A B : Box) :
    Incomparable A B ↔ (shape A).Compatible (shape B) := by
  simp [Incomparable, Shape.Compatible, fits_iff_shape]

theorem shape_volume (B : Box) : (shape B).volume = B.a * B.b * B.c := by
  change min (min B.a B.b) B.c *
    max (min B.a B.b) (min (max B.a B.b) B.c) * max (max B.a B.b) B.c = _
  simp only [min_def, max_def]
  split_ifs <;> first | omega | ring


/-- Positive sorted shapes, including the whole cube; completeness is proved below. -/
def allShapes (n : ℕ) : List Shape :=
  (List.range (n+1)).flatMap fun a =>
    (List.range (n+1)).flatMap fun b =>
      ((List.range (n+1)).filter fun c => decide (0 < a ∧ a ≤ b ∧ b ≤ c)).map
        fun c => (a,b,c)

theorem mem_allShapes (n : ℕ) (s : Shape) :
    s ∈ allShapes n ↔ 0 < s.1 ∧ s.1 ≤ s.2.1 ∧ s.2.1 ≤ s.2.2 ∧ s.2.2 ≤ n := by
  rcases s with ⟨a,b,c⟩
  simp [allShapes]
  omega

theorem shape_mem_allShapes {B : Box} {n : ℕ} (h : B.Inside (fun _ => n)) :
    shape B ∈ allShapes n := by
  rw [mem_allShapes]
  have h0 := h 0
  have h1 := h 1
  have h2 := h 2
  simp [Box.Inside, Box.side, Box.corner] at h0 h1 h2
  simp [shape, sortedSides]
  omega

/-- Explicit lattice cells, with finite cardinality equal to box volume. -/
def Box.cells (B : Box) : Finset (ℕ × ℕ × ℕ) :=
  Finset.Ico B.x (B.x+B.a) ×ˢ (Finset.Ico B.y (B.y+B.b) ×ˢ Finset.Ico B.z (B.z+B.c))

def cubeCells (n : ℕ) : Finset (ℕ × ℕ × ℕ) :=
  Finset.range n ×ˢ (Finset.range n ×ˢ Finset.range n)

theorem mem_cells (B : Box) (p : ℕ × ℕ × ℕ) :
    p ∈ B.cells ↔ B.Contains ![p.1, p.2.1, p.2.2] := by
  simp [Box.cells, Box.Contains, Box.corner, Box.side, Fin.forall_fin_succ, and_assoc]

theorem card_cells (B : Box) : B.cells.card = B.a * B.b * B.c := by
  simp [Box.cells, Finset.card_product, Nat.mul_assoc]

theorem tiling_cells {n : ℕ} {T : Finset Box} (h : IsIncomparableTiling n T) :
    T.biUnion Box.cells = cubeCells n := by
  ext p
  simp only [Finset.mem_biUnion]
  constructor
  · rintro ⟨B,hB,hp⟩
    have hc := (mem_cells B p).mp hp
    have hi := h.2.1 B hB
    have c0 := hc 0; have c1 := hc 1; have c2 := hc 2
    have i0 := hi 0; have i1 := hi 1; have i2 := hi 2
    simp [Box.corner, Box.side] at c0 c1 c2 i0 i1 i2
    simp [cubeCells]
    omega
  · intro hp
    have hp' : ∀ i : Fin 3, (![p.1, p.2.1, p.2.2] : Cell) i < n := by
      simp [cubeCells] at hp
      intro i
      fin_cases i <;> simp_all
    obtain ⟨B,hB,hc⟩ := h.2.2.2.2 _ hp'
    exact ⟨B,hB,(mem_cells B p).mpr hc⟩

theorem tiling_volume {n : ℕ} {T : Finset Box} (h : IsIncomparableTiling n T) :
    ∑ B ∈ T, (shape B).volume = n^3 := by
  have hd : (T : Set Box).PairwiseDisjoint Box.cells := by
    intro A hA B hB hne
    apply Finset.disjoint_left.mpr
    intro p hpA hpB
    exact h.2.2.2.1 A hA B hB hne _ ⟨(mem_cells A p).mp hpA, (mem_cells B p).mp hpB⟩
  have he := Finset.card_biUnion hd
  rw [tiling_cells h] at he
  simpa [cubeCells, card_cells, shape_volume, pow_succ, Nat.mul_assoc] using he.symm

theorem tiling_shape_injective {n : ℕ} {T : Finset Box} (h : IsIncomparableTiling n T) :
    Set.InjOn shape (T : Set Box) := by
  intro A hA B hB he
  by_contra hne
  have hi := h.2.2.1 A hA B hB hne
  apply hi.1
  rw [fits_iff_shape, he]
  exact ⟨le_rfl,le_rfl,le_rfl⟩

/-- Every tiling yields distinct, pairwise incomparable shapes of total volume n³. -/
theorem tiling_shapes {n : ℕ} {T : Finset Box} (h : IsIncomparableTiling n T) :
    let S := T.image shape
    (∀ s ∈ S, s ∈ allShapes n) ∧
    (∀ s ∈ S, ∀ t ∈ S, s ≠ t → s.Compatible t) ∧
    (∑ s ∈ S, s.volume) = n^3 ∧ 2 ≤ S.card := by
  dsimp
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro s hs
    obtain ⟨B,hB,rfl⟩ := Finset.mem_image.mp hs
    exact shape_mem_allShapes (h.2.1 B hB)
  · intro s hs t ht hne
    obtain ⟨A,hA,rfl⟩ := Finset.mem_image.mp hs
    obtain ⟨B,hB,rfl⟩ := Finset.mem_image.mp ht
    exact (incomparable_iff_shape A B).mp (h.2.2.1 A hA B hB (fun he => hne (congrArg shape he)))
  · rw [Finset.sum_image (tiling_shape_injective h)]
    exact tiling_volume h
  · rw [Finset.card_image_of_injOn (tiling_shape_injective h)]
    exact h.1

#print axioms tiling_shapes
end AstraMath.Incomparable
