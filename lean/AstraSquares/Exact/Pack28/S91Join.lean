import AstraSquares.Exact.Pack28.S91M00
import AstraSquares.Exact.Pack28.S91M01
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
theorem p28s91_18_false : p28s91_18.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s91_18 ![28,28,1] 9 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 14) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 9) (by decide) (by decide) p28s91_18_r0_2 p28s91_18_r2_9) p28s91_18_r9_14)
theorem p28s91_17_false : p28s91_17.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s91_17 ![28,28,1] 9 13 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 13) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 8) (by decide) (by decide) p28s91_17_r0_2 p28s91_17_r2_8) p28s91_17_r8_13)
theorem p28s91_16_false : p28s91_16.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s91_16 ![28,28,1] 9 13 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 13) (by decide) (by decide) p28s91_16_r0_4 p28s91_16_r4_13)
theorem p28s91_15_false : p28s91_15.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s91_15 ![28,28,1] 9 13 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 13) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 5) (by decide) (by decide) p28s91_15_r0_2 p28s91_15_r2_5) p28s91_15_r5_13)
theorem p28s91_14_false : p28s91_14.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s91_14 ![28,28,1] 9 12 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 12) (by decide) (by decide) p28s91_14_r0_6 p28s91_14_r6_12)
theorem p28s91_13_false : p28s91_13.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s91_13 ![28,28,1] 9 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 14) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 8) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 3) (by decide) (by decide) p28s91_13_r0_1 p28s91_13_r1_3) p28s91_13_r3_8) p28s91_13_r8_14)
theorem p28s91_12_false : p28s91_12.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s91_12 ![28,28,1] 9 12 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 12) (by decide) (by decide) p28s91_12_r0_6 p28s91_12_r6_12)
theorem p28s91_11_false : p28s91_11.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s91_11 ![28,28,1] 9 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 13) (c := 14) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 13) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 7) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 4) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) p28s91_11_r0_1 p28s91_11_r1_2) p28s91_11_r2_4) p28s91_11_r4_7) p28s91_11_r7_13) p28s91_11_r13_14)
theorem p28s91_9_false : p28s91_9.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s91_9 ![28,28,1] 9 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 13) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 13) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 8) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 5) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 3) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) p28s91_9_r0_1 p28s91_9_r1_2) p28s91_9_r2_3) p28s91_9_r3_5) p28s91_9_r5_8) p28s91_9_r8_13) p28s91_9_r13_15)
theorem p28s91_7_0_false : p28s91_7_0.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s91_7_0 ![28,28,1] 8 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 14) (by decide) (by decide) p28s91_7_0_r0_9 p28s91_7_0_r9_14)
theorem p28s91_7_false : p28s91_7.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s91_7 ![28,28,1] 9 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 12) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 9) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 7) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 5) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 3) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) (AnchorState.rangeFalse_single (S := p28s91_7) (d := ![28,28,1]) (fuel := 9) (i := 0) p28s91_7_0_false) p28s91_7_r1_2) p28s91_7_r2_3) p28s91_7_r3_5) p28s91_7_r5_7) p28s91_7_r7_9) p28s91_7_r9_12) p28s91_7_r12_15)
theorem p28s91_5_2_false : p28s91_5_2.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s91_5_2 ![28,28,1] 8 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 13) (c := 14) (by decide) (by decide) p28s91_5_2_r0_13 p28s91_5_2_r13_14)
theorem p28s91_5_1_false : p28s91_5_1.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s91_5_1 ![28,28,1] 8 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 14) (by decide) (by decide) p28s91_5_1_r0_8 p28s91_5_1_r8_14)
theorem p28s91_5_0_false : p28s91_5_0.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s91_5_0 ![28,28,1] 8 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 13) (c := 14) (by decide) (by decide) p28s91_5_0_r0_13 p28s91_5_0_r13_14)
theorem p28s91_5_false : p28s91_5.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s91_5 ![28,28,1] 9 16 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 15) (c := 16) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 12) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 10) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 8) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 6) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 3) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) (AnchorState.rangeFalse_single (S := p28s91_5) (d := ![28,28,1]) (fuel := 9) (i := 0) p28s91_5_0_false) (AnchorState.rangeFalse_single (S := p28s91_5) (d := ![28,28,1]) (fuel := 9) (i := 1) p28s91_5_1_false)) (AnchorState.rangeFalse_single (S := p28s91_5) (d := ![28,28,1]) (fuel := 9) (i := 2) p28s91_5_2_false)) p28s91_5_r3_6) p28s91_5_r6_8) p28s91_5_r8_10) p28s91_5_r10_12) p28s91_5_r12_15) p28s91_5_r15_16)
theorem p28s91_4_false : p28s91_4.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s91_4 ![28,28,1] 9 4 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 4) (by decide) (by decide) p28s91_4_r0_3 p28s91_4_r3_4)
theorem p28s91_3_3_false : p28s91_3_3.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s91_3_3 ![28,28,1] 8 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 13) (c := 14) (by decide) (by decide) p28s91_3_3_r0_13 p28s91_3_3_r13_14)
theorem p28s91_3_1_false : p28s91_3_1.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s91_3_1 ![28,28,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 11) (c := 15) (by decide) (by decide) p28s91_3_1_r0_11 p28s91_3_1_r11_15)
theorem p28s91_3_0_false : p28s91_3_0.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s91_3_0 ![28,28,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 15) (by decide) (by decide) p28s91_3_0_r0_7 p28s91_3_0_r7_15)
theorem p28s91_3_false : p28s91_3.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s91_3 ![28,28,1] 9 17 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 15) (c := 17) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 13) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 11) (c := 13) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 11) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 8) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 6) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 4) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 3) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) (AnchorState.rangeFalse_single (S := p28s91_3) (d := ![28,28,1]) (fuel := 9) (i := 0) p28s91_3_0_false) (AnchorState.rangeFalse_single (S := p28s91_3) (d := ![28,28,1]) (fuel := 9) (i := 1) p28s91_3_1_false)) p28s91_3_r2_3) (AnchorState.rangeFalse_single (S := p28s91_3) (d := ![28,28,1]) (fuel := 9) (i := 3) p28s91_3_3_false)) p28s91_3_r4_6) p28s91_3_r6_8) p28s91_3_r8_11) p28s91_3_r11_13) p28s91_3_r13_15) p28s91_3_r15_17)
theorem p28s91_2_1_false : p28s91_2_1.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s91_2_1 ![28,28,1] 8 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 14) (by decide) (by decide) p28s91_2_1_r0_8 p28s91_2_1_r8_14)
theorem p28s91_2_false : p28s91_2.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s91_2 ![28,28,1] 9 2 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) p28s91_2_r0_1 (AnchorState.rangeFalse_single (S := p28s91_2) (d := ![28,28,1]) (fuel := 9) (i := 1) p28s91_2_1_false))
theorem p28s91_1_5_false : p28s91_1_5.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s91_1_5 ![28,28,1] 8 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 14) (by decide) (by decide) p28s91_1_5_r0_9 p28s91_1_5_r9_14)
theorem p28s91_1_3_false : p28s91_1_3.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s91_1_3 ![28,28,1] 8 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 13) (c := 14) (by decide) (by decide) p28s91_1_3_r0_13 p28s91_1_3_r13_14)
theorem p28s91_1_1_false : p28s91_1_1.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s91_1_1 ![28,28,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 11) (c := 15) (by decide) (by decide) p28s91_1_1_r0_11 p28s91_1_1_r11_15)
theorem p28s91_1_false : p28s91_1.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s91_1 ![28,28,1] 9 17 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 15) (c := 17) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 12) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 10) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 8) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 6) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 5) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 4) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 3) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) p28s91_1_r0_1 (AnchorState.rangeFalse_single (S := p28s91_1) (d := ![28,28,1]) (fuel := 9) (i := 1) p28s91_1_1_false)) p28s91_1_r2_3) (AnchorState.rangeFalse_single (S := p28s91_1) (d := ![28,28,1]) (fuel := 9) (i := 3) p28s91_1_3_false)) p28s91_1_r4_5) (AnchorState.rangeFalse_single (S := p28s91_1) (d := ![28,28,1]) (fuel := 9) (i := 5) p28s91_1_5_false)) p28s91_1_r6_8) p28s91_1_r8_10) p28s91_1_r10_12) p28s91_1_r12_15) p28s91_1_r15_17)
theorem p28s91_0_0_false : p28s91_0_0.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s91_0_0 ![28,28,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 15) (by decide) (by decide) p28s91_0_0_r0_7 p28s91_0_0_r7_15)
theorem p28s91_0_false : p28s91_0.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s91_0 ![28,28,1] 9 1 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_single (S := p28s91_0) (d := ![28,28,1]) (fuel := 9) (i := 0) p28s91_0_0_false)
theorem p28s91_false : p28s91.search ![28,28,1] (10+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s91 ![28,28,1] 10 19 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 18) (c := 19) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 17) (c := 18) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 16) (c := 17) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 15) (c := 16) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 14) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 13) (c := 14) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 13) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 11) (c := 12) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 11) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 10) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 9) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 8) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 7) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 6) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 5) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 4) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 3) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) (AnchorState.rangeFalse_single (S := p28s91) (d := ![28,28,1]) (fuel := 10) (i := 0) p28s91_0_false) (AnchorState.rangeFalse_single (S := p28s91) (d := ![28,28,1]) (fuel := 10) (i := 1) p28s91_1_false)) (AnchorState.rangeFalse_single (S := p28s91) (d := ![28,28,1]) (fuel := 10) (i := 2) p28s91_2_false)) (AnchorState.rangeFalse_single (S := p28s91) (d := ![28,28,1]) (fuel := 10) (i := 3) p28s91_3_false)) (AnchorState.rangeFalse_single (S := p28s91) (d := ![28,28,1]) (fuel := 10) (i := 4) p28s91_4_false)) (AnchorState.rangeFalse_single (S := p28s91) (d := ![28,28,1]) (fuel := 10) (i := 5) p28s91_5_false)) p28s91_r6_7) (AnchorState.rangeFalse_single (S := p28s91) (d := ![28,28,1]) (fuel := 10) (i := 7) p28s91_7_false)) p28s91_r8_9) (AnchorState.rangeFalse_single (S := p28s91) (d := ![28,28,1]) (fuel := 10) (i := 9) p28s91_9_false)) p28s91_r10_11) (AnchorState.rangeFalse_single (S := p28s91) (d := ![28,28,1]) (fuel := 10) (i := 11) p28s91_11_false)) (AnchorState.rangeFalse_single (S := p28s91) (d := ![28,28,1]) (fuel := 10) (i := 12) p28s91_12_false)) (AnchorState.rangeFalse_single (S := p28s91) (d := ![28,28,1]) (fuel := 10) (i := 13) p28s91_13_false)) (AnchorState.rangeFalse_single (S := p28s91) (d := ![28,28,1]) (fuel := 10) (i := 14) p28s91_14_false)) (AnchorState.rangeFalse_single (S := p28s91) (d := ![28,28,1]) (fuel := 10) (i := 15) p28s91_15_false)) (AnchorState.rangeFalse_single (S := p28s91) (d := ![28,28,1]) (fuel := 10) (i := 16) p28s91_16_false)) (AnchorState.rangeFalse_single (S := p28s91) (d := ![28,28,1]) (fuel := 10) (i := 17) p28s91_17_false)) (AnchorState.rangeFalse_single (S := p28s91) (d := ![28,28,1]) (fuel := 10) (i := 18) p28s91_18_false))
theorem p28s91_packing : packingSearch 28 p28s91R = false := by
  unfold packingSearch productionFuel
  exact p28s91_false
#print axioms p28s91_packing
end AstraSquares.Exact
