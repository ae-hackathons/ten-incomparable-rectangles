import AstraSquares.Exact.Candidates
namespace AstraSquares.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
theorem prune_removed_nonempty_same_output : chooseCandidates 11 false 3 1 11 0 = candidates 11 3 := by decide +kernel
theorem prune_removed_nonempty_more_work : candidateWork 11 true 3 1 11 0 < candidateWork 11 false 3 1 11 0 := by decide +kernel
#eval ((candidates 11 3).length, candidateWork 11 true 3 1 11 0, candidateWork 11 false 3 1 11 0)
#print axioms prune_removed_nonempty_same_output
#print axioms prune_removed_nonempty_more_work
end AstraSquares.Exact
