import AstraSquares.Exact.TenNegative
import AstraSquares.Exact.Pack28.All

namespace AstraSquares
open AstraMath.Incomparable

/-! Final assembly. Compiles only after every side-28 module in
`AstraSquares/Exact/Pack28/` (167 Defs, 463 chunk modules, 167 Joins) and
`Pack28/All` have been built. -/

/-- For every n, the n × n square has a tiling by exactly ten pairwise incomparable
integer rectangles if and only if n ≥ 29. -/
theorem ten_tiles_exactly : TenTilesExactly :=
  Exact.ten_tiles_exactly_of_packing28 Exact.packing28_all

#print axioms ten_tiles_exactly
end AstraSquares
