import AstraSquares.Exact.PackingBridge
import AstraSquares.Exact.CandidateMembership

namespace AstraSquares.Exact
open AstraMath.Incomparable

/-! # Candidate completeness

Every tiling of the slab `![n,n,1]` by exactly `k` pairwise incomparable boxes has its
shape set listed by `candidates n k`, as a sorted list of length `k` without repeats.
The proof sorts the shapes by short side, shows that long sides then strictly decrease,
and checks that every pruning test of `chooseCandidates` (room, lower and upper
remaining-area bounds, exact terminal area) holds along such a sorted list. -/

/-- `x` comes before `y`: strictly smaller short side, strictly larger long side. -/
def ShapeBefore (x y : Shape) : Prop := x.2.1 < y.2.1 ∧ y.2.2 < x.2.2

/-- Planar area of a shape `(1, s, l)`. -/
def shapeArea (x : Shape) : ℕ := x.2.1 * x.2.2

/-! ## Recursions for the two remaining-area bounds -/

theorem remainingLower_succ (s r : ℕ) :
    remainingLower s (r+1) = (s+1)*(s+2*r+1) + remainingLower (s+1) r := by
  unfold remainingLower
  rw [List.range_succ_eq_map, List.map_cons, List.sum_cons, List.map_map]
  refine congrArg₂ (· + ·) ?_ ?_
  · simp only [Nat.zero_add, Nat.add_zero, Nat.add_sub_cancel]
    ring
  · congr 2
    funext j
    simp only [Function.comp_apply, Nat.succ_eq_add_one]
    rw [show r + 1 - (j + 1 + 1) = r - (j + 1) by omega]
    ring

