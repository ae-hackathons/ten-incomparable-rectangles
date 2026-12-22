import AstraSquares.Exact.Probe27Defs
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
theorem probe27_child5 : (probe27.next ⟨(1,4,19),19,4,1,2996878630631838318847559905005509323104398680643517389708937950585714515208608839755245064945907650713686693156371077015874486418313410257595924495⟩).search ![27,27,1] 8 = false := by decide +kernel
#print axioms probe27_child5

theorem probe27_child6 : (probe27.next ⟨(1,5,18),5,18,1,85070267845503844423940843847297531903⟩).search ![27,27,1] 8 = false := by decide +kernel
#print axioms probe27_child6

theorem probe27_child7 : (probe27.next ⟨(1,5,18),18,5,1,46145537271890534899768410650477205224949299842093904356647072468279376611842152492410241074027189201178296152674905154850139756484685201439⟩).search ![27,27,1] 8 = false := by decide +kernel
#print axioms probe27_child7

end AstraSquares.Exact
