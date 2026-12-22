import AstraSquares.Exact.Cand.C28M00
import AstraSquares.Exact.Cand.C28M01
import AstraSquares.Exact.Cand.C28M02
import AstraSquares.Exact.Cand.C28M03
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
theorem c28_1_24 : chooseCandidates 28 true 9 2 23 24 = c28_1_24_lit :=
  (chooseCandidates_split (n := 28) (pl := true) (r := 8) (smin := 2) (lmax := 23) (area := 24)
    [((2,23), c28_1_24_2_23_lit), ((2,22), c28_1_24_2_22_lit), ((2,21), c28_1_24_2_21_lit), ((2,20), c28_1_24_2_20_lit), ((2,19), c28_1_24_2_19_lit)]
    (by decide +kernel)
    (List.forall_mem_cons.mpr ⟨c28_1_24_2_23, List.forall_mem_cons.mpr ⟨c28_1_24_2_22, List.forall_mem_cons.mpr ⟨c28_1_24_2_21, List.forall_mem_cons.mpr ⟨c28_1_24_2_20, List.forall_mem_cons.mpr ⟨c28_1_24_2_19, List.forall_mem_nil _⟩⟩⟩⟩⟩)).trans (by decide +kernel)
theorem c28_1_25 : chooseCandidates 28 true 9 2 24 25 = c28_1_25_lit :=
  (chooseCandidates_split (n := 28) (pl := true) (r := 8) (smin := 2) (lmax := 24) (area := 25)
    [((2,24), c28_1_25_2_24_lit), ((2,23), c28_1_25_2_23_lit), ((2,22), c28_1_25_2_22_lit), ((2,21), c28_1_25_2_21_lit), ((2,20), c28_1_25_2_20_lit), ((2,19), c28_1_25_2_19_lit)]
    (by decide +kernel)
    (List.forall_mem_cons.mpr ⟨c28_1_25_2_24, List.forall_mem_cons.mpr ⟨c28_1_25_2_23, List.forall_mem_cons.mpr ⟨c28_1_25_2_22, List.forall_mem_cons.mpr ⟨c28_1_25_2_21, List.forall_mem_cons.mpr ⟨c28_1_25_2_20, List.forall_mem_cons.mpr ⟨c28_1_25_2_19, List.forall_mem_nil _⟩⟩⟩⟩⟩⟩)).trans (by decide +kernel)
theorem c28_1_26 : chooseCandidates 28 true 9 2 25 26 = c28_1_26_lit :=
  (chooseCandidates_split (n := 28) (pl := true) (r := 8) (smin := 2) (lmax := 25) (area := 26)
    [((2,25), c28_1_26_2_25_lit), ((2,24), c28_1_26_2_24_lit), ((2,23), c28_1_26_2_23_lit), ((2,22), c28_1_26_2_22_lit), ((2,21), c28_1_26_2_21_lit), ((2,20), c28_1_26_2_20_lit), ((2,19), c28_1_26_2_19_lit)]
    (by decide +kernel)
    (List.forall_mem_cons.mpr ⟨c28_1_26_2_25, List.forall_mem_cons.mpr ⟨c28_1_26_2_24, List.forall_mem_cons.mpr ⟨c28_1_26_2_23, List.forall_mem_cons.mpr ⟨c28_1_26_2_22, List.forall_mem_cons.mpr ⟨c28_1_26_2_21, List.forall_mem_cons.mpr ⟨c28_1_26_2_20, List.forall_mem_cons.mpr ⟨c28_1_26_2_19, List.forall_mem_nil _⟩⟩⟩⟩⟩⟩⟩)).trans (by decide +kernel)
