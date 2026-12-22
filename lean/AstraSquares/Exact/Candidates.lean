import AstraMath.Incomparable.Shapes

namespace AstraSquares.Exact
open AstraMath.Incomparable

/-- Bounds from setsearch.c. All subtractions occur under the room test. -/
def remainingLower (s r : ℕ) : ℕ :=
  ((List.range r).map fun j => (s+j+1)*(s+r+(r-(j+1)))).sum

def remainingUpper (n l r : ℕ) : ℕ :=
  ((List.range r).map fun j => min n (min (l-r-(r-(j+1))) (l-(j+1))) * (l-(j+1))).sum

/-- Ordered short sides increase; long sides decrease. The terminal check is exact. -/
def chooseCandidates (n : ℕ) (pruneLower : Bool) : ℕ → ℕ → ℕ → ℕ → List (List Shape)
  | 0, _, _, area => if area = n*n then [[]] else []
  | r+1, smin, lmax, area =>
    (List.range (n+1-smin)).flatMap fun ds =>
      let s := smin+ds
      (List.range (lmax+1-s)).flatMap fun dl =>
        let l := lmax-dl
        if s+2*r ≤ l ∧ (pruneLower = false ∨ area+s*l+remainingLower s r ≤ n*n) ∧
            n*n ≤ area+s*l+remainingUpper n l r then
          (chooseCandidates n pruneLower r (s+1) (l-1) (area+s*l)).map ((1,s,l) :: ·)
        else []

def candidates (n k : ℕ) : List (List Shape) := chooseCandidates n true k 1 n 0

/-- Count visited recursive states, including states later rejected by exact area. -/
def candidateWork (n : ℕ) (pruneLower : Bool) : ℕ → ℕ → ℕ → ℕ → ℕ
  | 0, _, _, _ => 1
  | r+1, smin, lmax, area =>
    1 + ((List.range (n+1-smin)).map fun ds =>
      let s := smin+ds
      ((List.range (lmax+1-s)).map fun dl =>
        let l := lmax-dl
        if s+2*r ≤ l ∧ (pruneLower = false ∨ area+s*l+remainingLower s r ≤ n*n) ∧
            n*n ≤ area+s*l+remainingUpper n l r then
          candidateWork n pruneLower r (s+1) (l-1) (area+s*l)
        else 0).sum).sum

end AstraSquares.Exact
