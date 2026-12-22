import AstraSquares.Exact.Search
namespace AstraSquares.Exact
open AstraMath.Incomparable

structure AnchorState where
  free : ℕ
  pieces : List AnchorPiece

def AnchorState.search (S : AnchorState) (d : Cell) (fuel : ℕ) := anchorSearch d fuel S.free S.pieces

def AnchorState.choices (S : AnchorState) (d : Cell) : List AnchorPiece :=
  let k := S.free.trailingZeros
  let p := decodeCell d k
  S.pieces.filter fun C => decide (p 0+C.a ≤ d 0 ∧ p 1+C.b ≤ d 1 ∧ p 2+C.c ≤ d 2) &&
    maskFits S.free (C.origin <<< k)

def AnchorState.next (S : AnchorState) (C : AnchorPiece) : AnchorState :=
  ⟨S.free ^^^ (C.origin <<< S.free.trailingZeros),
    S.pieces.filter fun D => decide (D.tag ≠ C.tag)⟩

theorem AnchorState.false_of_children (S : AnchorState) (d : Cell) (fuel : ℕ)
    (hn : S.free ≠ 0) (L : List AnchorPiece) (he : S.choices d = L)
    (hc : ∀ C ∈ L, (S.next C).search d fuel = false) : S.search d (fuel+1) = false := by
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
end AstraSquares.Exact
