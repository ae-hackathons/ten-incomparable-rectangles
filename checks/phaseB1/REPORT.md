# Phase B1 report: p03-exact-thresholds (ten tiles)

*Worker draft, 2026-12-21 11:30 UTC, saved by the Planner from the worker's hand-back (the harness blocked the
worker's own write). Planner notes at the end.*

## In plain words

**What we asked.** We already had a Lean proof that every square of side 29 or more can be cut into exactly ten rectangles, none of which fits inside another. The open half was the other direction: no smaller square can be cut that way. This phase was asked to make that half checkable by Lean, leaving out only the largest computation (side 28), which has its own go/no-go decision.

**What we found.** The general argument is now proved in Lean. Any such cutting of a square must use one of a short, computable list of shape sets, and Lean proves that this list never misses a possibility. Lean then confirmed that the list is empty for every square of side 26 or less, that it has 7 entries for side 27, and that none of those 7 can actually be packed into the square. So "no square of side 27 or less can be cut into ten such pieces" is now a finished Lean theorem. For side 28 Lean confirmed the list of 167 possible shape sets and ruled out one of them completely as a timing test.

**What it means.** The full "exactly when the side is at least 29" theorem now depends on one remaining computation: ruling out the other 166 shape sets at side 28. That work is already cut into about 18,000 small pieces, written out as Lean files, and measured. Lean handles it at a steady, predictable rate, about 24 processor-hours in total.

**What we do next.** When the side-9 run frees the machine and the latest-finish check allows it, the side-28 files are built (about 2.5 hours on 10 cores, about 12 hours on 2). The final theorem file then compiles without any further proof work.

![Lean processor time per file grows in a straight line with the amount of search it checks, and side 28 sits on the same line as side 27.](figures/cpu-vs-nodes.png)

*Each dot is one Lean file that checks part of the search. Across the axis is how much search the file checks; up the axis is how long Lean took. Orange: all 28 such files for side 27. Teal: the 3 trial files for side 28. They fall on one straight line, so the side-28 time can be predicted from its size.*

## TL;DR

- `AstraSquares.Exact.candidateCompleteness : CandidateCompleteness` is proved with no hypotheses, hence `rejectionBridge : RejectionBridge`. No pruning bound in `candidates` was weakened; `Candidates.lean` is unchanged.
- Candidate tables are kernel-checked: `candidates_10_eq_nil : ∀ n < 27, candidates n 10 = []`, `candidates_27_10 : candidates 27 10 = cand27` (7 sets), `candidates_28_10 : candidates 28 10 = cand28` (167 sets, 39 shards with checked joins, peak 4.051 GB).
- Side 27 is packed completely: all 7 sets give `packingSearch 27 R = false` (42 modules, 1,511,930 C nodes, 3,624 CPU s, peak 4.859 GB). They are assembled as `packing27_all`, giving `no_ten_tiles_27` and `no_ten_tiles_le_27 : ∀ n ≤ 27, ¬ ∃ T, IsIncomparableTilingIn ![n,n,1] T ∧ T.card = 10`.
- `ten_tiles_exactly_of_packing28 : (∀ R ∈ cand28, packingSearch 28 R = false) → AstraSquares.TenTilesExactly` compiles. The final file `AstraSquares/TenExactly.lean` (`ten_tiles_exactly : TenTilesExactly`) is written and will compile once the side-28 modules are built.
- Side-28 shard plan: 17,977 shards of at most 3,000 C nodes (median 2,365) under 5,051 split states, in 463 chunk modules of at most 100,000 nodes, plus 167 Defs and 167 Join modules. Measured 0.00226 CPU s per C node at plain nice 10 (elapsed/CPU 1.03), projecting 24.1 CPU-hours for all of side 28.
- Calibration: side-28 set 51 (158,110 nodes) is fully refuted (`p28s51_packing`), plus one 1,222-node shard of set 14.
- Every new theorem prints at most `propext`, `Classical.choice`, `Quot.sound`. No forbidden token in any new file. Frozen hashes unchanged. 72 Lean runs, 1.17 CPU-hours, never more than 2 concurrent, no watchdog stop.

## Plan version and scope

