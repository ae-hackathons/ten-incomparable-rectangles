import AstraSquares.Exact.Pack28.S14Defs
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
theorem p28s14_18_r9_14 : p28s14_18.rangeFalse ![28,28,1] 9 9 14 = true := by decide +kernel
end AstraSquares.Exact
