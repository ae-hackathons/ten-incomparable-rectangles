import AstraSquares.Exact.Pack28.S143M00
import AstraSquares.Exact.Pack28.S143M01
import AstraSquares.Exact.Pack28.S143M02
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
theorem p28s143_18_false : p28s143_18.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s143_18 ![28,28,1] 9 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 14) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 7) (by decide) (by decide) p28s143_18_r0_2 p28s143_18_r2_7) p28s143_18_r7_14)
theorem p28s143_17_false : p28s143_17.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s143_17 ![28,28,1] 9 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 11) (c := 14) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 11) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 4) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 3) (by decide) (by decide) p28s143_17_r0_2 p28s143_17_r2_3) p28s143_17_r3_4) p28s143_17_r4_11) p28s143_17_r11_14)
theorem p28s143_16_false : p28s143_16.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s143_16 ![28,28,1] 9 12 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 12) (by decide) (by decide) p28s143_16_r0_3 p28s143_16_r3_12)
theorem p28s143_15_false : p28s143_15.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s143_15 ![28,28,1] 9 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 14) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 6) (by decide) (by decide) p28s143_15_r0_2 p28s143_15_r2_6) p28s143_15_r6_14)
theorem p28s143_14_false : p28s143_14.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s143_14 ![28,28,1] 9 12 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 12) (by decide) (by decide) p28s143_14_r0_4 p28s143_14_r4_12)
theorem p28s143_13_false : p28s143_13.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s143_13 ![28,28,1] 9 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 14) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 8) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 4) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) p28s143_13_r0_1 p28s143_13_r1_2) p28s143_13_r2_4) p28s143_13_r4_8) p28s143_13_r8_14)
theorem p28s143_12_false : p28s143_12.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s143_12 ![28,28,1] 9 11 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 11) (by decide) (by decide) p28s143_12_r0_6 p28s143_12_r6_11)
theorem p28s143_11_2_false : p28s143_11_2.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s143_11_2 ![28,28,1] 8 13 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 13) (by decide) (by decide) p28s143_11_2_r0_9 p28s143_11_2_r9_13)
theorem p28s143_11_false : p28s143_11.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s143_11 ![28,28,1] 9 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 11) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 11) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 7) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 4) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 3) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) p28s143_11_r0_1 p28s143_11_r1_2) (AnchorState.rangeFalse_single (S := p28s143_11) (d := ![28,28,1]) (fuel := 9) (i := 2) p28s143_11_2_false)) p28s143_11_r3_4) p28s143_11_r4_7) p28s143_11_r7_11) p28s143_11_r11_15)
theorem p28s143_10_false : p28s143_10.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s143_10 ![28,28,1] 9 11 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 11) (by decide) (by decide) p28s143_10_r0_9 p28s143_10_r9_11)
theorem p28s143_9_1_false : p28s143_9_1.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s143_9_1 ![28,28,1] 8 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 14) (by decide) (by decide) p28s143_9_1_r0_6 p28s143_9_1_r6_14)
theorem p28s143_9_0_false : p28s143_9_0.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s143_9_0 ![28,28,1] 8 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 14) (by decide) (by decide) p28s143_9_0_r0_10 p28s143_9_0_r10_14)
theorem p28s143_9_false : p28s143_9.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s143_9 ![28,28,1] 9 16 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 16) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 12) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 8) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 6) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 4) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) (AnchorState.rangeFalse_single (S := p28s143_9) (d := ![28,28,1]) (fuel := 9) (i := 0) p28s143_9_0_false) (AnchorState.rangeFalse_single (S := p28s143_9) (d := ![28,28,1]) (fuel := 9) (i := 1) p28s143_9_1_false)) p28s143_9_r2_4) p28s143_9_r4_6) p28s143_9_r6_8) p28s143_9_r8_12) p28s143_9_r12_16)
theorem p28s143_8_false : p28s143_8.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s143_8 ![28,28,1] 9 9 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 9) (by decide) (by decide) p28s143_8_r0_3 p28s143_8_r3_9)
theorem p28s143_7_3_false : p28s143_7_3.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s143_7_3 ![28,28,1] 8 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 14) (by decide) (by decide) p28s143_7_3_r0_8 p28s143_7_3_r8_14)
theorem p28s143_7_1_false : p28s143_7_1.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s143_7_1 ![28,28,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 15) (by decide) (by decide) p28s143_7_1_r0_9 p28s143_7_1_r9_15)
theorem p28s143_7_0_false : p28s143_7_0.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s143_7_0 ![28,28,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 15) (by decide) (by decide) p28s143_7_0_r0_9 p28s143_7_0_r9_15)
theorem p28s143_7_false : p28s143_7.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s143_7 ![28,28,1] 9 17 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 14) (c := 17) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 11) (c := 14) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 11) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 9) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 7) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 5) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 4) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 3) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) (AnchorState.rangeFalse_single (S := p28s143_7) (d := ![28,28,1]) (fuel := 9) (i := 0) p28s143_7_0_false) (AnchorState.rangeFalse_single (S := p28s143_7) (d := ![28,28,1]) (fuel := 9) (i := 1) p28s143_7_1_false)) p28s143_7_r2_3) (AnchorState.rangeFalse_single (S := p28s143_7) (d := ![28,28,1]) (fuel := 9) (i := 3) p28s143_7_3_false)) p28s143_7_r4_5) p28s143_7_r5_7) p28s143_7_r7_9) p28s143_7_r9_11) p28s143_7_r11_14) p28s143_7_r14_17)
theorem p28s143_6_false : p28s143_6.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s143_6 ![28,28,1] 9 8 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 8) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 7) (by decide) (by decide) p28s143_6_r0_3 p28s143_6_r3_7) p28s143_6_r7_8)
theorem p28s143_5_3_false : p28s143_5_3.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s143_5_3 ![28,28,1] 8 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 14) (by decide) (by decide) p28s143_5_3_r0_12 p28s143_5_3_r12_14)
theorem p28s143_5_1_false : p28s143_5_1.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s143_5_1 ![28,28,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 15) (by decide) (by decide) p28s143_5_1_r0_9 p28s143_5_1_r9_15)
theorem p28s143_5_false : p28s143_5.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s143_5 ![28,28,1] 9 17 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 16) (c := 17) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 13) (c := 16) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 13) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 10) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 9) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 7) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 6) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 5) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 4) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 3) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) p28s143_5_r0_1 (AnchorState.rangeFalse_single (S := p28s143_5) (d := ![28,28,1]) (fuel := 9) (i := 1) p28s143_5_1_false)) p28s143_5_r2_3) (AnchorState.rangeFalse_single (S := p28s143_5) (d := ![28,28,1]) (fuel := 9) (i := 3) p28s143_5_3_false)) p28s143_5_r4_5) p28s143_5_r5_6) p28s143_5_r6_7) p28s143_5_r7_9) p28s143_5_r9_10) p28s143_5_r10_13) p28s143_5_r13_16) p28s143_5_r16_17)
theorem p28s143_4_4_false : p28s143_4_4.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s143_4_4 ![28,28,1] 8 13 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 13) (by decide) (by decide) p28s143_4_4_r0_9 p28s143_4_4_r9_13)
theorem p28s143_4_false : p28s143_4.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s143_4 ![28,28,1] 9 5 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 5) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 4) (by decide) (by decide) p28s143_4_r0_3 p28s143_4_r3_4) (AnchorState.rangeFalse_single (S := p28s143_4) (d := ![28,28,1]) (fuel := 9) (i := 4) p28s143_4_4_false))
theorem p28s143_3_5_false : p28s143_3_5.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s143_3_5 ![28,28,1] 8 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 14) (by decide) (by decide) p28s143_3_5_r0_8 p28s143_3_5_r8_14)
theorem p28s143_3_3_false : p28s143_3_3.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s143_3_3 ![28,28,1] 8 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 14) (by decide) (by decide) p28s143_3_3_r0_12 p28s143_3_3_r12_14)
theorem p28s143_3_1_false : p28s143_3_1.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s143_3_1 ![28,28,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 15) (by decide) (by decide) p28s143_3_1_r0_9 p28s143_3_1_r9_15)
theorem p28s143_3_false : p28s143_3.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s143_3 ![28,28,1] 9 17 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 15) (c := 17) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 12) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 10) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 8) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 6) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 5) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 4) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 3) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) p28s143_3_r0_1 (AnchorState.rangeFalse_single (S := p28s143_3) (d := ![28,28,1]) (fuel := 9) (i := 1) p28s143_3_1_false)) p28s143_3_r2_3) (AnchorState.rangeFalse_single (S := p28s143_3) (d := ![28,28,1]) (fuel := 9) (i := 3) p28s143_3_3_false)) p28s143_3_r4_5) (AnchorState.rangeFalse_single (S := p28s143_3) (d := ![28,28,1]) (fuel := 9) (i := 5) p28s143_3_5_false)) p28s143_3_r6_8) p28s143_3_r8_10) p28s143_3_r10_12) p28s143_3_r12_15) p28s143_3_r15_17)
theorem p28s143_2_3_false : p28s143_2_3.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s143_2_3 ![28,28,1] 8 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 14) (by decide) (by decide) p28s143_2_3_r0_6 p28s143_2_3_r6_14)
theorem p28s143_2_false : p28s143_2.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s143_2 ![28,28,1] 9 4 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 4) (by decide) (by decide) p28s143_2_r0_3 (AnchorState.rangeFalse_single (S := p28s143_2) (d := ![28,28,1]) (fuel := 9) (i := 3) p28s143_2_3_false))
theorem p28s143_1_7_false : p28s143_1_7.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s143_1_7 ![28,28,1] 8 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 14) (by decide) (by decide) p28s143_1_7_r0_10 p28s143_1_7_r10_14)
theorem p28s143_1_5_false : p28s143_1_5.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s143_1_5 ![28,28,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 15) (by decide) (by decide) p28s143_1_5_r0_9 p28s143_1_5_r9_15)
theorem p28s143_1_3_false : p28s143_1_3.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s143_1_3 ![28,28,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 15) (by decide) (by decide) p28s143_1_3_r0_9 p28s143_1_3_r9_15)
theorem p28s143_1_1_false : p28s143_1_1.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s143_1_1 ![28,28,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 15) (by decide) (by decide) p28s143_1_1_r0_9 p28s143_1_1_r9_15)
theorem p28s143_1_false : p28s143_1.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s143_1 ![28,28,1] 9 17 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 16) (c := 17) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 14) (c := 16) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 14) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 12) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 10) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 9) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 8) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 7) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 6) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 5) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 4) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 3) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) p28s143_1_r0_1 (AnchorState.rangeFalse_single (S := p28s143_1) (d := ![28,28,1]) (fuel := 9) (i := 1) p28s143_1_1_false)) p28s143_1_r2_3) (AnchorState.rangeFalse_single (S := p28s143_1) (d := ![28,28,1]) (fuel := 9) (i := 3) p28s143_1_3_false)) p28s143_1_r4_5) (AnchorState.rangeFalse_single (S := p28s143_1) (d := ![28,28,1]) (fuel := 9) (i := 5) p28s143_1_5_false)) p28s143_1_r6_7) (AnchorState.rangeFalse_single (S := p28s143_1) (d := ![28,28,1]) (fuel := 9) (i := 7) p28s143_1_7_false)) p28s143_1_r8_9) p28s143_1_r9_10) p28s143_1_r10_12) p28s143_1_r12_14) p28s143_1_r14_16) p28s143_1_r16_17)
theorem p28s143_0_2_false : p28s143_0_2.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s143_0_2 ![28,28,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 15) (by decide) (by decide) p28s143_0_2_r0_9 p28s143_0_2_r9_15)
theorem p28s143_0_false : p28s143_0.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s143_0 ![28,28,1] 9 3 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 3) (by decide) (by decide) p28s143_0_r0_2 (AnchorState.rangeFalse_single (S := p28s143_0) (d := ![28,28,1]) (fuel := 9) (i := 2) p28s143_0_2_false))
theorem p28s143_false : p28s143.search ![28,28,1] (10+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s143 ![28,28,1] 10 19 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 18) (c := 19) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 17) (c := 18) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 16) (c := 17) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 15) (c := 16) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 14) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 13) (c := 14) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 13) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 11) (c := 12) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 11) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 10) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 9) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 8) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 7) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 6) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 5) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 4) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 3) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) (AnchorState.rangeFalse_single (S := p28s143) (d := ![28,28,1]) (fuel := 10) (i := 0) p28s143_0_false) (AnchorState.rangeFalse_single (S := p28s143) (d := ![28,28,1]) (fuel := 10) (i := 1) p28s143_1_false)) (AnchorState.rangeFalse_single (S := p28s143) (d := ![28,28,1]) (fuel := 10) (i := 2) p28s143_2_false)) (AnchorState.rangeFalse_single (S := p28s143) (d := ![28,28,1]) (fuel := 10) (i := 3) p28s143_3_false)) (AnchorState.rangeFalse_single (S := p28s143) (d := ![28,28,1]) (fuel := 10) (i := 4) p28s143_4_false)) (AnchorState.rangeFalse_single (S := p28s143) (d := ![28,28,1]) (fuel := 10) (i := 5) p28s143_5_false)) (AnchorState.rangeFalse_single (S := p28s143) (d := ![28,28,1]) (fuel := 10) (i := 6) p28s143_6_false)) (AnchorState.rangeFalse_single (S := p28s143) (d := ![28,28,1]) (fuel := 10) (i := 7) p28s143_7_false)) (AnchorState.rangeFalse_single (S := p28s143) (d := ![28,28,1]) (fuel := 10) (i := 8) p28s143_8_false)) (AnchorState.rangeFalse_single (S := p28s143) (d := ![28,28,1]) (fuel := 10) (i := 9) p28s143_9_false)) (AnchorState.rangeFalse_single (S := p28s143) (d := ![28,28,1]) (fuel := 10) (i := 10) p28s143_10_false)) (AnchorState.rangeFalse_single (S := p28s143) (d := ![28,28,1]) (fuel := 10) (i := 11) p28s143_11_false)) (AnchorState.rangeFalse_single (S := p28s143) (d := ![28,28,1]) (fuel := 10) (i := 12) p28s143_12_false)) (AnchorState.rangeFalse_single (S := p28s143) (d := ![28,28,1]) (fuel := 10) (i := 13) p28s143_13_false)) (AnchorState.rangeFalse_single (S := p28s143) (d := ![28,28,1]) (fuel := 10) (i := 14) p28s143_14_false)) (AnchorState.rangeFalse_single (S := p28s143) (d := ![28,28,1]) (fuel := 10) (i := 15) p28s143_15_false)) (AnchorState.rangeFalse_single (S := p28s143) (d := ![28,28,1]) (fuel := 10) (i := 16) p28s143_16_false)) (AnchorState.rangeFalse_single (S := p28s143) (d := ![28,28,1]) (fuel := 10) (i := 17) p28s143_17_false)) (AnchorState.rangeFalse_single (S := p28s143) (d := ![28,28,1]) (fuel := 10) (i := 18) p28s143_18_false))
theorem p28s143_packing : packingSearch 28 p28s143R = false := by
  unfold packingSearch productionFuel
  exact p28s143_false
#print axioms p28s143_packing
end AstraSquares.Exact
