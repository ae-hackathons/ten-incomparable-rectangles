import AstraSquares.Exact.TenNegative
import AstraSquares.Exact.Pack28.S51Join

namespace AstraSquares.Exact
open AstraMath.Incomparable

/-! Phase B1 audit: every certified result and its axioms. -/

#print axioms candidateCompleteness
#print axioms rejectionBridge
#print axioms AnchorState.false_of_rangeFalse_len
#print axioms chooseCandidates_split
#print axioms candidates_10_eq_nil
#print axioms candidates_27_10
#print axioms candidates_28_10
#print axioms packing27_all
#print axioms no_tiling_of_packing
#print axioms no_ten_tiles_lt_27
#print axioms no_ten_tiles_27
#print axioms no_ten_tiles_le_27
#print axioms no_ten_tiles_28_of_packing
#print axioms ten_tiles_exactly_of_packing28
#print axioms p28s51_packing

/-- The conditional theorem concludes exactly the frozen statement. -/
example : (∀ R ∈ cand28, packingSearch 28 R = false) → AstraSquares.TenTilesExactly :=
  ten_tiles_exactly_of_packing28

/-- The frozen rejection contract from Phase A is now a theorem. -/
example : RejectionBridge := rejectionBridge

/-- The negative half below 28, against the frozen tiling predicate. -/
example : ∀ n ≤ 27, ¬ ∃ T : Finset Box, IsIncomparableTilingIn ![n,n,1] T ∧ T.card = 10 :=
  fun _ hn => no_ten_tiles_le_27 hn

end AstraSquares.Exact
