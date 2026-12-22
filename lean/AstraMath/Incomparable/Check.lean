import AstraMath.Incomparable.Defs

namespace AstraMath.Incomparable

/-- The three outputs of a sorting network, in increasing order. -/
def sortedSides (B : Box) : Cell :=
  ![min (min B.a B.b) B.c,
    max (min B.a B.b) (min (max B.a B.b) B.c),
    max (max B.a B.b) B.c]

private theorem fits_iff_six (A B : Box) : Fits A B ↔
    (A.a ≤ B.a ∧ A.b ≤ B.b ∧ A.c ≤ B.c) ∨
    (A.a ≤ B.b ∧ A.b ≤ B.a ∧ A.c ≤ B.c) ∨
    (A.a ≤ B.c ∧ A.b ≤ B.b ∧ A.c ≤ B.a) ∨
    (A.a ≤ B.a ∧ A.b ≤ B.c ∧ A.c ≤ B.b) ∨
    (A.a ≤ B.b ∧ A.b ≤ B.c ∧ A.c ≤ B.a) ∨
    (A.a ≤ B.c ∧ A.b ≤ B.a ∧ A.c ≤ B.b) := by
  constructor
  · rintro ⟨σ, h⟩
    have h0 := h 0
    have h1 := h 1
    have h2 := h 2
    have h01 : σ 0 ≠ σ 1 := σ.injective.ne (by decide)
    have h02 : σ 0 ≠ σ 2 := σ.injective.ne (by decide)
    have h12 : σ 1 ≠ σ 2 := σ.injective.ne (by decide)
    have cases3 : ∀ i : Fin 3, i = 0 ∨ i = 1 ∨ i = 2 := by decide
    rcases cases3 (σ 0) with e0 | e0 | e0 <;>
      rcases cases3 (σ 1) with e1 | e1 | e1 <;>
      rcases cases3 (σ 2) with e2 | e2 | e2 <;>
      simp_all [Box.side]
  · intro h
    rcases h with h | h | h | h | h | h
    · exact ⟨Equiv.refl _, by intro i; fin_cases i <;> simp_all [Box.side]⟩
    · refine ⟨Equiv.swap 0 1, ?_⟩
      intro i
      fin_cases i <;> simp_all [Box.side, Equiv.swap_apply_def]
    · refine ⟨Equiv.swap 0 2, ?_⟩
      intro i
      fin_cases i <;> simp_all [Box.side, Equiv.swap_apply_def]
    · refine ⟨Equiv.swap 1 2, ?_⟩
      intro i
      fin_cases i <;> simp_all [Box.side, Equiv.swap_apply_def]
    · refine ⟨(Equiv.swap 1 2).trans (Equiv.swap 0 1), ?_⟩
      intro i
      fin_cases i <;> simp_all [Box.side, Equiv.swap_apply_def]
    · refine ⟨(Equiv.swap 0 1).trans (Equiv.swap 1 2), ?_⟩
      intro i
      fin_cases i <;> simp_all [Box.side, Equiv.swap_apply_def]

/-- Sorting is an implementation detail: it is equivalent to the permutation definition. -/
theorem fits_iff_sorted (A B : Box) :
    Fits A B ↔ ∀ i, sortedSides A i ≤ sortedSides B i := by
  rw [fits_iff_six]
  simp only [Fin.forall_fin_succ, sortedSides, Matrix.cons_val_zero,
    Matrix.cons_val_succ, Fin.forall_fin_zero,
    and_true]
  omega

/-- Three comparisons, with no permutation enumeration at evaluation time. -/
def fitsB (A B : Box) : Bool :=
  decide (sortedSides A 0 ≤ sortedSides B 0) &&
  decide (sortedSides A 1 ≤ sortedSides B 1) &&
  decide (sortedSides A 2 ≤ sortedSides B 2)

theorem fitsB_eq_true (A B : Box) : fitsB A B = true ↔ Fits A B := by
  rw [fits_iff_sorted]
  simp [fitsB, Fin.forall_fin_succ, and_assoc]

def incomparableB (A B : Box) : Bool := !fitsB A B && !fitsB B A

theorem incomparableB_eq_true (A B : Box) :
    incomparableB A B = true ↔ Incomparable A B := by
  simp only [incomparableB, Bool.and_eq_true, Bool.not_eq_true', Bool.eq_false_iff, ne_eq,
    fitsB_eq_true, Incomparable]

def insideB (d : Cell) (B : Box) : Bool :=
  decide (0 < B.a ∧ B.x + B.a ≤ d 0 ∧
    0 < B.b ∧ B.y + B.b ≤ d 1 ∧ 0 < B.c ∧ B.z + B.c ≤ d 2)

theorem insideB_eq_true (d : Cell) (B : Box) :
    insideB d B = true ↔ B.Inside d := by
  simp [insideB, Box.Inside, Box.side, Box.corner, Fin.forall_fin_succ, and_assoc]

def containsB (B : Box) (p : Cell) : Bool :=
  decide (B.x ≤ p 0 ∧ p 0 < B.x + B.a ∧
    B.y ≤ p 1 ∧ p 1 < B.y + B.b ∧ B.z ≤ p 2 ∧ p 2 < B.z + B.c)

theorem containsB_eq_true (B : Box) (p : Cell) :
    containsB B p = true ↔ B.Contains p := by
  simp [containsB, Box.Contains, Box.side, Box.corner, Fin.forall_fin_succ, and_assoc]

