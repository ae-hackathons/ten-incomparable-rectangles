import AstraMath.Incomparable.PrunedShapes
import Mathlib.Data.Nat.Bitwise

namespace AstraMath.Incomparable

/-- z is the fastest coordinate. -/
def cellIndex (n : ℕ) (p : Cell) : ℕ := p 0 * n * n + p 1 * n + p 2

def maskOr : List ℕ → ℕ
  | [] => 0
  | m::ms => m ||| maskOr ms

theorem maskOr_bit (L : List ℕ) (k : ℕ) :
    (maskOr L).testBit k = true ↔ ∃ m ∈ L, m.testBit k = true := by
  induction L with
  | nil => simp [maskOr]
  | cons a L ih => simp [maskOr, Nat.testBit_or, ih]

/-- Each row is a shifted run of c bits; no cell-by-cell mask construction. -/
def boxMask (n : ℕ) (B : Box) : ℕ :=
  maskOr ((List.range B.a).flatMap fun x => (List.range B.b).map fun y =>
    (2^B.c-1) <<< ((B.x+x)*n*n+(B.y+y)*n+B.z))

theorem boxMask_bit (n : ℕ) (B : Box) (k : ℕ) :
    (boxMask n B).testBit k = true ↔ ∃ p : Cell, B.Contains p ∧ cellIndex n p = k := by
  simp only [boxMask, maskOr_bit, List.mem_flatMap, List.mem_map]
  constructor
  · rintro ⟨m,⟨x,hx,y,hy,rfl⟩,hm⟩
    simp only [Nat.testBit_shiftLeft, Nat.testBit_two_pow_sub_one,
      Bool.and_eq_true, decide_eq_true_eq] at hm
    simp only [List.mem_range] at hx hy
    refine ⟨![B.x+x,B.y+y,B.z+(k-((B.x+x)*n*n+(B.y+y)*n+B.z))],?_,?_⟩
    · intro i
      fin_cases i <;> simp [Box.corner, Box.side] <;> omega
    · simp [cellIndex]
      omega
  · rintro ⟨p,hp,rfl⟩
    have h0 := hp 0; have h1 := hp 1; have h2 := hp 2
    simp [Box.corner,Box.side] at h0 h1 h2
    refine ⟨(2^B.c-1) <<< (p 0*n*n+p 1*n+B.z),?_,?_⟩
    · refine ⟨p 0-B.x,List.mem_range.mpr (by omega),p 1-B.y,
        List.mem_range.mpr (by omega),?_⟩
      have hx : B.x + (p 0 - B.x) = p 0 := by omega
      have hy : B.y + (p 1 - B.y) = p 1 := by omega
      rw [hx, hy]
    · simp only [Nat.testBit_shiftLeft,Nat.testBit_two_pow_sub_one,
        Bool.and_eq_true,decide_eq_true_eq,cellIndex]
      omega

/-- The coordinate bounds prevent either a row or a layer from wrapping. -/
theorem cellIndex_injective {n : ℕ} {p q : Cell}
    (hp : ∀ i, p i < n) (hq : ∀ i, q i < n)
    (he : cellIndex n p = cellIndex n q) : p = q := by
  have hp0 := hp 0; have hp1 := hp 1; have hp2 := hp 2
  have hq0 := hq 0; have hq1 := hq 1; have hq2 := hq 2
  have hn : 0 < n := by omega
  have hz : p 2 = q 2 := by
    have := congrArg (· % n) he
    simpa [cellIndex,Nat.add_mod,Nat.mul_mod,Nat.mod_eq_of_lt hp2,
      Nat.mod_eq_of_lt hq2] using this
  have hxy : p 0*n+p 1 = q 0*n+q 1 := by
    have he' : (p 0*n+p 1)*n = (q 0*n+q 1)*n := by
      simp only [cellIndex] at he
      nlinarith
    exact Nat.eq_of_mul_eq_mul_right hn he'
  have hy : p 1 = q 1 := by
    have := congrArg (· % n) hxy
    simpa [Nat.add_mod,Nat.mul_mod,Nat.mod_eq_of_lt hp1,Nat.mod_eq_of_lt hq1] using this
  have hx : p 0 = q 0 := by nlinarith
  funext i
  fin_cases i <;> assumption

theorem cellIndex_bound {n : ℕ} {p : Cell} (hp : ∀ i, p i < n) :
    cellIndex n p < n^3 := by
  have h0 := hp 0; have h1 := hp 1; have h2 := hp 2
  have hn : 0 < n := by omega
  have h01 : p 0*n+p 1 < n*n := by nlinarith
  simp only [cellIndex]
  nlinarith

theorem contains_inside {n : ℕ} {B : Box} {p : Cell}
    (hi : B.Inside (fun _ => n)) (hp : B.Contains p) : ∀ i, p i < n := by
  intro i
  have hbi := hi i
  dsimp at hbi
  have := hp i
  omega

