import AstraSquares.Exact.ControlSets
namespace AstraSquares.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
theorem positive27 : checkedWitness 27 control27 = true := by decide +kernel
#print axioms positive27
end AstraSquares.Exact
