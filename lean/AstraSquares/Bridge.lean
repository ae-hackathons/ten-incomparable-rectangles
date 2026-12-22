import AstraMath.Incomparable.Defs

namespace AstraSquares
open AstraMath.Incomparable

structure Rect where
  x : ℕ
  y : ℕ
  w : ℕ
  h : ℕ
  deriving DecidableEq, Repr

def Rect.box (r : Rect) : Box := ⟨r.x, r.y, 0, r.w, r.h, 1⟩

theorem fits_box_iff (r s : Rect) (hrw : 0 < r.w) (hrh : 0 < r.h)
    (hsw : 0 < s.w) (hsh : 0 < s.h) :
    Fits r.box s.box ↔ min r.w r.h ≤ min s.w s.h ∧ max r.w r.h ≤ max s.w s.h := by
  constructor
  · rintro ⟨σ, hσ⟩
    have h0 := hσ 0
    have h1 := hσ 1
    have h2 := hσ 2
    have h01 : σ 0 ≠ σ 1 := σ.injective.ne (by decide)
    have h02 : σ 0 ≠ σ 2 := σ.injective.ne (by decide)
    have h12 : σ 1 ≠ σ 2 := σ.injective.ne (by decide)
    generalize e0 : σ 0 = i0 at h0 h01 h02
    generalize e1 : σ 1 = i1 at h1 h01 h12
    generalize e2 : σ 2 = i2 at h2 h02 h12
    fin_cases i0 <;> fin_cases i1 <;> fin_cases i2 <;>
      simp_all [Box.side, Rect.box] <;> omega
  · intro h
    have h' : (r.w ≤ s.w ∧ r.h ≤ s.h) ∨ (r.w ≤ s.h ∧ r.h ≤ s.w) := by omega
    rcases h' with h' | h'
    · refine ⟨Equiv.refl _, ?_⟩
      intro i
      fin_cases i <;> simp_all [Box.side, Rect.box]
    · refine ⟨Equiv.swap 0 1, ?_⟩
      intro i
      fin_cases i <;> simp_all [Box.side, Rect.box, Equiv.swap_apply_def]

#print axioms fits_box_iff

def Rect.Contains (r : Rect) (x y : ℕ) : Prop :=
  r.x ≤ x ∧ x < r.x + r.w ∧ r.y ≤ y ∧ y < r.y + r.h

def Rect.Inside (r : Rect) (n : ℕ) : Prop :=
  0 < r.w ∧ r.x + r.w ≤ n ∧ 0 < r.h ∧ r.y + r.h ≤ n

def Rect.Incomparable (r s : Rect) : Prop :=
  ¬ (min r.w r.h ≤ min s.w s.h ∧ max r.w r.h ≤ max s.w s.h) ∧
  ¬ (min s.w s.h ≤ min r.w r.h ∧ max s.w s.h ≤ max r.w r.h)

def Rect.Disjoint (r s : Rect) : Prop :=
  ∀ x y, ¬ (r.Contains x y ∧ s.Contains x y)

def PlanarTiling (n : ℕ) (S : Finset Rect) : Prop :=
  2 ≤ S.card ∧
  (∀ r ∈ S, r.Inside n) ∧
  (∀ r ∈ S, ∀ s ∈ S, r ≠ s → r.Incomparable s) ∧
  (∀ r ∈ S, ∀ s ∈ S, r ≠ s → r.Disjoint s) ∧
  (∀ x y : ℕ, x < n → y < n → ∃ r ∈ S, r.Contains x y)

theorem box_injective : Function.Injective Rect.box := by
  intro r s h
  cases r; cases s
  simpa [Rect.box, Box.mk.injEq, Rect.mk.injEq] using h

theorem box_contains_iff (r : Rect) (p : Cell) :
    r.box.Contains p ↔ r.Contains (p 0) (p 1) ∧ p 2 = 0 := by
  simp [Box.Contains, Rect.Contains, Rect.box, Box.corner, Box.side, Fin.forall_fin_succ]
  omega

theorem box_inside_iff (r : Rect) (n : ℕ) : r.box.Inside ![n,n,1] ↔ r.Inside n := by
  simp [Box.Inside, Rect.Inside, Rect.box, Box.corner, Box.side, Fin.forall_fin_succ, and_assoc]

theorem box_disjoint_iff (r s : Rect) : r.box.Disjoint s.box ↔ r.Disjoint s := by
  constructor
  · intro h x y hxy
    apply h ![x,y,0]
    simpa [box_contains_iff] using hxy
  · intro h p hp
    exact h (p 0) (p 1) ⟨(box_contains_iff r p).mp hp.1 |>.1,
      (box_contains_iff s p).mp hp.2 |>.1⟩

/-- Integer-cell disjointness is exactly separation of rectangle interiors. -/
theorem rect_disjoint_iff (r s : Rect) (hrw : 0 < r.w) (hrh : 0 < r.h)
    (hsw : 0 < s.w) (hsh : 0 < s.h) :
    r.Disjoint s ↔ r.x + r.w ≤ s.x ∨ s.x + s.w ≤ r.x ∨
      r.y + r.h ≤ s.y ∨ s.y + s.h ≤ r.y := by
  constructor
  · intro h
    have := h (max r.x s.x) (max r.y s.y)
    simp only [Rect.Contains] at this
    omega
  · intro h x y hxy
    simp only [Rect.Contains] at hxy
    omega