theorem boxMask_at_cell {n : ℕ} {B : Box} (hi : B.Inside (fun _ => n))
    {p : Cell} (hp : ∀ i, p i < n) :
    (boxMask n B).testBit (cellIndex n p) = true ↔ B.Contains p := by
  rw [boxMask_bit]
  constructor
  · rintro ⟨q,hq,he⟩
    have := cellIndex_injective (contains_inside hi hq) hp he
    simpa [this] using hq
  · exact fun h => ⟨p,h,rfl⟩

theorem boxMask_bound {n : ℕ} {B : Box} (hi : B.Inside (fun _ => n))
    {k : ℕ} (hk : (boxMask n B).testBit k = true) : k < n^3 := by
  obtain ⟨p,hp,rfl⟩ := (boxMask_bit n B k).mp hk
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

abbrev MaskPlacement := Shape × ℕ

/-- Conservative mask search. Empty probes or exhausted fuel return unknown.
Legal candidates are tested once per state with a single whole-mask AND. -/
def maskSearch : ℕ → List ℕ → ℕ → List MaskPlacement → List Shape → Bool
  | _, [], _, _, _ => true
  | 0, _::_, _, _, _ => true
  | fuel+1, p::ps, free, P, R =>
    let legal := P.filter fun C => maskFits free C.2
    (R.all fun s => legal.any fun C => decide (C.1 = s)) &&
    legal.any fun B => B.2.testBit p &&
      maskSearch fuel (ps.filter fun q => !B.2.testBit q) (free ^^^ B.2)
        (legal.filter fun C => decide (C.1 ≠ B.1))
        (R.filter fun s => decide (s ≠ B.1))

theorem maskSearch_complete (f : Box → ℕ) (fuel : ℕ) (Q : List ℕ)
    (free : ℕ) (P : List MaskPlacement) (R : List Shape) (T : Finset Box)
    (hj : Set.InjOn shape (T : Set Box))
    (hd : ∀ A ∈ T, ∀ B ∈ T, A ≠ B → ∀ k,
      (f A).testBit k = true → (f B).testBit k = false)
    (hp : ∀ B ∈ T, (shape B,f B) ∈ P)
    (hf : ∀ B ∈ T, ∀ k, (f B).testBit k = true → free.testBit k = true)
    (hr : ∀ s ∈ R, ∃ B ∈ T, shape B = s)
    (hq : ∀ p ∈ Q, ∃ B ∈ T, (f B).testBit p = true) :
    maskSearch fuel Q free P R = true := by
  induction fuel generalizing Q free P R T with
  | zero => cases Q <;> rfl
  | succ fuel ih =>
    cases Q with
    | nil => rfl
    | cons p ps =>
      have hlegal : ∀ B ∈ T, (shape B,f B) ∈ P.filter (fun C => maskFits free C.2) := by
        intro B hB
        exact List.mem_filter.mpr ⟨hp B hB,maskFits_complete (hf B hB)⟩
      obtain ⟨B,hB,hBp⟩ := hq p (by simp)
      simp only [maskSearch,Bool.and_eq_true,List.all_eq_true,List.any_eq_true]
      constructor
      · intro s hs
        obtain ⟨C,hC,he⟩ := hr s hs
        exact ⟨(shape C,f C),hlegal C hC,by simpa using he⟩
      · refine ⟨(shape B,f B),hlegal B hB,hBp,?_⟩
        apply ih _ _ _ _ (T.erase B)
        · exact hj.mono (by intro C hC; exact Finset.mem_of_mem_erase hC)
        · intro C hC D hD hne k hk
          exact hd C (Finset.mem_of_mem_erase hC) D (Finset.mem_of_mem_erase hD) hne k hk
        · intro C hC
          obtain ⟨hne,hC⟩ := Finset.mem_erase.mp hC
          exact List.mem_filter.mpr ⟨hlegal C hC,by simpa using (fun he => hne (hj hC hB he))⟩
        · intro C hC k hk
          obtain ⟨hne,hC⟩ := Finset.mem_erase.mp hC
          simp only [Nat.testBit_xor,hf C hC k hk,hd C hC B hB hne k hk,Bool.bne_false]
        · intro s hs
          obtain ⟨hs,hsB⟩ := List.mem_filter.mp hs
          obtain ⟨C,hC,he⟩ := hr s hs
          refine ⟨C,Finset.mem_erase.mpr ⟨?_,hC⟩,he⟩
          intro e
          subst C
          simp [he] at hsB
        · intro q hq'
          obtain ⟨hqm,hqb⟩ := List.mem_filter.mp hq'
          obtain ⟨C,hC,hCq⟩ := hq q (by simp [hqm])
          refine ⟨C,Finset.mem_erase.mpr ⟨?_,hC⟩,hCq⟩
          intro e
          subst C
          simp [hCq] at hqb

theorem boxMask_disjoint {n : ℕ} {A B : Box}
    (ha : A.Inside (fun _ => n)) (hb : B.Inside (fun _ => n))
    (hd : A.Disjoint B) {k : ℕ} (hk : (boxMask n A).testBit k = true) :
    (boxMask n B).testBit k = false := by
  apply Bool.eq_false_iff.mpr
  intro hB
  obtain ⟨p,hp,hpk⟩ := (boxMask_bit n A k).mp hk
  obtain ⟨q,hq,hqk⟩ := (boxMask_bit n B k).mp hB
  have he := cellIndex_injective (contains_inside ha hp) (contains_inside hb hq) (hpk.trans hqk.symm)
  subst q
  exact hd p ⟨hp,hq⟩

