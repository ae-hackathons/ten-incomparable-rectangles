import AstraSquares.Exact.Pack28.S28Defs
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
theorem p28s28_17_r2_8 : p28s28_17.rangeFalse ![28,28,1] 9 2 8 = true := by decide +kernel
theorem p28s28_17_r8_13 : p28s28_17.rangeFalse ![28,28,1] 9 8 13 = true := by decide +kernel
theorem p28s28_18_r0_2 : p28s28_18.rangeFalse ![28,28,1] 9 0 2 = true := by decide +kernel
theorem p28s28_18_r2_9 : p28s28_18.rangeFalse ![28,28,1] 9 2 9 = true := by decide +kernel
theorem p28s28_18_r9_14 : p28s28_18.rangeFalse ![28,28,1] 9 9 14 = true := by decide +kernel
end AstraSquares.Exact
