import AstraMath.Incomparable.Shapes
import Mathlib.Data.Nat.Bitwise

namespace AstraSquares.Exact
open AstraMath.Incomparable

/-- z is the fastest coordinate. -/
def cellIndex (d : Cell) (p : Cell) : ℕ := p 0 * d 1 * d 2 + p 1 * d 2 + p 2

def maskOr : List ℕ → ℕ
  | [] => 0
  | m::ms => m ||| maskOr ms

theorem maskOr_bit (L : List ℕ) (k : ℕ) :
    (maskOr L).testBit k = true ↔ ∃ m ∈ L, m.testBit k = true := by
  induction L with
  | nil => simp [maskOr]
  | cons a L ih => simp [maskOr, Nat.testBit_or, ih]

/-- Each row is a shifted run of c bits; no cell-by-cell mask construction. -/
def boxMask (d : Cell) (B : Box) : ℕ :=
  maskOr ((List.range B.a).flatMap fun x => (List.range B.b).map fun y =>
    (2^B.c-1) <<< ((B.x+x)*d 1*d 2+(B.y+y)*d 2+B.z))

theorem boxMask_bit (d : Cell) (B : Box) (k : ℕ) :
    (boxMask d B).testBit k = true ↔ ∃ p : Cell, B.Contains p ∧ cellIndex d p = k := by
  simp only [boxMask, maskOr_bit, List.mem_flatMap, List.mem_map]
  constructor
  · rintro ⟨m,⟨x,hx,y,hy,rfl⟩,hm⟩
    simp only [Nat.testBit_shiftLeft, Nat.testBit_two_pow_sub_one,
      Bool.and_eq_true, decide_eq_true_eq] at hm
    simp only [List.mem_range] at hx hy
    refine ⟨![B.x+x,B.y+y,B.z+(k-((B.x+x)*d 1*d 2+(B.y+y)*d 2+B.z))],?_,?_⟩
    · intro i
      fin_cases i <;> simp [Box.corner, Box.side] <;> omega
    · simp [cellIndex]
      omega
  · rintro ⟨p,hp,rfl⟩
    have h0 := hp 0; have h1 := hp 1; have h2 := hp 2
    simp [Box.corner,Box.side] at h0 h1 h2
    refine ⟨(2^B.c-1) <<< (p 0*d 1*d 2+p 1*d 2+B.z),?_,?_⟩
    · refine ⟨p 0-B.x,List.mem_range.mpr (by omega),p 1-B.y,
        List.mem_range.mpr (by omega),?_⟩
      have hx : B.x + (p 0 - B.x) = p 0 := by omega
      have hy : B.y + (p 1 - B.y) = p 1 := by omega
      rw [hx, hy]
    · simp only [Nat.testBit_shiftLeft,Nat.testBit_two_pow_sub_one,
        Bool.and_eq_true,decide_eq_true_eq,cellIndex]
      omega

/-- Mixed-radix indexing is injective within a rectangular container. -/
theorem cellIndex_injective {d : Cell} {p q : Cell}
    (hp : ∀ i, p i < d i) (hq : ∀ i, q i < d i)
    (he : cellIndex d p = cellIndex d q) : p = q := by
  have hp1 := hp 1; have hp2 := hp 2
  have hq1 := hq 1; have hq2 := hq 2
  have hd1 : 0 < d 1 := by omega
  have hd2 : 0 < d 2 := by omega
  have hz : p 2 = q 2 := by
    have := congrArg (· % d 2) he
    simpa [cellIndex,Nat.add_mod,Nat.mul_mod,Nat.mod_eq_of_lt hp2,
      Nat.mod_eq_of_lt hq2] using this
  have hxy : p 0*d 1+p 1 = q 0*d 1+q 1 := by
    have he' : (p 0*d 1+p 1)*d 2 = (q 0*d 1+q 1)*d 2 := by
      simp only [cellIndex] at he
      nlinarith
    exact Nat.eq_of_mul_eq_mul_right hd2 he'
  have hy : p 1 = q 1 := by
    have := congrArg (· % d 1) hxy
    simpa [Nat.add_mod,Nat.mul_mod,Nat.mod_eq_of_lt hp1,Nat.mod_eq_of_lt hq1] using this
  have hx : p 0 = q 0 := by nlinarith
  funext i
  fin_cases i <;> assumption

theorem cellIndex_bound {d : Cell} {p : Cell} (hp : ∀ i, p i < d i) :
    cellIndex d p < d 0 * d 1 * d 2 := by
  have h0 := hp 0; have h1 := hp 1; have h2 := hp 2
  have hd1 : 0 < d 1 := by omega
  have hd2 : 0 < d 2 := by omega
  have h01 : p 0*d 1+p 1 < d 0*d 1 := by nlinarith
  have h012 : (p 0*d 1+p 1)*d 2+p 2 < (d 0*d 1)*d 2 := by nlinarith
  simpa only [cellIndex,Nat.add_mul] using h012

theorem contains_inside {d : Cell} {B : Box} {p : Cell}
    (hi : B.Inside d) (hp : B.Contains p) : ∀ i, p i < d i := by
  intro i
  have hbi := hi i
  have := hp i
  omega

theorem boxMask_at_cell {d : Cell} {B : Box} (hi : B.Inside d)
    {p : Cell} (hp : ∀ i, p i < d i) :
    (boxMask d B).testBit (cellIndex d p) = true ↔ B.Contains p := by
  rw [boxMask_bit]
  constructor
  · rintro ⟨q,hq,he⟩
    have := cellIndex_injective (contains_inside hi hq) hp he
    simpa [this] using hq
  · exact fun h => ⟨p,h,rfl⟩

theorem boxMask_bound {d : Cell} {B : Box} (hi : B.Inside d)
    {k : ℕ} (hk : (boxMask d B).testBit k = true) : k < d 0 * d 1 * d 2 := by
  obtain ⟨p,hp,rfl⟩ := (boxMask_bit d B k).mp hk
  exact cellIndex_bound (contains_inside hi hp)

#print axioms maskOr_bit
#print axioms boxMask_bit
#print axioms cellIndex_injective
#print axioms cellIndex_bound
#print axioms contains_inside
#print axioms boxMask_at_cell
#print axioms boxMask_bound


/-- One Nat.land checks the entire placement. -/
def maskFits (free mask : ℕ) : Bool := decide (free &&& mask = mask)

theorem maskFits_complete {free mask : ℕ}
    (h : ∀ k, mask.testBit k = true → free.testBit k = true) :
    maskFits free mask = true := by
  simp only [maskFits,decide_eq_true_eq]
  apply Nat.eq_of_testBit_eq
  intro k
  rw [Nat.testBit_and]
  cases hm : mask.testBit k with
  | false => simp
  | true => simp [h k hm]

theorem boxMask_disjoint {d : Cell} {A B : Box}
    (ha : A.Inside d) (hb : B.Inside d)
    (hd : A.Disjoint B) {k : ℕ} (hk : (boxMask d A).testBit k = true) :
    (boxMask d B).testBit k = false := by
  apply Bool.eq_false_iff.mpr
  intro hB
  obtain ⟨p,hp,hpk⟩ := (boxMask_bit d A k).mp hk
  obtain ⟨q,hq,hqk⟩ := (boxMask_bit d B k).mp hB
  have he := cellIndex_injective (contains_inside ha hp) (contains_inside hb hq) (hpk.trans hqk.symm)
  subst q
  exact hd p ⟨hp,hq⟩


end AstraSquares.Exact
