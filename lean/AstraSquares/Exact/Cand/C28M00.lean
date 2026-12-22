import AstraSquares.Exact.Cand.C28Lits
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
theorem c28_1_28_2_27 : chooseCandidates 28 true 8 3 26 82 = c28_1_28_2_27_lit := by decide +kernel
theorem c28_1_28_2_26 : chooseCandidates 28 true 8 3 25 80 = c28_1_28_2_26_lit := by decide +kernel
theorem c28_1_28_2_25 : chooseCandidates 28 true 8 3 24 78 = c28_1_28_2_25_lit := by decide +kernel
theorem c28_1_28_2_24 : chooseCandidates 28 true 8 3 23 76 = c28_1_28_2_24_lit := by decide +kernel
theorem c28_1_28_2_23 : chooseCandidates 28 true 8 3 22 74 = c28_1_28_2_23_lit := by decide +kernel
theorem c28_1_28_2_22 : chooseCandidates 28 true 8 3 21 72 = c28_1_28_2_22_lit := by decide +kernel
end AstraSquares.Exact
