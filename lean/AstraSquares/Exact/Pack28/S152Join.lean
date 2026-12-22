import AstraSquares.Exact.Pack28.S152M00
import AstraSquares.Exact.Pack28.S152M01
import AstraSquares.Exact.Pack28.S152M02
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
theorem p28s152_18_false : p28s152_18.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s152_18 ![28,28,1] 9 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 9) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 4) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 3) (by decide) (by decide) p28s152_18_r0_1 p28s152_18_r1_3) p28s152_18_r3_4) p28s152_18_r4_9) p28s152_18_r9_15)
theorem p28s152_17_false : p28s152_17.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s152_17 ![28,28,1] 9 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 14) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 7) (by decide) (by decide) p28s152_17_r0_2 p28s152_17_r2_7) p28s152_17_r7_14)
theorem p28s152_16_false : p28s152_16.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s152_16 ![28,28,1] 9 13 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 13) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 7) (by decide) (by decide) p28s152_16_r0_2 p28s152_16_r2_7) p28s152_16_r7_13)
theorem p28s152_15_false : p28s152_15.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s152_15 ![28,28,1] 9 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 14) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 12) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 5) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) p28s152_15_r0_1 p28s152_15_r1_2) p28s152_15_r2_5) p28s152_15_r5_12) p28s152_15_r12_14)
theorem p28s152_14_false : p28s152_14.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s152_14 ![28,28,1] 9 12 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 12) (by decide) (by decide) p28s152_14_r0_4 p28s152_14_r4_12)
theorem p28s152_13_false : p28s152_13.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s152_13 ![28,28,1] 9 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 11) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 11) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 7) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 4) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 3) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) p28s152_13_r0_1 p28s152_13_r1_2) p28s152_13_r2_3) p28s152_13_r3_4) p28s152_13_r4_7) p28s152_13_r7_11) p28s152_13_r11_15)
theorem p28s152_12_false : p28s152_12.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s152_12 ![28,28,1] 9 11 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 11) (by decide) (by decide) p28s152_12_r0_5 p28s152_12_r5_11)
theorem p28s152_11_1_false : p28s152_11_1.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s152_11_1 ![28,28,1] 8 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 14) (by decide) (by decide) p28s152_11_1_r0_10 p28s152_11_1_r10_14)
theorem p28s152_11_0_false : p28s152_11_0.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s152_11_0 ![28,28,1] 8 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 11) (c := 14) (by decide) (by decide) p28s152_11_0_r0_11 p28s152_11_0_r11_14)
theorem p28s152_11_false : p28s152_11.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s152_11 ![28,28,1] 9 16 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 16) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 12) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 8) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 6) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 4) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) (AnchorState.rangeFalse_single (S := p28s152_11) (d := ![28,28,1]) (fuel := 9) (i := 0) p28s152_11_0_false) (AnchorState.rangeFalse_single (S := p28s152_11) (d := ![28,28,1]) (fuel := 9) (i := 1) p28s152_11_1_false)) p28s152_11_r2_4) p28s152_11_r4_6) p28s152_11_r6_8) p28s152_11_r8_12) p28s152_11_r12_16)
theorem p28s152_10_false : p28s152_10.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s152_10 ![28,28,1] 9 11 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 11) (by decide) (by decide) p28s152_10_r0_4 p28s152_10_r4_11)
theorem p28s152_9_2_false : p28s152_9_2.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s152_9_2 ![28,28,1] 8 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 13) (c := 14) (by decide) (by decide) p28s152_9_2_r0_13 p28s152_9_2_r13_14)
theorem p28s152_9_false : p28s152_9.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s152_9 ![28,28,1] 9 16 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 16) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 12) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 8) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 5) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 3) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) p28s152_9_r0_1 p28s152_9_r1_2) (AnchorState.rangeFalse_single (S := p28s152_9) (d := ![28,28,1]) (fuel := 9) (i := 2) p28s152_9_2_false)) p28s152_9_r3_5) p28s152_9_r5_8) p28s152_9_r8_12) p28s152_9_r12_16)
theorem p28s152_8_false : p28s152_8.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s152_8 ![28,28,1] 9 10 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 10) (by decide) (by decide) p28s152_8_r0_5 p28s152_8_r5_10)
theorem p28s152_7_1_false : p28s152_7_1.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s152_7_1 ![28,28,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 15) (by decide) (by decide) p28s152_7_1_r0_10 p28s152_7_1_r10_15)
theorem p28s152_7_0_false : p28s152_7_0.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s152_7_0 ![28,28,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 15) (by decide) (by decide) p28s152_7_0_r0_12 p28s152_7_0_r12_15)
theorem p28s152_7_false : p28s152_7.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s152_7 ![28,28,1] 9 17 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 14) (c := 17) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 11) (c := 14) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 11) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 9) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 7) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 4) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) (AnchorState.rangeFalse_single (S := p28s152_7) (d := ![28,28,1]) (fuel := 9) (i := 0) p28s152_7_0_false) (AnchorState.rangeFalse_single (S := p28s152_7) (d := ![28,28,1]) (fuel := 9) (i := 1) p28s152_7_1_false)) p28s152_7_r2_4) p28s152_7_r4_7) p28s152_7_r7_9) p28s152_7_r9_11) p28s152_7_r11_14) p28s152_7_r14_17)
theorem p28s152_6_false : p28s152_6.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s152_6 ![28,28,1] 9 9 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 9) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 8) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 7) (by decide) (by decide) p28s152_6_r0_2 p28s152_6_r2_7) p28s152_6_r7_8) p28s152_6_r8_9)
theorem p28s152_5_3_false : p28s152_5_3.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s152_5_3 ![28,28,1] 8 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 14) (by decide) (by decide) p28s152_5_3_r0_12 p28s152_5_3_r12_14)
theorem p28s152_5_1_false : p28s152_5_1.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s152_5_1 ![28,28,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 11) (c := 15) (by decide) (by decide) p28s152_5_1_r0_11 p28s152_5_1_r11_15)
theorem p28s152_5_false : p28s152_5.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s152_5 ![28,28,1] 9 17 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 15) (c := 17) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 11) (c := 12) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 11) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 9) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 7) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 5) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 4) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 3) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) p28s152_5_r0_1 (AnchorState.rangeFalse_single (S := p28s152_5) (d := ![28,28,1]) (fuel := 9) (i := 1) p28s152_5_1_false)) p28s152_5_r2_3) (AnchorState.rangeFalse_single (S := p28s152_5) (d := ![28,28,1]) (fuel := 9) (i := 3) p28s152_5_3_false)) p28s152_5_r4_5) p28s152_5_r5_7) p28s152_5_r7_9) p28s152_5_r9_11) p28s152_5_r11_12) p28s152_5_r12_15) p28s152_5_r15_17)
theorem p28s152_4_false : p28s152_4.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s152_4 ![28,28,1] 9 6 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 6) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 5) (by decide) (by decide) p28s152_4_r0_3 p28s152_4_r3_5) p28s152_4_r5_6)
theorem p28s152_3_7_false : p28s152_3_7.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s152_3_7 ![28,28,1] 8 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 13) (c := 14) (by decide) (by decide) p28s152_3_7_r0_13 p28s152_3_7_r13_14)
theorem p28s152_3_3_false : p28s152_3_3.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s152_3_3 ![28,28,1] 8 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 14) (by decide) (by decide) p28s152_3_3_r0_12 p28s152_3_3_r12_14)
theorem p28s152_3_1_false : p28s152_3_1.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s152_3_1 ![28,28,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 15) (by decide) (by decide) p28s152_3_1_r0_9 p28s152_3_1_r9_15)
theorem p28s152_3_false : p28s152_3.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s152_3 ![28,28,1] 9 17 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 16) (c := 17) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 14) (c := 16) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 14) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 12) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 10) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 8) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 7) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 6) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 5) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 4) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 3) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) p28s152_3_r0_1 (AnchorState.rangeFalse_single (S := p28s152_3) (d := ![28,28,1]) (fuel := 9) (i := 1) p28s152_3_1_false)) p28s152_3_r2_3) (AnchorState.rangeFalse_single (S := p28s152_3) (d := ![28,28,1]) (fuel := 9) (i := 3) p28s152_3_3_false)) p28s152_3_r4_5) p28s152_3_r5_6) p28s152_3_r6_7) (AnchorState.rangeFalse_single (S := p28s152_3) (d := ![28,28,1]) (fuel := 9) (i := 7) p28s152_3_7_false)) p28s152_3_r8_10) p28s152_3_r10_12) p28s152_3_r12_14) p28s152_3_r14_16) p28s152_3_r16_17)
theorem p28s152_2_4_false : p28s152_2_4.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s152_2_4 ![28,28,1] 8 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 14) (by decide) (by decide) p28s152_2_4_r0_10 p28s152_2_4_r10_14)
theorem p28s152_2_false : p28s152_2.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s152_2 ![28,28,1] 9 5 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 5) (by decide) (by decide) p28s152_2_r0_4 (AnchorState.rangeFalse_single (S := p28s152_2) (d := ![28,28,1]) (fuel := 9) (i := 4) p28s152_2_4_false))
theorem p28s152_1_9_false : p28s152_1_9.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s152_1_9 ![28,28,1] 8 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 11) (c := 14) (by decide) (by decide) p28s152_1_9_r0_11 p28s152_1_9_r11_14)
theorem p28s152_1_5_false : p28s152_1_5.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s152_1_5 ![28,28,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 15) (by decide) (by decide) p28s152_1_5_r0_10 p28s152_1_5_r10_15)
theorem p28s152_1_3_false : p28s152_1_3.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s152_1_3 ![28,28,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 11) (c := 15) (by decide) (by decide) p28s152_1_3_r0_11 p28s152_1_3_r11_15)
theorem p28s152_1_1_false : p28s152_1_1.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s152_1_1 ![28,28,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 15) (by decide) (by decide) p28s152_1_1_r0_9 p28s152_1_1_r9_15)
theorem p28s152_1_false : p28s152_1.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s152_1 ![28,28,1] 9 17 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 16) (c := 17) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 15) (c := 16) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 14) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 14) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 11) (c := 12) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 11) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 10) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 9) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 8) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 7) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 6) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 5) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 4) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 3) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) p28s152_1_r0_1 (AnchorState.rangeFalse_single (S := p28s152_1) (d := ![28,28,1]) (fuel := 9) (i := 1) p28s152_1_1_false)) p28s152_1_r2_3) (AnchorState.rangeFalse_single (S := p28s152_1) (d := ![28,28,1]) (fuel := 9) (i := 3) p28s152_1_3_false)) p28s152_1_r4_5) (AnchorState.rangeFalse_single (S := p28s152_1) (d := ![28,28,1]) (fuel := 9) (i := 5) p28s152_1_5_false)) p28s152_1_r6_7) p28s152_1_r7_8) p28s152_1_r8_9) (AnchorState.rangeFalse_single (S := p28s152_1) (d := ![28,28,1]) (fuel := 9) (i := 9) p28s152_1_9_false)) p28s152_1_r10_11) p28s152_1_r11_12) p28s152_1_r12_14) p28s152_1_r14_15) p28s152_1_r15_16) p28s152_1_r16_17)
theorem p28s152_0_2_false : p28s152_0_2.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s152_0_2 ![28,28,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 15) (by decide) (by decide) p28s152_0_2_r0_12 p28s152_0_2_r12_15)
theorem p28s152_0_false : p28s152_0.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s152_0 ![28,28,1] 9 3 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 3) (by decide) (by decide) p28s152_0_r0_2 (AnchorState.rangeFalse_single (S := p28s152_0) (d := ![28,28,1]) (fuel := 9) (i := 2) p28s152_0_2_false))
theorem p28s152_false : p28s152.search ![28,28,1] (10+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s152 ![28,28,1] 10 19 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 18) (c := 19) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 17) (c := 18) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 16) (c := 17) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 15) (c := 16) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 14) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 13) (c := 14) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 13) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 11) (c := 12) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 11) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 10) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 9) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 8) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 7) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 6) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 5) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 4) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 3) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) (AnchorState.rangeFalse_single (S := p28s152) (d := ![28,28,1]) (fuel := 10) (i := 0) p28s152_0_false) (AnchorState.rangeFalse_single (S := p28s152) (d := ![28,28,1]) (fuel := 10) (i := 1) p28s152_1_false)) (AnchorState.rangeFalse_single (S := p28s152) (d := ![28,28,1]) (fuel := 10) (i := 2) p28s152_2_false)) (AnchorState.rangeFalse_single (S := p28s152) (d := ![28,28,1]) (fuel := 10) (i := 3) p28s152_3_false)) (AnchorState.rangeFalse_single (S := p28s152) (d := ![28,28,1]) (fuel := 10) (i := 4) p28s152_4_false)) (AnchorState.rangeFalse_single (S := p28s152) (d := ![28,28,1]) (fuel := 10) (i := 5) p28s152_5_false)) (AnchorState.rangeFalse_single (S := p28s152) (d := ![28,28,1]) (fuel := 10) (i := 6) p28s152_6_false)) (AnchorState.rangeFalse_single (S := p28s152) (d := ![28,28,1]) (fuel := 10) (i := 7) p28s152_7_false)) (AnchorState.rangeFalse_single (S := p28s152) (d := ![28,28,1]) (fuel := 10) (i := 8) p28s152_8_false)) (AnchorState.rangeFalse_single (S := p28s152) (d := ![28,28,1]) (fuel := 10) (i := 9) p28s152_9_false)) (AnchorState.rangeFalse_single (S := p28s152) (d := ![28,28,1]) (fuel := 10) (i := 10) p28s152_10_false)) (AnchorState.rangeFalse_single (S := p28s152) (d := ![28,28,1]) (fuel := 10) (i := 11) p28s152_11_false)) (AnchorState.rangeFalse_single (S := p28s152) (d := ![28,28,1]) (fuel := 10) (i := 12) p28s152_12_false)) (AnchorState.rangeFalse_single (S := p28s152) (d := ![28,28,1]) (fuel := 10) (i := 13) p28s152_13_false)) (AnchorState.rangeFalse_single (S := p28s152) (d := ![28,28,1]) (fuel := 10) (i := 14) p28s152_14_false)) (AnchorState.rangeFalse_single (S := p28s152) (d := ![28,28,1]) (fuel := 10) (i := 15) p28s152_15_false)) (AnchorState.rangeFalse_single (S := p28s152) (d := ![28,28,1]) (fuel := 10) (i := 16) p28s152_16_false)) (AnchorState.rangeFalse_single (S := p28s152) (d := ![28,28,1]) (fuel := 10) (i := 17) p28s152_17_false)) (AnchorState.rangeFalse_single (S := p28s152) (d := ![28,28,1]) (fuel := 10) (i := 18) p28s152_18_false))
theorem p28s152_packing : packingSearch 28 p28s152R = false := by
  unfold packingSearch productionFuel
  exact p28s152_false
#print axioms p28s152_packing
end AstraSquares.Exact
