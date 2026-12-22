import AstraSquares.Exact.Encoding

namespace AstraSquares.Exact
open AstraMath.Incomparable

def decodeCell (d : Cell) (k : ℕ) : Cell := ![k / d 2 / d 1, k / d 2 % d 1, k % d 2]

theorem decodeCell_index {d : Cell} {p : Cell} (hp : ∀ i, p i < d i) :
    decodeCell d (cellIndex d p) = p := by
  have h1 := hp 1; have h2 := hp 2
  have hd1 : 0 < d 1 := by omega
  have hd2 : 0 < d 2 := by omega
  have hi : cellIndex d p = (p 0*d 1+p 1)*d 2+p 2 := by simp [cellIndex]; ring
  have hd : cellIndex d p / d 2 = p 0*d 1+p 1 := by
    rw [hi,Nat.mul_comm _ (d 2),Nat.mul_add_div hd2,Nat.div_eq_of_lt h2,Nat.add_zero]
  funext i
  fin_cases i
  · change cellIndex d p / d 2 / d 1 = p 0
    rw [hd,Nat.mul_comm,Nat.mul_add_div hd1,Nat.div_eq_of_lt h1,Nat.add_zero]
  · simp [decodeCell,hd,Nat.add_mod,Nat.mod_eq_of_lt h1]
  · simp [decodeCell,hi,Nat.add_mod,Nat.mod_eq_of_lt h2]

theorem trailingZeros_le_bit {F k : ℕ} (hk : F.testBit k = true) : F.trailingZeros ≤ k := by
  have hex : ∃ j, F.testBit j = true := ⟨k,hk⟩
  have he := Nat.trailingZeros_eq_of_testBit (Nat.find_spec hex)
    (fun j hj => Bool.eq_false_iff.mpr (Nat.find_min hex hj))
  rw [he]
  exact Nat.find_min' hex hk

theorem corner_first {d : Cell} {F : ℕ} {B : Box} {p : Cell}
    (hi : B.Inside d) (hp : B.Contains p)
    (hf : ∀ k, (boxMask d B).testBit k = true → F.testBit k = true)
    (hk : cellIndex d p = F.trailingZeros) : p = B.corner := by
  have hc : B.Contains B.corner := by
    intro i
    have h := hi i
    exact ⟨le_rfl,by omega⟩
  have hbc := (boxMask_bit d B _).mpr ⟨B.corner,hc,rfl⟩
  have hle := trailingZeros_le_bit (hf _ hbc)
  have h0 := (hp 0).1; have h1 := (hp 1).1; have h2 := (hp 2).1
  have hlo : cellIndex d B.corner ≤ cellIndex d p := by
    unfold cellIndex
    exact Nat.add_le_add (Nat.add_le_add
      (Nat.mul_le_mul_right (d 2) (Nat.mul_le_mul_right (d 1) h0)) (Nat.mul_le_mul_right (d 2) h1)) h2
  apply cellIndex_injective (contains_inside hi hp) (contains_inside hi hc)
  omega

theorem shift_or (a b k : ℕ) : (a ||| b) <<< k = (a <<< k) ||| (b <<< k) := by
  apply Nat.eq_of_testBit_eq
  intro i
  simp only [Nat.testBit_shiftLeft,Nat.testBit_or]
  cases decide (i ≥ k) <;> simp

theorem maskOr_shift (L : List ℕ) (k : ℕ) :
    maskOr (L.map (fun m => m <<< k)) = maskOr L <<< k := by
  induction L with
  | nil => simp [maskOr]
  | cons m L ih => simp [maskOr,ih,shift_or]

theorem boxMask_shift (d : Cell) (B : Box) :
    boxMask d B = boxMask d ⟨0,0,0,B.a,B.b,B.c⟩ <<< cellIndex d B.corner := by
  unfold boxMask
  rw [← maskOr_shift]
  congr 1
  simp only [List.map_flatMap,List.map_map]
  congr 1
  funext x
  congr 1
  funext y
  simp only [Function.comp_apply,Nat.zero_add,Nat.add_zero]
  rw [← Nat.shiftLeft_add]
  congr 1
  change (B.x+x)*d 1*d 2+(B.y+y)*d 2+B.z = (x*d 1*d 2+y*d 2)+(B.x*d 1*d 2+B.y*d 2+B.z)
  ring

/-- Cached origin mask and dimensions for one orientation. -/
structure AnchorPiece where
  tag : Shape
  a : ℕ
  b : ℕ
  c : ℕ
  origin : ℕ
  deriving DecidableEq

def anchorPiece (d : Cell) (B : Box) : AnchorPiece :=
  ⟨shape B,B.a,B.b,B.c,boxMask d ⟨0,0,0,B.a,B.b,B.c⟩⟩

/-- Planar shapes are the frozen sorted triples (1, short, long). -/
def anchorPieces (d : Cell) (R : List Shape) : List AnchorPiece :=
  R.flatMap fun s =>
    (if s.2.1 = s.2.2 then [(s.2.1,s.2.2)] else [(s.2.1,s.2.2),(s.2.2,s.2.1)]).map
      fun (a,b) => ⟨s,a,b,1,boxMask d ⟨0,0,0,a,b,1⟩⟩