Built from `PLAN.md` sha256 `96e8816f5d28c7f748e69bb2c16bb5758c8a453ebab9b26c98211ea315f00de8` (status approved 2026-12-21 06:06 Rio, amendments E1 to E10). The authority is the direction decision-log line of 2026-12-21 07:13 approving Phase B1 for ten tiles: prove CandidateCompleteness, certify candidates for n ≤ 28, pack n = 27, with side-28 packing gated by E8. Before each submission the module was checked against that scope. For side 28, only five calibration modules and one join were run. There is no run README with a Runs table for this pilot; every submission is recorded in `lean-runs.jsonl` and summarized in the Results block below.

Limits applied:
- At most 2 concurrent Lean processes, enforced by two slot locks.
- Each run is `lean -M 5500` under `/usr/bin/nice -n 10`; every receipt shows nice 10.
- Watchdog at 6 GB process-tree memory and 600 s per module.
- Runner cutoff 2026-12-21 23:30 UTC.

The runner is a copy of the Phase A runner with the new cutoff, a `--wait` option for a free slot, and a `SLOTS = 2` constant. The worker started at 10:13 UTC; the last Lean run finished at 11:27:42 UTC.

## What is proved

All files are under `lean-squares/AstraSquares/`. Axioms are copied from the compile logs in `logs/`, including `logs/AstraSquares.Exact.PhaseB1Audit.log`.

| Theorem | File | `#print axioms` |
|---|---|---|
| `candidateCompleteness : CandidateCompleteness` | `Exact/CandidateComplete.lean` | propext, Classical.choice, Quot.sound |
| `rejectionBridge : RejectionBridge` | `Exact/CandidateComplete.lean` | propext, Classical.choice, Quot.sound |
| `chooseCandidates_split` (checked candidate join) | `Exact/CandidateSplit.lean` | propext, Quot.sound |
| `AnchorState.false_of_rangeFalse_len` (checked packing join) | `Exact/RangeSplit.lean` | propext, Classical.choice, Quot.sound |
| `candidates_10_eq_nil : ∀ n < 27, candidates n 10 = []` | `Exact/Cand/Small.lean` | propext |
| `candidates_27_10 : candidates 27 10 = cand27` | `Exact/Cand/C27.lean` | propext |
| `candidates_28_10 : candidates 28 10 = cand28` | `Exact/Cand/C28Join.lean` | propext, Quot.sound |
| `p27s1_packing` to `p27s7_packing : packingSearch 27 p27sKR = false` | `Exact/Pack27/S{K}Join.lean` | propext, Classical.choice, Quot.sound |
| `packing27_all : ∀ R ∈ cand27, packingSearch 27 R = false` | `Exact/Pack27/All.lean` | propext, Classical.choice, Quot.sound |
| `no_tiling_of_packing` | `Exact/TenNegative.lean` | propext, Classical.choice, Quot.sound |
| `no_ten_tiles_lt_27`, `no_ten_tiles_27`, `no_ten_tiles_le_27` | `Exact/TenNegative.lean` | propext, Classical.choice, Quot.sound |
| `no_ten_tiles_28_of_packing` | `Exact/TenNegative.lean` | propext, Classical.choice, Quot.sound |
| `ten_tiles_exactly_of_packing28` | `Exact/TenNegative.lean` | propext, Classical.choice, Quot.sound |
| `p28s51_packing : packingSearch 28 p28s51R = false` (calibration) | `Exact/Pack28/S51Join.lean` | propext, Classical.choice, Quot.sound |

`no_ten_tiles_le_27` is stated against the frozen predicate: `∀ n ≤ 27, ¬ ∃ T : Finset Box, IsIncomparableTilingIn ![n,n,1] T ∧ T.card = 10`. `ten_tiles_exactly_of_packing28` concludes exactly the frozen `AstraSquares.TenTilesExactly`, using `ten_tiles_from_29` for the positive direction. `PhaseB1Audit.lean` checks both with `example`.

### How the completeness proof goes

`CandidateComplete.lean` is about 270 lines and compiles in 5 s.

1. From a slab tiling with `T.card = k`, the shapes `T.image shape` are sorted by short side with `List.mergeSort`.
2. Each shape is `(1, min a b, max a b)` with sides at most n (`slab_shape`).
3. Distinct shapes are pairwise incomparable, so along the sorted list the short sides strictly increase and the long sides strictly decrease (`ShapeBefore`).
4. The areas sum to n·n. This uses a container-cell count generalised from the cube's `tiling_cells` and `tiling_volume` to any rectangular container (`tilingIn_cells`, `tilingIn_volume`).
5. The one-step recursions `remainingLower_succ` and `remainingUpper_succ`, with monotonicity lemmas, show that a sorted chain passes every test at every step: the room test, the lower remaining-area bound and the upper remaining-area bound (`room_of_chain`, `lower_le_area`, `area_le_upper`).
6. `mem_chooseCandidates` then places the list in `chooseCandidates` by induction, using Phase A's `chooseCandidates_mem_cons`.

