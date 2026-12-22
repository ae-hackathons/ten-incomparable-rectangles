import AstraSquares.Exact.Search

namespace AstraSquares.Exact
open AstraMath.Incomparable

/-- A completion requires no free cells and no unused shapes. Fuel exhaustion fails. -/
def witnessSearch (d : Cell) : ℕ → ℕ → List AnchorPiece → Option (List Box)
  | 0, free, P => if free = 0 ∧ P = [] then some [] else none
  | fuel+1, free, P =>
    if free = 0 then (if P = [] then some [] else none) else
      let k := free.trailingZeros
      let p := decodeCell d k
      P.findSome? fun C =>
        if p 0+C.a ≤ d 0 ∧ p 1+C.b ≤ d 1 ∧ p 2+C.c ≤ d 2 then
          let mask := C.origin <<< k
          if maskFits free mask then
            (witnessSearch d fuel (free ^^^ mask) (P.filter fun D => decide (D.tag ≠ C.tag))).map
              (⟨p 0,p 1,p 2,C.a,C.b,C.c⟩ :: ·)
          else none
        else none

def findPacking (n : ℕ) (R : List Shape) : Option (List Box) :=
  witnessSearch ![n,n,1] (productionFuel R) (2^(n*n)-1) (anchorPieces ![n,n,1] R)

/-- Independent frozen checkers validate a completed witness and its shape set. -/
def checkedWitness (n : ℕ) (R : List Shape) : Bool :=
  match findPacking n R with
  | none => false
  | some L => checkTilingIn ![n,n,1] L && decide (L.length = R.length) &&
      decide ((L.map shape).toFinset = R.toFinset)

theorem checkedWitness_sound {n : ℕ} {R : List Shape} (h : checkedWitness n R = true) :
    ∃ L, findPacking n R = some L ∧ IsIncomparableTilingIn ![n,n,1] L.toFinset ∧
      L.length = R.length ∧ (L.map shape).toFinset = R.toFinset := by
  cases he : findPacking n R with
  | none => simp [checkedWitness,he] at h
  | some L =>
    simp only [checkedWitness,he,Bool.and_eq_true,decide_eq_true_eq] at h
    exact ⟨L,rfl,(checkTilingIn_sound h.1.1).1,h.1.2,h.2⟩

#print axioms checkedWitness_sound
end AstraSquares.Exact
