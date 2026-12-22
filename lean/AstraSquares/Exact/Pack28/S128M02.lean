import AstraSquares.Exact.Pack28.S128Defs
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
theorem p28s128_18_r2_8 : p28s128_18.rangeFalse ![28,28,1] 9 2 8 = true := by decide +kernel
theorem p28s128_18_r8_14 : p28s128_18.rangeFalse ![28,28,1] 9 8 14 = true := by decide +kernel
end AstraSquares.Exact
