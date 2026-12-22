import AstraSquares.Exact.Pack27.S6M00
import AstraSquares.Exact.Pack27.S6M01
import AstraSquares.Exact.Pack27.S6M02
import AstraSquares.Exact.Pack27.S6M03
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
theorem p27s6_18_false : p27s6_18.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s6_18 ![27,27,1] 9 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 12) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 4) (by decide) (by decide) p27s6_18_r0_1 p27s6_18_r1_4) p27s6_18_r4_12) p27s6_18_r12_15)
theorem p27s6_17_false : p27s6_17.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s6_17 ![27,27,1] 9 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 14) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 9) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 3) (by decide) (by decide) p27s6_17_r0_1 p27s6_17_r1_3) p27s6_17_r3_9) p27s6_17_r9_14)
theorem p27s6_16_false : p27s6_16.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s6_16 ![27,27,1] 9 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 14) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 8) (by decide) (by decide) p27s6_16_r0_3 p27s6_16_r3_8) p27s6_16_r8_14)
theorem p27s6_15_false : p27s6_15.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s6_15 ![27,27,1] 9 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 10) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 5) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 3) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) p27s6_15_r0_1 p27s6_15_r1_2) p27s6_15_r2_3) p27s6_15_r3_5) p27s6_15_r5_10) p27s6_15_r10_15)
theorem p27s6_14_false : p27s6_14.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s6_14 ![27,27,1] 9 13 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 13) (by decide) (by decide) p27s6_14_r0_4 p27s6_14_r4_13)
theorem p27s6_13_false : p27s6_13.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s6_13 ![27,27,1] 9 16 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 14) (c := 16) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 14) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 8) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 4) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) p27s6_13_r0_1 p27s6_13_r1_2) p27s6_13_r2_4) p27s6_13_r4_8) p27s6_13_r8_14) p27s6_13_r14_16)
theorem p27s6_12_false : p27s6_12.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s6_12 ![27,27,1] 9 12 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 12) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 10) (by decide) (by decide) p27s6_12_r0_3 p27s6_12_r3_10) p27s6_12_r10_12)
theorem p27s6_11_false : p27s6_11.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s6_11 ![27,27,1] 9 16 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 16) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 9) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 6) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 4) (by decide) (by decide) p27s6_11_r0_2 p27s6_11_r2_4) p27s6_11_r4_6) p27s6_11_r6_9) p27s6_11_r9_16)
theorem p27s6_10_false : p27s6_10.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s6_10 ![27,27,1] 9 12 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 11) (c := 12) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 11) (by decide) (by decide) p27s6_10_r0_3 p27s6_10_r3_11) p27s6_10_r11_12)
theorem p27s6_9_false : p27s6_9.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s6_9 ![27,27,1] 9 16 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 11) (c := 16) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 11) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 8) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 6) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 4) (by decide) (by decide) p27s6_9_r0_2 p27s6_9_r2_4) p27s6_9_r4_6) p27s6_9_r6_8) p27s6_9_r8_11) p27s6_9_r11_16)
theorem p27s6_8_false : p27s6_8.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s6_8 ![27,27,1] 9 11 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 11) (by decide) (by decide) p27s6_8_r0_6 p27s6_8_r6_11)
theorem p27s6_7_0_false : p27s6_7_0.search ![27,27,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s6_7_0 ![27,27,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 15) (by decide) (by decide) p27s6_7_0_r0_12 p27s6_7_0_r12_15)
theorem p27s6_7_false : p27s6_7.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s6_7 ![27,27,1] 9 17 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 14) (c := 17) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 14) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 10) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 7) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 5) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) (AnchorState.rangeFalse_single (S := p27s6_7) (d := ![27,27,1]) (fuel := 9) (i := 0) p27s6_7_0_false) p27s6_7_r1_2) p27s6_7_r2_5) p27s6_7_r5_7) p27s6_7_r7_10) p27s6_7_r10_14) p27s6_7_r14_17)
theorem p27s6_6_false : p27s6_6.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s6_6 ![27,27,1] 9 10 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 10) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 9) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 6) (by decide) (by decide) p27s6_6_r0_2 p27s6_6_r2_6) p27s6_6_r6_9) p27s6_6_r9_10)
theorem p27s6_5_3_false : p27s6_5_3.search ![27,27,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s6_5_3 ![27,27,1] 8 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 14) (by decide) (by decide) p27s6_5_3_r0_12 p27s6_5_3_r12_14)
theorem p27s6_5_1_false : p27s6_5_1.search ![27,27,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s6_5_1 ![27,27,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 15) (by decide) (by decide) p27s6_5_1_r0_10 p27s6_5_1_r10_15)
theorem p27s6_5_false : p27s6_5.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s6_5 ![27,27,1] 9 17 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 15) (c := 17) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 13) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 11) (c := 13) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 11) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 9) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 7) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 5) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 4) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 3) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) p27s6_5_r0_1 (AnchorState.rangeFalse_single (S := p27s6_5) (d := ![27,27,1]) (fuel := 9) (i := 1) p27s6_5_1_false)) p27s6_5_r2_3) (AnchorState.rangeFalse_single (S := p27s6_5) (d := ![27,27,1]) (fuel := 9) (i := 3) p27s6_5_3_false)) p27s6_5_r4_5) p27s6_5_r5_7) p27s6_5_r7_9) p27s6_5_r9_11) p27s6_5_r11_13) p27s6_5_r13_15) p27s6_5_r15_17)
theorem p27s6_4_false : p27s6_4.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s6_4 ![27,27,1] 9 7 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 7) (by decide) (by decide) p27s6_4_r0_6 p27s6_4_r6_7)
theorem p27s6_3_3_false : p27s6_3_3.search ![27,27,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s6_3_3 ![27,27,1] 8 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 14) (by decide) (by decide) p27s6_3_3_r0_12 p27s6_3_3_r12_14)
theorem p27s6_3_1_false : p27s6_3_1.search ![27,27,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s6_3_1 ![27,27,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 15) (by decide) (by decide) p27s6_3_1_r0_10 p27s6_3_1_r10_15)
theorem p27s6_3_false : p27s6_3.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s6_3 ![27,27,1] 9 17 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 15) (c := 17) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 13) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 13) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 10) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 8) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 6) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 4) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 3) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) p27s6_3_r0_1 (AnchorState.rangeFalse_single (S := p27s6_3) (d := ![27,27,1]) (fuel := 9) (i := 1) p27s6_3_1_false)) p27s6_3_r2_3) (AnchorState.rangeFalse_single (S := p27s6_3) (d := ![27,27,1]) (fuel := 9) (i := 3) p27s6_3_3_false)) p27s6_3_r4_6) p27s6_3_r6_8) p27s6_3_r8_10) p27s6_3_r10_13) p27s6_3_r13_15) p27s6_3_r15_17)
theorem p27s6_2_false : p27s6_2.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s6_2 ![27,27,1] 9 6 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 6) (by decide) (by decide) p27s6_2_r0_5 p27s6_2_r5_6)
theorem p27s6_1_3_false : p27s6_1_3.search ![27,27,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s6_1_3 ![27,27,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 15) (by decide) (by decide) p27s6_1_3_r0_10 p27s6_1_3_r10_15)
theorem p27s6_1_1_false : p27s6_1_1.search ![27,27,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s6_1_1 ![27,27,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 15) (by decide) (by decide) p27s6_1_1_r0_10 p27s6_1_1_r10_15)
theorem p27s6_1_false : p27s6_1.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s6_1 ![27,27,1] 9 17 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 16) (c := 17) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 14) (c := 16) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 14) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 11) (c := 12) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 11) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 10) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 9) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 8) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 7) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 6) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 5) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 4) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 3) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) p27s6_1_r0_1 (AnchorState.rangeFalse_single (S := p27s6_1) (d := ![27,27,1]) (fuel := 9) (i := 1) p27s6_1_1_false)) p27s6_1_r2_3) (AnchorState.rangeFalse_single (S := p27s6_1) (d := ![27,27,1]) (fuel := 9) (i := 3) p27s6_1_3_false)) p27s6_1_r4_5) p27s6_1_r5_6) p27s6_1_r6_7) p27s6_1_r7_8) p27s6_1_r8_9) p27s6_1_r9_10) p27s6_1_r10_11) p27s6_1_r11_12) p27s6_1_r12_14) p27s6_1_r14_16) p27s6_1_r16_17)
theorem p27s6_0_2_false : p27s6_0_2.search ![27,27,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s6_0_2 ![27,27,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 15) (by decide) (by decide) p27s6_0_2_r0_12 p27s6_0_2_r12_15)
theorem p27s6_0_false : p27s6_0.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s6_0 ![27,27,1] 9 3 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 3) (by decide) (by decide) p27s6_0_r0_2 (AnchorState.rangeFalse_single (S := p27s6_0) (d := ![27,27,1]) (fuel := 9) (i := 2) p27s6_0_2_false))
theorem p27s6_false : p27s6.search ![27,27,1] (10+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s6 ![27,27,1] 10 19 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 18) (c := 19) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 17) (c := 18) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 16) (c := 17) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 15) (c := 16) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 14) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 13) (c := 14) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 13) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 11) (c := 12) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 11) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 10) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 9) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 8) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 7) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 6) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 5) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 4) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 3) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) (AnchorState.rangeFalse_single (S := p27s6) (d := ![27,27,1]) (fuel := 10) (i := 0) p27s6_0_false) (AnchorState.rangeFalse_single (S := p27s6) (d := ![27,27,1]) (fuel := 10) (i := 1) p27s6_1_false)) (AnchorState.rangeFalse_single (S := p27s6) (d := ![27,27,1]) (fuel := 10) (i := 2) p27s6_2_false)) (AnchorState.rangeFalse_single (S := p27s6) (d := ![27,27,1]) (fuel := 10) (i := 3) p27s6_3_false)) (AnchorState.rangeFalse_single (S := p27s6) (d := ![27,27,1]) (fuel := 10) (i := 4) p27s6_4_false)) (AnchorState.rangeFalse_single (S := p27s6) (d := ![27,27,1]) (fuel := 10) (i := 5) p27s6_5_false)) (AnchorState.rangeFalse_single (S := p27s6) (d := ![27,27,1]) (fuel := 10) (i := 6) p27s6_6_false)) (AnchorState.rangeFalse_single (S := p27s6) (d := ![27,27,1]) (fuel := 10) (i := 7) p27s6_7_false)) (AnchorState.rangeFalse_single (S := p27s6) (d := ![27,27,1]) (fuel := 10) (i := 8) p27s6_8_false)) (AnchorState.rangeFalse_single (S := p27s6) (d := ![27,27,1]) (fuel := 10) (i := 9) p27s6_9_false)) (AnchorState.rangeFalse_single (S := p27s6) (d := ![27,27,1]) (fuel := 10) (i := 10) p27s6_10_false)) (AnchorState.rangeFalse_single (S := p27s6) (d := ![27,27,1]) (fuel := 10) (i := 11) p27s6_11_false)) (AnchorState.rangeFalse_single (S := p27s6) (d := ![27,27,1]) (fuel := 10) (i := 12) p27s6_12_false)) (AnchorState.rangeFalse_single (S := p27s6) (d := ![27,27,1]) (fuel := 10) (i := 13) p27s6_13_false)) (AnchorState.rangeFalse_single (S := p27s6) (d := ![27,27,1]) (fuel := 10) (i := 14) p27s6_14_false)) (AnchorState.rangeFalse_single (S := p27s6) (d := ![27,27,1]) (fuel := 10) (i := 15) p27s6_15_false)) (AnchorState.rangeFalse_single (S := p27s6) (d := ![27,27,1]) (fuel := 10) (i := 16) p27s6_16_false)) (AnchorState.rangeFalse_single (S := p27s6) (d := ![27,27,1]) (fuel := 10) (i := 17) p27s6_17_false)) (AnchorState.rangeFalse_single (S := p27s6) (d := ![27,27,1]) (fuel := 10) (i := 18) p27s6_18_false))
theorem p27s6_packing : packingSearch 27 p27s6R = false := by
  unfold packingSearch productionFuel
  exact p27s6_false
#print axioms p27s6_packing
end AstraSquares.Exact
