import AstraSquares.Exact.Pack28.S122Defs
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
theorem p28s122_18_r0_3 : p28s122_18.rangeFalse ![28,28,1] 9 0 3 = true := by decide +kernel
theorem p28s122_18_r3_12 : p28s122_18.rangeFalse ![28,28,1] 9 3 12 = true := by decide +kernel
theorem p28s122_18_r12_13 : p28s122_18.rangeFalse ![28,28,1] 9 12 13 = true := by decide +kernel
end AstraSquares.Exact