theorem remainingLower_mono : ∀ (r : ℕ) {s s' : ℕ}, s ≤ s' →
    remainingLower s r ≤ remainingLower s' r
  | 0, _, _, _ => by simp [remainingLower]
  | r+1, s, s', h => by
    rw [remainingLower_succ, remainingLower_succ]
    have ih := remainingLower_mono r (show s+1 ≤ s'+1 by omega)
    have h2 : (s+1)*(s+2*r+1) ≤ (s'+1)*(s'+2*r+1) := Nat.mul_le_mul (by omega) (by omega)
    omega

theorem remainingUpper_succ (n l r : ℕ) :
    remainingUpper n l (r+1) =
      min n (min (l-(r+1)-r) (l-1)) * (l-1) + remainingUpper n (l-1) r := by
  unfold remainingUpper
  rw [List.range_succ_eq_map, List.map_cons, List.sum_cons, List.map_map]
  refine congrArg₂ (· + ·) ?_ ?_
  · simp only [Nat.zero_add, Nat.add_sub_cancel]
  · congr 2
    funext j
    simp only [Function.comp_apply, Nat.succ_eq_add_one]
    rw [show l - (r + 1) - (r + 1 - (j + 1 + 1)) = l - 1 - r - (r - (j + 1)) by omega,
      show l - (j + 1 + 1) = l - 1 - (j + 1) by omega]

theorem remainingUpper_mono (n : ℕ) : ∀ (r : ℕ) {l l' : ℕ}, l ≤ l' →
    remainingUpper n l r ≤ remainingUpper n l' r
  | 0, _, _, _ => by simp [remainingUpper]
  | r+1, l, l', h => by
    rw [remainingUpper_succ, remainingUpper_succ]
    have ih := remainingUpper_mono n r (show l-1 ≤ l'-1 by omega)
    have h2 : min n (min (l-(r+1)-r) (l-1)) * (l-1) ≤ min n (min (l'-(r+1)-r) (l'-1)) * (l'-1) :=
      Nat.mul_le_mul (min_le_min_left _ (min_le_min (by omega) (by omega))) (by omega)
    omega

/-! ## Sorted chains satisfy every pruning test -/

/-- Room: a chain strictly inside `(a, b)` has `a + 2 * length ≤ b`. -/
theorem room_of_chain : ∀ (R : List Shape) (a b : ℕ), a ≤ b → R.Pairwise ShapeBefore →
    (∀ y ∈ R, a < y.2.1 ∧ y.2.2 < b ∧ y.2.1 ≤ y.2.2) → a + 2*R.length ≤ b
  | [], a, b, hab, _, _ => by simpa using hab
  | y :: R, a, b, _, hp, hy => by
    rw [List.pairwise_cons] at hp
    have hy0 := hy y (by simp)
    have ih := room_of_chain R y.2.1 y.2.2 hy0.2.2 hp.2 (fun z hz =>
      ⟨(hp.1 z hz).1, (hp.1 z hz).2, (hy z (by simp [hz])).2.2⟩)
    simp only [List.length_cons]
    omega

theorem lower_le_area : ∀ (R : List Shape) (s : ℕ), R.Pairwise ShapeBefore →
    (∀ y ∈ R, s < y.2.1 ∧ y.2.1 ≤ y.2.2) →
    remainingLower s R.length ≤ (R.map shapeArea).sum
  | [], s, _, _ => by simp [remainingLower]
  | y :: R, s, hp, hy => by
    rw [List.pairwise_cons] at hp
    have hy0 := hy y (by simp)
    have hroom := room_of_chain R y.2.1 y.2.2 hy0.2 hp.2 (fun z hz =>
      ⟨(hp.1 z hz).1, (hp.1 z hz).2, (hy z (by simp [hz])).2⟩)
    have ih := lower_le_area R y.2.1 hp.2 (fun z hz =>
      ⟨(hp.1 z hz).1, (hy z (by simp [hz])).2⟩)
    have hm := remainingLower_mono R.length (show s+1 ≤ y.2.1 by omega)
    have hyA : (s+1)*(s+2*R.length+1) ≤ y.2.1 * y.2.2 := Nat.mul_le_mul (by omega) (by omega)
    rw [List.length_cons, remainingLower_succ, List.map_cons, List.sum_cons]
    unfold shapeArea at ih ⊢
    omega

theorem area_le_upper (n : ℕ) : ∀ (R : List Shape) (l : ℕ), R.Pairwise ShapeBefore →
    (∀ y ∈ R, y.2.2 < l ∧ y.2.1 ≤ y.2.2 ∧ y.2.1 ≤ n) →
    (R.map shapeArea).sum ≤ remainingUpper n l R.length
  | [], l, _, _ => by simp [remainingUpper]
  | y :: R, l, hp, hy => by
    rw [List.pairwise_cons] at hp
    have hy0 := hy y (by simp)
    have hroom := room_of_chain R y.2.1 y.2.2 hy0.2.1 hp.2 (fun z hz =>
      ⟨(hp.1 z hz).1, (hp.1 z hz).2, (hy z (by simp [hz])).2.1⟩)
    have ih := area_le_upper n R y.2.2 hp.2 (fun z hz =>
      ⟨(hp.1 z hz).2, (hy z (by simp [hz])).2⟩)
    have hm := remainingUpper_mono n R.length (show y.2.2 ≤ l - 1 by omega)
    have hyA : y.2.1 * y.2.2 ≤ min n (min (l-(R.length+1)-R.length) (l-1)) * (l-1) :=
      Nat.mul_le_mul (le_min hy0.2.2 (le_min (by omega) (by omega))) (by omega)
    rw [List.length_cons, remainingUpper_succ, List.map_cons, List.sum_cons]
    unfold shapeArea at ih ⊢
    omega

/-- A sorted chain of planar shapes with the right total area is enumerated. -/
theorem mem_chooseCandidates (n : ℕ) (pl : Bool) : ∀ (R : List Shape) (smin lmax area : ℕ),
    R.Pairwise ShapeBefore →
    (∀ x ∈ R, x.1 = 1 ∧ smin ≤ x.2.1 ∧ x.2.1 ≤ x.2.2 ∧ x.2.2 ≤ lmax) →
    lmax ≤ n → area + (R.map shapeArea).sum = n*n →
    R ∈ chooseCandidates n pl R.length smin lmax area
  | [], smin, lmax, area, _, _, _, ha => by
    simp only [List.map_nil, List.sum_nil, Nat.add_zero] at ha
    simp [chooseCandidates, ha]
  | x :: R, smin, lmax, area, hp, hx, hl, ha => by
    obtain ⟨a, s, l⟩ := x
    have hx0 := hx (a, s, l) (by simp)
    simp only at hx0
    obtain ⟨rfl, hs, hsl, hll⟩ := hx0
    rw [List.pairwise_cons] at hp
    have hR : ∀ y ∈ R, s < y.2.1 ∧ y.2.2 < l ∧ y.1 = 1 ∧ y.2.1 ≤ y.2.2 := fun y hy => by
      have h1 := hp.1 y hy
      have h2 := hx y (by simp [hy])
      unfold ShapeBefore at h1
      exact ⟨h1.1, h1.2, h2.1, h2.2.2.1⟩
    have hsum : area + s*l + (R.map shapeArea).sum = n*n := by
      rw [List.map_cons, List.sum_cons] at ha
      unfold shapeArea at ha ⊢
      simp only at ha
      omega
    have hroom := room_of_chain R s l hsl hp.2 (fun y hy =>
      ⟨(hR y hy).1, (hR y hy).2.1, (hR y hy).2.2.2⟩)
    have hlow := lower_le_area R s hp.2 (fun y hy => ⟨(hR y hy).1, (hR y hy).2.2.2⟩)
    have hup := area_le_upper n R l hp.2 (fun y hy =>
      ⟨(hR y hy).2.1, (hR y hy).2.2.2, by have := hR y hy; omega⟩)
    rw [List.length_cons]
    apply chooseCandidates_mem_cons hs (by omega) hsl hll
      ⟨hroom, Or.inr (by omega), by omega⟩
    exact mem_chooseCandidates n pl R (s+1) (l-1) (area+s*l) hp.2
      (fun y hy => ⟨(hR y hy).2.2.1, by have := hR y hy; omega, (hR y hy).2.2.2,
        by have := hR y hy; omega⟩) (by omega) hsum

/-! ## Geometry of slab tilings -/

/-- Lattice cells of a rectangular container based at the origin. -/
def containerCells (d : Cell) : Finset (ℕ × ℕ × ℕ) :=
  Finset.range (d 0) ×ˢ (Finset.range (d 1) ×ˢ Finset.range (d 2))

theorem tilingIn_cells {d : Cell} {T : Finset Box} (h : IsIncomparableTilingIn d T) :
    T.biUnion Box.cells = containerCells d := by
  ext p
  simp only [Finset.mem_biUnion]
  constructor
  · rintro ⟨B, hB, hp⟩
    have hc := (mem_cells B p).mp hp
    have hi := h.2.1 B hB
    have c0 := hc 0; have c1 := hc 1; have c2 := hc 2
    have i0 := hi 0; have i1 := hi 1; have i2 := hi 2
    simp [Box.corner, Box.side] at c0 c1 c2 i0 i1 i2
    simp [containerCells]
    omega
  · intro hp
    have hp' : ∀ i : Fin 3, (![p.1, p.2.1, p.2.2] : Cell) i < d i := by
      simp [containerCells] at hp
      intro i
      fin_cases i <;> simp_all
    obtain ⟨B, hB, hc⟩ := h.2.2.2.2 _ hp'
    exact ⟨B, hB, (mem_cells B p).mpr hc⟩

theorem tilingIn_volume {d : Cell} {T : Finset Box} (h : IsIncomparableTilingIn d T) :
    ∑ B ∈ T, (shape B).volume = d 0 * d 1 * d 2 := by
  have hd : (T : Set Box).PairwiseDisjoint Box.cells := by
    intro A hA B hB hne
    apply Finset.disjoint_left.mpr
    intro p hpA hpB
    exact h.2.2.2.1 A hA B hB hne _ ⟨(mem_cells A p).mp hpA, (mem_cells B p).mp hpB⟩
  have he := Finset.card_biUnion hd
  rw [tilingIn_cells h] at he
  simpa [containerCells, card_cells, shape_volume, Nat.mul_assoc] using he.symm

theorem tilingIn_shape_injOn {d : Cell} {T : Finset Box} (h : IsIncomparableTilingIn d T) :
    Set.InjOn shape (T : Set Box) := by
  intro A hA B hB heq
  by_contra hne
  have hi := h.2.2.1 A hA B hB hne
  apply hi.1
  rw [fits_iff_shape, heq]
  exact ⟨le_rfl, le_rfl, le_rfl⟩

theorem slab_shapeArea {n : ℕ} {B : Box} (hi : B.Inside ![n,n,1]) :
    shapeArea (shape B) = (shape B).volume := by
  rw [slab_shape hi]
  simp [shapeArea, Shape.volume]

/-! ## Completeness -/

/-- Sort key: short side. -/
def shortLE (a b : Shape) : Bool := decide (a.2.1 ≤ b.2.1)

theorem candidateCompleteness : CandidateCompleteness := by
  intro n k T h hk
  have hj := tilingIn_shape_injOn h
  set S := T.image shape with hS
  set R := S.toList.mergeSort shortLE with hRdef
  have hperm : R.Perm S.toList := List.mergeSort_perm _ _
  have hnodup : R.Nodup := hperm.nodup_iff.mpr (Finset.nodup_toList S)
  have hmemR : ∀ x, x ∈ R ↔ x ∈ S := fun x => by
    rw [hperm.mem_iff, Finset.mem_toList]
  have hfin : R.toFinset = S := by
    ext x
    rw [List.mem_toFinset, hmemR]
  have hlen : R.length = k := by
    rw [hperm.length_eq, Finset.length_toList, hS, Finset.card_image_of_injOn hj, hk]
  have hmem : ∀ x ∈ R, ∃ B ∈ T, shape B = x := fun x hx => by
    have := (hmemR x).mp hx
    rw [hS, Finset.mem_image] at this
    exact this
  have hsorted : R.Pairwise (fun a b => shortLE a b = true) :=
    List.pairwise_mergeSort
      (fun a b c hab hbc => by
        simp only [shortLE, decide_eq_true_eq] at hab hbc ⊢
        omega)
      (fun a b => by
        simp only [shortLE, Bool.or_eq_true, decide_eq_true_eq]
        omega)
      _
  have hchain : R.Pairwise ShapeBefore := by
    have hboth := hsorted.and (show R.Pairwise (· ≠ ·) from hnodup)
    refine hboth.imp_of_mem ?_
    intro a b ha hb hab
    obtain ⟨hle, hne⟩ := hab
    obtain ⟨A, hA, rfl⟩ := hmem a ha
    obtain ⟨B, hB, rfl⟩ := hmem b hb
    have hAB : A ≠ B := fun e => hne (by rw [e])
    have hc := (incomparable_iff_shape A B).mp (h.2.2.1 A hA B hB hAB)
    rw [slab_shape (h.2.1 A hA), slab_shape (h.2.1 B hB)] at hc hle ⊢
    simp only [Shape.Compatible, Shape.LE, shortLE, decide_eq_true_eq] at hc hle
    unfold ShapeBefore
    simp only
    omega
  refine ⟨R, ?_, hfin, hlen, hnodup⟩
  rw [← hlen]
  apply mem_chooseCandidates n true R 1 n 0 hchain
  · intro x hx
    obtain ⟨B, hB, rfl⟩ := hmem x hx
    have hi := h.2.1 B hB
    rw [slab_shape hi]
    have h0 := hi 0
    have h1 := hi 1
    simp [Box.side, Box.corner] at h0 h1
    exact ⟨rfl, le_min h0.1 h1.1, min_le_max, max_le (by omega) (by omega)⟩
  · exact le_rfl
  · rw [Nat.zero_add, ← List.sum_toFinset _ hnodup, hfin, hS,
      Finset.sum_image hj]
    rw [Finset.sum_congr rfl (fun B hB => slab_shapeArea (h.2.1 B hB)), tilingIn_volume h]
    simp

#print axioms candidateCompleteness

/-- The frozen end-to-end rejection contract, now unconditional. -/
theorem rejectionBridge : RejectionBridge := rejectionBridge_of_candidates candidateCompleteness

#print axioms rejectionBridge
end AstraSquares.Exact
