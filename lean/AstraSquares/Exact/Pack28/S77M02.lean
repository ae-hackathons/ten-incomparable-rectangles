import AstraSquares.Exact.Pack28.S77Defs
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
theorem p28s77_18_r1_3 : p28s77_18.rangeFalse ![28,28,1] 9 1 3 = true := by decide +kernel
theorem p28s77_18_r3_8 : p28s77_18.rangeFalse ![28,28,1] 9 3 8 = true := by decide +kernel
theorem p28s77_18_r8_15 : p28s77_18.rangeFalse ![28,28,1] 9 8 15 = true := by decide +kernel
end AstraSquares.Exact
