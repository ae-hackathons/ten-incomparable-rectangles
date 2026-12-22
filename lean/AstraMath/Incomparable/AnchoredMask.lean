import AstraMath.Incomparable.Bitmask
namespace AstraMath.Incomparable

def decodeCell (n k : ℕ) : Cell := ![k/n/n,k/n%n,k%n]

theorem decodeCell_index {n : ℕ} {p : Cell} (hp : ∀ i, p i < n) :
    decodeCell n (cellIndex n p) = p := by
  have h0 := hp 0; have h1 := hp 1; have h2 := hp 2
  have hn : 0 < n := by omega
  have hi : cellIndex n p = (p 0*n+p 1)*n+p 2 := by simp [cellIndex]; ring
  have hd : cellIndex n p / n = p 0*n+p 1 := by
    rw [hi,Nat.mul_comm _ n,Nat.mul_add_div hn,Nat.div_eq_of_lt h2,Nat.add_zero]
  funext i
  fin_cases i
  · change cellIndex n p / n / n = p 0
    rw [hd,Nat.mul_comm,Nat.mul_add_div hn,Nat.div_eq_of_lt h1,Nat.add_zero]
  · simp [decodeCell,hd,Nat.add_mod,Nat.mod_eq_of_lt h1]
  · simp [decodeCell,hi,Nat.add_mod,Nat.mod_eq_of_lt h2]

theorem trailingZeros_le_bit {F k : ℕ} (hk : F.testBit k = true) : F.trailingZeros ≤ k := by
  have hex : ∃ j, F.testBit j = true := ⟨k,hk⟩
  have he := Nat.trailingZeros_eq_of_testBit (Nat.find_spec hex)
    (fun j hj => Bool.eq_false_iff.mpr (Nat.find_min hex hj))
  rw [he]
  exact Nat.find_min' hex hk

theorem corner_first {n F : ℕ} {B : Box} {p : Cell}
    (hi : B.Inside (fun _ => n)) (hp : B.Contains p)
    (hf : ∀ k, (boxMask n B).testBit k = true → F.testBit k = true)
    (hk : cellIndex n p = F.trailingZeros) : p = B.corner := by
  have hc : B.Contains B.corner := by
    intro i
    have h := hi i
    exact ⟨le_rfl,by omega⟩
  have hbc := (boxMask_bit n B _).mpr ⟨B.corner,hc,rfl⟩
  have hle := trailingZeros_le_bit (hf _ hbc)
  have h0 := (hp 0).1; have h1 := (hp 1).1; have h2 := (hp 2).1
  have hlo : cellIndex n B.corner ≤ cellIndex n p := by
    unfold cellIndex
    exact Nat.add_le_add (Nat.add_le_add
      (Nat.mul_le_mul_right n (Nat.mul_le_mul_right n h0)) (Nat.mul_le_mul_right n h1)) h2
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

theorem boxMask_shift (n : ℕ) (B : Box) :
    boxMask n B = boxMask n ⟨0,0,0,B.a,B.b,B.c⟩ <<< cellIndex n B.corner := by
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
  change (B.x+x)*n*n+(B.y+y)*n+B.z = (x*n*n+y*n)+(B.x*n*n+B.y*n+B.z)
  ring

/-- Cached origin mask and dimensions for one orientation. -/
structure AnchorPiece where
  tag : Shape
  a : ℕ
  b : ℕ
  c : ℕ
  origin : ℕ
  deriving DecidableEq

def anchorPiece (n : ℕ) (B : Box) : AnchorPiece :=
  ⟨shape B,B.a,B.b,B.c,boxMask n ⟨0,0,0,B.a,B.b,B.c⟩⟩

def anchorPieces (n : ℕ) (R : List Shape) : List AnchorPiece :=
  R.flatMap fun s => (orientations s).eraseDups.map fun (a,b,c) =>
    ⟨s,a,b,c,boxMask n ⟨0,0,0,a,b,c⟩⟩

theorem mem_anchorPieces {n : ℕ} {R : List Shape} {B : Box} (hs : shape B ∈ R) :
    anchorPiece n B ∈ anchorPieces n R := by
  exact List.mem_flatMap.mpr ⟨shape B,hs,List.mem_map.mpr
    ⟨(B.a,B.b,B.c),List.mem_eraseDups.mpr (sides_mem_orientations B),rfl⟩⟩

