import AstraSquares.Exact.Pack28.S48M00
import AstraSquares.Exact.Pack28.S48M01
import AstraSquares.Exact.Pack28.S48M02
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
theorem p28s48_18_false : p28s48_18.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s48_18 ![28,28,1] 9 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 8) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 3) (by decide) (by decide) p28s48_18_r0_1 p28s48_18_r1_3) p28s48_18_r3_8) p28s48_18_r8_15)
theorem p28s48_17_false : p28s48_17.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s48_17 ![28,28,1] 9 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 14) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 10) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 4) (by decide) (by decide) p28s48_17_r0_1 p28s48_17_r1_4) p28s48_17_r4_10) p28s48_17_r10_14)
theorem p28s48_16_false : p28s48_16.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s48_16 ![28,28,1] 9 13 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 13) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 7) (by decide) (by decide) p28s48_16_r0_2 p28s48_16_r2_7) p28s48_16_r7_13)
theorem p28s48_15_false : p28s48_15.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s48_15 ![28,28,1] 9 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 13) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 13) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 7) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 3) (by decide) (by decide) p28s48_15_r0_1 p28s48_15_r1_3) p28s48_15_r3_7) p28s48_15_r7_13) p28s48_15_r13_15)
theorem p28s48_14_false : p28s48_14.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s48_14 ![28,28,1] 9 11 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 11) (by decide) (by decide) p28s48_14_r0_3 p28s48_14_r3_11)
theorem p28s48_13_false : p28s48_13.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s48_13 ![28,28,1] 9 16 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 15) (c := 16) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 9) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 6) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 3) (by decide) (by decide) p28s48_13_r0_1 p28s48_13_r1_3) p28s48_13_r3_6) p28s48_13_r6_9) p28s48_13_r9_15) p28s48_13_r15_16)
theorem p28s48_12_false : p28s48_12.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s48_12 ![28,28,1] 9 11 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 11) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 10) (by decide) (by decide) p28s48_12_r0_3 p28s48_12_r3_10) p28s48_12_r10_11)
theorem p28s48_11_0_false : p28s48_11_0.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s48_11_0 ![28,28,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 13) (c := 15) (by decide) (by decide) p28s48_11_0_r0_13 p28s48_11_0_r13_15)
theorem p28s48_11_false : p28s48_11.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s48_11 ![28,28,1] 9 16 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 16) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 12) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 8) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 6) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 4) (by decide) (by decide) (AnchorState.rangeFalse_single (S := p28s48_11) (d := ![28,28,1]) (fuel := 9) (i := 0) p28s48_11_0_false) p28s48_11_r1_4) p28s48_11_r4_6) p28s48_11_r6_8) p28s48_11_r8_12) p28s48_11_r12_16)
theorem p28s48_10_false : p28s48_10.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s48_10 ![28,28,1] 9 10 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 10) (by decide) (by decide) p28s48_10_r0_4 p28s48_10_r4_10)
theorem p28s48_9_0_false : p28s48_9_0.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s48_9_0 ![28,28,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 13) (c := 15) (by decide) (by decide) p28s48_9_0_r0_13 p28s48_9_0_r13_15)
theorem p28s48_9_false : p28s48_9.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s48_9 ![28,28,1] 9 16 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 13) (c := 16) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 13) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 10) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 8) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 6) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 3) (by decide) (by decide) (AnchorState.rangeFalse_single (S := p28s48_9) (d := ![28,28,1]) (fuel := 9) (i := 0) p28s48_9_0_false) p28s48_9_r1_3) p28s48_9_r3_6) p28s48_9_r6_8) p28s48_9_r8_10) p28s48_9_r10_13) p28s48_9_r13_16)
theorem p28s48_8_false : p28s48_8.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s48_8 ![28,28,1] 9 10 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 10) (by decide) (by decide) p28s48_8_r0_6 p28s48_8_r6_10)
theorem p28s48_7_0_false : p28s48_7_0.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s48_7_0 ![28,28,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 14) (c := 15) (by decide) (by decide) p28s48_7_0_r0_14 p28s48_7_0_r14_15)
theorem p28s48_7_false : p28s48_7.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s48_7 ![28,28,1] 9 16 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 13) (c := 16) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 13) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 10) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 8) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 6) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 4) (by decide) (by decide) (AnchorState.rangeFalse_single (S := p28s48_7) (d := ![28,28,1]) (fuel := 9) (i := 0) p28s48_7_0_false) p28s48_7_r1_4) p28s48_7_r4_6) p28s48_7_r6_8) p28s48_7_r8_10) p28s48_7_r10_13) p28s48_7_r13_16)
theorem p28s48_6_false : p28s48_6.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s48_6 ![28,28,1] 9 9 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 9) (by decide) (by decide) p28s48_6_r0_7 p28s48_6_r7_9)
theorem p28s48_5_2_false : p28s48_5_2.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s48_5_2 ![28,28,1] 8 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 13) (c := 14) (by decide) (by decide) p28s48_5_2_r0_13 p28s48_5_2_r13_14)
theorem p28s48_5_0_false : p28s48_5_0.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s48_5_0 ![28,28,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 15) (by decide) (by decide) p28s48_5_0_r0_10 p28s48_5_0_r10_15)
theorem p28s48_5_false : p28s48_5.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s48_5 ![28,28,1] 9 16 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 15) (c := 16) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 13) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 11) (c := 13) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 11) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 9) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 7) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 5) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 3) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) (AnchorState.rangeFalse_single (S := p28s48_5) (d := ![28,28,1]) (fuel := 9) (i := 0) p28s48_5_0_false) p28s48_5_r1_2) (AnchorState.rangeFalse_single (S := p28s48_5) (d := ![28,28,1]) (fuel := 9) (i := 2) p28s48_5_2_false)) p28s48_5_r3_5) p28s48_5_r5_7) p28s48_5_r7_9) p28s48_5_r9_11) p28s48_5_r11_13) p28s48_5_r13_15) p28s48_5_r15_16)
theorem p28s48_4_false : p28s48_4.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s48_4 ![28,28,1] 9 7 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 7) (by decide) (by decide) p28s48_4_r0_6 p28s48_4_r6_7)
theorem p28s48_3_2_false : p28s48_3_2.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s48_3_2 ![28,28,1] 8 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 13) (c := 14) (by decide) (by decide) p28s48_3_2_r0_13 p28s48_3_2_r13_14)
theorem p28s48_3_0_false : p28s48_3_0.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s48_3_0 ![28,28,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 15) (by decide) (by decide) p28s48_3_0_r0_9 p28s48_3_0_r9_15)
theorem p28s48_3_false : p28s48_3.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s48_3 ![28,28,1] 9 16 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 15) (c := 16) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 13) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 11) (c := 13) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 11) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 9) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 7) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 6) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 5) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 3) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) (AnchorState.rangeFalse_single (S := p28s48_3) (d := ![28,28,1]) (fuel := 9) (i := 0) p28s48_3_0_false) p28s48_3_r1_2) (AnchorState.rangeFalse_single (S := p28s48_3) (d := ![28,28,1]) (fuel := 9) (i := 2) p28s48_3_2_false)) p28s48_3_r3_5) p28s48_3_r5_6) p28s48_3_r6_7) p28s48_3_r7_9) p28s48_3_r9_11) p28s48_3_r11_13) p28s48_3_r13_15) p28s48_3_r15_16)
theorem p28s48_1_9_false : p28s48_1_9.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s48_1_9 ![28,28,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 13) (c := 15) (by decide) (by decide) p28s48_1_9_r0_13 p28s48_1_9_r13_15)
theorem p28s48_1_7_false : p28s48_1_7.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s48_1_7 ![28,28,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 13) (c := 15) (by decide) (by decide) p28s48_1_7_r0_13 p28s48_1_7_r13_15)
theorem p28s48_1_5_false : p28s48_1_5.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s48_1_5 ![28,28,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 14) (c := 15) (by decide) (by decide) p28s48_1_5_r0_14 p28s48_1_5_r14_15)
theorem p28s48_1_3_false : p28s48_1_3.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s48_1_3 ![28,28,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 15) (by decide) (by decide) p28s48_1_3_r0_10 p28s48_1_3_r10_15)
theorem p28s48_1_1_false : p28s48_1_1.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s48_1_1 ![28,28,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 15) (by decide) (by decide) p28s48_1_1_r0_9 p28s48_1_1_r9_15)
theorem p28s48_1_false : p28s48_1.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s48_1 ![28,28,1] 9 17 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 16) (c := 17) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 15) (c := 16) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 14) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 13) (c := 14) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 13) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 11) (c := 12) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 11) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 10) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 9) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 8) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 7) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 6) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 5) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 4) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 3) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) p28s48_1_r0_1 (AnchorState.rangeFalse_single (S := p28s48_1) (d := ![28,28,1]) (fuel := 9) (i := 1) p28s48_1_1_false)) p28s48_1_r2_3) (AnchorState.rangeFalse_single (S := p28s48_1) (d := ![28,28,1]) (fuel := 9) (i := 3) p28s48_1_3_false)) p28s48_1_r4_5) (AnchorState.rangeFalse_single (S := p28s48_1) (d := ![28,28,1]) (fuel := 9) (i := 5) p28s48_1_5_false)) p28s48_1_r6_7) (AnchorState.rangeFalse_single (S := p28s48_1) (d := ![28,28,1]) (fuel := 9) (i := 7) p28s48_1_7_false)) p28s48_1_r8_9) (AnchorState.rangeFalse_single (S := p28s48_1) (d := ![28,28,1]) (fuel := 9) (i := 9) p28s48_1_9_false)) p28s48_1_r10_11) p28s48_1_r11_12) p28s48_1_r12_13) p28s48_1_r13_14) p28s48_1_r14_15) p28s48_1_r15_16) p28s48_1_r16_17)
theorem p28s48_0_13_false : p28s48_0_13.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s48_0_13 ![28,28,1] 8 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 14) (by decide) (by decide) p28s48_0_13_r0_12 p28s48_0_13_r12_14)
theorem p28s48_0_11_false : p28s48_0_11.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s48_0_11 ![28,28,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 15) (by decide) (by decide) p28s48_0_11_r0_12 p28s48_0_11_r12_15)
theorem p28s48_0_7_false : p28s48_0_7.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s48_0_7 ![28,28,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 11) (c := 15) (by decide) (by decide) p28s48_0_7_r0_11 p28s48_0_7_r11_15)
theorem p28s48_0_5_false : p28s48_0_5.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s48_0_5 ![28,28,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 15) (by decide) (by decide) p28s48_0_5_r0_9 p28s48_0_5_r9_15)
theorem p28s48_0_3_false : p28s48_0_3.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s48_0_3 ![28,28,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 15) (by decide) (by decide) p28s48_0_3_r0_6 p28s48_0_3_r6_15)
theorem p28s48_0_1_false : p28s48_0_1.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s48_0_1 ![28,28,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 15) (by decide) (by decide) p28s48_0_1_r0_7 p28s48_0_1_r7_15)
theorem p28s48_0_false : p28s48_0.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s48_0 ![28,28,1] 9 17 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 16) (c := 17) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 15) (c := 16) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 14) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 13) (c := 14) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 13) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 11) (c := 12) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 11) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 10) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 9) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 8) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 7) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 6) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 5) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 4) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 3) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) p28s48_0_r0_1 (AnchorState.rangeFalse_single (S := p28s48_0) (d := ![28,28,1]) (fuel := 9) (i := 1) p28s48_0_1_false)) p28s48_0_r2_3) (AnchorState.rangeFalse_single (S := p28s48_0) (d := ![28,28,1]) (fuel := 9) (i := 3) p28s48_0_3_false)) p28s48_0_r4_5) (AnchorState.rangeFalse_single (S := p28s48_0) (d := ![28,28,1]) (fuel := 9) (i := 5) p28s48_0_5_false)) p28s48_0_r6_7) (AnchorState.rangeFalse_single (S := p28s48_0) (d := ![28,28,1]) (fuel := 9) (i := 7) p28s48_0_7_false)) p28s48_0_r8_9) p28s48_0_r9_10) p28s48_0_r10_11) (AnchorState.rangeFalse_single (S := p28s48_0) (d := ![28,28,1]) (fuel := 9) (i := 11) p28s48_0_11_false)) p28s48_0_r12_13) (AnchorState.rangeFalse_single (S := p28s48_0) (d := ![28,28,1]) (fuel := 9) (i := 13) p28s48_0_13_false)) p28s48_0_r14_15) p28s48_0_r15_16) p28s48_0_r16_17)
theorem p28s48_false : p28s48.search ![28,28,1] (10+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s48 ![28,28,1] 10 19 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 18) (c := 19) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 17) (c := 18) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 16) (c := 17) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 15) (c := 16) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 14) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 13) (c := 14) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 13) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 11) (c := 12) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 11) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 10) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 9) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 8) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 7) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 6) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 5) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 4) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 3) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) (AnchorState.rangeFalse_single (S := p28s48) (d := ![28,28,1]) (fuel := 10) (i := 0) p28s48_0_false) (AnchorState.rangeFalse_single (S := p28s48) (d := ![28,28,1]) (fuel := 10) (i := 1) p28s48_1_false)) p28s48_r2_3) (AnchorState.rangeFalse_single (S := p28s48) (d := ![28,28,1]) (fuel := 10) (i := 3) p28s48_3_false)) (AnchorState.rangeFalse_single (S := p28s48) (d := ![28,28,1]) (fuel := 10) (i := 4) p28s48_4_false)) (AnchorState.rangeFalse_single (S := p28s48) (d := ![28,28,1]) (fuel := 10) (i := 5) p28s48_5_false)) (AnchorState.rangeFalse_single (S := p28s48) (d := ![28,28,1]) (fuel := 10) (i := 6) p28s48_6_false)) (AnchorState.rangeFalse_single (S := p28s48) (d := ![28,28,1]) (fuel := 10) (i := 7) p28s48_7_false)) (AnchorState.rangeFalse_single (S := p28s48) (d := ![28,28,1]) (fuel := 10) (i := 8) p28s48_8_false)) (AnchorState.rangeFalse_single (S := p28s48) (d := ![28,28,1]) (fuel := 10) (i := 9) p28s48_9_false)) (AnchorState.rangeFalse_single (S := p28s48) (d := ![28,28,1]) (fuel := 10) (i := 10) p28s48_10_false)) (AnchorState.rangeFalse_single (S := p28s48) (d := ![28,28,1]) (fuel := 10) (i := 11) p28s48_11_false)) (AnchorState.rangeFalse_single (S := p28s48) (d := ![28,28,1]) (fuel := 10) (i := 12) p28s48_12_false)) (AnchorState.rangeFalse_single (S := p28s48) (d := ![28,28,1]) (fuel := 10) (i := 13) p28s48_13_false)) (AnchorState.rangeFalse_single (S := p28s48) (d := ![28,28,1]) (fuel := 10) (i := 14) p28s48_14_false)) (AnchorState.rangeFalse_single (S := p28s48) (d := ![28,28,1]) (fuel := 10) (i := 15) p28s48_15_false)) (AnchorState.rangeFalse_single (S := p28s48) (d := ![28,28,1]) (fuel := 10) (i := 16) p28s48_16_false)) (AnchorState.rangeFalse_single (S := p28s48) (d := ![28,28,1]) (fuel := 10) (i := 17) p28s48_17_false)) (AnchorState.rangeFalse_single (S := p28s48) (d := ![28,28,1]) (fuel := 10) (i := 18) p28s48_18_false))
theorem p28s48_packing : packingSearch 28 p28s48R = false := by
  unfold packingSearch productionFuel
  exact p28s48_false
#print axioms p28s48_packing
end AstraSquares.Exact
