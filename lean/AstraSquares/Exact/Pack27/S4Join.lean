import AstraSquares.Exact.Pack27.S4M00
import AstraSquares.Exact.Pack27.S4M01
import AstraSquares.Exact.Pack27.S4M02
import AstraSquares.Exact.Pack27.S4M03
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
theorem p27s4_18_false : p27s4_18.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s4_18 ![27,27,1] 9 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 7) (by decide) (by decide) p27s4_18_r0_2 p27s4_18_r2_7) p27s4_18_r7_15)
theorem p27s4_17_false : p27s4_17.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s4_17 ![27,27,1] 9 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 8) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 3) (by decide) (by decide) p27s4_17_r0_2 p27s4_17_r2_3) p27s4_17_r3_8) p27s4_17_r8_15)
theorem p27s4_16_false : p27s4_16.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s4_16 ![27,27,1] 9 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 14) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 8) (by decide) (by decide) p27s4_16_r0_2 p27s4_16_r2_8) p27s4_16_r8_14)
theorem p27s4_15_false : p27s4_15.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s4_15 ![27,27,1] 9 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 14) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 14) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 7) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 3) (by decide) (by decide) p27s4_15_r0_1 p27s4_15_r1_3) p27s4_15_r3_7) p27s4_15_r7_14) p27s4_15_r14_15)
theorem p27s4_14_false : p27s4_14.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s4_14 ![27,27,1] 9 13 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 13) (by decide) (by decide) p27s4_14_r0_4 p27s4_14_r4_13)
theorem p27s4_13_false : p27s4_13.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s4_13 ![27,27,1] 9 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 13) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 13) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 7) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 3) (by decide) (by decide) p27s4_13_r0_1 p27s4_13_r1_3) p27s4_13_r3_7) p27s4_13_r7_13) p27s4_13_r13_15)
theorem p27s4_12_false : p27s4_12.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s4_12 ![27,27,1] 9 12 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 12) (by decide) (by decide) p27s4_12_r0_5 p27s4_12_r5_12)
theorem p27s4_11_false : p27s4_11.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s4_11 ![27,27,1] 9 16 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 13) (c := 16) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 13) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 8) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 4) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) p27s4_11_r0_1 p27s4_11_r1_2) p27s4_11_r2_4) p27s4_11_r4_8) p27s4_11_r8_13) p27s4_11_r13_16)
theorem p27s4_10_false : p27s4_10.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s4_10 ![27,27,1] 9 12 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 11) (c := 12) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 11) (by decide) (by decide) p27s4_10_r0_3 p27s4_10_r3_11) p27s4_10_r11_12)
theorem p27s4_9_0_false : p27s4_9_0.search ![27,27,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s4_9_0 ![27,27,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 13) (c := 15) (by decide) (by decide) p27s4_9_0_r0_13 p27s4_9_0_r13_15)
theorem p27s4_9_false : p27s4_9.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s4_9 ![27,27,1] 9 16 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 16) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 12) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 8) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 6) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 3) (by decide) (by decide) (AnchorState.rangeFalse_single (S := p27s4_9) (d := ![27,27,1]) (fuel := 9) (i := 0) p27s4_9_0_false) p27s4_9_r1_3) p27s4_9_r3_6) p27s4_9_r6_8) p27s4_9_r8_12) p27s4_9_r12_16)
theorem p27s4_8_false : p27s4_8.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s4_8 ![27,27,1] 9 11 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 11) (by decide) (by decide) p27s4_8_r0_5 p27s4_8_r5_11)
theorem p27s4_7_false : p27s4_7.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s4_7 ![27,27,1] 9 16 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 16) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 12) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 8) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 6) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 4) (by decide) (by decide) p27s4_7_r0_2 p27s4_7_r2_4) p27s4_7_r4_6) p27s4_7_r6_8) p27s4_7_r8_12) p27s4_7_r12_16)
theorem p27s4_6_false : p27s4_6.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s4_6 ![27,27,1] 9 10 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 10) (by decide) (by decide) p27s4_6_r0_6 p27s4_6_r6_10)
theorem p27s4_5_3_false : p27s4_5_3.search ![27,27,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s4_5_3 ![27,27,1] 8 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 13) (c := 14) (by decide) (by decide) p27s4_5_3_r0_13 p27s4_5_3_r13_14)
theorem p27s4_5_1_false : p27s4_5_1.search ![27,27,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s4_5_1 ![27,27,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 11) (c := 15) (by decide) (by decide) p27s4_5_1_r0_11 p27s4_5_1_r11_15)
theorem p27s4_5_0_false : p27s4_5_0.search ![27,27,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s4_5_0 ![27,27,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 15) (by decide) (by decide) p27s4_5_0_r0_10 p27s4_5_0_r10_15)
theorem p27s4_5_false : p27s4_5.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s4_5 ![27,27,1] 9 17 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 15) (c := 17) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 13) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 11) (c := 13) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 11) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 9) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 7) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 4) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 3) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) (AnchorState.rangeFalse_single (S := p27s4_5) (d := ![27,27,1]) (fuel := 9) (i := 0) p27s4_5_0_false) (AnchorState.rangeFalse_single (S := p27s4_5) (d := ![27,27,1]) (fuel := 9) (i := 1) p27s4_5_1_false)) p27s4_5_r2_3) (AnchorState.rangeFalse_single (S := p27s4_5) (d := ![27,27,1]) (fuel := 9) (i := 3) p27s4_5_3_false)) p27s4_5_r4_7) p27s4_5_r7_9) p27s4_5_r9_11) p27s4_5_r11_13) p27s4_5_r13_15) p27s4_5_r15_17)
theorem p27s4_4_false : p27s4_4.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s4_4 ![27,27,1] 9 8 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 8) (by decide) (by decide) p27s4_4_r0_6 p27s4_4_r6_8)
theorem p27s4_3_3_false : p27s4_3_3.search ![27,27,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s4_3_3 ![27,27,1] 8 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 13) (c := 14) (by decide) (by decide) p27s4_3_3_r0_13 p27s4_3_3_r13_14)
theorem p27s4_3_1_false : p27s4_3_1.search ![27,27,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s4_3_1 ![27,27,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 15) (by decide) (by decide) p27s4_3_1_r0_10 p27s4_3_1_r10_15)
theorem p27s4_3_false : p27s4_3.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s4_3 ![27,27,1] 9 17 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 16) (c := 17) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 14) (c := 16) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 14) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 12) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 10) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 8) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 6) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 4) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 3) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) p27s4_3_r0_1 (AnchorState.rangeFalse_single (S := p27s4_3) (d := ![27,27,1]) (fuel := 9) (i := 1) p27s4_3_1_false)) p27s4_3_r2_3) (AnchorState.rangeFalse_single (S := p27s4_3) (d := ![27,27,1]) (fuel := 9) (i := 3) p27s4_3_3_false)) p27s4_3_r4_6) p27s4_3_r6_8) p27s4_3_r8_10) p27s4_3_r10_12) p27s4_3_r12_14) p27s4_3_r14_16) p27s4_3_r16_17)
theorem p27s4_2_false : p27s4_2.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s4_2 ![27,27,1] 9 5 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 5) (by decide) (by decide) p27s4_2_r0_4 p27s4_2_r4_5)
theorem p27s4_1_7_false : p27s4_1_7.search ![27,27,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s4_1_7 ![27,27,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 13) (c := 15) (by decide) (by decide) p27s4_1_7_r0_13 p27s4_1_7_r13_15)
theorem p27s4_1_3_false : p27s4_1_3.search ![27,27,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s4_1_3 ![27,27,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 11) (c := 15) (by decide) (by decide) p27s4_1_3_r0_11 p27s4_1_3_r11_15)
theorem p27s4_1_1_false : p27s4_1_1.search ![27,27,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s4_1_1 ![27,27,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 15) (by decide) (by decide) p27s4_1_1_r0_10 p27s4_1_1_r10_15)
theorem p27s4_1_false : p27s4_1.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s4_1 ![27,27,1] 9 17 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 16) (c := 17) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 14) (c := 16) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 13) (c := 14) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 13) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 11) (c := 12) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 11) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 9) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 8) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 7) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 6) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 5) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 4) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 3) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) p27s4_1_r0_1 (AnchorState.rangeFalse_single (S := p27s4_1) (d := ![27,27,1]) (fuel := 9) (i := 1) p27s4_1_1_false)) p27s4_1_r2_3) (AnchorState.rangeFalse_single (S := p27s4_1) (d := ![27,27,1]) (fuel := 9) (i := 3) p27s4_1_3_false)) p27s4_1_r4_5) p27s4_1_r5_6) p27s4_1_r6_7) (AnchorState.rangeFalse_single (S := p27s4_1) (d := ![27,27,1]) (fuel := 9) (i := 7) p27s4_1_7_false)) p27s4_1_r8_9) p27s4_1_r9_11) p27s4_1_r11_12) p27s4_1_r12_13) p27s4_1_r13_14) p27s4_1_r14_16) p27s4_1_r16_17)
theorem p27s4_0_1_false : p27s4_0_1.search ![27,27,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s4_0_1 ![27,27,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 15) (by decide) (by decide) p27s4_0_1_r0_10 p27s4_0_1_r10_15)
theorem p27s4_0_false : p27s4_0.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s4_0 ![27,27,1] 9 2 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) p27s4_0_r0_1 (AnchorState.rangeFalse_single (S := p27s4_0) (d := ![27,27,1]) (fuel := 9) (i := 1) p27s4_0_1_false))
theorem p27s4_false : p27s4.search ![27,27,1] (10+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s4 ![27,27,1] 10 19 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 18) (c := 19) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 17) (c := 18) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 16) (c := 17) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 15) (c := 16) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 14) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 13) (c := 14) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 13) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 11) (c := 12) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 11) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 10) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 9) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 8) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 7) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 6) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 5) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 4) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 3) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) (AnchorState.rangeFalse_single (S := p27s4) (d := ![27,27,1]) (fuel := 10) (i := 0) p27s4_0_false) (AnchorState.rangeFalse_single (S := p27s4) (d := ![27,27,1]) (fuel := 10) (i := 1) p27s4_1_false)) (AnchorState.rangeFalse_single (S := p27s4) (d := ![27,27,1]) (fuel := 10) (i := 2) p27s4_2_false)) (AnchorState.rangeFalse_single (S := p27s4) (d := ![27,27,1]) (fuel := 10) (i := 3) p27s4_3_false)) (AnchorState.rangeFalse_single (S := p27s4) (d := ![27,27,1]) (fuel := 10) (i := 4) p27s4_4_false)) (AnchorState.rangeFalse_single (S := p27s4) (d := ![27,27,1]) (fuel := 10) (i := 5) p27s4_5_false)) (AnchorState.rangeFalse_single (S := p27s4) (d := ![27,27,1]) (fuel := 10) (i := 6) p27s4_6_false)) (AnchorState.rangeFalse_single (S := p27s4) (d := ![27,27,1]) (fuel := 10) (i := 7) p27s4_7_false)) (AnchorState.rangeFalse_single (S := p27s4) (d := ![27,27,1]) (fuel := 10) (i := 8) p27s4_8_false)) (AnchorState.rangeFalse_single (S := p27s4) (d := ![27,27,1]) (fuel := 10) (i := 9) p27s4_9_false)) (AnchorState.rangeFalse_single (S := p27s4) (d := ![27,27,1]) (fuel := 10) (i := 10) p27s4_10_false)) (AnchorState.rangeFalse_single (S := p27s4) (d := ![27,27,1]) (fuel := 10) (i := 11) p27s4_11_false)) (AnchorState.rangeFalse_single (S := p27s4) (d := ![27,27,1]) (fuel := 10) (i := 12) p27s4_12_false)) (AnchorState.rangeFalse_single (S := p27s4) (d := ![27,27,1]) (fuel := 10) (i := 13) p27s4_13_false)) (AnchorState.rangeFalse_single (S := p27s4) (d := ![27,27,1]) (fuel := 10) (i := 14) p27s4_14_false)) (AnchorState.rangeFalse_single (S := p27s4) (d := ![27,27,1]) (fuel := 10) (i := 15) p27s4_15_false)) (AnchorState.rangeFalse_single (S := p27s4) (d := ![27,27,1]) (fuel := 10) (i := 16) p27s4_16_false)) (AnchorState.rangeFalse_single (S := p27s4) (d := ![27,27,1]) (fuel := 10) (i := 17) p27s4_17_false)) (AnchorState.rangeFalse_single (S := p27s4) (d := ![27,27,1]) (fuel := 10) (i := 18) p27s4_18_false))
theorem p27s4_packing : packingSearch 27 p27s4R = false := by
  unfold packingSearch productionFuel
  exact p27s4_false
#print axioms p27s4_packing
end AstraSquares.Exact
