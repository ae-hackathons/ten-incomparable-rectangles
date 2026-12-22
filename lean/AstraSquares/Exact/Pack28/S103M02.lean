import AstraSquares.Exact.Pack28.S103Defs
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
theorem p28s103_18_r0_2 : p28s103_18.rangeFalse ![28,28,1] 9 0 2 = true := by decide +kernel
theorem p28s103_18_r2_8 : p28s103_18.rangeFalse ![28,28,1] 9 2 8 = true := by decide +kernel
theorem p28s103_18_r8_14 : p28s103_18.rangeFalse ![28,28,1] 9 8 14 = true := by decide +kernel
end AstraSquares.Exact
