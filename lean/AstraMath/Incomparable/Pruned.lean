import AstraMath.Incomparable.Prefix

namespace AstraMath.Incomparable

abbrev TaggedPlacement := Shape × Box

/-- Precompute the shape tag once and discard repeated orientations. -/
def uniquePlacements (n : ℕ) (R : List Shape) : List TaggedPlacement :=
  R.flatMap fun s => (orientations s).eraseDups.flatMap fun (a,b,c) =>
    (List.range (n+1-a)).flatMap fun x =>
      (List.range (n+1-b)).flatMap fun y =>
        (List.range (n+1-c)).map fun z =>
          let B : Box := ⟨x,y,z,a,b,c⟩
          (shape B,B)

theorem mem_uniquePlacements {n : ℕ} {R : List Shape} {B : Box}
    (hB : B.Inside (fun _ => n)) (hs : shape B ∈ R) :
    (shape B,B) ∈ uniquePlacements n R := by
  have h0 := hB 0; have h1 := hB 1; have h2 := hB 2
  simp [Box.side, Box.corner] at h0 h1 h2
  apply List.mem_flatMap.mpr
  refine ⟨shape B,hs,List.mem_flatMap.mpr ⟨(B.a,B.b,B.c),?_,?_⟩⟩
  · exact List.mem_eraseDups.mpr (sides_mem_orientations B)
  · apply List.mem_flatMap.mpr
    refine ⟨B.x,List.mem_range.mpr (by omega),List.mem_flatMap.mpr ⟨B.y,List.mem_range.mpr (by omega),?_⟩⟩
    exact List.mem_map.mpr ⟨B.z,List.mem_range.mpr (by omega),by cases B; rfl⟩

/-- In addition to probing cells, reject a state if any required shape has no
remaining placement. Precomputed tags avoid repeated sorting in the hot loop.
Fuel exhaustion remains unknown (`true`). -/
def prunedSearch : ℕ → List Cell → List TaggedPlacement → List Shape → Bool
  | _, [], _, _ => true
  | 0, _::_, _, _ => true
  | fuel+1, p::ps, P, R =>
    (R.all fun s => P.any fun C => decide (C.1 = s)) &&
    P.any fun B => containsB B.2 p &&
      prunedSearch fuel (ps.filter fun q => !containsB B.2 q)
        (P.filter fun C => decide (C.1 ≠ B.1) && separatedB B.2 C.2)
        (R.filter fun s => decide (s ≠ B.1))

theorem prunedSearch_complete (fuel : ℕ) (Q : List Cell) (P : List TaggedPlacement)
    (R : List Shape) {n : ℕ} (T : Finset Box)
    (hi : ∀ B ∈ T, B.Inside (fun _ => n))
    (hj : Set.InjOn shape (T : Set Box))
    (hd : ∀ A ∈ T, ∀ B ∈ T, A ≠ B → A.Disjoint B)
    (hp : ∀ B ∈ T, (shape B,B) ∈ P)
    (hr : ∀ s ∈ R, ∃ B ∈ T, shape B = s)
    (hq : ∀ p ∈ Q, ∃ B ∈ T, B.Contains p) :
    prunedSearch fuel Q P R = true := by
  induction fuel generalizing Q P R T with
  | zero => cases Q <;> rfl
  | succ fuel ih =>
    cases Q with
    | nil => rfl
    | cons p ps =>
      obtain ⟨B,hB,hBp⟩ := hq p (by simp)
      simp only [prunedSearch, Bool.and_eq_true,List.all_eq_true,List.any_eq_true]
      constructor
      · intro s hs
        obtain ⟨C,hC,he⟩ := hr s hs
        exact ⟨(shape C,C),hp C hC,by simpa using he⟩
      · refine ⟨(shape B,B),hp B hB,(containsB_eq_true B p).mpr hBp,?_⟩
        apply ih _ _ _ (T.erase B)
        · intro C hC
          exact hi C (Finset.mem_of_mem_erase hC)
        · exact hj.mono (by intro C hC; exact Finset.mem_of_mem_erase hC)
        · intro C hC D hD hne
          exact hd C (Finset.mem_of_mem_erase hC) D (Finset.mem_of_mem_erase hD) hne
        · intro C hC
          obtain ⟨hne,hC⟩ := Finset.mem_erase.mp hC
          apply List.mem_filter.mpr
          refine ⟨hp C hC,?_⟩
          simp only [Bool.and_eq_true,decide_eq_true_eq]
          exact ⟨fun he => hne (hj hC hB he),
            separatedB_complete (hi B hB) (hi C hC) (hd B hB C hC hne.symm)⟩
        · intro s hs
          obtain ⟨hs,hsB⟩ := List.mem_filter.mp hs
          obtain ⟨C,hC,he⟩ := hr s hs
          refine ⟨C,Finset.mem_erase.mpr ⟨?_,hC⟩,he⟩
          intro hCB
          subst C
          simp [he] at hsB
        · intro q hq'
          obtain ⟨hqm,hqb⟩ := List.mem_filter.mp hq'
          obtain ⟨C,hC,hCq⟩ := hq q (by simp [hqm])
          refine ⟨C,Finset.mem_erase.mpr ⟨?_,hC⟩,hCq⟩
          intro he
          subst C
          simp [(containsB_eq_true B q).mpr hCq] at hqb

