import AstraSquares.Exact.CandidateComplete
import AstraSquares.Exact.Cand.Small
import AstraSquares.Exact.Cand.C27
import AstraSquares.Exact.Cand.C28Join
import AstraSquares.Exact.Pack27.All
import AstraSquares.Ten
import AstraSquares.ExactStatement

namespace AstraSquares.Exact
open AstraMath.Incomparable

/-! # Negative half for ten tiles

`n ≤ 26`: the certified candidate list is empty. `n = 27`: the seven certified candidate
sets all fail the (proved complete) packing search. `n = 28`: reduced to the 167 certified
candidate sets; the packing refutations are the single remaining input of
`ten_tiles_exactly_of_packing28`. -/

/-- If every candidate set fails to pack, there is no tiling with exactly `k` tiles. -/
theorem no_tiling_of_packing {n k : ℕ} (h : ∀ R ∈ candidates n k, packingSearch n R = false) :
    ¬ ∃ T : Finset Box, IsIncomparableTilingIn ![n,n,1] T ∧ T.card = k := by
  rintro ⟨T, hT, hk⟩
  obtain ⟨R, hR, -, -, -, hp⟩ := rejectionBridge n k T hT hk
  rw [h R hR] at hp
  exact Bool.false_ne_true hp

theorem no_ten_tiles_lt_27 {n : ℕ} (hn : n < 27) :
    ¬ ∃ T : Finset Box, IsIncomparableTilingIn ![n,n,1] T ∧ T.card = 10 :=
  no_tiling_of_packing (by rw [candidates_10_eq_nil n hn]; intro R hR; simp at hR)

theorem no_ten_tiles_27 :
    ¬ ∃ T : Finset Box, IsIncomparableTilingIn ![27,27,1] T ∧ T.card = 10 :=
  no_tiling_of_packing (by rw [candidates_27_10]; exact packing27_all)

/-- Partial negative half, complete without side 28: no ten-tile square of side at most 27. -/
theorem no_ten_tiles_le_27 {n : ℕ} (hn : n ≤ 27) :
    ¬ ∃ T : Finset Box, IsIncomparableTilingIn ![n,n,1] T ∧ T.card = 10 := by
  rcases Nat.lt_or_eq_of_le hn with h | rfl
  · exact no_ten_tiles_lt_27 h
  · exact no_ten_tiles_27

/-- Side 28 reduces to the 167 certified candidate sets. -/
theorem no_ten_tiles_28_of_packing (h28 : ∀ R ∈ cand28, packingSearch 28 R = false) :
    ¬ ∃ T : Finset Box, IsIncomparableTilingIn ![28,28,1] T ∧ T.card = 10 :=
  no_tiling_of_packing (by rw [candidates_28_10]; exact h28)

/-- The frozen exact statement, conditional only on the side-28 packing refutations. -/
theorem ten_tiles_exactly_of_packing28 (h28 : ∀ R ∈ cand28, packingSearch 28 R = false) :
    AstraSquares.TenTilesExactly := by
  intro n
  constructor
  · intro hT
    by_contra hlt
    rcases (show n ≤ 27 ∨ n = 28 by omega) with h | rfl
    · exact no_ten_tiles_le_27 h hT
    · exact no_ten_tiles_28_of_packing h28 hT
  · exact AstraSquares.ten_tiles_from_29 n

#print axioms no_tiling_of_packing
#print axioms no_ten_tiles_lt_27
#print axioms no_ten_tiles_27
#print axioms no_ten_tiles_le_27
#print axioms no_ten_tiles_28_of_packing
#print axioms ten_tiles_exactly_of_packing28
end AstraSquares.Exact
