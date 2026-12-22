import AstraSquares.Exact.Interface

namespace AstraSquares.Exact
open AstraMath.Incomparable

/-- Slab containment forces the third coordinate and thickness. -/
theorem slab_flat {n : ℕ} {B : Box} (h : B.Inside ![n,n,1]) : B.z = 0 ∧ B.c = 1 := by
  have h2 := h 2
  simp [Box.corner,Box.side] at h2
  omega

theorem slab_shape {n : ℕ} {B : Box} (h : B.Inside ![n,n,1]) :
    shape B = (1,min B.a B.b,max B.a B.b) := by
  have h0 := h 0; have h1 := h 1
  simp [Box.corner,Box.side] at h0 h1
  have hc := (slab_flat h).2
  have hm : 1 ≤ min B.a B.b := le_min h0.1 h1.1
  have hM : 1 ≤ max B.a B.b := le_trans h0.1 (le_max_left _ _)
  simp [shape,sortedSides,hc,min_eq_right hm,min_eq_right hM,max_eq_left hm,max_eq_left hM]

theorem mem_anchorPieces_slab {n : ℕ} {B : Box} {R : List Shape}
    (hi : B.Inside ![n,n,1]) (hs : shape B ∈ R) :
    anchorPiece ![n,n,1] B ∈ anchorPieces ![n,n,1] R := by
  apply List.mem_flatMap.mpr
  refine ⟨shape B,hs,?_⟩
  have hc := (slab_flat hi).2
  rw [slab_shape hi]
  dsimp only
  by_cases hab : B.a ≤ B.b
  · simp only [min_eq_left hab,max_eq_right hab]
    split_ifs with he
    · exact List.mem_map.mpr ⟨(B.a,B.b),by simp,by simp [anchorPiece,slab_shape hi,hc,hab]⟩
    · exact List.mem_map.mpr ⟨(B.a,B.b),by simp,by simp [anchorPiece,slab_shape hi,hc,hab]⟩
  · have hba : B.b ≤ B.a := by omega
    simp only [min_eq_right hba,max_eq_left hba]
    split_ifs with he
    · exfalso
      omega
    · exact List.mem_map.mpr ⟨(B.a,B.b),by simp,by simp [anchorPiece,slab_shape hi,hc,hba]⟩

theorem slab_decode_inside {n k : ℕ} (hn : 0 < n) (hk : k < n*n) :
    ∀ i, decodeCell ![n,n,1] k i < (![n,n,1] : Cell) i := by
  intro i
  fin_cases i
  · simpa [decodeCell] using (Nat.div_lt_iff_lt_mul hn).mpr hk
  · simpa [decodeCell] using Nat.mod_lt k hn
  · simp [decodeCell,Nat.mod_one]

theorem slab_index_decode (n k : ℕ) : cellIndex ![n,n,1] (decodeCell ![n,n,1] k) = k := by
  simpa [cellIndex,decodeCell,Nat.mod_one,Nat.mul_comm,Nat.add_comm] using Nat.mod_add_div k n

/-- All packing-side bridge hypotheses are discharged for actual slab tilings.
Candidate enumeration completeness remains a separate obligation. -/
theorem packingSearch_of_tiling {n : ℕ} {T : Finset Box} {R : List Shape}
    (h : IsIncomparableTilingIn ![n,n,1] T) (he : R.toFinset = T.image shape) :
    packingSearch n R = true := by
  have hj : Set.InjOn shape (T : Set Box) := by
    intro A hA B hB heq
    by_contra hne
    have hi := h.2.2.1 A hA B hB hne
    apply hi.1
    rw [fits_iff_shape,heq]
    exact ⟨le_rfl,le_rfl,le_rfl⟩
  have hn : 0 < n := by
    obtain ⟨B,hB⟩ := Finset.card_pos.mp (lt_of_lt_of_le (by decide : 0 < 2) h.1)
    have hb := h.2.1 B hB 0
    simp [Box.side,Box.corner] at hb
    omega
  apply anchorSearch_complete ![n,n,1] (productionFuel R) (2^(n*n)-1) (anchorPieces ![n,n,1] R) T
    h.2.1 hj h.2.2.2.1
  · intro B hB
    exact mem_anchorPieces_slab (h.2.1 B hB)
      (List.mem_toFinset.mp (he ▸ Finset.mem_image.mpr ⟨B,hB,rfl⟩))
  · intro B hB k hk
    simpa using boxMask_bound (h.2.1 B hB) hk
  · intro k hk
    have hkn : k < n*n := by simpa using hk
    obtain ⟨B,hB,hBp⟩ := h.2.2.2.2 (decodeCell ![n,n,1] k) (slab_decode_inside hn hkn)
    exact ⟨B,hB,(boxMask_bit ![n,n,1] B k).mpr ⟨_,hBp,slab_index_decode n k⟩⟩

/-- The remaining obligation includes slab geometry, area bounds, ordering,
and completeness of every pruning rule in the actual candidate enumerator. -/
def CandidateCompleteness : Prop :=
  ∀ (n k : ℕ) (T : Finset Box),
    IsIncomparableTilingIn ![n,n,1] T → T.card = k →
    ∃ R ∈ candidates n k, R.toFinset = T.image shape ∧ R.length = k ∧ R.Nodup

theorem rejectionBridge_of_candidates (hc : CandidateCompleteness) : RejectionBridge := by
  intro n k T h hk
  obtain ⟨R,hR,he,hlen,hdup⟩ := hc n k T h hk
  exact ⟨R,hR,he,hlen,hdup,packingSearch_of_tiling h he⟩

#print axioms rejectionBridge_of_candidates
#print axioms packingSearch_of_tiling
end AstraSquares.Exact