theorem c28_1_27 : chooseCandidates 28 true 9 2 26 27 = c28_1_27_lit :=
  (chooseCandidates_split (n := 28) (pl := true) (r := 8) (smin := 2) (lmax := 26) (area := 27)
    [((2,26), c28_1_27_2_26_lit), ((2,25), c28_1_27_2_25_lit), ((2,24), c28_1_27_2_24_lit), ((2,23), c28_1_27_2_23_lit), ((2,22), c28_1_27_2_22_lit), ((2,21), c28_1_27_2_21_lit), ((2,20), c28_1_27_2_20_lit), ((2,19), c28_1_27_2_19_lit)]
    (by decide +kernel)
    (List.forall_mem_cons.mpr ⟨c28_1_27_2_26, List.forall_mem_cons.mpr ⟨c28_1_27_2_25, List.forall_mem_cons.mpr ⟨c28_1_27_2_24, List.forall_mem_cons.mpr ⟨c28_1_27_2_23, List.forall_mem_cons.mpr ⟨c28_1_27_2_22, List.forall_mem_cons.mpr ⟨c28_1_27_2_21, List.forall_mem_cons.mpr ⟨c28_1_27_2_20, List.forall_mem_cons.mpr ⟨c28_1_27_2_19, List.forall_mem_nil _⟩⟩⟩⟩⟩⟩⟩⟩)).trans (by decide +kernel)
theorem c28_1_28 : chooseCandidates 28 true 9 2 27 28 = c28_1_28_lit :=
  (chooseCandidates_split (n := 28) (pl := true) (r := 8) (smin := 2) (lmax := 27) (area := 28)
    [((2,27), c28_1_28_2_27_lit), ((2,26), c28_1_28_2_26_lit), ((2,25), c28_1_28_2_25_lit), ((2,24), c28_1_28_2_24_lit), ((2,23), c28_1_28_2_23_lit), ((2,22), c28_1_28_2_22_lit), ((2,21), c28_1_28_2_21_lit), ((2,20), c28_1_28_2_20_lit), ((2,19), c28_1_28_2_19_lit)]
    (by decide +kernel)
    (List.forall_mem_cons.mpr ⟨c28_1_28_2_27, List.forall_mem_cons.mpr ⟨c28_1_28_2_26, List.forall_mem_cons.mpr ⟨c28_1_28_2_25, List.forall_mem_cons.mpr ⟨c28_1_28_2_24, List.forall_mem_cons.mpr ⟨c28_1_28_2_23, List.forall_mem_cons.mpr ⟨c28_1_28_2_22, List.forall_mem_cons.mpr ⟨c28_1_28_2_21, List.forall_mem_cons.mpr ⟨c28_1_28_2_20, List.forall_mem_cons.mpr ⟨c28_1_28_2_19, List.forall_mem_nil _⟩⟩⟩⟩⟩⟩⟩⟩⟩)).trans (by decide +kernel)
theorem c28 : chooseCandidates 28 true 10 1 28 0 = c28_lit :=
  (chooseCandidates_split (n := 28) (pl := true) (r := 9) (smin := 1) (lmax := 28) (area := 0)
    [((1,28), c28_1_28_lit), ((1,27), c28_1_27_lit), ((1,26), c28_1_26_lit), ((1,25), c28_1_25_lit), ((1,24), c28_1_24_lit), ((1,23), c28_1_23_lit), ((1,22), c28_1_22_lit), ((1,21), c28_1_21_lit), ((1,20), c28_1_20_lit)]
    (by decide +kernel)
    (List.forall_mem_cons.mpr ⟨c28_1_28, List.forall_mem_cons.mpr ⟨c28_1_27, List.forall_mem_cons.mpr ⟨c28_1_26, List.forall_mem_cons.mpr ⟨c28_1_25, List.forall_mem_cons.mpr ⟨c28_1_24, List.forall_mem_cons.mpr ⟨c28_1_23, List.forall_mem_cons.mpr ⟨c28_1_22, List.forall_mem_cons.mpr ⟨c28_1_21, List.forall_mem_cons.mpr ⟨c28_1_20, List.forall_mem_nil _⟩⟩⟩⟩⟩⟩⟩⟩⟩)).trans (by decide +kernel)
theorem candidates_28_10 : candidates 28 10 = cand28 :=
  c28.trans (by decide +kernel)
#print axioms candidates_28_10
end AstraSquares.Exact
