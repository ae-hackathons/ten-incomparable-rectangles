import AstraSquares.Exact.Candidates
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
theorem candidates_10_eq_nil : ∀ n < 27, candidates n 10 = [] := by decide +kernel
#print axioms candidates_10_eq_nil
end AstraSquares.Exact