/-- Separation along any coordinate suffices for disjointness. -/
def separatedB (A B : Box) : Bool :=
  decide (A.x + A.a ≤ B.x ∨ B.x + B.a ≤ A.x ∨
    A.y + A.b ≤ B.y ∨ B.y + B.b ≤ A.y ∨
    A.z + A.c ≤ B.z ∨ B.z + B.c ≤ A.z)

theorem separatedB_sound {A B : Box} (h : separatedB A B = true) : A.Disjoint B := by
  simp only [separatedB, decide_eq_true_eq] at h
  intro p ⟨hA, hB⟩
  have hA0 := hA 0
  have hA1 := hA 1
  have hA2 := hA 2
  have hB0 := hB 0
  have hB1 := hB 1
  have hB2 := hB 2
  simp [Box.corner, Box.side] at hA0 hA1 hA2 hB0 hB1 hB2
  omega

/-- Check each unordered pair once; duplicate list entries are also checked. -/
def checkPairs (f : Box → Box → Bool) : List Box → Bool
  | [] => true
  | B :: L => L.all (f B) && checkPairs f L

theorem checkPairs_eq_true (f : Box → Box → Bool) (L : List Box) :
    checkPairs f L = true ↔ L.Pairwise (fun A B => f A B = true) := by
  induction L with
  | nil => simp [checkPairs]
  | cons B L ih => simp [checkPairs, ih]

/-- Coverage is scanned directly, short-circuiting on the first covering box.
No finite-set construction or proof-carrying enumeration is evaluated. -/
def coverCells (d : Cell) (L : List Box) : Bool :=
  (List.range (d 0)).all fun x =>
    (List.range (d 1)).all fun y =>
      (List.range (d 2)).all fun z => L.any fun B => containsB B ![x, y, z]

theorem coverCells_sound {d : Cell} {L : List Box} (h : coverCells d L = true) :
    ∀ p : Cell, (∀ i, p i < d i) → ∃ B ∈ L, B.Contains p := by
  simp only [coverCells, List.all_eq_true, List.mem_range, List.any_eq_true] at h
  intro p hp
  obtain ⟨B, hB, hcontains⟩ := h (p 0) (hp 0) (p 1) (hp 1) (p 2) (hp 2)
  have he : ![p 0, p 1, p 2] = p := by ext i; fin_cases i <;> rfl
  exact ⟨B, hB, containsB_eq_true B p |>.mp (he ▸ hcontains)⟩

/-- The coverage/disjointness component, also useful independently for benchmarks. -/
def checkCover (d : Cell) (L : List Box) : Bool :=
  L.all (insideB d) && checkPairs separatedB L && coverCells d L

def checkTilingIn (d : Cell) (L : List Box) : Bool :=
  decide (2 ≤ L.length) && checkPairs incomparableB L && checkCover d L

def checkTiling (n : ℕ) (L : List Box) : Bool :=
  checkTilingIn (fun _ => n) L

private theorem incomparable_irrefl (B : Box) : ¬ Incomparable B B := by
  intro h
  exact h.1 ⟨Equiv.refl _, fun _ => le_rfl⟩

private instance : Std.Symm Incomparable := ⟨fun _ _ h => h.symm⟩
private instance : Std.Symm Box.Disjoint :=
  ⟨fun _ _ h p hp => h p hp.symm⟩

theorem checkTilingIn_sound {d : Cell} {L : List Box}
    (h : checkTilingIn d L = true) : IsIncomparableTilingIn d L.toFinset ∧ L.Nodup := by
  simp only [checkTilingIn, checkCover, Bool.and_eq_true, decide_eq_true_eq,
    List.all_eq_true, checkPairs_eq_true] at h
  rcases h with ⟨⟨hlen, hinc⟩, ⟨⟨hinside, hsep⟩, hcover⟩⟩
  have hi : L.Pairwise Incomparable := hinc.imp (fun h => (incomparableB_eq_true _ _).mp h)
  have hn : L.Nodup := hi.imp fun {A B} (h : Incomparable A B) (he : A = B) =>
    incomparable_irrefl B (he ▸ h)
  have hd : L.Pairwise Box.Disjoint := hsep.imp separatedB_sound
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, hn⟩
  · simpa [List.toFinset_card_of_nodup hn] using hlen
  · intro B hB
    exact (insideB_eq_true d B).mp (hinside B (List.mem_toFinset.mp hB))
  · intro A hA B hB hne
    exact hi.forall (List.mem_toFinset.mp hA) (List.mem_toFinset.mp hB) hne
  · intro A hA B hB hne
    exact hd.forall (List.mem_toFinset.mp hA) (List.mem_toFinset.mp hB) hne
  · intro p hp
    obtain ⟨B, hB, hc⟩ := coverCells_sound hcover p hp
    exact ⟨B, List.mem_toFinset.mpr hB, hc⟩

theorem checkTiling_sound {n : ℕ} {L : List Box} (h : checkTiling n L = true) :
    IsIncomparableTiling n L.toFinset := (checkTilingIn_sound h).1

theorem checkTiling_nodup {n : ℕ} {L : List Box} (h : checkTiling n L = true) :
    L.Nodup := (checkTilingIn_sound h).2

#print axioms fits_iff_six
#print axioms fits_iff_sorted
#print axioms fitsB_eq_true
#print axioms incomparableB_eq_true
#print axioms insideB_eq_true
#print axioms containsB_eq_true
#print axioms separatedB_sound
#print axioms checkPairs_eq_true
#print axioms coverCells_sound
#print axioms incomparable_irrefl
#print axioms checkTilingIn_sound
#print axioms checkTiling_sound
#print axioms checkTiling_nodup

end AstraMath.Incomparable
