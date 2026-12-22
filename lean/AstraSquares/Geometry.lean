import AstraSquares.Bridge

namespace AstraSquares

/-- Closed Euclidean rectangle; boundary overlap is allowed. -/
def Rect.ClosedContains (r : Rect) (x y : ℝ) : Prop :=
  (r.x : ℝ) ≤ x ∧ x ≤ (r.x + r.w : ℕ) ∧
  (r.y : ℝ) ≤ y ∧ y ≤ (r.y + r.h : ℕ)

def Rect.InteriorContains (r : Rect) (x y : ℝ) : Prop :=
  (r.x : ℝ) < x ∧ x < (r.x + r.w : ℕ) ∧
  (r.y : ℝ) < y ∧ y < (r.y + r.h : ℕ)

theorem interior_disjoint_iff (r s : Rect) (hrw : 0 < r.w) (hrh : 0 < r.h)
    (hsw : 0 < s.w) (hsh : 0 < s.h) :
    (∀ x y : ℝ, ¬ (r.InteriorContains x y ∧ s.InteriorContains x y)) ↔ r.Disjoint s := by
  rw [rect_disjoint_iff r s hrw hrh hsw hsh]
  constructor
  · intro h
    by_contra hn
    push Not at hn
    have hx : (max r.x s.x : ℝ) < min ((r.x : ℝ)+r.w) ((s.x : ℝ)+s.w) := by
      have hw1 : (r.x : ℝ) < r.x+r.w := by exact_mod_cast (show r.x < r.x+r.w by omega)
      have hw2 : (s.x : ℝ) < s.x+s.w := by exact_mod_cast (show s.x < s.x+s.w by omega)
      have hw3 : (s.x : ℝ) < r.x+r.w := by exact_mod_cast hn.1
      have hw4 : (r.x : ℝ) < s.x+s.w := by exact_mod_cast hn.2.1
      exact max_lt (lt_min hw1 hw4) (lt_min hw3 hw2)
    have hy : (max r.y s.y : ℝ) < min ((r.y : ℝ)+r.h) ((s.y : ℝ)+s.h) := by
      have hh1 : (r.y : ℝ) < r.y+r.h := by exact_mod_cast (show r.y < r.y+r.h by omega)
      have hh2 : (s.y : ℝ) < s.y+s.h := by exact_mod_cast (show s.y < s.y+s.h by omega)
      have hh3 : (s.y : ℝ) < r.y+r.h := by exact_mod_cast hn.2.2.1
      have hh4 : (r.y : ℝ) < s.y+s.h := by exact_mod_cast hn.2.2.2
      exact max_lt (lt_min hh1 hh4) (lt_min hh3 hh2)
    obtain ⟨x,hxl,hxu⟩ := exists_between hx
    obtain ⟨y,hyl,hyu⟩ := exists_between hy
    simp only [max_lt_iff, lt_min_iff] at hxl hyl hxu hyu
    apply h x y
    constructor <;> dsimp [Rect.InteriorContains] <;> push_cast <;> tauto
  · intro h x y hxy
    dsimp [Rect.InteriorContains] at hxy
    rcases h with h | h | h | h
    all_goals
      have h' := Nat.cast_le (α := ℝ).mpr h
      linarith [hxy.1.1,hxy.1.2.1,hxy.1.2.2.1,hxy.1.2.2.2,
        hxy.2.1,hxy.2.2.1,hxy.2.2.2.1,hxy.2.2.2.2]

/-- Pick a unit cell whose closure contains a point of [0,n], including n itself. -/
theorem real_point_cell (n : ℕ) (hn : 0 < n) (x : ℝ) (hx : 0 ≤ x) (hxn : x ≤ n) :
    ∃ k : ℕ, k < n ∧ (k : ℝ) ≤ x ∧ x ≤ (k : ℝ)+1 := by
  by_cases hlt : x < n
  · exact ⟨⌊x⌋₊, (Nat.floor_lt hx).mpr hlt, Nat.floor_le hx, (Nat.lt_floor_add_one x).le⟩
  · have he : x = n := le_antisymm hxn (le_of_not_gt hlt)
    subst x
    refine ⟨n-1, by omega, ?_, ?_⟩
    · exact_mod_cast (show n-1 ≤ n by omega)
    · have he : n-1+1 = n := by omega
      exact_mod_cast (show n ≤ n-1+1 by omega)

theorem center_interval_iff (a b k : ℕ) :
    ((a : ℝ) ≤ (k : ℝ)+1/2 ∧ (k : ℝ)+1/2 ≤ (b : ℝ)) ↔ a ≤ k ∧ k < b := by
  constructor
  · intro h
    constructor
    · by_contra hn
      have hn' : (k : ℝ)+1 ≤ (a : ℝ) := by exact_mod_cast (show k+1 ≤ a by omega)
      linarith
    · by_contra hn
      have hn' : (b : ℝ) ≤ (k : ℝ) := by exact_mod_cast (show b ≤ k by omega)
      linarith
  · intro h
    have h1 : (a : ℝ) ≤ (k : ℝ) := by exact_mod_cast h.1
    have h2 : (k : ℝ)+1 ≤ (b : ℝ) := by exact_mod_cast (show k+1 ≤ b by omega)
    constructor <;> linarith

