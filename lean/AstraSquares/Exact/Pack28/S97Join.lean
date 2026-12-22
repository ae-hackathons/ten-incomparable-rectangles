import AstraSquares.Exact.Pack28.S97M00
import AstraSquares.Exact.Pack28.S97M01
import AstraSquares.Exact.Pack28.S97M02
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
theorem p28s97_18_false : p28s97_18.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s97_18 ![28,28,1] 9 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 14) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 7) (by decide) (by decide) p28s97_18_r0_2 p28s97_18_r2_7) p28s97_18_r7_14)
theorem p28s97_17_false : p28s97_17.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s97_17 ![28,28,1] 9 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 14) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 8) (by decide) (by decide) p28s97_17_r0_2 p28s97_17_r2_8) p28s97_17_r8_14)
theorem p28s97_16_false : p28s97_16.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s97_16 ![28,28,1] 9 12 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 12) (by decide) (by decide) p28s97_16_r0_3 p28s97_16_r3_12)
theorem p28s97_15_false : p28s97_15.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s97_15 ![28,28,1] 9 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 7) (by decide) (by decide) p28s97_15_r0_2 p28s97_15_r2_7) p28s97_15_r7_15)
theorem p28s97_14_false : p28s97_14.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s97_14 ![28,28,1] 9 12 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 12) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 8) (by decide) (by decide) p28s97_14_r0_2 p28s97_14_r2_8) p28s97_14_r8_12)
theorem p28s97_13_false : p28s97_13.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s97_13 ![28,28,1] 9 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 11) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 11) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 6) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 3) (by decide) (by decide) p28s97_13_r0_1 p28s97_13_r1_3) p28s97_13_r3_6) p28s97_13_r6_11) p28s97_13_r11_15)
theorem p28s97_12_false : p28s97_12.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s97_12 ![28,28,1] 9 11 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 11) (by decide) (by decide) p28s97_12_r0_3 p28s97_12_r3_11)
theorem p28s97_11_false : p28s97_11.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s97_11 ![28,28,1] 9 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 13) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 13) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 8) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 5) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 3) (by decide) (by decide) p28s97_11_r0_1 p28s97_11_r1_3) p28s97_11_r3_5) p28s97_11_r5_8) p28s97_11_r8_13) p28s97_11_r13_15)
theorem p28s97_10_false : p28s97_10.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s97_10 ![28,28,1] 9 11 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 11) (by decide) (by decide) p28s97_10_r0_9 p28s97_10_r9_11)
theorem p28s97_9_false : p28s97_9.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s97_9 ![28,28,1] 9 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 10) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 7) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 5) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 3) (by decide) (by decide) p28s97_9_r0_1 p28s97_9_r1_3) p28s97_9_r3_5) p28s97_9_r5_7) p28s97_9_r7_10) p28s97_9_r10_15)
theorem p28s97_8_false : p28s97_8.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s97_8 ![28,28,1] 9 9 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 9) (by decide) (by decide) p28s97_8_r0_8 p28s97_8_r8_9)
theorem p28s97_7_1_false : p28s97_7_1.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s97_7_1 ![28,28,1] 8 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 14) (by decide) (by decide) p28s97_7_1_r0_12 p28s97_7_1_r12_14)
theorem p28s97_7_0_false : p28s97_7_0.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s97_7_0 ![28,28,1] 8 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 14) (by decide) (by decide) p28s97_7_0_r0_12 p28s97_7_0_r12_14)
theorem p28s97_7_false : p28s97_7.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s97_7 ![28,28,1] 9 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 12) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 9) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 7) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 5) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) (AnchorState.rangeFalse_single (S := p28s97_7) (d := ![28,28,1]) (fuel := 9) (i := 0) p28s97_7_0_false) (AnchorState.rangeFalse_single (S := p28s97_7) (d := ![28,28,1]) (fuel := 9) (i := 1) p28s97_7_1_false)) p28s97_7_r2_5) p28s97_7_r5_7) p28s97_7_r7_9) p28s97_7_r9_12) p28s97_7_r12_15)
theorem p28s97_5_2_false : p28s97_5_2.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s97_5_2 ![28,28,1] 8 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 14) (by decide) (by decide) p28s97_5_2_r0_12 p28s97_5_2_r12_14)
theorem p28s97_5_1_false : p28s97_5_1.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s97_5_1 ![28,28,1] 8 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 14) (by decide) (by decide) p28s97_5_1_r0_6 p28s97_5_1_r6_14)
theorem p28s97_5_0_false : p28s97_5_0.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s97_5_0 ![28,28,1] 8 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 14) (by decide) (by decide) p28s97_5_0_r0_10 p28s97_5_0_r10_14)
theorem p28s97_5_false : p28s97_5.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s97_5 ![28,28,1] 9 16 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 15) (c := 16) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 12) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 10) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 8) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 5) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 3) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) (AnchorState.rangeFalse_single (S := p28s97_5) (d := ![28,28,1]) (fuel := 9) (i := 0) p28s97_5_0_false) (AnchorState.rangeFalse_single (S := p28s97_5) (d := ![28,28,1]) (fuel := 9) (i := 1) p28s97_5_1_false)) (AnchorState.rangeFalse_single (S := p28s97_5) (d := ![28,28,1]) (fuel := 9) (i := 2) p28s97_5_2_false)) p28s97_5_r3_5) p28s97_5_r5_8) p28s97_5_r8_10) p28s97_5_r10_12) p28s97_5_r12_15) p28s97_5_r15_16)
theorem p28s97_3_5_false : p28s97_3_5.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s97_3_5 ![28,28,1] 8 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 14) (by decide) (by decide) p28s97_3_5_r0_12 p28s97_3_5_r12_14)
theorem p28s97_3_3_false : p28s97_3_3.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s97_3_3 ![28,28,1] 8 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 14) (by decide) (by decide) p28s97_3_3_r0_12 p28s97_3_3_r12_14)
theorem p28s97_3_1_false : p28s97_3_1.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s97_3_1 ![28,28,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 15) (by decide) (by decide) p28s97_3_1_r0_7 p28s97_3_1_r7_15)
theorem p28s97_3_0_false : p28s97_3_0.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s97_3_0 ![28,28,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 15) (by decide) (by decide) p28s97_3_0_r0_7 p28s97_3_0_r7_15)
theorem p28s97_3_false : p28s97_3.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s97_3 ![28,28,1] 9 17 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 16) (c := 17) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 14) (c := 16) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 14) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 12) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 10) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 8) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 7) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 6) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 5) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 4) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 3) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) (AnchorState.rangeFalse_single (S := p28s97_3) (d := ![28,28,1]) (fuel := 9) (i := 0) p28s97_3_0_false) (AnchorState.rangeFalse_single (S := p28s97_3) (d := ![28,28,1]) (fuel := 9) (i := 1) p28s97_3_1_false)) p28s97_3_r2_3) (AnchorState.rangeFalse_single (S := p28s97_3) (d := ![28,28,1]) (fuel := 9) (i := 3) p28s97_3_3_false)) p28s97_3_r4_5) (AnchorState.rangeFalse_single (S := p28s97_3) (d := ![28,28,1]) (fuel := 9) (i := 5) p28s97_3_5_false)) p28s97_3_r6_7) p28s97_3_r7_8) p28s97_3_r8_10) p28s97_3_r10_12) p28s97_3_r12_14) p28s97_3_r14_16) p28s97_3_r16_17)
theorem p28s97_2_1_false : p28s97_2_1.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s97_2_1 ![28,28,1] 8 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 14) (by decide) (by decide) p28s97_2_1_r0_6 p28s97_2_1_r6_14)
theorem p28s97_2_false : p28s97_2.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s97_2 ![28,28,1] 9 2 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) p28s97_2_r0_1 (AnchorState.rangeFalse_single (S := p28s97_2) (d := ![28,28,1]) (fuel := 9) (i := 1) p28s97_2_1_false))
theorem p28s97_1_5_false : p28s97_1_5.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s97_1_5 ![28,28,1] 8 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 14) (by decide) (by decide) p28s97_1_5_r0_12 p28s97_1_5_r12_14)
theorem p28s97_1_3_false : p28s97_1_3.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s97_1_3 ![28,28,1] 8 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 14) (by decide) (by decide) p28s97_1_3_r0_10 p28s97_1_3_r10_14)
theorem p28s97_1_1_false : p28s97_1_1.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s97_1_1 ![28,28,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 15) (by decide) (by decide) p28s97_1_1_r0_7 p28s97_1_1_r7_15)
theorem p28s97_1_false : p28s97_1.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s97_1 ![28,28,1] 9 17 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 16) (c := 17) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 14) (c := 16) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 14) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 11) (c := 12) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 11) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 10) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 9) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 8) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 7) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 6) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 5) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 4) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 3) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) p28s97_1_r0_1 (AnchorState.rangeFalse_single (S := p28s97_1) (d := ![28,28,1]) (fuel := 9) (i := 1) p28s97_1_1_false)) p28s97_1_r2_3) (AnchorState.rangeFalse_single (S := p28s97_1) (d := ![28,28,1]) (fuel := 9) (i := 3) p28s97_1_3_false)) p28s97_1_r4_5) (AnchorState.rangeFalse_single (S := p28s97_1) (d := ![28,28,1]) (fuel := 9) (i := 5) p28s97_1_5_false)) p28s97_1_r6_7) p28s97_1_r7_8) p28s97_1_r8_9) p28s97_1_r9_10) p28s97_1_r10_11) p28s97_1_r11_12) p28s97_1_r12_14) p28s97_1_r14_16) p28s97_1_r16_17)
theorem p28s97_0_0_false : p28s97_0_0.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s97_0_0 ![28,28,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 15) (by decide) (by decide) p28s97_0_0_r0_7 p28s97_0_0_r7_15)
theorem p28s97_0_false : p28s97_0.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s97_0 ![28,28,1] 9 1 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_single (S := p28s97_0) (d := ![28,28,1]) (fuel := 9) (i := 0) p28s97_0_0_false)
theorem p28s97_false : p28s97.search ![28,28,1] (10+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s97 ![28,28,1] 10 19 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 18) (c := 19) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 17) (c := 18) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 16) (c := 17) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 15) (c := 16) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 14) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 13) (c := 14) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 13) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 11) (c := 12) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 11) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 10) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 9) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 8) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 7) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 6) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 5) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 4) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 3) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) (AnchorState.rangeFalse_single (S := p28s97) (d := ![28,28,1]) (fuel := 10) (i := 0) p28s97_0_false) (AnchorState.rangeFalse_single (S := p28s97) (d := ![28,28,1]) (fuel := 10) (i := 1) p28s97_1_false)) (AnchorState.rangeFalse_single (S := p28s97) (d := ![28,28,1]) (fuel := 10) (i := 2) p28s97_2_false)) (AnchorState.rangeFalse_single (S := p28s97) (d := ![28,28,1]) (fuel := 10) (i := 3) p28s97_3_false)) p28s97_r4_5) (AnchorState.rangeFalse_single (S := p28s97) (d := ![28,28,1]) (fuel := 10) (i := 5) p28s97_5_false)) p28s97_r6_7) (AnchorState.rangeFalse_single (S := p28s97) (d := ![28,28,1]) (fuel := 10) (i := 7) p28s97_7_false)) (AnchorState.rangeFalse_single (S := p28s97) (d := ![28,28,1]) (fuel := 10) (i := 8) p28s97_8_false)) (AnchorState.rangeFalse_single (S := p28s97) (d := ![28,28,1]) (fuel := 10) (i := 9) p28s97_9_false)) (AnchorState.rangeFalse_single (S := p28s97) (d := ![28,28,1]) (fuel := 10) (i := 10) p28s97_10_false)) (AnchorState.rangeFalse_single (S := p28s97) (d := ![28,28,1]) (fuel := 10) (i := 11) p28s97_11_false)) (AnchorState.rangeFalse_single (S := p28s97) (d := ![28,28,1]) (fuel := 10) (i := 12) p28s97_12_false)) (AnchorState.rangeFalse_single (S := p28s97) (d := ![28,28,1]) (fuel := 10) (i := 13) p28s97_13_false)) (AnchorState.rangeFalse_single (S := p28s97) (d := ![28,28,1]) (fuel := 10) (i := 14) p28s97_14_false)) (AnchorState.rangeFalse_single (S := p28s97) (d := ![28,28,1]) (fuel := 10) (i := 15) p28s97_15_false)) (AnchorState.rangeFalse_single (S := p28s97) (d := ![28,28,1]) (fuel := 10) (i := 16) p28s97_16_false)) (AnchorState.rangeFalse_single (S := p28s97) (d := ![28,28,1]) (fuel := 10) (i := 17) p28s97_17_false)) (AnchorState.rangeFalse_single (S := p28s97) (d := ![28,28,1]) (fuel := 10) (i := 18) p28s97_18_false))
theorem p28s97_packing : packingSearch 28 p28s97R = false := by
  unfold packingSearch productionFuel
  exact p28s97_false
#print axioms p28s97_packing
end AstraSquares.Exact
