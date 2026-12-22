import AstraSquares.Exact.Probe27Defs
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
theorem probe27_child0 : (probe27.next ⟨(1,2,26),2,26,1,9007199187632127⟩).search ![27,27,1] 8 = false := by decide +kernel
#print axioms probe27_child0

theorem probe27_child1 : (probe27.next ⟨(1,2,26),26,2,1,470292801327059294387334383889257370500724376250821818149098671867873204644308794361895269134836871546213829312383889592737874237746595472873220221110007102112992004800836294734003095542005957285027774467⟩).search ![27,27,1] 8 = false := by decide +kernel
#print axioms probe27_child1

theorem probe27_child2 : (probe27.next ⟨(1,3,20),3,20,1,18889448057817426558975⟩).search ![27,27,1] 8 = false := by decide +kernel
#print axioms probe27_child2

end AstraSquares.Exact
