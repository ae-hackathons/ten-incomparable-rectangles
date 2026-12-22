import AstraMath.Incomparable.AnchoredMask
namespace AstraMath.Incomparable

structure AnchorState where
  free : ℕ
  pieces : List AnchorPiece

def AnchorState.search (S : AnchorState) (n fuel : ℕ) := anchorSearch n fuel S.free S.pieces

def AnchorState.choices (S : AnchorState) (n : ℕ) : List AnchorPiece :=
  let k := S.free.trailingZeros
  let p := decodeCell n k
  S.pieces.filter fun C => decide (p 0+C.a ≤ n ∧ p 1+C.b ≤ n ∧ p 2+C.c ≤ n) &&
    maskFits S.free (C.origin <<< k)

def AnchorState.next (S : AnchorState) (C : AnchorPiece) : AnchorState :=
  ⟨S.free ^^^ (C.origin <<< S.free.trailingZeros),
    S.pieces.filter fun D => decide (D.tag ≠ C.tag)⟩

theorem AnchorState.false_of_children (S : AnchorState) (n fuel : ℕ)
    (hn : S.free ≠ 0) (L : List AnchorPiece) (he : S.choices n = L)
    (hc : ∀ C ∈ L, (S.next C).search n fuel = false) : S.search n (fuel+1) = false := by
  apply Bool.eq_false_iff.mpr
  intro h
  simp only [AnchorState.search,anchorSearch,ite_eq_right hn,List.any_eq_true,Bool.and_eq_true] at h
  obtain ⟨C,hC,hbound,hfit,hchild⟩ := h
  have hm : C ∈ L := by
    rw [← he]
    exact List.mem_filter.mpr ⟨hC,by simp only [Bool.and_eq_true]; exact ⟨hbound,hfit⟩⟩
  have hf := hc C hm
  dsimp only [AnchorState.search,AnchorState.next] at hf
  rw [hf] at hchild
  contradiction

#print axioms AnchorState.false_of_children
end AstraMath.Incomparable
