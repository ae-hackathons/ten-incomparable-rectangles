import AstraSquares.Exact.Candidates
namespace AstraSquares.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
theorem candidate_count_27 : (candidates 27 10).length = 7 := by decide +kernel
#print axioms candidate_count_27
end AstraSquares.Exact
