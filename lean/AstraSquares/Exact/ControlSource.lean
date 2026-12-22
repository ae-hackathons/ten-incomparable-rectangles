import AstraSquares.Exact.ControlSets
import AstraSquares.TenWitnesses
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
theorem control29_source : control29.toFinset = tenWitness29.image shape := by decide +kernel
#print axioms control29_source
end AstraSquares.Exact
