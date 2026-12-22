import AstraSquares.Exact.Witness
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
theorem highest_index : cellIndex ![28,28,1] ![27,27,0] = 783 := by decide +kernel
theorem highest_mask : boxMask ![28,28,1] ⟨27,27,0,1,1,1⟩ = 2^783 := by decide +kernel
theorem highest_witness : witnessSearch ![28,28,1] 2 (2^783)
    (anchorPieces ![28,28,1] [(1,1,1)]) = some [⟨27,27,0,1,1,1⟩] := by decide +kernel
#print axioms highest_index
#print axioms highest_mask
#print axioms highest_witness
end AstraSquares.Exact
