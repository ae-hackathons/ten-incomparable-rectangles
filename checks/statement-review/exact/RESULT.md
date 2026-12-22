# Exact thresholds: statement review result (2026-12-21 06:07 Rio)

**Both blind reviewers: MATCH** for `AstraSquares.TenTilesExactly` and `AstraSquares.NineTilesExactly`
(`lean-squares/AstraSquares/ExactStatement.lean`, sha256 b6c7dbd7abe3ea4a00db8c2d89f59262bad6eced18697d0a444a9696255349da).

| reviewer | model | inputs | verdict | blocking findings |
|---|---|---|---|---|
| review-astra.md | gpt-6-astra (Codex, high) | problem.md, Defs.lean, ExactStatement.lean | MATCH | none (7 minor) |
| review-claude.md | Claude subagent | same three files | MATCH | none (8 minor) |

Claude #8 (module mapping) closed by the planner: `lean-squares/AstraMath/Incomparable/Defs.lean` has the frozen hash
be0d3874…, and `#print` of both statements (compiled in lean-squares, 06:03) shows
`AstraMath.Incomparable.IsIncomparableTilingIn ![n, n, 1] T` with `T.card = 10` / `9` and thresholds 29 / 28.

Both reviewers note that the "only if" direction relies on the standard reductions (axis-parallel, lattice corners),
which hold mathematically and are not formalised; the claims register (PLAN E9) says so.
