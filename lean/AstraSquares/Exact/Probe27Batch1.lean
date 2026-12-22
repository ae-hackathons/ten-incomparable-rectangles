import AstraSquares.Exact.Probe27Defs
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
theorem probe27_child3 : (probe27.next ⟨(1,3,20),20,3,1,187709312417739720355560898770409801453948805603679558255104642076275740027696431439243698726784344962417349680997928184925723633442012307796329206296608775⟩).search ![27,27,1] 8 = false := by decide +kernel
#print axioms probe27_child3

theorem probe27_child4 : (probe27.next ⟨(1,4,19),4,19,1,1267648191821305193947745222655⟩).search ![27,27,1] 8 = false := by decide +kernel
#print axioms probe27_child4

end AstraSquares.Exact
