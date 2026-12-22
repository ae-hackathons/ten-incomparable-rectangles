import AstraSquares.Exact.Candidates
import AstraSquares.Exact.Search

namespace AstraSquares.Exact
open AstraMath.Incomparable

/-- Frozen end-to-end rejection contract. This definition asserts no theorem. -/
def RejectionBridge : Prop :=
  ∀ (n k : ℕ) (T : Finset Box),
    IsIncomparableTilingIn ![n,n,1] T → T.card = k →
    ∃ R ∈ candidates n k,
      R.toFinset = T.image shape ∧ R.length = k ∧ R.Nodup ∧
      packingSearch n R = true

end AstraSquares.Exact
