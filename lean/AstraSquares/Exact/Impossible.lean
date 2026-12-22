import AstraSquares.Exact.Witness
namespace AstraSquares.Exact
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
theorem impossible : packingSearch 2 [(1,1,3)] = false := by decide +kernel
theorem impossible_witness : findPacking 2 [(1,1,3)] = none := by decide +kernel
#print axioms impossible
#print axioms impossible_witness
end AstraSquares.Exact