/-- The height-one encoding preserves the complete planar tiling predicate. -/
theorem planar_tiling_iff (n : ℕ) (S : Finset Rect) :
    PlanarTiling n S ↔ IsIncomparableTilingIn ![n,n,1] (S.image Rect.box) := by
  have hc : (S.image Rect.box).card = S.card := Finset.card_image_of_injective S box_injective
  constructor
  · rintro ⟨hcard, hi, hf, hd, hcov⟩
    refine ⟨by omega, ?_, ?_, ?_, ?_⟩
    · intro B hB
      obtain ⟨r, hr, rfl⟩ := Finset.mem_image.mp hB
      exact (box_inside_iff r n).mpr (hi r hr)
    · intro A hA B hB hne
      obtain ⟨r, hr, rfl⟩ := Finset.mem_image.mp hA
      obtain ⟨s, hs, rfl⟩ := Finset.mem_image.mp hB
      have hir := hi r hr
      have his := hi s hs
      have h := hf r hr s hs (fun he => hne (congrArg Rect.box he))
      simpa only [Incomparable, Rect.Incomparable, fits_box_iff r s hir.1 hir.2.2.1 his.1 his.2.2.1,
        fits_box_iff s r his.1 his.2.2.1 hir.1 hir.2.2.1] using h
    · intro A hA B hB hne
      obtain ⟨r, hr, rfl⟩ := Finset.mem_image.mp hA
      obtain ⟨s, hs, rfl⟩ := Finset.mem_image.mp hB
      exact (box_disjoint_iff r s).mpr (hd r hr s hs (fun he => hne (congrArg Rect.box he)))
    · intro p hp
      have h0 : p 0 < n := hp 0
      have h1 : p 1 < n := hp 1
      have h2 : p 2 < 1 := hp 2
      obtain ⟨r,hr,h⟩ := hcov (p 0) (p 1) h0 h1
      exact ⟨r.box, Finset.mem_image.mpr ⟨r,hr,rfl⟩, (box_contains_iff r p).mpr ⟨h, by omega⟩⟩
  · rintro ⟨hcard, hi, hf, hd, hcov⟩
    have mem (r : Rect) (hr : r ∈ S) : r.box ∈ S.image Rect.box := Finset.mem_image.mpr ⟨r,hr,rfl⟩
    have inside (r : Rect) (hr : r ∈ S) := (box_inside_iff r n).mp (hi r.box (mem r hr))
    refine ⟨by omega, inside, ?_, ?_, ?_⟩
    · intro r hr s hs hne
      have hir := inside r hr
      have his := inside s hs
      have h := hf r.box (mem r hr) s.box (mem s hs) (box_injective.ne hne)
      simpa only [Incomparable, Rect.Incomparable, fits_box_iff r s hir.1 hir.2.2.1 his.1 his.2.2.1,
        fits_box_iff s r his.1 his.2.2.1 hir.1 hir.2.2.1] using h
    · intro r hr s hs hne
      exact (box_disjoint_iff r s).mp (hd r.box (mem r hr) s.box (mem s hs) (box_injective.ne hne))
    · intro x y hx hy
      have hp : ∀ i, (![x,y,0] : Cell) i < (![n,n,1] : Cell) i := by
        intro i; fin_cases i <;> simp_all
      obtain ⟨B,hB,h⟩ := hcov ![x,y,0] hp
      obtain ⟨r,hr,rfl⟩ := Finset.mem_image.mp hB
      exact ⟨r,hr, by simpa using ((box_contains_iff r ![x,y,0]).mp h).1⟩

/-- Any box inside an n by n by 1 container is an encoded rectangle,
including when one or both planar sides equal one. -/
theorem inside_is_flat (n : ℕ) (B : Box) (h : B.Inside ![n,n,1]) :
    (Rect.mk B.x B.y B.a B.b).box = B := by
  have h2 := h 2
  change 0 < B.c ∧ B.z + B.c ≤ 1 at h2
  have hz : B.z = 0 := by omega
  have hc : B.c = 1 := by omega
  cases B
  simp_all [Rect.box]

/-- Every height-one box tiling comes from exactly the same number of rectangles. -/
theorem tiling_has_planar_preimage (n : ℕ) (T : Finset Box)
    (h : IsIncomparableTilingIn ![n,n,1] T) :
    ∃ S : Finset Rect, PlanarTiling n S ∧ S.image Rect.box = T ∧ S.card = T.card := by
  let S := T.image (fun B => Rect.mk B.x B.y B.a B.b)
  have he : S.image Rect.box = T := by
    ext B
    simp only [S, Finset.mem_image]
    constructor
    · rintro ⟨r,⟨A,hA,rfl⟩,rfl⟩
      simpa only [inside_is_flat n A (h.2.1 A hA)] using hA
    · intro hB
      exact ⟨⟨B.x,B.y,B.a,B.b⟩, ⟨B,hB,rfl⟩, inside_is_flat n B (h.2.1 B hB)⟩
  refine ⟨S, (planar_tiling_iff n S).mpr (he.symm ▸ h), he, ?_⟩
  rw [← he, Finset.card_image_of_injective S box_injective]

#print axioms planar_tiling_iff
#print axioms tiling_has_planar_preimage

end AstraSquares
