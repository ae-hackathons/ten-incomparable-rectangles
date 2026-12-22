import AstraSquares.Exact.Pack28.S4Defs
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
theorem p28s4_17_r3_12 : p28s4_17.rangeFalse ![28,28,1] 9 3 12 = true := by decide +kernel
theorem p28s4_17_r12_13 : p28s4_17.rangeFalse ![28,28,1] 9 12 13 = true := by decide +kernel
theorem p28s4_18_r0_2 : p28s4_18.rangeFalse ![28,28,1] 9 0 2 = true := by decide +kernel
theorem p28s4_18_r2_8 : p28s4_18.rangeFalse ![28,28,1] 9 2 8 = true := by decide +kernel
theorem p28s4_18_r8_14 : p28s4_18.rangeFalse ![28,28,1] 9 8 14 = true := by decide +kernel
end AstraSquares.Exact
