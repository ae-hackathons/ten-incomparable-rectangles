# Research plan: p02-ten-tiles

*Status: `approved` (2026-12-21 02:45 Rio, Planner). Same method as p01-nine-tiles, whose plan was reviewed by Astra
(CONTESTED, amendments D1-D6 adopted); D1-D6 apply here unchanged with 9 replaced by 10 and 28 by 29. Logged in the
direction README.*

**Claim.** An n x n square has a tiling by exactly 10 pairwise incomparable integer rectangles iff n >= 29.

**Known.** n <= 26: no incomparable tiling at all (Georgiou Thm 1; three programs). n = 27: only the 8-tile set.
n = 28: only 8- and 9-tile tilings (complete enumeration by program 1 with symmetry reduction, 2026-12-20,
`../p01-nine-tiles/results/probe/`). n = 29, 30, 31: 10-tile tilings exist (Georgiou v1 section 3.4).

**Work.** (1) Negative half for n = 28: a second complete enumeration of the 28 x 28 square by a program independent
of program 1 (program 2, `../../incomparable-cube/pilots/p02-independent-recheck/src/recheck.c`, 2D mode, no symmetry
reduction), tallying piece counts; it must show no 10-tile tiling. (2) Positive half: the exactly-k search (count cap
only, D2) for k = 10 at n = 29..40; find a family with coordinates affine in n for every n >= N0 (D3), plus
kernel-checked witnesses for 29 <= n < N0. (3) Lean in `lean-squares/` (new file `AstraSquares/Ten.lean`, statement
`TenTilesFrom29 : ∀ n, 29 ≤ n → ∃ T, IsIncomparableTilingIn ![n, n, 1] T ∧ T.card = 10`), reusing the bridge lemmas;
kernel only; transitive axioms baseline; the frozen Defs.lean untouched. (4) Two blind statement reviews and the
referee before it counts.

**Cutoff.** If no family by Tuesday 2026-12-22 10:00 Rio: report the minimum (29) plus the sizes with Lean-checked
witnesses. **Budget:** Claude subagent; 1 core at background priority; Lean 1 process <= 8 GB; Astra only for the
final blind statement review.