def prunedPrefixPlacements (n : ℕ) (A B : Box) (R : List Shape) : List TaggedPlacement :=
  (uniquePlacements n R).filter fun C => separatedB A C.2 && separatedB B C.2

theorem no_tiling_of_pruned_prefix {n : ℕ} (hn : 0 < n) (A B : Box) (hne : A ≠ B)
    (table : List (List Shape)) (ht : residualTable n (shape A) (shape B) = table)
    (hc : ∀ R ∈ table, prunedSearch R.length (prefixProbes n A B)
      (prunedPrefixPlacements n A B R) R = false) :
    ∀ T, A ∈ T → B ∈ T → ¬ IsIncomparableTiling n T := by
  intro T hA hB h
  obtain ⟨R,hR,he⟩ := tiling_residualTable h hA hB hne
  have hf := hc R (ht ▸ hR)
  have htrue : prunedSearch R.length (prefixProbes n A B)
      (prunedPrefixPlacements n A B R) R = true := by
    apply prunedSearch_complete _ _ _ _ ((T.erase A).erase B)
    · intro C hC
      exact h.2.1 C (Finset.mem_of_mem_erase (Finset.mem_of_mem_erase hC))
    · exact (tiling_shape_injective h).mono (by
        intro C hC; exact Finset.mem_of_mem_erase (Finset.mem_of_mem_erase hC))
    · intro C hC D hD hCD
      exact h.2.2.2.1 C (Finset.mem_of_mem_erase (Finset.mem_of_mem_erase hC))
        D (Finset.mem_of_mem_erase (Finset.mem_of_mem_erase hD)) hCD
    · intro C hC
      obtain ⟨hCB,hC⟩ := Finset.mem_erase.mp hC
      obtain ⟨hCA,hC⟩ := Finset.mem_erase.mp hC
      apply List.mem_filter.mpr
      constructor
      · apply mem_uniquePlacements (h.2.1 C hC)
        apply List.mem_toFinset.mp
        rw [he]
        exact Finset.mem_erase.mpr ⟨fun e => hCB (tiling_shape_injective h hC hB e),
          Finset.mem_erase.mpr ⟨fun e => hCA (tiling_shape_injective h hC hA e),
            Finset.mem_image.mpr ⟨C,hC,rfl⟩⟩⟩
      · simp only [Bool.and_eq_true]
        exact ⟨separatedB_complete (h.2.1 A hA) (h.2.1 C hC) (h.2.2.2.1 A hA C hC hCA.symm),
          separatedB_complete (h.2.1 B hB) (h.2.1 C hC) (h.2.2.2.1 B hB C hC hCB.symm)⟩
    · intro s hs
      have hs' := List.mem_toFinset.mpr hs
      rw [he] at hs'
      obtain ⟨hsB,hs'⟩ := Finset.mem_erase.mp hs'
      obtain ⟨hsA,hs'⟩ := Finset.mem_erase.mp hs'
      obtain ⟨C,hC,rfl⟩ := Finset.mem_image.mp hs'
      exact ⟨C,Finset.mem_erase.mpr ⟨fun e => hsB (congrArg shape e),
        Finset.mem_erase.mpr ⟨fun e => hsA (congrArg shape e),hC⟩⟩,rfl⟩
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

#print axioms prunedSearch_complete
#print axioms no_tiling_of_pruned_prefix
end AstraMath.Incomparable
