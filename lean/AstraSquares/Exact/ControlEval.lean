import AstraSquares.Exact.ControlSets
namespace AstraSquares.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
#eval findPacking 29 control29
#eval checkedWitness 29 control29
#eval findPacking 27 control27
#eval checkedWitness 27 control27
#eval decide (control29 ∈ candidates 29 10)
#eval decide (control27 ∈ candidates 27 8)
end AstraSquares.Exact