No bound had to be weakened, so all Phase A counts and mutation results stand as recorded.

### How the sharded checks are joined

**Packing.** `RangeSplit.lean` addresses a child by its index in the kernel-computed `choices` list (`AnchorState.child`), so shard files carry no literal masks.
- A shard is `X.rangeFalse d fuel a b = true`: all children with index in `[a, b)` are refuted. It is proved by `decide +kernel`.
- A join proves `X.search d (fuel+1) = false` from three facts: `X.free ≠ 0`, `(X.choices d).length = m` (both `decide +kernel`), and adjacent ranges covering `[0, m)`.
- The root of each set is `⟨2^(n*n)-1, anchorPieces ![n,n,1] R⟩`, and `packingSearch n R` unfolds to its search at fuel 11.

**Candidates.** `CandidateSplit.lean` proves that one enumeration step equals `firstLevel` (the first shapes that pass every test) followed by the sub-enumerations. `chooseCandidates_split` joins the shard equalities into an equality with their concatenation, and a final `decide +kernel` compares that with the literal.

## What is certified (module runs)

Times include Lean start-up and imports (about 4.1 CPU s per module). CPU is user plus system time from `wait4` on the Lean child; GB is 10^9 bytes. Every module below exited 0 with no watchdog stop.

| Module | Elapsed s | CPU s | Peak RSS GB | Result |
|---|---|---|---|---|
| `Exact.RangeSplit` | 4.04 | 3.78 | 3.495 | PASS |
| `Exact.CandidateComplete` | 5.04 | 5.40 | 3.569 | PASS |
| `Exact.CandidateSplit` | 5.04 | 4.12 | 3.490 | PASS |
| `Exact.Cand.Small` | 5.05 | 4.49 | 3.558 | PASS |
| `Exact.Cand.C27` | 9.06 | 6.19 | 3.853 | PASS |
| `Exact.Cand.C28Lits` | 7.07 | 6.95 | 3.603 | PASS |
| `Exact.Cand.C28M00` | 17.13 | 14.88 | 3.917 | PASS |
| `Exact.Cand.C28M01` | 18.12 | 15.50 | 4.013 | PASS |
| `Exact.Cand.C28M02` | 15.12 | 14.13 | 3.955 | PASS |
| `Exact.Cand.C28M03` | 17.14 | 16.16 | 4.051 | PASS |
| `Exact.Cand.C28Join` | 5.05 | 4.60 | 3.498 | PASS |
| `ExactStatement` (frozen file, olean only) | 7.06 | 3.95 | 3.463 | PASS |
| `Exact.Pack27.All` | 4.04 | 3.41 | 3.470 | PASS |
| `Exact.TenNegative` | 4.04 | 3.41 | 3.483 | PASS |
| `Exact.PhaseB1Audit` | 4.03 | 3.33 | 3.469 | PASS |

The side-28 candidate table was sharded where Phase A's monolithic attempts hit the memory cap.
- A Python replica of `chooseCandidates` reproduces the counts 7, 167 and 971. It models the cost of a subtree as the number of (s, l) pairs it tests.
- The whole side-28 tree tests 192,003 pairs. Side 27 tests 9,957, and the (1,28) subtree that failed in Phase A tests 52,753.
- Subtrees above 12,000 pairs were split: 6 split nodes and 39 leaf equalities, the largest 10,252 pairs.
- The 167 C-generated sets and the Lean enumeration agree in content and order. The generators rely on this to map C set ids to Lean lists (`cand28-plan.json`).

## Side-27 result

None of the seven candidate sets packs.
- Each set was split at 3,000 C nodes by the C splitter (`splitsearch.c`). It reuses the Phase A candidate enumeration and adds a recursive splitter that visits children in Lean's order. Its node total reproduces Phase A's 1,511,930.
- Chunk theorems were grouped into modules of at most 60,000 nodes.
- One slot ran the queue from 10:27 to 11:27 UTC.

