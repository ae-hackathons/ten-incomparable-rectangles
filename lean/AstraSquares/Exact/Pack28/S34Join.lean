import AstraSquares.Exact.Pack28.S34M00
import AstraSquares.Exact.Pack28.S34M01
import AstraSquares.Exact.Pack28.S34M02
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
theorem p28s34_18_false : p28s34_18.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s34_18 ![28,28,1] 9 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 14) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 7) (by decide) (by decide) p28s34_18_r0_2 p28s34_18_r2_7) p28s34_18_r7_14)
theorem p28s34_17_false : p28s34_17.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s34_17 ![28,28,1] 9 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 14) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 7) (by decide) (by decide) p28s34_17_r0_2 p28s34_17_r2_7) p28s34_17_r7_14)
theorem p28s34_16_false : p28s34_16.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s34_16 ![28,28,1] 9 12 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 12) (by decide) (by decide) p28s34_16_r0_3 p28s34_16_r3_12)
theorem p28s34_15_false : p28s34_15.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s34_15 ![28,28,1] 9 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 10) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 4) (by decide) (by decide) p28s34_15_r0_1 p28s34_15_r1_4) p28s34_15_r4_10) p28s34_15_r10_15)
theorem p28s34_14_false : p28s34_14.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s34_14 ![28,28,1] 9 12 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 12) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 8) (by decide) (by decide) p28s34_14_r0_2 p28s34_14_r2_8) p28s34_14_r8_12)
theorem p28s34_13_false : p28s34_13.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s34_13 ![28,28,1] 9 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 11) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 11) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 6) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 3) (by decide) (by decide) p28s34_13_r0_1 p28s34_13_r1_3) p28s34_13_r3_6) p28s34_13_r6_11) p28s34_13_r11_15)
theorem p28s34_12_false : p28s34_12.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s34_12 ![28,28,1] 9 11 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 11) (by decide) (by decide) p28s34_12_r0_3 p28s34_12_r3_11)
theorem p28s34_11_false : p28s34_11.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s34_11 ![28,28,1] 9 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 13) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 13) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 8) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 5) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 3) (by decide) (by decide) p28s34_11_r0_1 p28s34_11_r1_3) p28s34_11_r3_5) p28s34_11_r5_8) p28s34_11_r8_13) p28s34_11_r13_15)
theorem p28s34_10_false : p28s34_10.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s34_10 ![28,28,1] 9 11 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 11) (by decide) (by decide) p28s34_10_r0_9 p28s34_10_r9_11)
theorem p28s34_9_0_false : p28s34_9_0.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s34_9_0 ![28,28,1] 8 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 14) (by decide) (by decide) p28s34_9_0_r0_12 p28s34_9_0_r12_14)
theorem p28s34_9_false : p28s34_9.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s34_9 ![28,28,1] 9 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 10) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 7) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 5) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 3) (by decide) (by decide) (AnchorState.rangeFalse_single (S := p28s34_9) (d := ![28,28,1]) (fuel := 9) (i := 0) p28s34_9_0_false) p28s34_9_r1_3) p28s34_9_r3_5) p28s34_9_r5_7) p28s34_9_r7_10) p28s34_9_r10_15)
theorem p28s34_8_false : p28s34_8.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s34_8 ![28,28,1] 9 9 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 9) (by decide) (by decide) p28s34_8_r0_8 p28s34_8_r8_9)
theorem p28s34_7_2_false : p28s34_7_2.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s34_7_2 ![28,28,1] 8 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 14) (by decide) (by decide) p28s34_7_2_r0_12 p28s34_7_2_r12_14)
theorem p28s34_7_0_false : p28s34_7_0.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s34_7_0 ![28,28,1] 8 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 14) (by decide) (by decide) p28s34_7_0_r0_12 p28s34_7_0_r12_14)
theorem p28s34_7_false : p28s34_7.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s34_7 ![28,28,1] 9 16 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 13) (c := 16) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 13) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 10) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 8) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 6) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 3) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) (AnchorState.rangeFalse_single (S := p28s34_7) (d := ![28,28,1]) (fuel := 9) (i := 0) p28s34_7_0_false) p28s34_7_r1_2) (AnchorState.rangeFalse_single (S := p28s34_7) (d := ![28,28,1]) (fuel := 9) (i := 2) p28s34_7_2_false)) p28s34_7_r3_6) p28s34_7_r6_8) p28s34_7_r8_10) p28s34_7_r10_13) p28s34_7_r13_16)
theorem p28s34_6_false : p28s34_6.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s34_6 ![28,28,1] 9 8 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 8) (by decide) (by decide) p28s34_6_r0_5 p28s34_6_r5_8)
theorem p28s34_5_2_false : p28s34_5_2.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s34_5_2 ![28,28,1] 8 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 14) (by decide) (by decide) p28s34_5_2_r0_12 p28s34_5_2_r12_14)
theorem p28s34_5_0_false : p28s34_5_0.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s34_5_0 ![28,28,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 15) (by decide) (by decide) p28s34_5_0_r0_5 p28s34_5_0_r5_15)
theorem p28s34_5_false : p28s34_5.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s34_5 ![28,28,1] 9 16 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 15) (c := 16) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 12) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 10) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 8) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 6) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 4) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 3) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) (AnchorState.rangeFalse_single (S := p28s34_5) (d := ![28,28,1]) (fuel := 9) (i := 0) p28s34_5_0_false) p28s34_5_r1_2) (AnchorState.rangeFalse_single (S := p28s34_5) (d := ![28,28,1]) (fuel := 9) (i := 2) p28s34_5_2_false)) p28s34_5_r3_4) p28s34_5_r4_6) p28s34_5_r6_8) p28s34_5_r8_10) p28s34_5_r10_12) p28s34_5_r12_15) p28s34_5_r15_16)
theorem p28s34_3_4_false : p28s34_3_4.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s34_3_4 ![28,28,1] 8 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 14) (by decide) (by decide) p28s34_3_4_r0_12 p28s34_3_4_r12_14)
theorem p28s34_3_2_false : p28s34_3_2.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s34_3_2 ![28,28,1] 8 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 14) (by decide) (by decide) p28s34_3_2_r0_12 p28s34_3_2_r12_14)
theorem p28s34_3_0_false : p28s34_3_0.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s34_3_0 ![28,28,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 15) (by decide) (by decide) p28s34_3_0_r0_7 p28s34_3_0_r7_15)
theorem p28s34_3_false : p28s34_3.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s34_3 ![28,28,1] 9 16 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 15) (c := 16) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 13) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 11) (c := 13) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 11) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 9) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 7) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 6) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 5) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 4) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 3) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) (AnchorState.rangeFalse_single (S := p28s34_3) (d := ![28,28,1]) (fuel := 9) (i := 0) p28s34_3_0_false) p28s34_3_r1_2) (AnchorState.rangeFalse_single (S := p28s34_3) (d := ![28,28,1]) (fuel := 9) (i := 2) p28s34_3_2_false)) p28s34_3_r3_4) (AnchorState.rangeFalse_single (S := p28s34_3) (d := ![28,28,1]) (fuel := 9) (i := 4) p28s34_3_4_false)) p28s34_3_r5_6) p28s34_3_r6_7) p28s34_3_r7_9) p28s34_3_r9_11) p28s34_3_r11_13) p28s34_3_r13_15) p28s34_3_r15_16)
theorem p28s34_2_false : p28s34_2.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s34_2 ![28,28,1] 9 3 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 3) (by decide) (by decide) p28s34_2_r0_2 p28s34_2_r2_3)
theorem p28s34_1_7_false : p28s34_1_7.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s34_1_7 ![28,28,1] 8 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 14) (by decide) (by decide) p28s34_1_7_r0_12 p28s34_1_7_r12_14)
theorem p28s34_1_5_false : p28s34_1_5.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s34_1_5 ![28,28,1] 8 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 14) (by decide) (by decide) p28s34_1_5_r0_12 p28s34_1_5_r12_14)
theorem p28s34_1_3_false : p28s34_1_3.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s34_1_3 ![28,28,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 15) (by decide) (by decide) p28s34_1_3_r0_5 p28s34_1_3_r5_15)
theorem p28s34_1_1_false : p28s34_1_1.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s34_1_1 ![28,28,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 15) (by decide) (by decide) p28s34_1_1_r0_7 p28s34_1_1_r7_15)
theorem p28s34_1_false : p28s34_1.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s34_1 ![28,28,1] 9 17 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 16) (c := 17) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 14) (c := 16) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 14) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 11) (c := 12) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 11) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 10) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 9) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 8) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 7) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 6) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 5) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 4) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 3) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) p28s34_1_r0_1 (AnchorState.rangeFalse_single (S := p28s34_1) (d := ![28,28,1]) (fuel := 9) (i := 1) p28s34_1_1_false)) p28s34_1_r2_3) (AnchorState.rangeFalse_single (S := p28s34_1) (d := ![28,28,1]) (fuel := 9) (i := 3) p28s34_1_3_false)) p28s34_1_r4_5) (AnchorState.rangeFalse_single (S := p28s34_1) (d := ![28,28,1]) (fuel := 9) (i := 5) p28s34_1_5_false)) p28s34_1_r6_7) (AnchorState.rangeFalse_single (S := p28s34_1) (d := ![28,28,1]) (fuel := 9) (i := 7) p28s34_1_7_false)) p28s34_1_r8_9) p28s34_1_r9_10) p28s34_1_r10_11) p28s34_1_r11_12) p28s34_1_r12_14) p28s34_1_r14_16) p28s34_1_r16_17)
theorem p28s34_0_9_false : p28s34_0_9.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s34_0_9 ![28,28,1] 8 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 13) (c := 14) (by decide) (by decide) p28s34_0_9_r0_13 p28s34_0_9_r13_14)
theorem p28s34_0_7_false : p28s34_0_7.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s34_0_7 ![28,28,1] 8 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 13) (c := 14) (by decide) (by decide) p28s34_0_7_r0_13 p28s34_0_7_r13_14)
theorem p28s34_0_5_false : p28s34_0_5.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s34_0_5 ![28,28,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 15) (by decide) (by decide) p28s34_0_5_r0_7 p28s34_0_5_r7_15)
theorem p28s34_0_3_false : p28s34_0_3.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s34_0_3 ![28,28,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 15) (by decide) (by decide) p28s34_0_3_r0_9 p28s34_0_3_r9_15)
theorem p28s34_0_1_false : p28s34_0_1.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s34_0_1 ![28,28,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 15) (by decide) (by decide) p28s34_0_1_r0_7 p28s34_0_1_r7_15)
theorem p28s34_0_false : p28s34_0.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s34_0 ![28,28,1] 9 17 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 16) (c := 17) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 14) (c := 16) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 13) (c := 14) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 13) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 11) (c := 12) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 11) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 10) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 9) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 8) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 7) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 6) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 5) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 4) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 3) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) p28s34_0_r0_1 (AnchorState.rangeFalse_single (S := p28s34_0) (d := ![28,28,1]) (fuel := 9) (i := 1) p28s34_0_1_false)) p28s34_0_r2_3) (AnchorState.rangeFalse_single (S := p28s34_0) (d := ![28,28,1]) (fuel := 9) (i := 3) p28s34_0_3_false)) p28s34_0_r4_5) (AnchorState.rangeFalse_single (S := p28s34_0) (d := ![28,28,1]) (fuel := 9) (i := 5) p28s34_0_5_false)) p28s34_0_r6_7) (AnchorState.rangeFalse_single (S := p28s34_0) (d := ![28,28,1]) (fuel := 9) (i := 7) p28s34_0_7_false)) p28s34_0_r8_9) (AnchorState.rangeFalse_single (S := p28s34_0) (d := ![28,28,1]) (fuel := 9) (i := 9) p28s34_0_9_false)) p28s34_0_r10_11) p28s34_0_r11_12) p28s34_0_r12_13) p28s34_0_r13_14) p28s34_0_r14_16) p28s34_0_r16_17)
theorem p28s34_false : p28s34.search ![28,28,1] (10+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s34 ![28,28,1] 10 19 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 18) (c := 19) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 17) (c := 18) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 16) (c := 17) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 15) (c := 16) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 14) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 13) (c := 14) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 13) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 11) (c := 12) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 11) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 10) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 9) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 8) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 7) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 6) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 5) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 4) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 3) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) (AnchorState.rangeFalse_single (S := p28s34) (d := ![28,28,1]) (fuel := 10) (i := 0) p28s34_0_false) (AnchorState.rangeFalse_single (S := p28s34) (d := ![28,28,1]) (fuel := 10) (i := 1) p28s34_1_false)) (AnchorState.rangeFalse_single (S := p28s34) (d := ![28,28,1]) (fuel := 10) (i := 2) p28s34_2_false)) (AnchorState.rangeFalse_single (S := p28s34) (d := ![28,28,1]) (fuel := 10) (i := 3) p28s34_3_false)) p28s34_r4_5) (AnchorState.rangeFalse_single (S := p28s34) (d := ![28,28,1]) (fuel := 10) (i := 5) p28s34_5_false)) (AnchorState.rangeFalse_single (S := p28s34) (d := ![28,28,1]) (fuel := 10) (i := 6) p28s34_6_false)) (AnchorState.rangeFalse_single (S := p28s34) (d := ![28,28,1]) (fuel := 10) (i := 7) p28s34_7_false)) (AnchorState.rangeFalse_single (S := p28s34) (d := ![28,28,1]) (fuel := 10) (i := 8) p28s34_8_false)) (AnchorState.rangeFalse_single (S := p28s34) (d := ![28,28,1]) (fuel := 10) (i := 9) p28s34_9_false)) (AnchorState.rangeFalse_single (S := p28s34) (d := ![28,28,1]) (fuel := 10) (i := 10) p28s34_10_false)) (AnchorState.rangeFalse_single (S := p28s34) (d := ![28,28,1]) (fuel := 10) (i := 11) p28s34_11_false)) (AnchorState.rangeFalse_single (S := p28s34) (d := ![28,28,1]) (fuel := 10) (i := 12) p28s34_12_false)) (AnchorState.rangeFalse_single (S := p28s34) (d := ![28,28,1]) (fuel := 10) (i := 13) p28s34_13_false)) (AnchorState.rangeFalse_single (S := p28s34) (d := ![28,28,1]) (fuel := 10) (i := 14) p28s34_14_false)) (AnchorState.rangeFalse_single (S := p28s34) (d := ![28,28,1]) (fuel := 10) (i := 15) p28s34_15_false)) (AnchorState.rangeFalse_single (S := p28s34) (d := ![28,28,1]) (fuel := 10) (i := 16) p28s34_16_false)) (AnchorState.rangeFalse_single (S := p28s34) (d := ![28,28,1]) (fuel := 10) (i := 17) p28s34_17_false)) (AnchorState.rangeFalse_single (S := p28s34) (d := ![28,28,1]) (fuel := 10) (i := 18) p28s34_18_false))
theorem p28s34_packing : packingSearch 28 p28s34R = false := by
  unfold packingSearch productionFuel
  exact p28s34_false
#print axioms p28s34_packing
end AstraSquares.Exact
