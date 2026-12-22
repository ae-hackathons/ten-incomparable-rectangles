# p02-ten-tiles: ten tiles, exactly n >= 29

*Written by the worker (Claude subagent `squares-ten`, 2026-12-21); saved here by the Planner because the harness
refused the subagent's own write of this file. Text unchanged except for formatting.*

**An n x n square has a tiling by exactly 10 pairwise incomparable integer rectangles iff n >= 29.**
- **n >= 29: proved in Lean.** `AstraSquares.ten_tiles_from_29` proves `AstraSquares.TenTilesFrom29` from an affine
  family for every n >= 34 and five kernel-checked witnesses for n = 29..33.
- **n <= 28: computation, not Lean.** Program 2 enumerates 28 x 28 completely and finds 64 tilings (16 with 8
  pieces, 48 with 9 pieces), none with 10. Its complete runs for n = 1..27 find no tiling for n <= 26 and only the 16
  eight-piece tilings at 27. Tilings are lattice tilings, as in Defs.

The blind statement reviews and the referee are still pending.

## Family (n >= 34), t = n - 34

| Tile | x | y | w | h | sorted |
|---|---|---|---|---|---|
| 1 | 0 | 0 | 34+t | 1 | (1, 34+t) |
| 2 | 0 | 1 | 2 | 33+t | (2, 33+t) |
| 3 | 2 | 5 | 3 | 29+t | (3, 29+t) |
| 4 | 2 | 1 | 27+t | 4 | (4, 27+t) |
| 5 | 29+t | 1 | 5 | 26+t | (5, 26+t) |
| 6 | 23+t | 5 | 6 | 22+t | (6, 22+t) |
| 7 | 13 | 27+t | 21+t | 7 | (7, 21+t) |
| 8 | 5 | 14 | 8 | 20+t | (8, 20+t) |
| 9 | 5 | 5 | 18+t | 9 | (9, 18+t) |
| 10 | 13 | 14 | 10+t | 13+t | (10+t, 13+t) |

Domain: all n >= 34, no residue classes. Incomparability: the constant short sides 1..9 strictly increase while their
long sides 34, 33, 29, 27, 26, 22, 21, 20, 18 (+t) strictly decrease; the centre tile has the largest short side and the
smallest long side (13 < 18). Coverage: six vertical strips with edges at 0, 2, 5, 13, 23+t, 29+t, 34+t, each filled by
tiles stacked vertically. Checks: `src/consistency.py` (formulas identical in `src/main.py`,
`results/families-n34.jsonl` and the Lean source); `src/check.py` (paints every cell, tries all 6 axis permutations)
passes n = 34..234 (201 instances); picture `results/family.svg`.

## Witnesses (n = 29..33; `results/witnesses-29-33.jsonl`)

n = 29 and 30 from program 2's complete runs (identical to program 1's first finds). n = 31, 32, 33 each from a
one-step stretch of a tiling one size smaller (duplicate one cell column and one cell row, then re-check
incomparability). Each witness is the lexicographically smallest tiling at its level; the levels hold 8, 56, 24, 40
and 24 tilings; all 152 pass the checker.

## How the family was found

For a family with side n0 + t and every coordinate affine in t: every side has an integer slope >= 0; each row has
exactly one tile that grows in width and each column exactly one that grows in height; exactly one tile (the centre)
grows both ways (the t^2 coefficient of the area is 1); incomparability for large t forces every other tile to grow
along its long side only, and the centre to have the strictly largest short side and the strictly smallest long side.
Comparing t-coefficients of the area: (sum of the 9 constant short sides) + (both sides of the centre at t = 0) =
2 n0, so n0 >= (45 + 20)/2, i.e. n0 >= 33 (the nine-tile family meets the same bound exactly: 36 + 20 = 56 = 2 x 28).
`src/gridsearch.c` enumerates such grids exactly; validated at n0 = 28 with nine tiles (reproduces program 2's 48
nine-tile tilings). n0 = 33, profile (10,11; 1..9): complete, 2,173,444,992 grids, 0 families. n0 = 34: profile
(10,13; 1..9) gives 32 families (4 dihedral orbits, one shape set); profiles (11,12), (11,11) give 0. This analysis
only guided the search; families where n grows by 2 or more per step were not explored.

## Lean (all new files in `lean-squares/AstraSquares/`)

`TenStatement.lean`; `TenFamily.lean` (`ten_fits_flat_iff`, `tenFamily_{covers,card,inside,incomparable,disjoint,
is_tiling}` for symbolic t); `TenWitnesses.lean` (`tenWitness29..33` with `_card` and `_is_tiling`); `Ten.lean`
(`ten_tiles_from_29`, `tenTilesFrom29_proved`); `TenAudit.lean`. They import only `AstraMath.Incomparable.Defs` and
each other; built one module at a time (46-100 s each, sampled peak <= 4.9 GB). Statement with full names:

