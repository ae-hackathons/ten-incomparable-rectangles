import AstraSquares.Exact.ControlSets
namespace AstraSquares.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
/-- Intentionally over-restrictive candidate generator for the mutation control. -/
def restrictiveCandidates : List (List AstraMath.Incomparable.Shape) :=
  (candidates 29 10).filter fun R => decide (R ≠ control29)
#eval (decide (control29 ∈ candidates 29 10), decide (control29 ∈ restrictiveCandidates),
  (candidates 29 10).length, restrictiveCandidates.length)
end AstraSquares.Exact
