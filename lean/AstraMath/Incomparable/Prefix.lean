import AstraMath.Incomparable.Packing

namespace AstraMath.Incomparable

def residualShapes (n : ℕ) (a b : Shape) : List Shape :=
  (allShapes n).filter fun s => decide (a.Compatible s ∧ b.Compatible s)

def residualTable (n : ℕ) (a b : Shape) : List (List Shape) :=
  shapeSets (allShapes n).length (residualShapes n a b) (n^3-a.volume-b.volume)

/-- Proven coverage of a split by two prescribed shapes. -/
theorem tiling_residualTable {n : ℕ} {T : Finset Box}
    (h : IsIncomparableTiling n T) {A B : Box} (hA : A ∈ T) (hB : B ∈ T) (hne : A ≠ B) :
    ∃ R ∈ residualTable n (shape A) (shape B),
      R.toFinset = ((T.image shape).erase (shape A)).erase (shape B) := by
  obtain ⟨hsub,hcomp,hvol,_⟩ := tiling_shapes h
  have ha : shape A ∈ T.image shape := Finset.mem_image.mpr ⟨A,hA,rfl⟩
  have hb : shape B ∈ T.image shape := Finset.mem_image.mpr ⟨B,hB,rfl⟩
  have hab : shape A ≠ shape B := fun he => hne (tiling_shape_injective h hA hB he)
  have hb' : shape B ∈ (T.image shape).erase (shape A) := Finset.mem_erase.mpr ⟨hab.symm,hb⟩
  apply shapeSets_complete
  · exact le_trans (List.length_filter_le _ _) le_rfl
  · intro s hs
    obtain ⟨hsb,hs⟩ := Finset.mem_erase.mp hs
    obtain ⟨hsa,hs⟩ := Finset.mem_erase.mp hs
    exact List.mem_filter.mpr ⟨hsub s hs, by simpa using (And.intro (hcomp _ ha s hs hsa.symm) (hcomp _ hb s hs hsb.symm))⟩
  · intro s hs
    have hs' := Finset.mem_of_mem_erase (Finset.mem_of_mem_erase hs)
    obtain ⟨ha',hab',hbc',_⟩ := (mem_allShapes n s).mp (hsub s hs')
    exact Nat.mul_pos (Nat.mul_pos ha' (lt_of_lt_of_le ha' hab'))
      (lt_of_lt_of_le (lt_of_lt_of_le ha' hab') hbc')
  · intro s hs t ht hst
    exact hcomp s (Finset.mem_of_mem_erase (Finset.mem_of_mem_erase hs))
      t (Finset.mem_of_mem_erase (Finset.mem_of_mem_erase ht)) hst
  · have he1 := Finset.sum_erase_add (T.image shape) Shape.volume ha
    have he2 := Finset.sum_erase_add ((T.image shape).erase (shape A)) Shape.volume hb'
    omega

theorem no_tiling_of_empty_residual {n : ℕ} {A B : Box} (hne : A ≠ B)
    (hc : residualTable n (shape A) (shape B) = []) :
    ∀ T, A ∈ T → B ∈ T → ¬ IsIncomparableTiling n T := by
  intro T hA hB h
  obtain ⟨R,hR,_⟩ := tiling_residualTable h hA hB hne
  rw [hc] at hR
  simp at hR

def prefixProbes (n : ℕ) (A B : Box) : List Cell :=
  (probes n).filter fun p => !containsB A p && !containsB B p

def prefixPlacements (n : ℕ) (A B : Box) (R : List Shape) : List Box :=
  (placements n R).filter fun C => separatedB A C && separatedB B C

/-- A complete residual table plus checked packing shards excludes a prescribed
geometric prefix. The table-coverage proof is independent of its literal data. -/
theorem no_tiling_of_prefix_packings {n : ℕ} (hn : 0 < n) (A B : Box) (hne : A ≠ B)
    (table : List (List Shape)) (ht : residualTable n (shape A) (shape B) = table)
    (hc : ∀ R ∈ table,
      coverSearch R.length (prefixProbes n A B) (prefixPlacements n A B R) = false) :
    ∀ T, A ∈ T → B ∈ T → ¬ IsIncomparableTiling n T := by
  intro T hA hB h
  obtain ⟨R,hR,he⟩ := tiling_residualTable h hA hB hne
  have hf := hc R (ht ▸ hR)
  have htrue : coverSearch R.length (prefixProbes n A B) (prefixPlacements n A B R) = true := by
    apply coverSearch_complete _ _ _ ((T.erase A).erase B)
    · intro C hC
      exact h.2.1 C (Finset.mem_of_mem_erase (Finset.mem_of_mem_erase hC))
    · intro C hC D hD hCD
      exact h.2.2.1 C (Finset.mem_of_mem_erase (Finset.mem_of_mem_erase hC))
        D (Finset.mem_of_mem_erase (Finset.mem_of_mem_erase hD)) hCD
    · intro C hC D hD hCD
      exact h.2.2.2.1 C (Finset.mem_of_mem_erase (Finset.mem_of_mem_erase hC))
        D (Finset.mem_of_mem_erase (Finset.mem_of_mem_erase hD)) hCD
    · intro C hC
      obtain ⟨hCB,hC⟩ := Finset.mem_erase.mp hC
      obtain ⟨hCA,hC⟩ := Finset.mem_erase.mp hC
      apply List.mem_filter.mpr
      constructor
      · apply mem_placements (h.2.1 C hC)
        apply List.mem_toFinset.mp
        rw [he]
        exact Finset.mem_erase.mpr ⟨fun e => hCB (tiling_shape_injective h hC hB e),
          Finset.mem_erase.mpr ⟨fun e => hCA (tiling_shape_injective h hC hA e),
            Finset.mem_image.mpr ⟨C,hC,rfl⟩⟩⟩
      · simp only [Bool.and_eq_true]
        exact ⟨separatedB_complete (h.2.1 A hA) (h.2.1 C hC) (h.2.2.2.1 A hA C hC hCA.symm),
          separatedB_complete (h.2.1 B hB) (h.2.1 C hC) (h.2.2.2.1 B hB C hC hCB.symm)⟩
    · intro p hp
      obtain ⟨hp,hpAB⟩ := List.mem_filter.mp hp
      obtain ⟨C,hC,hCp⟩ := h.2.2.2.2 p (probes_inside hn hp)
      refine ⟨C,Finset.mem_erase.mpr ⟨?_,Finset.mem_erase.mpr ⟨?_,hC⟩⟩,hCp⟩
      · intro e
        subst C
        simp [(containsB_eq_true B p).mpr hCp] at hpAB
      · intro e
        subst C
        simp [(containsB_eq_true A p).mpr hCp] at hpAB
  rw [hf] at htrue
  contradiction

#print axioms tiling_residualTable
#print axioms no_tiling_of_empty_residual
#print axioms no_tiling_of_prefix_packings
end AstraMath.Incomparable
