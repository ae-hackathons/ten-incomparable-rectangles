import AstraMath.Incomparable.Shapes

namespace AstraMath.Incomparable

/-- Exhaustive include/exclude antichain enumeration. Fuel bounds the length of
`available`, and every recursive call removes its head. -/
def shapeSets : ℕ → List Shape → ℕ → List (List Shape)
  | _, _, 0 => [[]]
  | 0, _, _+1 => []
  | _+1, [], _+1 => []
  | fuel+1, s::ss, v+1 =>
    shapeSets fuel ss (v+1) ++
      if s.volume ≤ v+1 then
        (shapeSets fuel (ss.filter fun t => decide (s.Compatible t))
          (v+1-s.volume)).map (s :: ·)
      else []

theorem shapeSets_complete (fuel : ℕ) (L : List Shape) (v : ℕ) (S : Finset Shape)
    (hlen : L.length ≤ fuel) (hsub : ∀ s ∈ S, s ∈ L)
    (hpos : ∀ s ∈ S, 0 < s.volume)
    (hcomp : ∀ s ∈ S, ∀ t ∈ S, s ≠ t → s.Compatible t)
    (hvol : ∑ s ∈ S, s.volume = v) :
    ∃ R ∈ shapeSets fuel L v, R.toFinset = S := by
  induction fuel generalizing L v S with
  | zero =>
    have hL : L = [] := List.length_eq_zero_iff.mp (by omega)
    subst L
    have hS : S = ∅ := by
      apply Finset.eq_empty_iff_forall_notMem.mpr
      intro s hs
      simpa using hsub s hs
    subst S
    simp only [Finset.sum_empty] at hvol
    subst v
    exact ⟨[], by simp [shapeSets], rfl⟩
  | succ fuel ih =>
    by_cases hv : v = 0
    · subst v
      have hS : S = ∅ := by
        apply Finset.eq_empty_iff_forall_notMem.mpr
        intro s hs
        have hle := Finset.single_le_sum (fun t (_ : t ∈ S) => Nat.zero_le t.volume) hs
        have hp := hpos s hs
        omega
      subst S
      exact ⟨[], by simp [shapeSets], rfl⟩
    · cases L with
      | nil =>
        have hS : S = ∅ := by
          apply Finset.eq_empty_iff_forall_notMem.mpr
          intro s hs
          simpa using hsub s hs
        simp [hS] at hvol
        exact (hv hvol.symm).elim
      | cons s ss =>
        have hlen' : ss.length ≤ fuel := by simpa using hlen
        have hv' : v = (v-1)+1 := by omega
        by_cases hs : s ∈ S
        · have hbound : s.volume ≤ v := by
            rw [← hvol]
            exact Finset.single_le_sum (fun t (_ : t ∈ S) => Nat.zero_le t.volume) hs
          have hvErase : ∑ t ∈ S.erase s, t.volume = v-s.volume := by
            have he := Finset.sum_erase_add S Shape.volume hs
            omega
          have hsub' : ∀ t ∈ S.erase s, t ∈ ss.filter (fun t => decide (s.Compatible t)) := by
            intro t ht
            obtain ⟨hts,ht⟩ := Finset.mem_erase.mp ht
            have hm := hsub t ht
            simp only [List.mem_cons] at hm
            exact List.mem_filter.mpr ⟨hm.resolve_left hts, by simpa using hcomp s hs t ht (Ne.symm hts)⟩
          obtain ⟨R,hR,he⟩ := ih _ _ (S.erase s)
            (le_trans (List.length_filter_le _ _) hlen') hsub'
            (fun t ht => hpos t (Finset.mem_of_mem_erase ht))
            (fun t ht u hu hne => hcomp t (Finset.mem_of_mem_erase ht) u (Finset.mem_of_mem_erase hu) hne)
            hvErase
          refine ⟨s::R, ?_, ?_⟩
          · conv => arg 1; rw [hv']
            simp only [shapeSets, ← hv', if_pos hbound, List.mem_append, List.mem_map]
            exact Or.inr ⟨R,hR,rfl⟩
          · simp [he, Finset.insert_erase hs]
        · have hsub' : ∀ t ∈ S, t ∈ ss := by
            intro t ht
            have hm := hsub t ht
            simp only [List.mem_cons] at hm
            exact hm.resolve_left (fun he => hs (he ▸ ht))
          obtain ⟨R,hR,he⟩ := ih ss v S hlen' hsub' hpos hcomp hvol
          refine ⟨R, ?_, he⟩
          conv => arg 1; rw [hv']
          simp only [shapeSets, ← hv', List.mem_append]
          exact Or.inl hR

/-- Completeness includes the singleton cube. Nontrivial tilings have ≥2 shapes. -/
theorem tiling_shapeSets {n : ℕ} {T : Finset Box} (h : IsIncomparableTiling n T) :
    ∃ R ∈ shapeSets (allShapes n).length (allShapes n) (n^3),
      R.toFinset = T.image shape := by
  obtain ⟨hsub,hcomp,hvol,_⟩ := tiling_shapes h
  apply shapeSets_complete _ _ _ _ le_rfl hsub _ hcomp hvol
  intro s hs
  obtain ⟨ha,hab,hbc,_⟩ := (mem_allShapes n s).mp (hsub s hs)
  exact Nat.mul_pos (Nat.mul_pos ha (lt_of_lt_of_le ha hab))
    (lt_of_lt_of_le (lt_of_lt_of_le ha hab) hbc)

#print axioms shapeSets_complete
#print axioms tiling_shapeSets
end AstraMath.Incomparable