/-- The least free cell forces the lower corner. Only orientations are tested,
not every translated placement. Bounds precede the shift-and-AND test. -/
def anchorSearch (n : ℕ) : ℕ → ℕ → List AnchorPiece → Bool
  | 0, _, _ => true
  | fuel+1, free, P =>
    if free = 0 then true else
      let k := free.trailingZeros
      let p := decodeCell n k
      P.any fun C =>
        decide (p 0+C.a ≤ n ∧ p 1+C.b ≤ n ∧ p 2+C.c ≤ n) &&
        let mask := C.origin <<< k
        maskFits free mask &&
        anchorSearch n fuel (free ^^^ mask) (P.filter fun D => decide (D.tag ≠ C.tag))

theorem anchorSearch_complete (n fuel free : ℕ) (P : List AnchorPiece) (T : Finset Box)
    (hi : ∀ B ∈ T, B.Inside (fun _ => n))
    (hj : Set.InjOn shape (T : Set Box))
    (hd : ∀ A ∈ T, ∀ B ∈ T, A ≠ B → A.Disjoint B)
    (hp : ∀ B ∈ T, anchorPiece n B ∈ P)
    (hf : ∀ B ∈ T, ∀ k, (boxMask n B).testBit k = true → free.testBit k = true)
    (hq : ∀ k, free.testBit k = true → ∃ B ∈ T, (boxMask n B).testBit k = true) :
    anchorSearch n fuel free P = true := by
  induction fuel generalizing free P T with
  | zero => rfl
  | succ fuel ih =>
    by_cases hz : free = 0
    · simp [anchorSearch,hz]
    obtain ⟨B,hB,hBk⟩ := hq _ (Nat.testBit_trailingZeros hz)
    obtain ⟨p,hBp,hpk⟩ := (boxMask_bit n B _).mp hBk
    have hpc := corner_first (hi B hB) hBp (hf B hB) hpk
    have hdecode : decodeCell n free.trailingZeros = B.corner := by
      rw [← hpk,decodeCell_index (contains_inside (hi B hB) hBp),hpc]
    have hmask : (anchorPiece n B).origin <<< free.trailingZeros = boxMask n B := by
      rw [← hpk,hpc]
      exact (boxMask_shift n B).symm
    simp only [anchorSearch,ite_eq_right hz,List.any_eq_true,Bool.and_eq_true]
    refine ⟨anchorPiece n B,hp B hB,?_,?_,?_⟩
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
          cases h1 : free.testBit k <;> cases h2 : (boxMask n B).testBit k <;> simp_all
        have hnot : (boxMask n B).testBit k = false := by
          cases h2 : (boxMask n B).testBit k <;> simp_all
        obtain ⟨C,hC,hCk⟩ := hq k hfree
        refine ⟨C,Finset.mem_erase.mpr ⟨?_,hC⟩,hCk⟩
        intro e; subst C
        simp [hnot] at hCk

#print axioms decodeCell_index
#print axioms trailingZeros_le_bit
#print axioms corner_first
#print axioms shift_or
#print axioms maskOr_shift
#print axioms boxMask_shift
#print axioms mem_anchorPieces
#print axioms anchorSearch_complete


theorem cellIndex_decode {n : ℕ} (hn : 0 < n) (k : ℕ) :
    cellIndex n (decodeCell n k) = k := by
  change k/n/n*n*n+(k/n%n)*n+k%n = k
  have h1 := Nat.mod_add_div (k/n) n
  have h2 := Nat.mod_add_div k n
  nlinarith

theorem decodeCell_inside {n k : ℕ} (hn : 0 < n) (hk : k < n^3) :
    ∀ i, decodeCell n k i < n := by
  intro i
  fin_cases i
  · change k/n/n < n
    rw [Nat.div_div_eq_div_mul]
    apply (Nat.div_lt_iff_lt_mul (Nat.mul_pos hn hn)).mpr
    nlinarith
  · exact Nat.mod_lt _ hn
  · exact Nat.mod_lt _ hn

