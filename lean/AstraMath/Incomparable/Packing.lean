import AstraMath.Incomparable.ShapeSearch

namespace AstraMath.Incomparable

/-- The six orientations, deliberately retaining duplicates. -/
def orientations (s : Shape) : List Shape :=
  let (a,b,c) := s
  [(a,b,c),(a,c,b),(b,a,c),(b,c,a),(c,a,b),(c,b,a)]

theorem sides_mem_orientations (B : Box) : (B.a,B.b,B.c) ∈ orientations (shape B) := by
  change (B.a,B.b,B.c) ∈ orientations
    (min (min B.a B.b) B.c,
     max (min B.a B.b) (min (max B.a B.b) B.c), max (max B.a B.b) B.c)
  simp only [min_def, max_def]
  split_ifs <;> first | omega | simp [orientations]

/-- Every integral placement of every orientation, with coordinate bounds built in. -/
def placements (n : ℕ) (R : List Shape) : List Box :=
  R.flatMap fun s => (orientations s).flatMap fun (a,b,c) =>
    (List.range (n+1-a)).flatMap fun x =>
      (List.range (n+1-b)).flatMap fun y =>
        (List.range (n+1-c)).map fun z => (⟨x,y,z,a,b,c⟩ : Box)

theorem mem_placements {n : ℕ} {R : List Shape} {B : Box}
    (hB : B.Inside (fun _ => n)) (hs : shape B ∈ R) : B ∈ placements n R := by
  have h0 := hB 0; have h1 := hB 1; have h2 := hB 2
  simp [Box.side, Box.corner] at h0 h1 h2
  apply List.mem_flatMap.mpr
  refine ⟨shape B,hs, List.mem_flatMap.mpr ⟨(B.a,B.b,B.c),sides_mem_orientations B,?_⟩⟩
  apply List.mem_flatMap.mpr
  refine ⟨B.x,List.mem_range.mpr (by omega), List.mem_flatMap.mpr ⟨B.y,List.mem_range.mpr (by omega),?_⟩⟩
  exact List.mem_map.mpr ⟨B.z,List.mem_range.mpr (by omega), by cases B; rfl⟩

theorem separatedB_complete {A B : Box} {n : ℕ}
    (ha : A.Inside (fun _ => n)) (hb : B.Inside (fun _ => n))
    (hd : A.Disjoint B) : separatedB A B = true := by
  simp only [separatedB, decide_eq_true_eq]
  by_contra h
  push_neg at h
  have a0 := ha 0; have a1 := ha 1; have a2 := ha 2
  have b0 := hb 0; have b1 := hb 1; have b2 := hb 2
  simp [Box.side, Box.corner] at a0 a1 a2 b0 b1 b2
  apply hd ![max A.x B.x,max A.y B.y,max A.z B.z]
  constructor <;> intro i <;> fin_cases i <;> simp [Box.Contains,Box.corner,Box.side] <;> omega

/-- Conservative exact-cover search: fuel exhaustion is UNKNOWN (`true`),
so only `false` certifies nonexistence. Candidate lists are narrowed by both
geometric separation and shape incomparability after each placement. -/
def coverSearch : ℕ → List Cell → List Box → Bool
  | _, [], _ => true
  | 0, _::_, _ => true
  | fuel+1, p::ps, P => P.any fun B =>
    containsB B p && coverSearch fuel
      (ps.filter fun q => !containsB B q)
      (P.filter fun C => separatedB B C && incomparableB B C)

