# Exactly ten incomparable rectangles: every square from side 29, and none below

Entry in the AE Astra 6.3 math hackathon, December 2026. Author: Stijn Servaes, with Astra 6.3 and Claude.

Write-up: [`writeup.pdf`](writeup.pdf)

Video: [watch in the browser](https://ae-hackathons.github.io/ten-incomparable-rectangles/) (2:42, with captions; file
[`video/video.mp4`](video/video.mp4), subtitles [`video/video.srt`](video/video.srt))

An n x n square can be cut into exactly ten pairwise incomparable integer rectangles (no piece fits inside another,
sides parallel, quarter turns allowed) if and only if n >= 29, and I prove both directions in Lean 4 as
`AstraSquares.ten_tiles_exactly : TenTilesExactly`. For nine rectangles the answer is n >= 28: the squares of side 28
and up are a Lean theorem (`AstraSquares.nine_tiles_from_28`), and that no smaller square works rests on computation.

## What is proved in Lean, and what is not

Proved, and checked by the Lean kernel (Lean 4.37.1, Mathlib v4.37.1):

```lean
def TenTilesExactly : Prop :=
  ∀ n : ℕ, (∃ T : Finset Box, IsIncomparableTilingIn ![n, n, 1] T ∧ T.card = 10) ↔ 29 ≤ n

theorem ten_tiles_exactly : TenTilesExactly          -- lean/AstraSquares/TenExactly.lean

theorem nine_tiles_from_28 :                          -- lean/AstraSquares/Family.lean
    ∀ n : ℕ, 28 ≤ n → ∃ T : Finset Box, IsIncomparableTilingIn ![n,n,1] T ∧ T.card = 9
```

- A square is the container `![n, n, 1]` and its pieces are boxes of height one, with the definitions of the sibling
  cube entry (`lean/AstraMath/Incomparable/Defs.lean`, sha256 `be0d3874...`, byte-identical to the cube project's
  file). `IsIncomparableTilingIn` asks for at least two boxes with natural-number corners and positive sides, inside
  the container, pairwise disjoint, covering every unit cell, and pairwise incomparable; a box fits in another if some
  permutation of the axes makes every side at most the other's, which for flat boxes is the quarter-turn test
  (`ten_fits_flat_iff`, kernel-checked). The statements are in `lean/AstraSquares/ExactStatement.lean` (sha256
  `b6c7dbd7...`), `Statement.lean` and `TenStatement.lean`.
- `#print axioms ten_tiles_exactly` and `#print axioms nine_tiles_from_28` give `[propext, Classical.choice,
  Quot.sound]`. There is no `sorry` and no `native_decide`: the kernel runs the side-27 and side-28 searches itself
  with `decide +kernel`.
- How the "only if" half of the ten-piece theorem is proved: Lean proves that a computable list of candidate shape
  sets misses no tiling (`candidateCompleteness`), computes the list (empty below side 27, 7 sets at 27, 167 at 28),
  and rules out every set by an exhaustive packing search that the kernel evaluates: 42 modules for side 27 and 798
  for side 28 (17,977 search shards joined by checked lemmas). The list is empty below 27 because ten pairwise
  incomparable rectangles have total area at least 715 > 26 x 26 (Georgiou's Corollary 2).

Not proved in Lean:

- That nine rectangles cannot tile a square of side 27 or less. This rests on Georgiou's computation (no incomparable
  tiling of any square below 27; at 27 only eight-piece tilings) and on three exhaustive searches that agree with it:
  the cube entry's two programs (logs in `search/p01-nine-tiles/results/provenance/`) and the nine-piece referee's own
  search (`search/referee/run17_26.txt`, `run27.txt`).
