import AstraMath.Incomparable.Pruned

namespace AstraMath.Incomparable

/-- Coverage lemma for a finer split at any positive-fuel search node. Each
legal placement gets an independent certificate; their assembly performs no
search and does not rely on a geometrically selected subset of branches. -/
theorem prunedSearch_false_of_children (fuel : ℕ) (p : Cell) (ps : List Cell)
    (P : List TaggedPlacement) (R : List Shape)
    (hchildren : ∀ B ∈ P, containsB B.2 p = true →
      prunedSearch fuel (ps.filter fun q => !containsB B.2 q)
        (P.filter fun C => decide (C.1 ≠ B.1) && separatedB B.2 C.2)
        (R.filter fun s => decide (s ≠ B.1)) = false) :
    prunedSearch (fuel+1) (p::ps) P R = false := by
  apply Bool.eq_false_iff.mpr
  intro h
  simp only [prunedSearch,Bool.and_eq_true,List.any_eq_true] at h
  obtain ⟨_,B,hB,hBp,hchild⟩ := h
  rw [hchildren B hB hBp] at hchild
  contradiction

#print axioms prunedSearch_false_of_children
end AstraMath.Incomparable