| Set | Shapes (short,long) | C nodes | Modules | Shards | Elapsed s | CPU s | Peak RSS GB | Result |
|---|---|---|---|---|---|---|---|---|
| 1 | 1,27 2,21 3,17 4,16 5,15 6,14 7,13 8,12 9,11 10,10 | 235,809 | 6 | 116 | 586.5 | 568.6 | 4.859 | PASS |
| 2 | 1,26 2,20 3,18 4,16 5,15 6,14 7,13 8,12 9,11 10,10 | 193,385 | 6 | 95 | 478.7 | 460.4 | 4.791 | PASS |
| 3 | 1,25 2,22 3,17 4,16 5,15 6,14 7,13 8,12 9,11 10,10 | 205,284 | 6 | 101 | 519.4 | 499.7 | 4.857 | PASS |
| 4 | 1,24 2,21 3,18 4,16 5,15 6,14 7,13 8,12 9,11 10,10 | 207,003 | 6 | 101 | 517.1 | 500.2 | 4.824 | PASS |
| 5 | 1,24 2,19 3,18 4,17 5,15 6,14 7,13 8,12 9,11 10,10 | 223,167 | 6 | 104 | 559.3 | 542.2 | 4.826 | PASS |
| 6 | 1,23 2,20 3,19 4,16 5,15 6,14 7,13 8,12 9,11 10,10 | 218,181 | 6 | 105 | 542.2 | 524.2 | 4.830 | PASS |
| 7 | 1,22 2,20 3,18 4,17 5,15 6,14 7,13 8,12 9,11 10,10 | 229,101 | 6 | 109 | 547.0 | 529.1 | 4.859 | PASS |
| total | | 1,511,930 | 42 | 731 | 3,750.1 | 3,624.4 | 4.859 | PASS |

Each set's six modules are its Defs, four chunk modules and its Join; per-module values are in `measurements.csv`. The resulting theorem is `no_ten_tiles_27`, and together with the empty candidate lists, `no_ten_tiles_le_27`.

## Side-28 shard plan (prepared, not run)

The C splitter at threshold 3,000 (`split-28-10-T3000.log`) reproduces Phase A's total of 36,471,606 nodes over 167 sets. It yields 5,051 split states and 65,263 leaf subtrees. Consecutive leaves of a split state are grouped into shards of at most 3,000 nodes. That is below the brief's ~4,000, because 3,000-node shards already peak at 4.86 to 4.89 GB against the 5.5 GB Lean cap.

| Quantity | Value |
|---|---|
| Candidate sets | 167 (smallest set 51: 158,110 nodes; largest set 46: 333,083 nodes) |
| Shards (chunk theorems) | 17,977; 36,466,555 C nodes; largest 3,000, median 2,365 |
| Split states (join theorems) | 5,051 (one node each) |
| Chunk modules | 463, at most 100,000 nodes each (largest `Pack28.S138M00`, 99,997 nodes; 314 modules at or above 90,000) |
| Defs and Join modules | 167 and 167 |
| Assembly | `Exact.Pack28.All` (`packing28_all`), then `AstraSquares.TenExactly` (`ten_tiles_exactly`) |
| Already built | `S14Defs`, `S14M02`, all four set-51 modules |

Where the plan lives:
- Every shard is listed with its module, set, state and index range in `pack28-shards.csv`.
- Modules and node counts are in `pack28-manifest.json`.
- The Lean files are generated in `lean-squares/AstraSquares/Exact/Pack28/` (798 files including `All.lean`).

`campaign28.py` builds everything in dependency order: Defs and joins first, then the longest chunk modules. It skips modules already built for their current source hash, and runs each module through `run_lean.py`, so it obeys the slot limit. `python3 campaign28.py --dry-run` now reports 801 modules, 8 already built, 793 to build, 36,307,242 C nodes to check. It has only been run in dry-run mode. Raising concurrency after side 9 means raising `SLOTS` in `run_lean.py`; that is the Planner's E8 call.

### Timing at plain nice 10 (task 5)

| Measurement | Side 27 (28 chunk modules) | Side 28 (3 calibration chunk modules) |
|---|---|---|
| C nodes | 1,511,732 | 159,313 |
| CPU s per C node, whole module | 0.002331 | 0.002332 |
| CPU s per C node, excluding 4.1 s import | 0.002255 | 0.002255 |
| Elapsed s per C node, whole module | 0.002405 | 0.002399 |
| Largest peak RSS GB | 4.859 | 4.891 |