- That restricting to corners on the integer grid loses nothing. For integer-sided rectangles this is a standard
  argument (Georgiou's Lemma 2), accepted by both blind statement reviewers; it is not formalised.
- The trusted base is the Lean 4.37.1 kernel and the compiled Mathlib library, which I did not rebuild.

| Pieces | Squares that can be cut | Lean |
|---|---|---|
| 7 | side 34 and up (Georgiou) | not attempted |
| 8 | side 27 and up (Georgiou) | not attempted |
| 9 | **side 28 and up** | side 28 and up proved; below 28 by computation |
| 10 | **side 29 and up** | both directions proved (`ten_tiles_exactly`) |

## How it was checked

1. **Finding the tilings.** A C search (written by Astra 6.3 for the cube entry, with a two-dimensional, exactly-k
   mode; `search/p01-nine-tiles/`) found the smallest squares: 28 for nine pieces and 29 for ten. Astra 6.3 found a
   nine-piece family whose pieces grow with the square; a Claude worker found a ten-piece family for every n from 34
   and single tilings for 29 to 33 (`search/p02-ten-tiles/`). Lean checks the families for every n symbolically and
   the single tilings by computation.
2. **Blind statement reviews** (`checks/statement-review/`): for each of the three Lean statements (nine pieces from
   28, ten pieces from 29, and the two-way statements), a fresh Astra 6.3 session and a fresh Claude session, each
   seeing only the problem text, `Defs.lean` and the statement file, returned MATCH. All six reviews matched.
3. **Adversarial referees** (`checks/referee/`, fresh Claude sessions told to break the result) attacked the nine- and
   ten-piece results with their own rebuilds, their own checks of the families, and their own exhaustive searches at
   27 and 28 (`search/referee/`). Verdict both times: not broken. A third referee attacked the two-way ten-piece
   theorem (`checks/referee/2026-12-22-referee-ten-exact.md`): it rebuilt all 869 modules from source in its own
   folder, replayed all 67,147 constants of the proof in a fresh environment, ran the independent nanoda type checker
   over 67,436 declarations (200 random search shards re-checked in full), read the completeness proof and the joining
   lemmas, and matched the candidate lists against a separate C program. Verdict: not broken.
4. **Four programs** find no ten-piece tiling at 27 or 28 (two written by the referees, one listing shape sets first),
   and three of them agree tiling by tiling at 28 on the 16 eight-piece and 48 nine-piece tilings
   (`search/p02-ten-tiles/results/n28-comparison.json`, `search/referee/ten/compare28.txt`).
5. **The final theorem, my checks:** `#print axioms ten_tiles_exactly` gives the three standard axioms
   (`checks/phaseB1/logs/AstraSquares.TenExactly.log`); `Defs.lean` and `ExactStatement.lean` have their reviewed
   hashes; no Lean file in `lean/` contains `sorry`, `admit`, an `axiom` declaration, `native_decide`, `bv_decide`,
   `ofReduceBool`, `implemented_by`, `extern` or `unsafe`; the `AstraMath` files are byte-identical to the cube
   project's (`lean/AstraMath.sha256`, `checks/phaseA/dependency-hashes.json`).
6. **Independent rebuild** (done 2026-12-22 11:35 Rio): `checks/rebuild/rebuild_ten.py` recompiled from source
   every one of the 869 modules in the import closure of `AstraSquares.TenExactly` into a fresh build folder, with
   only Mathlib's compiled library shared: all 869 compiled, and the statement and axioms printed from that build are
   the frozen statement and `[propext, Classical.choice, Quot.sound]` (`checks/rebuild/rebuild-ten-planner.jsonl`).

## Prior art

- G. Georgiou, "The smallest square tileable by pairwise incomparable integer rectangles",
  [arXiv:2609.19536](https://arxiv.org/abs/2609.19536). It settles exactly seven pieces (every side from 34) and
  exactly eight (every side from 27). Its first version (17 September 2026) showed single ten-piece tilings of the 29,
  30 and 31 squares, without claiming they were the smallest; version 2 (21 November 2026) lists nine or more pieces as
  open.
- Zixuan He, "Incomparable rectangle tilings with every prescribed number of pieces", Zenodo record
  [25040606](https://zenodo.org/records/25040606), about 10 December 2026, since deleted; its abstract survives on
  OpenAlex. It claims that for every k of at least 7 every large enough square has a k-piece tiling (from side 70 for
  nine pieces), with no exact threshold.
- The question is problem C5 of Croft, Falconer and Guy, *Unsolved Problems in Geometry* (1991); the 27 x 27 square
  with eight pieces goes back to Gardner (1979) and Knuth (TAOCP 7.2.2.1).

So large squares are not new; as far as I could find, the exact ranges for nine and ten pieces and the formal proof
are.

## How to rebuild

Lean (needs [elan](https://github.com/leanprover/elan); the project pins Lean 4.37.1 and Mathlib v4.37.1). Each module
needs at most about 5 GB of memory.

```sh
cd lean
lake exe cache get                  # Mathlib's compiled library
lake build AstraSquares.Audit       # nine pieces from 28 (minutes)
lake build AstraSquares.TenExactly  # the two-way ten-piece theorem: 869 modules, about 25 CPU-hours
cat > Check.lean <<'EOF'
import AstraSquares.TenExactly
import AstraSquares.Audit
#print AstraSquares.TenTilesExactly
#check @AstraSquares.ten_tiles_exactly
#print axioms AstraSquares.ten_tiles_exactly
#print axioms AstraSquares.nine_tiles_from_28
EOF
lake env lean Check.lean            # expect [propext, Classical.choice, Quot.sound] for both
```

My runs did not go through `lake build`: the Phase A and B1 runners (`search/phaseA/run_lean.py`,
`search/phaseB1/run_lean.py`, `campaign28.py`, `helper28.py`) compiled the modules one by one with `lean -o` under a
memory cap and logged each run (`checks/phaseA/lean-runs.jsonl`, `checks/phaseB1/lean-runs.jsonl`); they expect the
working repo's folder layout. Lake compiles the same modules. The side-28 shard plan is
`search/phaseB1/pack28-manifest.json` and `pack28-shards.csv`; `search/phaseB1/gen_pack.py` wrote the side-27 and
side-28 modules from it.

The C programs build with a plain C compiler, for example `clang -O3 search/referee/ten/setsearch.c -o setsearch`;
the reports next to each program give the commands that were run.

## What is where

| Path | What |
|---|---|
| `lean/` | the Lean project: statements, families, witnesses, candidate lists, side-27 and side-28 searches |
| `lean/AstraSquares/ExactStatement.lean` | the two-way statements `TenTilesExactly` and `NineTilesExactly` (only the first is proved) |
| `lean/AstraSquares/TenExactly.lean` | the final theorem `ten_tiles_exactly` |
| `lean/AstraSquares/Family.lean`, `Ten*.lean` | the nine-piece family; the ten-piece family and witnesses |
| `lean/AstraSquares/Exact/` | candidate completeness, candidate tables (`Cand/`), packing searches (`Pack27/`, `Pack28/`) |
| `lean/AstraMath/` | copies of the cube entry's definitions and search library; hashes in `lean/AstraMath.sha256` |
| `search/p01-nine-tiles/`, `search/p02-ten-tiles/` | the programs that found the tilings and families, with their reports and outputs |
| `search/referee/` | the referees' programs (`ten/setsearch.c`, `ten/sky2p.c`, `scripts/sky2.c`) and their outputs |
| `search/phaseA/`, `search/phaseB1/` | the C and Python tools of the Lean campaign: candidate and packing searches, generators, runners, shard plans |
| `checks/statement-review/` | the six blind statement reviews (`nine/`, `ten/`, `exact/`) and the files they saw |
| `checks/referee/` | the referee reports |
| `checks/planner-verification-ten.md` | my checks of the ten-piece positive half |
| `checks/plan-review/` | the plan for the two-way theorem and Astra 6.3's reviews of it |
| `checks/phaseA/`, `checks/phaseB1/` | phase reports, Lean run receipts, per-module compile logs, hash records |
| `checks/rebuild/` | my independent rebuild script and its receipts |
| `scripts/sync_from_working_repo.sh` | refreshes this repo from the working repo |

Some copied records (logs, receipts, run notes) contain absolute paths from the machine they ran on.

## How Astra 6.3 and Claude were used

- **Astra 6.3** (`gpt-6-astra` through Codex, high reasoning effort) wrote the C search that found the smallest
  squares, found and proved the nine-piece family, built and measured the planar Lean search that the ten-piece proof
  uses (encoding, controls, the bridge to the tiling definition), reviewed every plan before anything ran (its review
  of the plan for the two-way theorem found four high-severity problems, fixed before any compute), and was one blind
  reviewer of every statement.
- **Claude** (Claude Code) coordinated the work, found the ten-piece family and witnesses, proved candidate
  completeness, ran the side-28 computation, was the other blind reviewer and the referee, ran my checks, and
  assembled this repository.
- I chose the problem, approved each plan, and decided what counts as checked.