/-- The least free cell forces the lower corner. Only orientations are tested,
not every translated placement. Bounds precede the shift-and-AND test. -/
def anchorSearch (d : Cell) : ℕ → ℕ → List AnchorPiece → Bool
  | 0, _, _ => true
  | fuel+1, free, P =>
    if free = 0 then true else
      let k := free.trailingZeros
      let p := decodeCell d k
      P.any fun C =>
        decide (p 0+C.a ≤ d 0 ∧ p 1+C.b ≤ d 1 ∧ p 2+C.c ≤ d 2) &&
        let mask := C.origin <<< k
        maskFits free mask &&
        anchorSearch d fuel (free ^^^ mask) (P.filter fun D => decide (D.tag ≠ C.tag))

theorem anchorSearch_complete (d : Cell) (fuel free : ℕ) (P : List AnchorPiece) (T : Finset Box)
    (hi : ∀ B ∈ T, B.Inside d)
    (hj : Set.InjOn shape (T : Set Box))
    (hd : ∀ A ∈ T, ∀ B ∈ T, A ≠ B → A.Disjoint B)
    (hp : ∀ B ∈ T, anchorPiece d B ∈ P)
    (hf : ∀ B ∈ T, ∀ k, (boxMask d B).testBit k = true → free.testBit k = true)
    (hq : ∀ k, free.testBit k = true → ∃ B ∈ T, (boxMask d B).testBit k = true) :
    anchorSearch d fuel free P = true := by
  induction fuel generalizing free P T with
  | zero => rfl
  | succ fuel ih =>
    by_cases hz : free = 0
    · simp [anchorSearch,hz]
    obtain ⟨B,hB,hBk⟩ := hq _ (Nat.testBit_trailingZeros hz)
    obtain ⟨p,hBp,hpk⟩ := (boxMask_bit d B _).mp hBk
    have hpc := corner_first (hi B hB) hBp (hf B hB) hpk
    have hdecode : decodeCell d free.trailingZeros = B.corner := by
      rw [← hpk,decodeCell_index (contains_inside (hi B hB) hBp),hpc]
    have hmask : (anchorPiece d B).origin <<< free.trailingZeros = boxMask d B := by
      rw [← hpk,hpc]
      exact (boxMask_shift d B).symm
    simp only [anchorSearch,ite_eq_right hz,List.any_eq_true,Bool.and_eq_true]
    refine ⟨anchorPiece d B,hp B hB,?_,?_,?_⟩
    · simp only [decide_eq_true_eq,hdecode,anchorPiece]
      have h0 := hi B hB 0; have h1 := hi B hB 1; have h2 := hi B hB 2
      simp [Box.corner,Box.side] at *
      omega
    · rw [hmask]
      exact maskFits_complete (hf B hB)
    · rw [hmask]
      apply ih _ _ (T.erase B)
      · intro C hC; exact hi C (Finset.mem_of_mem_erase hC)
      · exact hj.mono (by intro C hC; exact Finset.mem_of_mem_erase hC)
      · intro C hC D hD hne
        exact hd C (Finset.mem_of_mem_erase hC) D (Finset.mem_of_mem_erase hD) hne
      · intro C hC
        obtain ⟨hne,hC⟩ := Finset.mem_erase.mp hC
        exact List.mem_filter.mpr ⟨hp C hC,by
          change decide (shape C ≠ shape B) = true
          exact decide_eq_true (fun he => hne (hj hC hB he))⟩
      · intro C hC k hk
        obtain ⟨hne,hC⟩ := Finset.mem_erase.mp hC
        have hb := boxMask_disjoint (hi C hC) (hi B hB) (hd C hC B hB hne) hk
        simp [Nat.testBit_xor,hf C hC k hk,hb]
      · intro k hk
        have hfB := hf B hB k
        rw [Nat.testBit_xor] at hk
        have hfree : free.testBit k = true := by
          cases h1 : free.testBit k <;> cases h2 : (boxMask d B).testBit k <;> simp_all
        have hnot : (boxMask d B).testBit k = false := by
          cases h2 : (boxMask d B).testBit k <;> simp_all
        obtain ⟨C,hC,hCk⟩ := hq k hfree
        refine ⟨C,Finset.mem_erase.mpr ⟨?_,hC⟩,hCk⟩
        intro e; subst C
        simp [hnot] at hCk


def productionFuel (R : List Shape) : ℕ := R.length + 1

theorem productionFuel_exceeds (R : List Shape) : R.length < productionFuel R := by
  simp [productionFuel]

def packingSearch (n : ℕ) (R : List Shape) : Bool :=
  anchorSearch ![n,n,1] (productionFuel R) (2^(n*n)-1) (anchorPieces ![n,n,1] R)

#print axioms corner_first
#print axioms boxMask_shift
#print axioms anchorSearch_complete
#print axioms productionFuel_exceeds
end AstraSquares.Exact