The side-28 calibration modules were `S14M02` (1,222 nodes, 7.29 CPU s), `S51M01` (58,140 nodes, 140.37 CPU s) and `S51M00` (99,951 nodes, 223.93 CPU s). Side 9 (13 Lean workers at nice 5) was running throughout and the load average rose from about 32 to 58. Even so, elapsed time stayed within 3 percent of CPU time.

Projection for side 28 (`rates.json`):
- 24.1 CPU-hours for all 463 chunk modules plus 334 Defs and Joins; longest module about 230 s.
- Without contention, about 12.1 hours on 2 processes or 2.5 hours on 10.
- 159,313 nodes are already built, so about 24.0 CPU-hours remain.
- For the E8 latest-finish rule the Planner still needs to add one planner rebuild and one referee rebuild. Each is a full rebuild of sides 27 and 28, about 25 CPU-hours.

## What remains

1. The side-28 packing campaign, gated by E8: 165 sets and the rest of set 14, 793 modules, about 24 CPU-hours. Then `Exact.Pack28.All` and `AstraSquares/TenExactly.lean` compile without further proof work, giving `ten_tiles_exactly : TenTilesExactly`.
2. The outcome-2 checks on the finished theorem: `#print axioms ten_tiles_exactly`, a forbidden-token scan, frozen hashes, the planner rebuild and the referee rebuild.
3. A `lake build` replay. The new modules are built by the runner, not by `lake`, and `AstraSquares.lean` and `lakefile.toml` are unchanged. The replay needs the new modules imported from a root (for example `AstraSquares.TenExactly`) or listed in globs.
4. Nine tiles was not attempted; the Planner dropped it at 07:13.

## Failures, deviations and checks

- **Failed compiles.** Four development compiles failed and were fixed: `RangeSplit` (a `rw` pattern in `rangeFalse_append`); `CandidateComplete` (sum re-indexing, and tuple projections left unreduced for `omega`); `CandidateSplit`, twice (`let` bindings blocking `congr`, then an unneeded `dsimp`). All are in `lean-runs.jsonl`, with logs in `logs/`. No module was stopped by the memory or time watchdog.
- **Draft file.** A temporary `TenNegativeDraft.lean`, with side 27 as a hypothesis, was compiled to test the assembly before side 27 finished. It and its olean were then deleted; its run record remains.
- **Runner bug fixed.** `campaign28.py` crashed in its dry run on that deleted file's run record. It now skips records whose source file no longer exists.
- **No existing files edited.** All files are new. No Phase A file was edited (all 44 Phase A source hashes re-verified), nor any positive-half file, nor anything under `lean/`.
- **Frozen hashes:** `Defs.lean` `be0d3874c85540325b1c96535bdfaf4393ea71680406640b2f3f5908abb3ffb5`, `ExactStatement.lean` `b6c7dbd7abe3ea4a00db8c2d89f59262bad6eced18697d0a444a9696255349da`. The 855 new Lean files and 10 scripts are hashed in `source-hashes.json`.
- **Forbidden tokens.** All new Lean files scanned for `sorry`, `admit`, `axiom`, `native_decide`, `bv_decide`, `ofReduceBool`, `implemented_by`, `extern` and `unsafe`: no match. Kernel evaluation uses only `decide +kernel`.
- **Generators are untrusted.** The C splitter's child order is checked against a Python replica of the Lean search at every split state (child count equals the Lean `choices` length) and on sampled leaf subtrees. The kernel itself checks every `choices` length and every refutation.
- No commits, no network writes, no posts, no Codex. No foreign process was signalled or reniced.

## What surprised the worker

- **The speed.** Phase A measured about 0.041 to 0.049 elapsed seconds per node at an inherited nice 15. At plain nice 10 it is 0.0024, about 18 times faster. CPU per node is also lower: 0.00226, against Phase A's leaf estimate of 0.0043, which included more import overhead. Side 27 took one hour on one slot instead of the 23.5 worker-hours Phase A projected.
- **The completeness proof was short.** Every pruning test of the enumerator follows from three small facts about a sorted chain (room, lower bound, upper bound). Each is proved by induction with a one-step recursion for the bound.
- **What drives candidate-table memory.** Kernel memory for the candidate table is driven by (s, l) pair tests, not recursion states. 52,753 pair tests overflowed 5.5 GB in Phase A, while 10,252 stay at 4.05 GB.
- **Small shard files.** Index-addressed joins remove the literal 729-bit and 784-bit masks from shard files. The side-28 plan is therefore 798 small generated files, rather than files carrying hundreds of digits per piece.

