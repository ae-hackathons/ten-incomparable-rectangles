import AstraSquares.Exact.Probe27Defs
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
theorem probe27_child12 : (probe27.next ⟨(1,8,15),8,15,1,25710224261983019102466844883394792222887484832683783480180735⟩).search ![27,27,1] 8 = false := by decide +kernel
#print axioms probe27_child12

theorem probe27_child13 : (probe27.next ⟨(1,8,15),15,8,1,156992369608443555981187942808363733462200557676606040755690791495609850371385175880514695966844414706240479570166015⟩).search ![27,27,1] 8 = false := by decide +kernel
#print axioms probe27_child13

theorem probe27_child14 : (probe27.next ⟨(1,9,10),9,10,1,107734475179618392385006689511885752122237386809792014681244193260543⟩).search ![27,27,1] 8 = false := by decide +kernel
#print axioms probe27_child14

theorem probe27_child15 : (probe27.next ⟨(1,9,10),10,9,1,7222870854628616582919118920806765790624180694829587641762728792248631165439⟩).search ![27,27,1] 8 = false := by decide +kernel
#print axioms probe27_child15

end AstraSquares.Exact
