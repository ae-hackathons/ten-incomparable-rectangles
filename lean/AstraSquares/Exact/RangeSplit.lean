import AstraSquares.Exact.Split
namespace AstraSquares.Exact
open AstraMath.Incomparable

/-! Index-based checked joins. A child is addressed by its position in the
kernel-computed `choices` list, so shard files carry no literal masks. -/

/-- The `i`-th child state (the state itself if `i` is out of range). -/
def AnchorState.child (S : AnchorState) (d : Cell) (i : ℕ) : AnchorState :=
  match (S.choices d)[i]? with
  | some C => S.next C
  | none => S

/-- Every child with index in `[a, b)` is refuted at the given fuel. -/
def AnchorState.rangeFalse (S : AnchorState) (d : Cell) (fuel a b : ℕ) : Bool :=
  (List.range' a (b - a)).all fun i => !((S.child d i).search d fuel)

theorem AnchorState.rangeFalse_append {S : AnchorState} {d : Cell} {fuel a b c : ℕ}
    (hab : a ≤ b) (hbc : b ≤ c)
    (h1 : S.rangeFalse d fuel a b = true) (h2 : S.rangeFalse d fuel b c = true) :
    S.rangeFalse d fuel a c = true := by
  unfold AnchorState.rangeFalse at *
  have he : List.range' a (c - a) = List.range' a (b - a) ++ List.range' b (c - b) := by
    obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le hab
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hbc
    rw [show a + m + k - a = m + k by omega, show a + m - a = m by omega,
      show a + m + k - (a + m) = k by omega, List.range'_append_1]
  rw [he, List.all_append, h1, h2]
  rfl

theorem AnchorState.rangeFalse_single {S : AnchorState} {d : Cell} {fuel i : ℕ}
    (h : (S.child d i).search d fuel = false) : S.rangeFalse d fuel i (i+1) = true := by
  simp [AnchorState.rangeFalse, h]

theorem AnchorState.false_of_rangeFalse (S : AnchorState) (d : Cell) (fuel : ℕ)
    (hn : S.free ≠ 0) (h : S.rangeFalse d fuel 0 (S.choices d).length = true) :
    S.search d (fuel+1) = false := by
  apply Bool.eq_false_iff.mpr
  intro hs
  simp only [AnchorState.search, anchorSearch, ite_eq_right hn, List.any_eq_true,
    Bool.and_eq_true] at hs
  obtain ⟨C, hC, hbound, hfit, hchild⟩ := hs
  have hm : C ∈ S.choices d := by
    unfold AnchorState.choices
    exact List.mem_filter.mpr ⟨hC, by simp only [Bool.and_eq_true]; exact ⟨hbound, hfit⟩⟩
  obtain ⟨i, hi, hiC⟩ := List.getElem_of_mem hm
  have hchild' : (S.child d i).search d fuel = true := by
    have hget : (S.choices d)[i]? = some C := by
      rw [List.getElem?_eq_getElem hi, hiC]
    simp only [AnchorState.child, hget, AnchorState.search, AnchorState.next]
    exact hchild
  unfold AnchorState.rangeFalse at h
  rw [List.all_eq_true] at h
  have := h i (List.mem_range'_1.mpr ⟨Nat.zero_le _, by omega⟩)
  rw [hchild'] at this
  exact absurd this (by decide)

/-- Join form used by generated files: the number of choices is checked by the kernel. -/
theorem AnchorState.false_of_rangeFalse_len (S : AnchorState) (d : Cell) (fuel m : ℕ)
    (hn : S.free ≠ 0) (hm : (S.choices d).length = m) (h : S.rangeFalse d fuel 0 m = true) :
    S.search d (fuel+1) = false := by
  subst hm
  exact S.false_of_rangeFalse d fuel hn h

#print axioms AnchorState.false_of_rangeFalse_len
#print axioms AnchorState.rangeFalse_append
#print axioms AnchorState.rangeFalse_single
#print axioms AnchorState.false_of_rangeFalse
end AstraSquares.Exact
