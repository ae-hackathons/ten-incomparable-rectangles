import AstraSquares.Exact.Pack27.S3M00
import AstraSquares.Exact.Pack27.S3M01
import AstraSquares.Exact.Pack27.S3M02
import AstraSquares.Exact.Pack27.S3M03
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
theorem p27s3_18_false : p27s3_18.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s3_18 ![27,27,1] 9 16 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 15) (c := 16) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 7) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 3) (by decide) (by decide) p27s3_18_r0_1 p27s3_18_r1_3) p27s3_18_r3_7) p27s3_18_r7_15) p27s3_18_r15_16)
theorem p27s3_17_false : p27s3_17.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s3_17 ![27,27,1] 9 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 13) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 13) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 5) (by decide) (by decide) p27s3_17_r0_1 p27s3_17_r1_5) p27s3_17_r5_13) p27s3_17_r13_15)
theorem p27s3_16_false : p27s3_16.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s3_16 ![27,27,1] 9 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 14) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 8) (by decide) (by decide) p27s3_16_r0_2 p27s3_16_r2_8) p27s3_16_r8_14)
theorem p27s3_15_false : p27s3_15.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s3_15 ![27,27,1] 9 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 10) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 4) (by decide) (by decide) p27s3_15_r0_1 p27s3_15_r1_4) p27s3_15_r4_10) p27s3_15_r10_15)
theorem p27s3_14_false : p27s3_14.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s3_14 ![27,27,1] 9 13 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 13) (by decide) (by decide) p27s3_14_r0_4 p27s3_14_r4_13)
theorem p27s3_13_false : p27s3_13.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s3_13 ![27,27,1] 9 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 13) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 13) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 7) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 3) (by decide) (by decide) p27s3_13_r0_1 p27s3_13_r1_3) p27s3_13_r3_7) p27s3_13_r7_13) p27s3_13_r13_15)
theorem p27s3_12_false : p27s3_12.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s3_12 ![27,27,1] 9 12 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 12) (by decide) (by decide) p27s3_12_r0_8 p27s3_12_r8_12)
theorem p27s3_11_false : p27s3_11.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s3_11 ![27,27,1] 9 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 11) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 11) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 6) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 3) (by decide) (by decide) p27s3_11_r0_1 p27s3_11_r1_3) p27s3_11_r3_6) p27s3_11_r6_11) p27s3_11_r11_15)
theorem p27s3_9_1_false : p27s3_9_1.search ![27,27,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s3_9_1 ![27,27,1] 8 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 14) (by decide) (by decide) p27s3_9_1_r0_10 p27s3_9_1_r10_14)
theorem p27s3_9_false : p27s3_9.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s3_9 ![27,27,1] 9 16 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 14) (c := 16) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 14) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 9) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 6) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 4) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) p27s3_9_r0_1 (AnchorState.rangeFalse_single (S := p27s3_9) (d := ![27,27,1]) (fuel := 9) (i := 1) p27s3_9_1_false)) p27s3_9_r2_4) p27s3_9_r4_6) p27s3_9_r6_9) p27s3_9_r9_14) p27s3_9_r14_16)
theorem p27s3_8_false : p27s3_8.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s3_8 ![27,27,1] 9 11 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 11) (by decide) (by decide) p27s3_8_r0_5 p27s3_8_r5_11)
theorem p27s3_7_0_false : p27s3_7_0.search ![27,27,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s3_7_0 ![27,27,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 11) (c := 15) (by decide) (by decide) p27s3_7_0_r0_11 p27s3_7_0_r11_15)
theorem p27s3_7_false : p27s3_7.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s3_7 ![27,27,1] 9 16 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 13) (c := 16) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 13) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 9) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 6) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 3) (by decide) (by decide) (AnchorState.rangeFalse_single (S := p27s3_7) (d := ![27,27,1]) (fuel := 9) (i := 0) p27s3_7_0_false) p27s3_7_r1_3) p27s3_7_r3_6) p27s3_7_r6_9) p27s3_7_r9_13) p27s3_7_r13_16)
theorem p27s3_6_false : p27s3_6.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s3_6 ![27,27,1] 9 10 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 10) (by decide) (by decide) p27s3_6_r0_6 p27s3_6_r6_10)
theorem p27s3_5_2_false : p27s3_5_2.search ![27,27,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s3_5_2 ![27,27,1] 8 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 13) (c := 14) (by decide) (by decide) p27s3_5_2_r0_13 p27s3_5_2_r13_14)
theorem p27s3_5_0_false : p27s3_5_0.search ![27,27,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s3_5_0 ![27,27,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 11) (c := 15) (by decide) (by decide) p27s3_5_0_r0_11 p27s3_5_0_r11_15)
theorem p27s3_5_false : p27s3_5.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s3_5 ![27,27,1] 9 16 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 15) (c := 16) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 12) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 10) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 8) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 6) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 3) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) (AnchorState.rangeFalse_single (S := p27s3_5) (d := ![27,27,1]) (fuel := 9) (i := 0) p27s3_5_0_false) p27s3_5_r1_2) (AnchorState.rangeFalse_single (S := p27s3_5) (d := ![27,27,1]) (fuel := 9) (i := 2) p27s3_5_2_false)) p27s3_5_r3_6) p27s3_5_r6_8) p27s3_5_r8_10) p27s3_5_r10_12) p27s3_5_r12_15) p27s3_5_r15_16)
theorem p27s3_4_false : p27s3_4.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s3_4 ![27,27,1] 9 9 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 9) (by decide) (by decide) p27s3_4_r0_8 p27s3_4_r8_9)
theorem p27s3_3_3_false : p27s3_3_3.search ![27,27,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s3_3_3 ![27,27,1] 8 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 13) (c := 14) (by decide) (by decide) p27s3_3_3_r0_13 p27s3_3_3_r13_14)
theorem p27s3_3_1_false : p27s3_3_1.search ![27,27,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s3_3_1 ![27,27,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 15) (by decide) (by decide) p27s3_3_1_r0_10 p27s3_3_1_r10_15)
theorem p27s3_3_0_false : p27s3_3_0.search ![27,27,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s3_3_0 ![27,27,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 14) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 14) (by decide) (by decide) p27s3_3_0_r0_7 p27s3_3_0_r7_14) p27s3_3_0_r14_15)
theorem p27s3_3_false : p27s3_3.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s3_3 ![27,27,1] 9 17 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 16) (c := 17) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 14) (c := 16) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 14) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 12) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 10) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 8) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 6) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 4) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 3) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) (AnchorState.rangeFalse_single (S := p27s3_3) (d := ![27,27,1]) (fuel := 9) (i := 0) p27s3_3_0_false) (AnchorState.rangeFalse_single (S := p27s3_3) (d := ![27,27,1]) (fuel := 9) (i := 1) p27s3_3_1_false)) p27s3_3_r2_3) (AnchorState.rangeFalse_single (S := p27s3_3) (d := ![27,27,1]) (fuel := 9) (i := 3) p27s3_3_3_false)) p27s3_3_r4_6) p27s3_3_r6_8) p27s3_3_r8_10) p27s3_3_r10_12) p27s3_3_r12_14) p27s3_3_r14_16) p27s3_3_r16_17)
theorem p27s3_2_3_false : p27s3_2_3.search ![27,27,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s3_2_3 ![27,27,1] 8 14 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 14) (by decide) (by decide) p27s3_2_3_r0_9 p27s3_2_3_r9_14)
theorem p27s3_2_false : p27s3_2.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s3_2 ![27,27,1] 9 4 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 4) (by decide) (by decide) p27s3_2_r0_3 (AnchorState.rangeFalse_single (S := p27s3_2) (d := ![27,27,1]) (fuel := 9) (i := 3) p27s3_2_3_false))
theorem p27s3_1_5_false : p27s3_1_5.search ![27,27,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s3_1_5 ![27,27,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 11) (c := 15) (by decide) (by decide) p27s3_1_5_r0_11 p27s3_1_5_r11_15)
theorem p27s3_1_3_false : p27s3_1_3.search ![27,27,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s3_1_3 ![27,27,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 11) (c := 15) (by decide) (by decide) p27s3_1_3_r0_11 p27s3_1_3_r11_15)
theorem p27s3_1_1_false : p27s3_1_1.search ![27,27,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s3_1_1 ![27,27,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 15) (by decide) (by decide) p27s3_1_1_r0_10 p27s3_1_1_r10_15)
theorem p27s3_1_false : p27s3_1.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s3_1 ![27,27,1] 9 17 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 16) (c := 17) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 15) (c := 16) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 14) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 14) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 12) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 10) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 8) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 7) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 6) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 5) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 4) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 3) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) p27s3_1_r0_1 (AnchorState.rangeFalse_single (S := p27s3_1) (d := ![27,27,1]) (fuel := 9) (i := 1) p27s3_1_1_false)) p27s3_1_r2_3) (AnchorState.rangeFalse_single (S := p27s3_1) (d := ![27,27,1]) (fuel := 9) (i := 3) p27s3_1_3_false)) p27s3_1_r4_5) (AnchorState.rangeFalse_single (S := p27s3_1) (d := ![27,27,1]) (fuel := 9) (i := 5) p27s3_1_5_false)) p27s3_1_r6_7) p27s3_1_r7_8) p27s3_1_r8_10) p27s3_1_r10_12) p27s3_1_r12_14) p27s3_1_r14_15) p27s3_1_r15_16) p27s3_1_r16_17)
theorem p27s3_0_0_false : p27s3_0_0.search ![27,27,1] (8+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s3_0_0 ![27,27,1] 8 15 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 14) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 14) (by decide) (by decide) p27s3_0_0_r0_7 p27s3_0_0_r7_14) p27s3_0_0_r14_15)
theorem p27s3_0_false : p27s3_0.search ![27,27,1] (9+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s3_0 ![27,27,1] 9 1 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_single (S := p27s3_0) (d := ![27,27,1]) (fuel := 9) (i := 0) p27s3_0_0_false)
theorem p27s3_false : p27s3.search ![27,27,1] (10+1) = false :=
  AnchorState.false_of_rangeFalse_len p27s3 ![27,27,1] 10 19 (by decide +kernel) (by decide +kernel)
    (AnchorState.rangeFalse_append (a := 0) (b := 18) (c := 19) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 17) (c := 18) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 16) (c := 17) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 15) (c := 16) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 14) (c := 15) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 13) (c := 14) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 12) (c := 13) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 11) (c := 12) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 10) (c := 11) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 9) (c := 10) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 8) (c := 9) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 7) (c := 8) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 6) (c := 7) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 5) (c := 6) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 4) (c := 5) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 3) (c := 4) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 2) (c := 3) (by decide) (by decide) (AnchorState.rangeFalse_append (a := 0) (b := 1) (c := 2) (by decide) (by decide) (AnchorState.rangeFalse_single (S := p27s3) (d := ![27,27,1]) (fuel := 10) (i := 0) p27s3_0_false) (AnchorState.rangeFalse_single (S := p27s3) (d := ![27,27,1]) (fuel := 10) (i := 1) p27s3_1_false)) (AnchorState.rangeFalse_single (S := p27s3) (d := ![27,27,1]) (fuel := 10) (i := 2) p27s3_2_false)) (AnchorState.rangeFalse_single (S := p27s3) (d := ![27,27,1]) (fuel := 10) (i := 3) p27s3_3_false)) (AnchorState.rangeFalse_single (S := p27s3) (d := ![27,27,1]) (fuel := 10) (i := 4) p27s3_4_false)) (AnchorState.rangeFalse_single (S := p27s3) (d := ![27,27,1]) (fuel := 10) (i := 5) p27s3_5_false)) (AnchorState.rangeFalse_single (S := p27s3) (d := ![27,27,1]) (fuel := 10) (i := 6) p27s3_6_false)) (AnchorState.rangeFalse_single (S := p27s3) (d := ![27,27,1]) (fuel := 10) (i := 7) p27s3_7_false)) (AnchorState.rangeFalse_single (S := p27s3) (d := ![27,27,1]) (fuel := 10) (i := 8) p27s3_8_false)) (AnchorState.rangeFalse_single (S := p27s3) (d := ![27,27,1]) (fuel := 10) (i := 9) p27s3_9_false)) p27s3_r10_11) (AnchorState.rangeFalse_single (S := p27s3) (d := ![27,27,1]) (fuel := 10) (i := 11) p27s3_11_false)) (AnchorState.rangeFalse_single (S := p27s3) (d := ![27,27,1]) (fuel := 10) (i := 12) p27s3_12_false)) (AnchorState.rangeFalse_single (S := p27s3) (d := ![27,27,1]) (fuel := 10) (i := 13) p27s3_13_false)) (AnchorState.rangeFalse_single (S := p27s3) (d := ![27,27,1]) (fuel := 10) (i := 14) p27s3_14_false)) (AnchorState.rangeFalse_single (S := p27s3) (d := ![27,27,1]) (fuel := 10) (i := 15) p27s3_15_false)) (AnchorState.rangeFalse_single (S := p27s3) (d := ![27,27,1]) (fuel := 10) (i := 16) p27s3_16_false)) (AnchorState.rangeFalse_single (S := p27s3) (d := ![27,27,1]) (fuel := 10) (i := 17) p27s3_17_false)) (AnchorState.rangeFalse_single (S := p27s3) (d := ![27,27,1]) (fuel := 10) (i := 18) p27s3_18_false))
theorem p27s3_packing : packingSearch 27 p27s3R = false := by
  unfold packingSearch productionFuel
  exact p27s3_false
#print axioms p27s3_packing
end AstraSquares.Exact
