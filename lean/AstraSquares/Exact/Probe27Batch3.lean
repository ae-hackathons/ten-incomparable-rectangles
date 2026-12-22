import AstraSquares.Exact.Probe27Defs
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
theorem probe27_child8 : (probe27.next ⟨(1,6,17),6,17,1,5708947257215845307583704638626637796341841919⟩).search ![27,27,1] 8 = false := by decide +kernel
#print axioms probe27_child8

theorem probe27_child9 : (probe27.next ⟨(1,6,17),17,6,1,698712768124261137623318229707033386435192893121491510653872058637103901405982338377988431642063423432225339263321657516196563517503⟩).search ![27,27,1] 8 = false := by decide +kernel
#print axioms probe27_child9

theorem probe27_child10 : (probe27.next ⟨(1,7,16),7,16,1,383118042064374741514191396500398954919036015314272255⟩).search ![27,27,1] 8 = false := by decide +kernel
#print axioms probe27_child10

theorem probe27_child11 : (probe27.next ⟨(1,7,16),16,7,1,10494263582733553136880603003690313734382568066369614649982886589580135151337034760723574154261328726521160168122896422535295⟩).search ![27,27,1] 8 = false := by decide +kernel
#print axioms probe27_child11

end AstraSquares.Exact
