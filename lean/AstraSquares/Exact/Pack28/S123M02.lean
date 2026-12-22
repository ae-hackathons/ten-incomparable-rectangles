import AstraSquares.Exact.Pack28.S123Defs
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
theorem p28s123_17_r3_11 : p28s123_17.rangeFalse ![28,28,1] 9 3 11 = true := by decide +kernel
theorem p28s123_17_r11_13 : p28s123_17.rangeFalse ![28,28,1] 9 11 13 = true := by decide +kernel
theorem p28s123_18_r0_2 : p28s123_18.rangeFalse ![28,28,1] 9 0 2 = true := by decide +kernel
theorem p28s123_18_r2_7 : p28s123_18.rangeFalse ![28,28,1] 9 2 7 = true := by decide +kernel
theorem p28s123_18_r7_14 : p28s123_18.rangeFalse ![28,28,1] 9 7 14 = true := by decide +kernel
end AstraSquares.Exact