theorem no_tiling_of_anchor_shapes {n : ℕ} (hn : 0 < n)
    (table : List (List Shape))
    (ht : shapeSets (allShapes n).length (allShapes n) (n^3) = table)
    (hc : ∀ R ∈ table, 2 ≤ R.toFinset.card →
      anchorSearch n R.length (2^(n^3)-1) (anchorPieces n R) = false) :
    ∀ T, ¬ IsIncomparableTiling n T := by
  intro T h
  obtain ⟨R,hR,he⟩ := tiling_shapeSets h
  have hcard := (tiling_shapes h).2.2.2
  rw [← he] at hcard
  have hf := hc R (ht ▸ hR) hcard
  have ht' := anchorSearch_complete n R.length (2^(n^3)-1) (anchorPieces n R) T
    h.2.1 (tiling_shape_injective h) h.2.2.2.1
    (fun B hB => mem_anchorPieces
      (List.mem_toFinset.mp (he ▸ Finset.mem_image.mpr ⟨B,hB,rfl⟩)))
    (fun B hB k hk => by simpa using boxMask_bound (h.2.1 B hB) hk)
    (fun k hk => by
      have hkn : k < n^3 := by simpa using hk
      obtain ⟨B,hB,hBp⟩ := h.2.2.2.2 (decodeCell n k) (decodeCell_inside hn hkn)
      exact ⟨B,hB,(boxMask_bit n B k).mpr ⟨decodeCell n k,hBp,cellIndex_decode hn k⟩⟩)
  rw [hf] at ht'
  contradiction

theorem prefixFree_bit {n : ℕ} {A B : Box}
    (ha : A.Inside (fun _ => n)) (hb : B.Inside (fun _ => n)) (hd : A.Disjoint B)
    {k : ℕ} (hk : (prefixFree n A B).testBit k = true) :
    k < n^3 ∧ (boxMask n A).testBit k = false ∧ (boxMask n B).testBit k = false := by
  have hA := boxMask_bound ha (k := k)
  have hB := boxMask_bound hb (k := k)
  have hD := boxMask_disjoint ha hb hd (k := k)
  simp only [prefixFree,Nat.testBit_xor,Nat.testBit_two_pow_sub_one] at hk
  cases h1 : (boxMask n A).testBit k <;> cases h2 : (boxMask n B).testBit k <;> simp_all

theorem no_tiling_of_anchor_prefix {n : ℕ} (hn : 0 < n) (A B : Box) (hne : A ≠ B)
    (table : List (List Shape)) (ht : residualTable n (shape A) (shape B) = table)
    (hc : ∀ R ∈ table,
      anchorSearch n R.length (prefixFree n A B) (anchorPieces n R) = false) :
    ∀ T, A ∈ T → B ∈ T → ¬ IsIncomparableTiling n T := by
  intro T hA hB h
  obtain ⟨R,hR,he⟩ := tiling_residualTable h hA hB hne
  have hf := hc R (ht ▸ hR)
  have htrue : anchorSearch n R.length (prefixFree n A B) (anchorPieces n R) = true := by
    apply anchorSearch_complete n _ _ _ ((T.erase A).erase B)
    · intro C hC
      exact h.2.1 C (Finset.mem_of_mem_erase (Finset.mem_of_mem_erase hC))
    · exact (tiling_shape_injective h).mono (by
        intro C hC; exact Finset.mem_of_mem_erase (Finset.mem_of_mem_erase hC))
    · intro C hC D hD hne
      exact h.2.2.2.1 C (Finset.mem_of_mem_erase (Finset.mem_of_mem_erase hC))
        D (Finset.mem_of_mem_erase (Finset.mem_of_mem_erase hD)) hne
    · intro C hC
      obtain ⟨hCB,hC⟩ := Finset.mem_erase.mp hC
      obtain ⟨hCA,hC⟩ := Finset.mem_erase.mp hC
      apply mem_anchorPieces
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
    · intro k hk
      obtain ⟨hkn,ha,hb⟩ := prefixFree_bit (h.2.1 A hA) (h.2.1 B hB) (h.2.2.2.1 A hA B hB hne) hk
      obtain ⟨C,hC,hCp⟩ := h.2.2.2.2 (decodeCell n k) (decodeCell_inside hn hkn)
      have hc := (boxMask_bit n C k).mpr ⟨decodeCell n k,hCp,cellIndex_decode hn k⟩
      refine ⟨C,Finset.mem_erase.mpr ⟨?_,Finset.mem_erase.mpr ⟨?_,hC⟩⟩,hc⟩
      · intro e; subst C; simp [hb] at hc
      · intro e; subst C; simp [ha] at hc
  rw [hf] at htrue
  contradiction

#print axioms cellIndex_decode
#print axioms decodeCell_inside
#print axioms no_tiling_of_anchor_shapes
#print axioms prefixFree_bit
#print axioms no_tiling_of_anchor_prefix
end AstraMath.Incomparable