/-- Any actual tiling makes the conservative search return true, even if the
probe list covers only part of the cube or the fuel is insufficient. -/
theorem coverSearch_complete (fuel : ℕ) (Q : List Cell) (P : List Box)
    {n : ℕ} (T : Finset Box)
    (hi : ∀ B ∈ T, B.Inside (fun _ => n))
    (hc : ∀ A ∈ T, ∀ B ∈ T, A ≠ B → Incomparable A B)
    (hd : ∀ A ∈ T, ∀ B ∈ T, A ≠ B → A.Disjoint B)
    (hp : ∀ B ∈ T, B ∈ P)
    (hq : ∀ p ∈ Q, ∃ B ∈ T, B.Contains p) : coverSearch fuel Q P = true := by
  induction fuel generalizing Q P T with
  | zero => cases Q <;> rfl
  | succ fuel ih =>
    cases Q with
    | nil => rfl
    | cons p ps =>
      obtain ⟨B,hB,hBp⟩ := hq p (by simp)
      simp only [coverSearch, List.any_eq_true, Bool.and_eq_true]
      refine ⟨B,hp B hB,(containsB_eq_true B p).mpr hBp,?_⟩
      apply ih _ _ (T.erase B)
      · intro C hC
        exact hi C (Finset.mem_of_mem_erase hC)
      · intro A hA C hC hne
        exact hc A (Finset.mem_of_mem_erase hA) C (Finset.mem_of_mem_erase hC) hne
      · intro A hA C hC hne
        exact hd A (Finset.mem_of_mem_erase hA) C (Finset.mem_of_mem_erase hC) hne
      · intro C hC
        obtain ⟨hne,hC⟩ := Finset.mem_erase.mp hC
        apply List.mem_filter.mpr
        refine ⟨hp C hC,?_⟩
        simp only [Bool.and_eq_true]
        exact ⟨separatedB_complete (hi B hB) (hi C hC) (hd B hB C hC hne.symm),
          (incomparableB_eq_true B C).mpr (hc B hB C hC hne.symm)⟩
      · intro q hq'
        obtain ⟨hqm,hqb⟩ := List.mem_filter.mp hq'
        obtain ⟨C,hC,hCq⟩ := hq q (by simp [hqm])
        refine ⟨C,Finset.mem_erase.mpr ⟨?_,hC⟩,hCq⟩
        intro he
        subst C
        simp [(containsB_eq_true B q).mpr hCq] at hqb

/-- Boundary corners first, then all lattice cells. Repeated probes are harmless. -/
def probes (n : ℕ) : List Cell :=
  ([0,n-1].flatMap fun x => [0,n-1].flatMap fun y =>
    [0,n-1].map fun z => (![x,y,z] : Cell)) ++
  ((List.range n).flatMap fun x => (List.range n).flatMap fun y =>
    (List.range n).map fun z => (![x,y,z] : Cell))

theorem probes_inside {n : ℕ} (hn : 0 < n) {p : Cell} (hp : p ∈ probes n) :
    ∀ i, p i < n := by
  simp only [probes,List.mem_append,List.mem_flatMap,List.mem_map] at hp
  rcases hp with h | h
  · obtain ⟨x,hx,y,hy,z,hz,rfl⟩ := h
    have hx' : x < n := by simp at hx; omega
    have hy' : y < n := by simp at hy; omega
    have hz' : z < n := by simp at hz; omega
    intro i
    fin_cases i <;> simp_all
  · obtain ⟨x,hx,y,hy,z,hz,rfl⟩ := h
    simp only [List.mem_range] at hx hy hz
    intro i
    fin_cases i <;> simp_all

/-- The central negative-certificate implication. The shape table must be
complete; this theorem obtains its covering entry from `tiling_shapeSets`. -/
theorem no_tiling_of_shape_packings {n : ℕ} (hn : 0 < n)
    (table : List (List Shape))
    (ht : shapeSets (allShapes n).length (allShapes n) (n^3) = table)
    (hcheck : ∀ R ∈ table, 2 ≤ R.toFinset.card →
      coverSearch R.length (probes n) (placements n R) = false) :
    ∀ T, ¬ IsIncomparableTiling n T := by
  intro T h
  obtain ⟨R,hR,he⟩ := tiling_shapeSets h
  have hcard := (tiling_shapes h).2.2.2
  rw [← he] at hcard
  have hf := hcheck R (ht ▸ hR) hcard
  have ht' := coverSearch_complete R.length (probes n) (placements n R) T
    h.2.1 h.2.2.1 h.2.2.2.1
    (fun B hB => mem_placements (h.2.1 B hB) (List.mem_toFinset.mp (he ▸ Finset.mem_image.mpr ⟨B,hB,rfl⟩)))
    (fun p hp => h.2.2.2.2 p (probes_inside hn hp))
  rw [hf] at ht'
  contradiction

#print axioms no_tiling_of_shape_packings
end AstraMath.Incomparable