```
def AstraSquares.TenTilesFrom29 : Prop :=
∀ (n : ℕ), 29 ≤ n →
  ∃ (T : Finset AstraMath.Incomparable.Box), AstraMath.Incomparable.IsIncomparableTilingIn ![n, n, 1] T ∧ T.card = 10
```

Axioms: `ten_tiles_from_29` and `tenTilesFrom29_proved` depend on [propext, Classical.choice, Quot.sound]; all 19
inventories in `results/lean/TenAudit.log` the same. `src/audit_lean.py` passes (Defs hash, source hashes vs build
records, imports, no sorry/admit/native_decide/bv_decide/ofReduceBool/axiom).

## Negative half (program 2, `src/recheck.c`, byte-identical copy)

| n | nodes | s | tilings by piece count |
|---|---|---|---|
| 1..26 | <= 26,315,790 | <= 34.1 | none |
| 27 | 46,849,954 | 52.9 | 8: 16 |
| **28** | **81,769,862** | **97.4** | **8: 16, 9: 48, 10: 0** |
| 29 | 143,805,018 | 178.5 | 8: 16, 9: 64, 10: 8 |
| 30 | 248,404,359 | 317.2 | 8: 48, 9: 48, 10: 56 |

All 320 reported tilings pass `check.py`. At n = 28, program 1's complete probe, expanded under the 8 symmetries,
gives identical sets for 8 and 9 pieces (`results/n28-comparison.json`). Agrees with Georgiou (arXiv 2609.19536)
Theorem 1 and the uniqueness result at 27.

## Results block

| job / artefact | result |
|---|---|
| runs/p2-n28-complete | 81,769,862 nodes, 97.4 s; 16 (8 pieces) + 48 (9 pieces); 0 with 10 |
| n28-comparison.json | identical to program 1 (orbit-expanded) |
| runs/p2-n{1..26}-complete | 0 tilings |
| runs/p2-n27-complete | 16 tilings, all 8 pieces |
| runs/p2-n29-complete | 8: 16, 9: 64, 10: 8 |
| runs/p2-n30-complete | 8: 48, 9: 48, 10: 56 |
| runs/first10-29 / -30 | found (145.3 s / 324.4 s) |
| runs/first10-31..36 | 600 s cap hit, none found (not evidence) |
| validation/grid-n28-k9, ss1/ss2 | 48 = program 2's nine-tile set |
| runs/gridsearch-n33-* | complete, 0 families |
| runs/gridsearch-n34-c10x13-* | complete, 32 families |
| family-instances/metrics.json | 201/201 pass (n = 34..234) |
| witnesses-29-33.summary.json | all pass |
| consistency.json | pass |
| lean/*.meta.json | all builds status 0 |
| lean/audit.json | 19 inventories = baseline |

## Not done

Blind statement reviews and the referee; the negative half in Lean; 34 is this family's base, not a proven minimum
for families in general.

## Update 2026-12-21 05:56 Rio: reviews, referee, prior art (Planner)

- Blind statement reviews: Astra 6.3 MATCH, Claude MATCH (`statement-review/RESULT.md`).
- Adversarial referee: **NOT BROKEN** (`../../referee/2026-12-21-referee-ten-tiles.md`). Independent recompile; own
  family check for 972 values of n up to 123,456; a third program (sky2p, 13.46e9 nodes) gives exactly 16 eight-tile and
  48 nine-tile tilings of 28 x 28, tiling by tiling the same as program 2; a fourth, set-first program finds 0
  ten-tile tilings at n = 27 (7 candidate tile sets) and n = 28 (167 sets) and reproduces 8 and 56 ten-tile tilings at
  n = 29 and 30.
- Area bound (referee finding 5): ten pairwise incomparable rectangles have area at least
  sum_{i=1..10} i(20 - i) = 715 > 26^2, so n <= 26 needs no search for k = 10.
- **Prior art this report omitted:** Georgiou arXiv 2609.19536 **v1** (17 Sep 2026), section 3.4 and Figure 2, showed
  single ten-tile tilings of the 29, 30 and 31 squares (not claimed minimal); v2 drops the figures and lists k >= 9 as
  open. Existence at 29 is therefore not new; the exact answer (every n >= 29, none at 28) is. Z. He (Zenodo
  25040606, deleted) reportedly claims all large n for every k >= 7, with no N(10) found.
- Scope: quarter turns only. With free rotation the family breaks for n >= 85 (the 1 x (34+t) strip at 45 degrees fits
  in the (10+t) x (13+t) centre tile).