## Results block

| Id (module or artefact) | What | Value |
|---|---|---|
| `Exact.CandidateComplete` | `candidateCompleteness`, `rejectionBridge` | proved; propext, Classical.choice, Quot.sound; 5.40 CPU s |
| `Exact.Cand.Small` | `candidates n 10 = []` for all n < 27 | proved; 4.49 CPU s, 3.558 GB |
| `Exact.Cand.C27` | `candidates 27 10 = cand27` | 7 sets; 6.19 CPU s, 3.853 GB |
| `Exact.Cand.C28Lits` to `C28Join` | `candidates 28 10 = cand28` | 167 sets; 39 shards, max 10,252 pair tests; 72.2 CPU s total; max 4.051 GB |
| `Exact.Pack27.S1..S7*` | side-27 packing, 7 sets | 42 modules; 1,511,930 C nodes; 731 shards; 3,750.1 s elapsed; 3,624.4 CPU s; max 4.859 GB; all PASS |
| `Exact.Pack27.All`, `Exact.TenNegative` | `packing27_all`, `no_ten_tiles_le_27`, `ten_tiles_exactly_of_packing28` | proved; propext, Classical.choice, Quot.sound |
| `Exact.Pack28.S51*` | calibration set 51 | 158,110 C nodes; `p28s51_packing` proved; 377.1 CPU s over 4 modules; max 4.891 GB |
| `Exact.Pack28.S14M02` | calibration shard | 1,222 C nodes; 7.29 CPU s; 4.062 GB |
| `rates.json` | CPU s per C node at nice 10, kernel only (side 27 / side 28) | 0.002255 / 0.002255 |
| `rates.json` | elapsed s per C node, whole module (side 27 / side 28) | 0.002405 / 0.002399 |
| `pack28-manifest.json` | side-28 plan | 167 sets; 36,471,606 C nodes; 17,977 shards (max 3,000, median 2,365); 5,051 split states; 463 chunk modules (max 99,997 nodes); 167 Defs; 167 Joins |
| `rates.json` | side-28 projection | 24.1 CPU-hours; longest module 230 s; 12.1 h on 2 processes; 2.5 h on 10 |
| `campaign28.py --dry-run` | side-28 work outstanding | 801 modules; 8 built; 793 to build; 36,307,242 C nodes |
| `lean-runs.jsonl` | Phase B1 compute | 72 Lean runs; 4 failed dev compiles; 0 watchdog stops; 1.17 CPU-hours; max RSS 4.891 GB; nice 10 throughout |

## Files

- **Lean:** `lean-squares/AstraSquares/Exact/{RangeSplit,CandidateComplete,CandidateSplit,TenNegative,PhaseB1Audit}.lean`; `Exact/Cand/` (8 files); `Exact/Pack27/` (43 files); `Exact/Pack28/` (798 files, generated, mostly unbuilt); `AstraSquares/TenExactly.lean` (final assembly, compiles after side 28).
- **Scripts in this directory:** `run_lean.py`, `lean_child.py`, `splitsearch.c`, `gen_pack.py`, `cand.py`, `gen_cand.py`, `gen_all.py`, `campaign28.py`, `summarize_b1.py`, `figure_rate.py`.
- **Data:** `lean-runs.jsonl`, `measurements.csv`, `rates.json`, `pack27-manifest.json`, `pack28-manifest.json`, `pack28-shards.csv`, `cand28-plan.json`, `source-hashes.json`, `split-27-10-T3000.log`, `split-28-10-T3000.log`, `logs/`, `figures/cpu-vs-nodes.png` (and `.svg`).

## Planner notes (2026-12-21 08:35 Rio)

- Verified independently with `lake env lean` on a scratch file importing `PhaseB1Audit`: the types of
  `candidateCompleteness`, `no_ten_tiles_le_27` and `ten_tiles_exactly_of_packing28` are as stated (the last concludes
  the frozen `AstraSquares.TenTilesExactly`), `#print axioms` gives propext, Classical.choice, Quot.sound for all four
  checked; frozen hashes intact; forbidden-token scan of `Exact/` and `TenExactly.lean` clean.
- E8 latest-finish check passes (decision log 08:35): side-28 campaign started on 2 processes; `run_lean.py` cutoff
  moved to 2026-12-22 22:00 UTC (the E8 gate). Concurrency is raised to 10 only after side 9 ends.
