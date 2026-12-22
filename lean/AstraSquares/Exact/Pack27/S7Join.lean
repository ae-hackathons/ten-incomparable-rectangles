import AstraSquares.Exact.Pack27.S7M00
import AstraSquares.Exact.Pack27.S7M01
import AstraSquares.Exact.Pack27.S7M02
import AstraSquares.Exact.Pack27.S7M03
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
theorem p27s7_18_false : p27s7_18.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s7_18 ![27,27,1] 9 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 10) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 4) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 3) (by decide) (by decide) p27s7_18_r0_2 p27s7_18_r2_3) p27s7_18_r3_4) p27s7_18_r4_10) p27s7_18_r10_15)
theorem p27s7_17_false : p27s7_17.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s7_17 ![27,27,1] 9 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 7) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 3) (by decide) (by decide) p27s7_17_r0_2 p27s7_17_r2_3) p27s7_17_r3_7) p27s7_17_r7_15)
theorem p27s7_16_false : p27s7_16.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s7_16 ![27,27,1] 9 13 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 13) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 9) (by decide) (by decide) p27s7_16_r0_2 p27s7_16_r2_9) p27s7_16_r9_13)
theorem p27s7_15_false : p27s7_15.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s7_15 ![27,27,1] 9 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 8) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 4) (by decide) (by decide) p27s7_15_r0_1 p27s7_15_r1_4) p27s7_15_r4_8) p27s7_15_r8_15)
theorem p27s7_14_false : p27s7_14.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s7_14 ![27,27,1] 9 13 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 11) (c := 13) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 11) (by decide) (by decide) p27s7_14_r0_4 p27s7_14_r4_11) p27s7_14_r11_13)
theorem p27s7_13_false : p27s7_13.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s7_13 ![27,27,1] 9 16 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 16) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 10) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 6) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 4) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) p27s7_13_r0_1 p27s7_13_r1_2) p27s7_13_r2_4) p27s7_13_r4_6) p27s7_13_r6_10) p27s7_13_r10_16)
theorem p27s7_12_false : p27s7_12.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s7_12 ![27,27,1] 9 12 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 12) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 10) (by decide) (by decide) p27s7_12_r0_3 p27s7_12_r3_10) p27s7_12_r10_12)
theorem p27s7_11_false : p27s7_11.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s7_11 ![27,27,1] 9 16 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 16) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 9) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 6) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 4) (by decide) (by decide) p27s7_11_r0_1 p27s7_11_r1_4) p27s7_11_r4_6) p27s7_11_r6_9) p27s7_11_r9_16)
theorem p27s7_10_false : p27s7_10.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s7_10 ![27,27,1] 9 12 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 11) (c := 12) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 11) (by decide) (by decide) p27s7_10_r0_3 p27s7_10_r3_11) p27s7_10_r11_12)
theorem p27s7_9_false : p27s7_9.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s7_9 ![27,27,1] 9 17 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 13) (c := 17) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 13) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 9) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 7) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 5) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 3) (by decide) (by decide) p27s7_9_r0_1 p27s7_9_r1_3) p27s7_9_r3_5) p27s7_9_r5_7) p27s7_9_r7_9) p27s7_9_r9_13) p27s7_9_r13_17)
theorem p27s7_8_false : p27s7_8.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s7_8 ![27,27,1] 9 11 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 11) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 10) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 6) (by decide) (by decide) p27s7_8_r0_2 p27s7_8_r2_6) p27s7_8_r6_10) p27s7_8_r10_11)
theorem p27s7_7_false : p27s7_7.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s7_7 ![27,27,1] 9 17 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 16) (c := 17) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 16) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 12) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 9) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 6) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 4) (by decide) (by decide) p27s7_7_r0_2 p27s7_7_r2_4) p27s7_7_r4_6) p27s7_7_r6_9) p27s7_7_r9_12) p27s7_7_r12_16) p27s7_7_r16_17)
theorem p27s7_6_false : p27s7_6.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s7_6 ![27,27,1] 9 9 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 9) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 8) (by decide) (by decide) p27s7_6_r0_4 p27s7_6_r4_8) p27s7_6_r8_9)
theorem p27s7_5_3_false : p27s7_5_3.search ![27,27,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s7_5_3 ![27,27,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 15) (by decide) (by decide) p27s7_5_3_r0_9 p27s7_5_3_r9_15)
theorem p27s7_5_1_false : p27s7_5_1.search ![27,27,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s7_5_1 ![27,27,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 11) (c := 15) (by decide) (by decide) p27s7_5_1_r0_11 p27s7_5_1_r11_15)
theorem p27s7_5_false : p27s7_5.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s7_5 ![27,27,1] 9 17 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 15) (c := 17) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 12) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 10) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 8) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 6) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 5) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 4) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 3) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) p27s7_5_r0_1 (AnchorState.rangeFalse_single (S := p27s7_5) (d := ![27,27,1]) (fuel := 9) (i := 1) p27s7_5_1_false)) p27s7_5_r2_3) (AnchorState.rangeFalse_single (S := p27s7_5) (d := ![27,27,1]) (fuel := 9) (i := 3) p27s7_5_3_false)) p27s7_5_r4_5) p27s7_5_r5_6) p27s7_5_r6_8) p27s7_5_r8_10) p27s7_5_r10_12) p27s7_5_r12_15) p27s7_5_r15_17)
theorem p27s7_4_false : p27s7_4.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s7_4 ![27,27,1] 9 8 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 8) (by decide) (by decide) p27s7_4_r0_6 p27s7_4_r6_8)
theorem p27s7_3_3_false : p27s7_3_3.search ![27,27,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s7_3_3 ![27,27,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 15) (by decide) (by decide) p27s7_3_3_r0_9 p27s7_3_3_r9_15)
theorem p27s7_3_1_false : p27s7_3_1.search ![27,27,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s7_3_1 ![27,27,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 15) (by decide) (by decide) p27s7_3_1_r0_10 p27s7_3_1_r10_15)
theorem p27s7_3_false : p27s7_3.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s7_3 ![27,27,1] 9 17 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 15) (c := 17) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 13) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 11) (c := 13) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 11) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 9) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 7) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 6) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 4) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 3) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) p27s7_3_r0_1 (AnchorState.rangeFalse_single (S := p27s7_3) (d := ![27,27,1]) (fuel := 9) (i := 1) p27s7_3_1_false)) p27s7_3_r2_3) (AnchorState.rangeFalse_single (S := p27s7_3) (d := ![27,27,1]) (fuel := 9) (i := 3) p27s7_3_3_false)) p27s7_3_r4_6) p27s7_3_r6_7) p27s7_3_r7_9) p27s7_3_r9_11) p27s7_3_r11_13) p27s7_3_r13_15) p27s7_3_r15_17)
theorem p27s7_2_false : p27s7_2.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s7_2 ![27,27,1] 9 6 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 6) (by decide) (by decide) p27s7_2_r0_5 p27s7_2_r5_6)
theorem p27s7_1_3_false : p27s7_1_3.search ![27,27,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s7_1_3 ![27,27,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 11) (c := 15) (by decide) (by decide) p27s7_1_3_r0_11 p27s7_1_3_r11_15)
theorem p27s7_1_1_false : p27s7_1_1.search ![27,27,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s7_1_1 ![27,27,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 15) (by decide) (by decide) p27s7_1_1_r0_10 p27s7_1_1_r10_15)
theorem p27s7_1_false : p27s7_1.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s7_1 ![27,27,1] 9 17 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 16) (c := 17) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 15) (c := 16) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 14) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 13) (c := 14) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 13) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 11) (c := 12) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 11) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 10) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 9) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 8) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 7) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 6) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 5) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 4) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 3) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) p27s7_1_r0_1 (AnchorState.rangeFalse_single (S := p27s7_1) (d := ![27,27,1]) (fuel := 9) (i := 1) p27s7_1_1_false)) p27s7_1_r2_3) (AnchorState.rangeFalse_single (S := p27s7_1) (d := ![27,27,1]) (fuel := 9) (i := 3) p27s7_1_3_false)) p27s7_1_r4_5) p27s7_1_r5_6) p27s7_1_r6_7) p27s7_1_r7_8) p27s7_1_r8_9) p27s7_1_r9_10) p27s7_1_r10_11) p27s7_1_r11_12) p27s7_1_r12_13) p27s7_1_r13_14) p27s7_1_r14_15) p27s7_1_r15_16) p27s7_1_r16_17)
theorem p27s7_0_3_false : p27s7_0_3.search ![27,27,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s7_0_3 ![27,27,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 14) (c := 15) (by decide) (by decide) p27s7_0_3_r0_14 p27s7_0_3_r14_15)
theorem p27s7_0_false : p27s7_0.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s7_0 ![27,27,1] 9 4 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 4) (by decide) (by decide) p27s7_0_r0_3 (AnchorState.rangeFalse_single (S := p27s7_0) (d := ![27,27,1]) (fuel := 9) (i := 3) p27s7_0_3_false))
theorem p27s7_false : p27s7.search ![27,27,1] (10+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s7 ![27,27,1] 10 19 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 18) (c := 19) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 17) (c := 18) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 16) (c := 17) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 15) (c := 16) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 14) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 13) (c := 14) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 13) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 11) (c := 12) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 11) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 10) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 9) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 8) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 7) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 6) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 5) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 4) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 3) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) (AnchorState.rangeFalse_single (S := p27s7) (d := ![27,27,1]) (fuel := 10) (i := 0) p27s7_0_false) (AnchorState.rangeFalse_single (S := p27s7) (d := ![27,27,1]) (fuel := 10) (i := 1) p27s7_1_false)) (AnchorState.rangeFalse_single (S := p27s7) (d := ![27,27,1]) (fuel := 10) (i := 2) p27s7_2_false)) (AnchorState.rangeFalse_single (S := p27s7) (d := ![27,27,1]) (fuel := 10) (i := 3) p27s7_3_false)) (AnchorState.rangeFalse_single (S := p27s7) (d := ![27,27,1]) (fuel := 10) (i := 4) p27s7_4_false)) (AnchorState.rangeFalse_single (S := p27s7) (d := ![27,27,1]) (fuel := 10) (i := 5) p27s7_5_false)) (AnchorState.rangeFalse_single (S := p27s7) (d := ![27,27,1]) (fuel := 10) (i := 6) p27s7_6_false)) (AnchorState.rangeFalse_single (S := p27s7) (d := ![27,27,1]) (fuel := 10) (i := 7) p27s7_7_false)) (AnchorState.rangeFalse_single (S := p27s7) (d := ![27,27,1]) (fuel := 10) (i := 8) p27s7_8_false)) (AnchorState.rangeFalse_single (S := p27s7) (d := ![27,27,1]) (fuel := 10) (i := 9) p27s7_9_false)) (AnchorState.rangeFalse_single (S := p27s7) (d := ![27,27,1]) (fuel := 10) (i := 10) p27s7_10_false)) (AnchorState.rangeFalse_single (S := p27s7) (d := ![27,27,1]) (fuel := 10) (i := 11) p27s7_11_false)) (AnchorState.rangeFalse_single (S := p27s7) (d := ![27,27,1]) (fuel := 10) (i := 12) p27s7_12_false)) (AnchorState.rangeFalse_single (S := p27s7) (d := ![27,27,1]) (fuel := 10) (i := 13) p27s7_13_false)) (AnchorState.rangeFalse_single (S := p27s7) (d := ![27,27,1]) (fuel := 10) (i := 14) p27s7_14_false)) (AnchorState.rangeFalse_single (S := p27s7) (d := ![27,27,1]) (fuel := 10) (i := 15) p27s7_15_false)) (AnchorState.rangeFalse_single (S := p27s7) (d := ![27,27,1]) (fuel := 10) (i := 16) p27s7_16_false)) (AnchorState.rangeFalse_single (S := p27s7) (d := ![27,27,1]) (fuel := 10) (i := 17) p27s7_17_false)) (AnchorState.rangeFalse_single (S := p27s7) (d := ![27,27,1]) (fuel := 10) (i := 18) p27s7_18_false))
theorem p27s7_packing : packingSearch 27 p27s7R = false := by
  unfold packingSearch productionFuel
  exact p27s7_false
#print axioms p27s7_packing
end AstraSquares.Exact