/-- Lattice coverage is equivalent to closed-square coverage for positive n. -/
theorem coverage_real_iff (n : ℕ) (hn : 0 < n) (S : Finset Rect) :
    (∀ x y : ℕ, x < n → y < n → ∃ r ∈ S, r.Contains x y) ↔
    (∀ x y : ℝ, 0 ≤ x → x ≤ n → 0 ≤ y → y ≤ n → ∃ r ∈ S, r.ClosedContains x y) := by
  constructor
  · intro h x y hx hxn hy hyn
    obtain ⟨i,hin,hix,hxi⟩ := real_point_cell n hn x hx hxn
    obtain ⟨j,hjn,hjy,hyj⟩ := real_point_cell n hn y hy hyn
    obtain ⟨r,hr,h⟩ := h i j hin hjn
    refine ⟨r,hr,?_⟩
    dsimp [Rect.Contains] at h
    have h1 : (r.x : ℝ) ≤ i := by exact_mod_cast h.1
    have h2 : (i : ℝ)+1 ≤ (r.x+r.w : ℕ) := by exact_mod_cast (show i+1 ≤ r.x+r.w by omega)
    have h3 : (r.y : ℝ) ≤ j := by exact_mod_cast h.2.2.1
    have h4 : (j : ℝ)+1 ≤ (r.y+r.h : ℕ) := by exact_mod_cast (show j+1 ≤ r.y+r.h by omega)
    exact ⟨h1.trans hix, hxi.trans h2, h3.trans hjy, hyj.trans h4⟩
  · intro h i j hi hj
    have hi' : (i : ℝ)+1 ≤ n := by exact_mod_cast (show i+1 ≤ n by omega)
    have hj' : (j : ℝ)+1 ≤ n := by exact_mod_cast (show j+1 ≤ n by omega)
    obtain ⟨r,hr,h⟩ := h ((i : ℝ)+1/2) ((j : ℝ)+1/2)
      (by positivity) (by linarith) (by positivity) (by linarith)
    exact ⟨r,hr, (center_interval_iff r.x (r.x+r.w) i).mp ⟨h.1,h.2.1⟩ |>.1,
      (center_interval_iff r.x (r.x+r.w) i).mp ⟨h.1,h.2.1⟩ |>.2,
      (center_interval_iff r.y (r.y+r.h) j).mp ⟨h.2.2.1,h.2.2.2⟩ |>.1,
      (center_interval_iff r.y (r.y+r.h) j).mp ⟨h.2.2.1,h.2.2.2⟩ |>.2⟩

#print axioms interior_disjoint_iff
#print axioms coverage_real_iff

/-- The usual geometric notion for integer-coordinate rectangles: positive
contained tiles, disjoint open interiors, and union equal to the closed square. -/
def GeometricTiling (n : ℕ) (S : Finset Rect) : Prop :=
  2 ≤ S.card ∧
  (∀ r ∈ S, r.Inside n) ∧
  (∀ r ∈ S, ∀ s ∈ S, r ≠ s → r.Incomparable s) ∧
  (∀ r ∈ S, ∀ s ∈ S, r ≠ s →
    ∀ x y : ℝ, ¬ (r.InteriorContains x y ∧ s.InteriorContains x y)) ∧
  (∀ x y : ℝ, 0 ≤ x → x ≤ n → 0 ≤ y → y ≤ n → ∃ r ∈ S, r.ClosedContains x y)

theorem planar_geometric_iff (n : ℕ) (hn : 0 < n) (S : Finset Rect) :
    PlanarTiling n S ↔ GeometricTiling n S := by
  constructor
  · rintro ⟨hc,hi,hf,hd,hcov⟩
    refine ⟨hc,hi,hf,?_, (coverage_real_iff n hn S).mp hcov⟩
    intro r hr s hs hne
    have hir := hi r hr
    have his := hi s hs
    exact (interior_disjoint_iff r s hir.1 hir.2.2.1 his.1 his.2.2.1).mpr (hd r hr s hs hne)
  · rintro ⟨hc,hi,hf,hd,hcov⟩
    refine ⟨hc,hi,hf,?_, (coverage_real_iff n hn S).mpr hcov⟩
    intro r hr s hs hne
    have hir := hi r hr
    have his := hi s hs
    exact (interior_disjoint_iff r s hir.1 hir.2.2.1 his.1 his.2.2.1).mp (hd r hr s hs hne)

theorem geometric_box_iff (n : ℕ) (hn : 0 < n) (S : Finset Rect) :
    GeometricTiling n S ↔ AstraMath.Incomparable.IsIncomparableTilingIn ![n,n,1] (S.image Rect.box) :=
  (planar_geometric_iff n hn S).symm.trans (planar_tiling_iff n S)

#print axioms geometric_box_iff

end AstraSquares
