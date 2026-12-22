# Pilot p02-ten-tiles

**Direction:** `incomparable-squares` · created 2026-12-21 · status: `done` (worker, 2026-12-21; blind
statement reviews and referee pending)

## Question this pilot answers

Is every square of side >= 29 tileable by exactly 10 pairwise incomparable rectangles (and is 29 the smallest)?

## What would count as signal

(From PLAN.md and p01's outcome rules.) An affine family covering every n >= N0 that builds in Lean with only
propext, Classical.choice and Quot.sound, Lean-checked witnesses for 29 <= n < N0, and a second complete
enumeration of 28 x 28 with no 10-tile tiling.

## What would make us stop

(From PLAN.md.) A 10-tile tiling at n = 28, or no family by Tuesday 2026-12-22 10:00 Rio (fallback: minimum 29
plus individually certified sizes).

## Setup

- Programs: program 2 (`src/recheck.c`, byte-identical copy of the independent cube recheck, 2D, no symmetry) for
  complete enumerations n = 1..30; program 1 (`src/incomp.c`, p01's copy with `--exactly-k`) for first-found
  10-tile searches; `src/gridsearch.c` (new) for stretchable families; `src/check.py` (new, literal cells and all
  six axis permutations) checks every emitted tiling.
- Compute: this Mac, every search under `taskpolicy -b nice -n 15` with a wall cap, one heavy process at a time;
  Lean via `src/build_lean.py` (one `lake build` per module, one Lean process at a time).
- Lean: new files `lean-squares/AstraSquares/{TenStatement,TenFamily,TenWitnesses,Ten,TenAudit}.lean`, importing
  only the frozen `Defs.lean`.

## Runs

| date | job id | config | result | notes |
|---|---|---|---|---|
| 2026-12-21 | `results/runs/p2-n28-complete` | program 2, 28x28, complete | 64 tilings: 16 (8 pieces), 48 (9 pieces), **0 (10 pieces)** | 81,769,862 nodes, 97.4 s; equals program 1's probe after orbit expansion |
| 2026-12-21 | `results/runs/p2-n{1..27}-complete` | program 2, complete | none for n <= 26; n = 27: 16 tilings, all 8 pieces | |
| 2026-12-21 | `results/runs/p2-n29-complete`, `p2-n30-complete` | program 2, complete | 29: 8 ten-tile; 30: 56 ten-tile | none stretchable |
| 2026-12-21 | `results/runs/first10-{29..36}` | program 1, `--exactly-k 10 --first`, 600 s cap | 29, 30 found (145 s, 324 s); 31..36 hit the 600 s cap (`results/first-found.json`) | timeouts are not evidence |
| 2026-12-21 | `results/runs/gridsearch-n33-*`, `gridsearch-n34-*` | stretchable-family enumeration | n0 = 33: 0; n0 = 34: 32 (one shape set) | validated: reproduces all 48 nine-tile tilings at 28 |
| 2026-12-21 | `results/family-instances/` | checker on family, n = 34..234 | 201/201 pass | |
| 2026-12-21 | `results/witnesses-29-33.jsonl` | witnesses n = 29..33 | all pass | 29, 30 from program 2; 31..33 by stretching |
| 2026-12-21 | `results/lean/` | `lake build` of the five modules; audit | all build; axioms exactly propext, Classical.choice, Quot.sound | `results/lean/audit.json` PASS |

## Result

Exactly n >= 29. Positive half in Lean: `AstraSquares.ten_tiles_from_29 : ∀ n, 29 ≤ n → ∃ T,
IsIncomparableTilingIn ![n, n, 1] T ∧ T.card = 10`, which proves `AstraSquares.TenTilesFrom29`. It uses the
affine family with t = n − 34 (sorted sides (1,34+t), (2,33+t), (3,29+t), (4,27+t), (5,26+t), (6,22+t),
(7,21+t), (8,20+t), (9,18+t), (10+t,13+t)) and explicit witnesses for n = 29..33. Negative half by computation:
program 2's complete 28 x 28 enumeration has no 10-tile tiling, and smaller squares have none either. Not
controlled: the negative half is not formalized; the blind statement reviews and the referee have not run.
Family formulas: `src/main.py`, `results/families-n34.jsonl`; picture: `results/family.svg`.

## Go / no-go

`go` for review: send `TenTilesFrom29` (in `lean-squares/AstraSquares/TenStatement.lean`) to the two blind
statement reviews and the referee, as in p01.
