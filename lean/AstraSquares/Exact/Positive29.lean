import AstraSquares.Exact.ControlSets
namespace AstraSquares.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
theorem positive29 : checkedWitness 29 control29 = true := by decide +kernel
#print axioms positive29
end AstraSquares.Exact
