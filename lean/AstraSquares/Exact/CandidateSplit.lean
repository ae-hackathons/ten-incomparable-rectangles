import AstraSquares.Exact.Candidates
namespace AstraSquares.Exact
open AstraMath.Incomparable

/-! Checked sharding of the candidate enumeration: one enumeration step is the
list of first shapes passing every pruning test, followed by the sub-enumerations. -/

/-- First shapes `(s, l)` that pass the pruning tests of one `chooseCandidates` step. -/
def firstLevel (n : ℕ) (pl : Bool) (r smin lmax area : ℕ) : List (ℕ × ℕ) :=
  (List.range (n+1-smin)).flatMap fun ds =>
    let s := smin+ds
    (List.range (lmax+1-s)).flatMap fun dl =>
      let l := lmax-dl
      if s+2*r ≤ l ∧ (pl = false ∨ area+s*l+remainingLower s r ≤ n*n) ∧
          n*n ≤ area+s*l+remainingUpper n l r then [(s,l)] else []

theorem chooseCandidates_eq_firstLevel (n : ℕ) (pl : Bool) (r smin lmax area : ℕ) :
    chooseCandidates n pl (r+1) smin lmax area =
      (firstLevel n pl r smin lmax area).flatMap fun p =>
        (chooseCandidates n pl r (p.1+1) (p.2-1) (area+p.1*p.2)).map ((1,p.1,p.2) :: ·) := by
  rw [chooseCandidates, firstLevel, List.flatMap_assoc]
  congr 1
  funext ds
  dsimp only
  rw [List.flatMap_assoc]
  congr 1
  funext dl
  split_ifs <;> simp

/-- Checked join: the step equals the concatenation of the shard results. -/
theorem chooseCandidates_split {n : ℕ} {pl : Bool} {r smin lmax area : ℕ}
    (Q : List ((ℕ × ℕ) × List (List Shape)))
    (hP : firstLevel n pl r smin lmax area = Q.map Prod.fst)
    (hQ : ∀ q ∈ Q, chooseCandidates n pl r (q.1.1+1) (q.1.2-1) (area+q.1.1*q.1.2) = q.2) :
    chooseCandidates n pl (r+1) smin lmax area =
      Q.flatMap fun q => q.2.map ((1,q.1.1,q.1.2) :: ·) := by
  rw [chooseCandidates_eq_firstLevel, hP]
  clear hP
  induction Q with
  | nil => rfl
  | cons q Q ih =>
    simp only [List.map_cons, List.flatMap_cons]
    rw [hQ q (by simp), ih (fun q' hq' => hQ q' (by simp [hq']))]

#print axioms chooseCandidates_eq_firstLevel
#print axioms chooseCandidates_split
end AstraSquares.Exact
