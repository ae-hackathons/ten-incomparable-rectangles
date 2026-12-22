import AstraSquares.Exact.Probe28Defs
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
theorem probe28_false : probe28.search ![28,28,1] 10 = false := by decide +kernel
#print axioms probe28_false
end AstraSquares.Exact
