import AstraSquares.Exact.Cand.C27
import AstraSquares.Exact.Pack27.S1Join
import AstraSquares.Exact.Pack27.S2Join
import AstraSquares.Exact.Pack27.S3Join
import AstraSquares.Exact.Pack27.S4Join
import AstraSquares.Exact.Pack27.S5Join
import AstraSquares.Exact.Pack27.S6Join
import AstraSquares.Exact.Pack27.S7Join
namespace AstraSquares.Exact
open AstraMath.Incomparable
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
theorem cand27_eq_sets : cand27 = [p27s1R, p27s2R, p27s3R, p27s4R, p27s5R, p27s6R, p27s7R] := by decide +kernel
/-- Every certified side-27 candidate set fails to pack. -/
theorem packing27_all : ∀ R ∈ cand27, packingSearch 27 R = false := by
  rw [cand27_eq_sets]
  exact List.forall_mem_cons.mpr ⟨p27s1_packing, List.forall_mem_cons.mpr ⟨p27s2_packing, List.forall_mem_cons.mpr ⟨p27s3_packing, List.forall_mem_cons.mpr ⟨p27s4_packing, List.forall_mem_cons.mpr ⟨p27s5_packing, List.forall_mem_cons.mpr ⟨p27s6_packing, List.forall_mem_cons.mpr ⟨p27s7_packing, List.forall_mem_nil _⟩⟩⟩⟩⟩⟩⟩
#print axioms packing27_all
end AstraSquares.Exact
