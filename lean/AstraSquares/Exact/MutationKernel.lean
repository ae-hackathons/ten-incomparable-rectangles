import AstraSquares.Exact.Candidates
namespace AstraSquares.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
theorem prune_removed_same_output : chooseCandidates 7 false 3 1 7 0 = candidates 7 3 := by decide +kernel
theorem prune_removed_more_work : candidateWork 7 true 3 1 7 0 < candidateWork 7 false 3 1 7 0 := by decide +kernel
#eval ((candidates 7 3).length, candidateWork 7 true 3 1 7 0, candidateWork 7 false 3 1 7 0)
#print axioms prune_removed_same_output
#print axioms prune_removed_more_work
end AstraSquares.Exact
