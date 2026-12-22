import AstraSquares.Exact.Candidates
namespace AstraSquares.Exact
open AstraMath.Incomparable

theorem chooseCandidates_mem_cons {n r smin lmax area s l : ℕ} {pruneLower : Bool}
    {R : List Shape}
    (hs : smin ≤ s) (hsn : s ≤ n) (hl : s ≤ l) (hll : l ≤ lmax)
    (hb : s+2*r ≤ l ∧ (pruneLower = false ∨ area+s*l+remainingLower s r ≤ n*n) ∧
      n*n ≤ area+s*l+remainingUpper n l r)
    (hR : R ∈ chooseCandidates n pruneLower r (s+1) (l-1) (area+s*l)) :
    (1,s,l)::R ∈ chooseCandidates n pruneLower (r+1) smin lmax area := by
  rw [chooseCandidates]
  apply List.mem_flatMap.mpr
  refine ⟨s-smin,List.mem_range.mpr (by omega),?_⟩
  have hs' : smin+(s-smin) = s := by omega
  simp only [hs']
  apply List.mem_flatMap.mpr
  refine ⟨lmax-l,List.mem_range.mpr (by omega),?_⟩
  have hl' : lmax-(lmax-l) = l := by omega
  simp only [hl',ite_eq_left hb]
  exact List.mem_map.mpr ⟨R,hR,rfl⟩

#print axioms chooseCandidates_mem_cons
end AstraSquares.Exact