def maskPlacements (n : ℕ) (R : List Shape) : List MaskPlacement :=
  (uniquePlacements n R).map fun C => (C.1,boxMask n C.2)

def prefixFree (n : ℕ) (A B : Box) : ℕ := (2^(n^3)-1) ^^^ boxMask n A ^^^ boxMask n B

theorem no_tiling_of_mask_prefix {n : ℕ} (hn : 0 < n) (A B : Box) (hne : A ≠ B)
    (table : List (List Shape)) (ht : residualTable n (shape A) (shape B) = table)
    (hc : ∀ R ∈ table, maskSearch R.length ((prefixProbes n A B).map (cellIndex n))
      (prefixFree n A B) (maskPlacements n R) R = false) :
    ∀ T, A ∈ T → B ∈ T → ¬ IsIncomparableTiling n T := by
  intro T hA hB h
  obtain ⟨R,hR,he⟩ := tiling_residualTable h hA hB hne
  have hf := hc R (ht ▸ hR)
  have htrue : maskSearch R.length ((prefixProbes n A B).map (cellIndex n))
      (prefixFree n A B) (maskPlacements n R) R = true := by
    apply maskSearch_complete (boxMask n) _ _ _ _ _ ((T.erase A).erase B)
    · exact (tiling_shape_injective h).mono (by
        intro C hC; exact Finset.mem_of_mem_erase (Finset.mem_of_mem_erase hC))
    · intro C hC D hD hCD k hk
      have hCT := Finset.mem_of_mem_erase (Finset.mem_of_mem_erase hC)
      have hDT := Finset.mem_of_mem_erase (Finset.mem_of_mem_erase hD)
      exact boxMask_disjoint (h.2.1 C hCT) (h.2.1 D hDT) (h.2.2.2.1 C hCT D hDT hCD) hk
    · intro C hC
      obtain ⟨hCB,hC⟩ := Finset.mem_erase.mp hC
      obtain ⟨hCA,hC⟩ := Finset.mem_erase.mp hC
      apply List.mem_map.mpr
      refine ⟨(shape C,C),mem_uniquePlacements (h.2.1 C hC) ?_,rfl⟩
      apply List.mem_toFinset.mp
      rw [he]
      exact Finset.mem_erase.mpr ⟨fun e => hCB (tiling_shape_injective h hC hB e),
        Finset.mem_erase.mpr ⟨fun e => hCA (tiling_shape_injective h hC hA e),
          Finset.mem_image.mpr ⟨C,hC,rfl⟩⟩⟩
    · intro C hC k hk
      obtain ⟨hCB,hC⟩ := Finset.mem_erase.mp hC
      obtain ⟨hCA,hC⟩ := Finset.mem_erase.mp hC
      have ha := boxMask_disjoint (h.2.1 C hC) (h.2.1 A hA) (h.2.2.2.1 C hC A hA hCA) hk
      have hb := boxMask_disjoint (h.2.1 C hC) (h.2.1 B hB) (h.2.2.2.1 C hC B hB hCB) hk
      simp [prefixFree,Nat.testBit_xor,ha,hb,boxMask_bound (h.2.1 C hC) hk]
    · intro s hs
      have hs' := List.mem_toFinset.mpr hs
      rw [he] at hs'
      obtain ⟨hsB,hs'⟩ := Finset.mem_erase.mp hs'
      obtain ⟨hsA,hs'⟩ := Finset.mem_erase.mp hs'
      obtain ⟨C,hC,rfl⟩ := Finset.mem_image.mp hs'
      exact ⟨C,Finset.mem_erase.mpr ⟨fun e => hsB (congrArg shape e),
        Finset.mem_erase.mpr ⟨fun e => hsA (congrArg shape e),hC⟩⟩,rfl⟩
    · intro k hk
      obtain ⟨p,hp,rfl⟩ := List.mem_map.mp hk
      obtain ⟨hp,hpAB⟩ := List.mem_filter.mp hp
      obtain ⟨C,hC,hCp⟩ := h.2.2.2.2 p (probes_inside hn hp)
      refine ⟨C,Finset.mem_erase.mpr ⟨?_,Finset.mem_erase.mpr ⟨?_,hC⟩⟩,?_⟩
      · intro e; subst C
        simp [(containsB_eq_true B p).mpr hCp] at hpAB
      · intro e; subst C
        simp [(containsB_eq_true A p).mpr hCp] at hpAB
      · exact (boxMask_bit n C _).mpr ⟨p,hCp,rfl⟩
  rw [hf] at htrue
  contradiction

#print axioms maskFits_complete
#print axioms maskSearch_complete
#print axioms boxMask_disjoint
#print axioms no_tiling_of_mask_prefix
end AstraMath.Incomparable
