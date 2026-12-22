import AstraSquares.Exact.Pack28.S84Defs
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
theorem p28s84_18_r0_1 : p28s84_18.rangeFalse ![28,28,1] 9 0 1 = true := by decide +kernel
theorem p28s84_18_r1_3 : p28s84_18.rangeFalse ![28,28,1] 9 1 3 = true := by decide +kernel
theorem p28s84_18_r3_7 : p28s84_18.rangeFalse ![28,28,1] 9 3 7 = true := by decide +kernel
theorem p28s84_18_r7_15 : p28s84_18.rangeFalse ![28,28,1] 9 7 15 = true := by decide +kernel
end AstraSquares.Exact
