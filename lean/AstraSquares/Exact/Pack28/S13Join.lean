import AstraSquares.Exact.Pack28.S13M00
import AstraSquares.Exact.Pack28.S13M01
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
theorem p28s13_18_false : p28s13_18.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s13_18 ![28,28,1] 9 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 14) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 8) (by decide) (by decide) p28s13_18_r0_2 p28s13_18_r2_8) p28s13_18_r8_14)
theorem p28s13_17_false : p28s13_17.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s13_17 ![28,28,1] 9 13 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 13) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 8) (by decide) (by decide) p28s13_17_r0_2 p28s13_17_r2_8) p28s13_17_r8_13)
theorem p28s13_16_false : p28s13_16.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s13_16 ![28,28,1] 9 13 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 13) (by decide) (by decide) p28s13_16_r0_5 p28s13_16_r5_13)
theorem p28s13_15_false : p28s13_15.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s13_15 ![28,28,1] 9 13 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 13) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 6) (by decide) (by decide) p28s13_15_r0_2 p28s13_15_r2_6) p28s13_15_r6_13)
theorem p28s13_14_false : p28s13_14.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s13_14 ![28,28,1] 9 13 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 13) (by decide) (by decide) p28s13_14_r0_7 p28s13_14_r7_13)
theorem p28s13_13_false : p28s13_13.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s13_13 ![28,28,1] 9 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 11) (c := 14) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 11) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 5) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) p28s13_13_r0_1 p28s13_13_r1_2) p28s13_13_r2_5) p28s13_13_r5_11) p28s13_13_r11_14)
theorem p28s13_12_false : p28s13_12.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s13_12 ![28,28,1] 9 13 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 13) (by decide) (by decide) p28s13_12_r0_7 p28s13_12_r7_13)
theorem p28s13_11_false : p28s13_11.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s13_11 ![28,28,1] 9 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 13) (c := 14) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 13) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 7) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 4) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) p28s13_11_r0_1 p28s13_11_r1_2) p28s13_11_r2_4) p28s13_11_r4_7) p28s13_11_r7_13) p28s13_11_r13_14)
theorem p28s13_9_false : p28s13_9.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s13_9 ![28,28,1] 9 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 14) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 12) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 7) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 4) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) p28s13_9_r0_1 p28s13_9_r1_2) p28s13_9_r2_4) p28s13_9_r4_7) p28s13_9_r7_12) p28s13_9_r12_14)
theorem p28s13_7_false : p28s13_7.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s13_7 ![28,28,1] 9 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 11) (c := 14) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 11) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 8) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 6) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 4) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) p28s13_7_r0_1 p28s13_7_r1_2) p28s13_7_r2_4) p28s13_7_r4_6) p28s13_7_r6_8) p28s13_7_r8_11) p28s13_7_r11_14)
theorem p28s13_5_1_false : p28s13_5_1.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s13_5_1 ![28,28,1] 8 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 14) (by decide) (by decide) p28s13_5_1_r0_12 p28s13_5_1_r12_14)
theorem p28s13_5_0_false : p28s13_5_0.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s13_5_0 ![28,28,1] 8 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 14) (by decide) (by decide) p28s13_5_0_r0_12 p28s13_5_0_r12_14)
theorem p28s13_5_false : p28s13_5.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s13_5 ![28,28,1] 9 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 14) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 11) (c := 14) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 11) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 9) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 7) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 5) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) (AnchorState.rangeFalse_single (S := p28s13_5) (d := ![28,28,1]) (fuel := 9) (i := 0) p28s13_5_0_false) (AnchorState.rangeFalse_single (S := p28s13_5) (d := ![28,28,1]) (fuel := 9) (i := 1) p28s13_5_1_false)) p28s13_5_r2_5) p28s13_5_r5_7) p28s13_5_r7_9) p28s13_5_r9_11) p28s13_5_r11_14) p28s13_5_r14_15)
theorem p28s13_3_2_false : p28s13_3_2.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s13_3_2 ![28,28,1] 8 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 14) (by decide) (by decide) p28s13_3_2_r0_12 p28s13_3_2_r12_14)
theorem p28s13_3_0_false : p28s13_3_0.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s13_3_0 ![28,28,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 15) (by decide) (by decide) p28s13_3_0_r0_6 p28s13_3_0_r6_15)
theorem p28s13_3_false : p28s13_3.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s13_3 ![28,28,1] 9 16 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 14) (c := 16) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 14) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 12) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 10) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 8) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 5) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 3) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) (AnchorState.rangeFalse_single (S := p28s13_3) (d := ![28,28,1]) (fuel := 9) (i := 0) p28s13_3_0_false) p28s13_3_r1_2) (AnchorState.rangeFalse_single (S := p28s13_3) (d := ![28,28,1]) (fuel := 9) (i := 2) p28s13_3_2_false)) p28s13_3_r3_5) p28s13_3_r5_8) p28s13_3_r8_10) p28s13_3_r10_12) p28s13_3_r12_14) p28s13_3_r14_16)
theorem p28s13_1_3_false : p28s13_1_3.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s13_1_3 ![28,28,1] 8 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 14) (by decide) (by decide) p28s13_1_3_r0_12 p28s13_1_3_r12_14)
theorem p28s13_1_1_false : p28s13_1_1.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s13_1_1 ![28,28,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 15) (by decide) (by decide) p28s13_1_1_r0_6 p28s13_1_1_r6_15)
theorem p28s13_1_false : p28s13_1.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s13_1 ![28,28,1] 9 17 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 15) (c := 17) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 12) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 10) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 8) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 6) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 4) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 3) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) p28s13_1_r0_1 (AnchorState.rangeFalse_single (S := p28s13_1) (d := ![28,28,1]) (fuel := 9) (i := 1) p28s13_1_1_false)) p28s13_1_r2_3) (AnchorState.rangeFalse_single (S := p28s13_1) (d := ![28,28,1]) (fuel := 9) (i := 3) p28s13_1_3_false)) p28s13_1_r4_6) p28s13_1_r6_8) p28s13_1_r8_10) p28s13_1_r10_12) p28s13_1_r12_15) p28s13_1_r15_17)
theorem p28s13_0_7_false : p28s13_0_7.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s13_0_7 ![28,28,1] 8 13 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 13) (by decide) (by decide) p28s13_0_7_r0_12 p28s13_0_7_r12_13)
theorem p28s13_0_5_false : p28s13_0_5.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s13_0_5 ![28,28,1] 8 13 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 13) (by decide) (by decide) p28s13_0_5_r0_8 p28s13_0_5_r8_13)
theorem p28s13_0_3_false : p28s13_0_3.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s13_0_3 ![28,28,1] 8 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 14) (by decide) (by decide) p28s13_0_3_r0_8 p28s13_0_3_r8_14)
theorem p28s13_0_1_false : p28s13_0_1.search ![28,28,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s13_0_1 ![28,28,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 15) (by decide) (by decide) p28s13_0_1_r0_7 p28s13_0_1_r7_15)
theorem p28s13_0_false : p28s13_0.search ![28,28,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s13_0 ![28,28,1] 9 17 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 16) (c := 17) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 14) (c := 16) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 14) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 11) (c := 12) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 11) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 10) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 9) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 8) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 7) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 6) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 5) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 4) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 3) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) p28s13_0_r0_1 (AnchorState.rangeFalse_single (S := p28s13_0) (d := ![28,28,1]) (fuel := 9) (i := 1) p28s13_0_1_false)) p28s13_0_r2_3) (AnchorState.rangeFalse_single (S := p28s13_0) (d := ![28,28,1]) (fuel := 9) (i := 3) p28s13_0_3_false)) p28s13_0_r4_5) (AnchorState.rangeFalse_single (S := p28s13_0) (d := ![28,28,1]) (fuel := 9) (i := 5) p28s13_0_5_false)) p28s13_0_r6_7) (AnchorState.rangeFalse_single (S := p28s13_0) (d := ![28,28,1]) (fuel := 9) (i := 7) p28s13_0_7_false)) p28s13_0_r8_9) p28s13_0_r9_10) p28s13_0_r10_11) p28s13_0_r11_12) p28s13_0_r12_14) p28s13_0_r14_16) p28s13_0_r16_17)
theorem p28s13_false : p28s13.search ![28,28,1] (10+1) = false :=
  AnchorState.false_of_rangeFalse_len p28s13 ![28,28,1] 10 19 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 18) (c := 19) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 17) (c := 18) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 16) (c := 17) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 15) (c := 16) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 14) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 13) (c := 14) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 13) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 11) (c := 12) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 11) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 10) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 9) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 8) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 7) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 6) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 5) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 4) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 3) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) (AnchorState.rangeFalse_single (S := p28s13) (d := ![28,28,1]) (fuel := 10) (i := 0) p28s13_0_false) (AnchorState.rangeFalse_single (S := p28s13) (d := ![28,28,1]) (fuel := 10) (i := 1) p28s13_1_false)) p28s13_r2_3) (AnchorState.rangeFalse_single (S := p28s13) (d := ![28,28,1]) (fuel := 10) (i := 3) p28s13_3_false)) p28s13_r4_5) (AnchorState.rangeFalse_single (S := p28s13) (d := ![28,28,1]) (fuel := 10) (i := 5) p28s13_5_false)) p28s13_r6_7) (AnchorState.rangeFalse_single (S := p28s13) (d := ![28,28,1]) (fuel := 10) (i := 7) p28s13_7_false)) p28s13_r8_9) (AnchorState.rangeFalse_single (S := p28s13) (d := ![28,28,1]) (fuel := 10) (i := 9) p28s13_9_false)) p28s13_r10_11) (AnchorState.rangeFalse_single (S := p28s13) (d := ![28,28,1]) (fuel := 10) (i := 11) p28s13_11_false)) (AnchorState.rangeFalse_single (S := p28s13) (d := ![28,28,1]) (fuel := 10) (i := 12) p28s13_12_false)) (AnchorState.rangeFalse_single (S := p28s13) (d := ![28,28,1]) (fuel := 10) (i := 13) p28s13_13_false)) (AnchorState.rangeFalse_single (S := p28s13) (d := ![28,28,1]) (fuel := 10) (i := 14) p28s13_14_false)) (AnchorState.rangeFalse_single (S := p28s13) (d := ![28,28,1]) (fuel := 10) (i := 15) p28s13_15_false)) (AnchorState.rangeFalse_single (S := p28s13) (d := ![28,28,1]) (fuel := 10) (i := 16) p28s13_16_false)) (AnchorState.rangeFalse_single (S := p28s13) (d := ![28,28,1]) (fuel := 10) (i := 17) p28s13_17_false)) (AnchorState.rangeFalse_single (S := p28s13) (d := ![28,28,1]) (fuel := 10) (i := 18) p28s13_18_false))
theorem p28s13_packing : packingSearch 28 p28s13R = false := by
  unfold packingSearch productionFuel
  exact p28s13_false
#print axioms p28s13_packing
end AstraSquares.Exact
