# Phase A report: p03-exact-thresholds

Phase A is complete with feasibility blockers. All eleven candidate counts match, both genuine positive completions pass the frozen checkers by `decide +kernel`, both mutation controls behave as required, and the two selected negative packing shards are checked. The nine-tile shard required splitting and a checked join. Candidate generation at side 28 exceeds the configured memory cap even after fixing its first shape. The general candidate-completeness theorem remains unproved. No full packing campaign was started, and no exact-threshold or whole-side nonexistence theorem is claimed.

This worker started at 2026-12-21 09:07:40 UTC and finished at 2026-12-21 10:11:13 UTC, before its 12:07:40 UTC cutoff. Latest observed weekly usage is 39.0%, below the 41% stop threshold. There were no commits, network writes or posts. The cube source tree and the shared cube build were not edited. No foreign process was signalled or reniced. Both Phase A worker-slot locks are free at completion.

## Built files and hashes

The 34 retained files under `lean-squares/AstraSquares/Exact/` all compiled successfully. The final `PhaseAAudit` imports the required results and reports only `propext`, `Classical.choice`, and `Quot.sound`. The active sources contain no forbidden proof mechanism and have no missing local imports. [source-hashes.json](source-hashes.json) lists every retained Exact source and its SHA256, together with the runner, generators, C copies, configuration and witness source.

`Encoding.lean` ports mask semantics, injectivity, containment, bounds and disjointness to `cellIndex d p = p 0 * d 1 * d 2 + p 1 * d 2 + p 2`. `Search.lean` proves the rectangular `corner_first`, mask-shift and residual `anchorSearch_complete` lemmas. Planar orientations use only `(a,b,1)` and `(b,a,1)`. `productionFuel R = R.length + 1`, with a proved strict length bound. The side-28 container uses 784 bits. `HighestCell` checks index 783, its one-cell mask and a genuine completion at that index.

`Candidates.lean` implements the strict short-side increase, strict long-side decrease, room test, lower remaining-area bound and upper remaining-area bound from `setsearch.c`. It retains an exact terminal area check. `Witness.lean` returns an actual list of boxes only after complete coverage with no unused pieces; its output is checked by the unchanged `checkTilingIn`, including containment, pairwise incomparability, separation and `coverCells`. `checkedWitness_sound` connects that check to the frozen tiling predicate. `Split.lean` provides the checked child-to-parent rule.

`PackingBridge.lean` proves `packingSearch_of_tiling`, discharging all packing-side hypotheses for slab tilings with their exact shape set. It also proves `rejectionBridge_of_candidates`, conditional only on the explicitly defined, still-unproved `CandidateCompleteness` proposition. `CandidateMembership.lean` certifies individual enumeration paths. `WitnessBridge.lean` proves the complete interface instance for each frozen witness at sides 29 through 33, including actual candidate membership, exact shape image, length ten and no duplicates.

The twelve cube dependencies, including transitive dependencies, were copied or verified byte-identically and explicitly listed in `lean-squares/lakefile.toml`. Every original/copy comparison and SHA256 is in [dependency-hashes.json](dependency-hashes.json). The frozen values remain:

- `Defs.lean`: `be0d3874c85540325b1c96535bdfaf4393ea71680406640b2f3f5908abb3ffb5`.
- `ExactStatement.lean`: `b6c7dbd7abe3ea4a00db8c2d89f59262bad6eced18697d0a444a9696255349da`.

Failed and unused experimental sources were moved out of the active Lean library. [archived-source-hashes.json](archived-source-hashes.json) maps their original paths to preserved copies and hashes. These archived sources are not certified results. `generate_probes.py` can regenerate optional experiments as well as the successful probes; it is not an instruction to compile every generated module.

## Candidate counts and generation cost

Command from the repository root: `python3 directions/incomparable-squares/pilots/p03-exact-thresholds/results/phaseA/run_lean.py AstraSquares.Exact.Counts`. The `#eval` comparisons all returned `true`. These are untrusted evaluation checks, not a completeness proof. The raw output is [AstraSquares.Exact.Counts.log](AstraSquares.Exact.Counts.log), with structured values in [candidate-counts.json](candidate-counts.json).

| n | k | Count | Comparison |
|---|---|---|---|
| 27 | 10 | 7 | PASS |
| 28 | 10 | 167 | PASS |
| 29 | 10 | 971 | PASS |
| 22 | 9 | 0 | PASS |
| 23 | 9 | 2 | PASS |
| 24 | 9 | 50 | PASS |
| 25 | 9 | 257 | PASS |
| 26 | 9 | 956 | PASS |
| 27 | 9 | 3,023 | PASS |
| 28 | 9 | 8,677 | PASS |
| 27 | 8 | 20,819 | PASS |

The separate kernel theorem `candidate_count_27` proves `(candidates 27 10).length = 7`. The literal benchmarks merely elaborate C-generated lists; they do not prove equality to the enumerator. Times below include import and elaboration overhead. CPU is user plus system time, and GB means 1,000,000,000 bytes.

| Module | Elapsed seconds | CPU seconds | Peak RSS GB | Result |
|---|---|---|---|---|
| `CandidateKernel27` | 68.72 | 6.903 | 3.838 | PASS |
| `LiteralTable27` | 40.43 | 4.668 | 3.457 | PASS |
| `CandidateKernel28` | 182.64 | 18.819 | 5.768 | memory cap; not checked |
| `Candidate28L28` | 269.83 | 19.267 | 5.769 | memory cap; not checked |
| `LiteralTable28` | 59.06 | 5.683 | 3.504 | PASS |

The side-28 monolithic count and the first-shape `(1,28)` suffix count both hit Lean's `-M 5500` limit. A separate attempt to normalize the first enumeration layer, `CandidateExpand28`, failed at the simplifier step limit after 315.00 seconds. It supplied no theorem. Deeper candidate sharding or a more efficient, proved enumeration interface is still needed. C visits 109 candidate-recursion states at side 27 and 4,339 at side 28, before packing starts.

## Controls and mutations

For any module named below, the exact command is `python3 directions/incomparable-squares/pilots/p03-exact-thresholds/results/phaseA/run_lean.py AstraSquares.Exact.MODULE`, replacing `MODULE` with its table name. Full invocations and receipts are in [lean-runs.jsonl](lean-runs.jsonl).

| Module | Elapsed seconds | CPU seconds | Peak RSS GB | Result |
|---|---|---|---|---|
| `Positive29` | 164.05 | 18.071 | 5.281 | PASS |
| `Positive27` | 62.54 | 5.744 | 3.632 | PASS |
| `Impossible` | 52.77 | 4.844 | 3.459 | PASS |
| `ControlSource` | 51.90 | 4.929 | 3.464 | PASS |
| `MutationNonempty` | 46.30 | 5.365 | 3.545 | PASS |
| `MutationRestrictive` | 60.17 | 5.509 | 3.468 | PASS |
| `WitnessBridge` | 45.87 | 5.387 | 3.487 | PASS |
| `PhaseAAudit` | 42.93 | 4.756 | 3.451 | PASS |

`Positive29` proves `checkedWitness 29 control29 = true` by `decide +kernel`. The search recovered the exact ten boxes in `tenWitness29`. `ControlSource` kernel-checks equality of the input shape set with `tenWitness29.image shape`. `Positive27` proves the corresponding checked completion for the eight-tile set obtained from `setsearch 27 27 8 1`. That planar set is `(1,27), (3,23), (4,21), (5,19), (6,18), (7,17), (8,16), (9,11)`. Actual Lean-returned boxes are preserved in [AstraSquares.Exact.ControlEval.log](AstraSquares.Exact.ControlEval.log), and [control-shapes.json](control-shapes.json) records both shape lists. These controls evaluate the witness-returning search itself inside the kernel check. They do not merely check a supplied literal or accept conservative fuel exhaustion.

`Impossible` kernel-checks that the 2 by 2 container with the single shape `(1,1,3)` returns `false`, and that the witness search returns `none`.

The over-restrictive mutation deletes the known valid side-29 candidate. `MutationRestrictive` outputs `(true, false, 971, 970)`: original membership, mutated membership, original count and mutated count. The expected membership and count therefore fail under the mutation. The original candidate's validity and membership also have the independent kernel-checked `witness29_bridge` instance.

The pruning mutation at `n = 11, k = 3` is checked by `MutationNonempty`: the entire candidate list is unchanged, its length is five, and recursive work increases from 39 to 272 states. Both list equality and strict work increase are proved by `decide +kernel`. An earlier empty-output case at `n = 7, k = 3` also passed, with work 5 to 15. The stronger nonempty case is the reported control.

The larger Lean mutation evaluation at `n = 27, k = 10` did not complete before the watchdog stopped it at 601.06 seconds including termination. It is not reported as a passing Lean test. The candidate-only C mutation harness independently retains seven candidates and increases work from 109 to 5,911,356; its tiling-count field is unused because packing is disabled in that harness. See [c-mutation-work.log](c-mutation-work.log).

## Selected sets and negative probes

The instrumented [setsearch.c](setsearch.c) prints each set's tile nodes and selected first-placement counts. Reproduction starts with `clang -O3 directions/incomparable-squares/pilots/p03-exact-thresholds/results/phaseA/setsearch.c -o /private/tmp/p03-phaseA-setsearch`, followed by `/private/tmp/p03-phaseA-setsearch 28 28 10 0`, `27 27 9 0`, or `27 27 8 1` as appropriate, under `nice -n 10`. The saved [c-summary.json](c-summary.json) and `c-branches-*.log` contain the full measurements.

The hardest side-28 ten-tile set is C set 46, with 333,083 nodes: `(1,28), (2,22), (3,18), (4,17), (5,16), (6,15), (7,14), (8,13), (9,12), (10,11)`. Its checked first-placement shard places a 2 by 22 rectangle at the origin and contains 3,448 nodes. It is a shard of the hardest set, not the hardest first-placement shard of that set.

The hardest side-27 nine-tile set is C set 418, with 104,459 nodes: `(1,27), (2,26), (3,20), (4,19), (5,18), (6,17), (7,16), (8,15), (9,10)`. Its selected 1 by 27 first placement gives the largest first-placement shard, 16,309 nodes. The monolithic attempt exceeded the memory cap. Sixteen checked child branches were batched into five modules, covering 16,308 child nodes, and `probe27_joined` checks the remaining parent step. Lean's x-major ordering corresponds to the C skyline ordering after exchanging the planar axes; the matched branch counters agree exactly.

| Module | n, k, set | C nodes | Elapsed seconds | CPU seconds | Peak RSS GB | Result |
|---|---|---|---|---|---|---|
| `Probe28Defs` | 28, 10, set 46 | setup | 50.01 | 4.838 | 3.458 | PASS |
| `Probe28` | 28, 10, set 46 | 3,448 | 142.98 | 15.017 | 4.919 | PASS |
| `Probe27Defs` | 27, 9, set 418 | setup | 57.81 | 4.871 | 3.458 | PASS |
| `Probe27` | 27, 9, set 418 | 16,309 planned | 183.11 | 21.266 | 5.769 | memory cap; not checked |
| `Probe27Batch0` | 27, 9, set 418 | 3,224 | 154.32 | 14.008 | 4.597 | PASS |
| `Probe27Batch1` | 27, 9, set 418 | 2,560 | 130.39 | 12.154 | 4.345 | PASS |
| `Probe27Batch2` | 27, 9, set 418 | 3,954 | 140.97 | 15.595 | 4.187 | PASS |
| `Probe27Batch3` | 27, 9, set 418 | 3,742 | 192.35 | 15.028 | 4.083 | PASS |
| `Probe27Batch4` | 27, 9, set 418 | 2,828 | 187.02 | 13.256 | 3.912 | PASS |
| `Probe27Join` | 27, 9, set 418 | 1 parent | 71.11 | 5.109 | 3.499 | PASS |
| `SmallJoin` | 28, residual of set 46 | 3 | 44.07 | 4.947 | 3.475 | PASS |
| `HighestCell` | 28, index 783 | not applicable | 59.21 | 4.835 | 3.459 | PASS |

The longest successful negative shard module was `Probe27Batch3`, 192.35 seconds. The largest successful negative-probe RSS was 4.919 GB. The positive side-29 control peaked at 5.281 GB. No result is inferred from an aborted module. The small join independently exercises a genuine residual state with two children; the large join recovers the selected nine-tile parent shard.

## Projection and feasibility

These are measured module-throughput ratios for kernel-checked computations, not isolated kernel reduction timings. They include startup and imports. The leaf ratios use `Probe28` and the five nine-tile child batches. The bundle ratios additionally include their definition modules and the nine-tile checked join. For the nine-tile bundle the denominator remains the 16,308 measured child nodes; the one parent node is not used to make the estimate smaller.

| Calibration n, k | Measured child/search nodes | CPU seconds per C node | Elapsed seconds per C node | Bundle CPU per node | Bundle elapsed per node |
|---|---|---|---|---|---|
| 28, 10 | 3,448 | 0.00435517 | 0.04146773 | 0.00575828 | 0.05597162 |
| 27, 9 | 16,308 | 0.00429488 | 0.04936518 | 0.00490687 | 0.05727063 |

The following totals scale the bundle ratios by the measured C nodes of each complete workload. CPU core-hours represent consumed processor time. Elapsed worker-hours retain the scheduling and I/O contention observed during this run. The total for a family is the sum of its rows.

| n | k | Sets | C nodes | Projected CPU core-hours | Projected elapsed worker-hours |
|---|---|---|---|---|---|
| 27 | 10 | 7 | 1,511,930 | 2.42 | 23.51 |
| 28 | 10 | 167 | 36,471,606 | 58.34 | 567.05 |
| 23 | 9 | 2 | 100,749 | 0.14 | 1.60 |
| 24 | 9 | 50 | 2,451,426 | 3.34 | 39.00 |
| 25 | 9 | 257 | 13,945,009 | 19.01 | 221.84 |
| 26 | 9 | 956 | 54,608,526 | 74.43 | 868.74 |
| 27 | 9 | 3,023 | 178,425,815 | 243.20 | 2838.49 |
| total | 10 | 174 | 37,983,536 | 60.76 | 590.56 |
| total | 9 | 4,288 | 249,531,525 | 340.12 | 3969.67 |

For comparison, scaling only the negative-check modules gives 45.95 CPU core-hours and 437.53 elapsed worker-hours for ten tiles, and 297.70 and 3421.71, respectively, for nine tiles. [projection.json](projection.json) preserves both calculations; [measurements.csv](measurements.csv) preserves every attempt.

These projections do not include the unresolved candidate-table certification, the general completeness proof, final proof assembly, or independent rebuilds. They extrapolate from one selected set per tile count and are not global runtime or memory bounds. The remaining first-placement branches need finer shards; the hardest side-28 first-placement branch has 54,144 C nodes, far larger than the measured 3,448-node leaf.

The E8 latest-finish gate is not established. At the present two-worker allocation, the measured ten-tile bundle alone projects about 295.3 elapsed hours. Even an optimistic change to ten fully available cores gives about 18.2 hours for the ten-tile author run plus planner and referee replays, before the unresolved work and longest-shard allowance. That estimate assumes the current contention disappears and needs a fresh measurement. Nine tiles needs about 34.0 hours for one optimistic ten-core pass alone. There is no basis here to authorize a full run before Tue 2026-12-22 19:00 Rio.

## Instrumentation and limitations

Every measured Lean launch used `/usr/bin/time -l /usr/bin/nice -n 10`, with a child wrapper preserving Lean's own exit status. This sandbox denies `setpriority`; the actual inherited nice value is 15, lower priority than 10. The wrapper rejects a child priority below 10. The runner permits two worker slots, limits each Lean process with `-M 5500`, samples only its descendants, and stops a module at a 6 GB process-tree threshold or 600 seconds. This keeps guarded concurrent RSS below the 20 GB total limit and stops below the 10 GB per-process hard limit.

`/usr/bin/time -l` reports real, user and system time, then fails its `kern.clockrate` query before printing RSS. Its wrapper exit code is therefore 1 even for successful Lean compilations. Peak RSS and Lean CPU time in this report come from `wait4` on the actual Lean child, corroborated by descendant RSS sampling. Raw `.time` and `.resource.json` files preserve this distinction.

The first setup monitor could not execute `ps`. Its replacement initially misread the return unit of `proc_listchildpids`; this was corrected before all probe runs. Initial `Check` RSS samples are invalid and excluded from calibration. Two setup `Check` compilations briefly overlapped; the first had exited before further launches. Later monitoring used the native process API, and all reported probe peaks are actual child resource receipts. An attempted cross-session signal to the optional expansion process was denied by the sandbox; that process subsequently ended on its own at the simplifier step limit, under its watchdog.

`bash scripts/codex_quota.sh` was run initially and again within the hour, but returned no usage figures because its app server could not initialize the protected SQLite state. Read-only local rate-limit telemetry supplied the quota figures, rising from 37% to the latest observed 39.0%. See [quota-checks.jsonl](quota-checks.jsonl) and [environment-notes.json](environment-notes.json). The saved runner deliberately contains this worker's absolute cutoff; later independent replays need a fresh bounded run window.

The main surprises were the memory cost of candidate enumeration, the need to split a 16,309-node packing shard, and the roughly tenfold gap between CPU and elapsed time under current contention. The encoding, anchor proof, completed-witness controls and checked joins all worked. Candidate completeness, including the geometric and area reduction into the actual pruned enumerator, remains the proof obligation represented by `CandidateCompleteness`. Existing whole-side and small-side impossibility claims are not strengthened by these shard results.

## Frozen rejection interface

This exact definition in `AstraSquares/Exact/Interface.lean`, inside namespace `AstraSquares.Exact` with `AstraMath.Incomparable` open, compiled successfully. It is a proposition definition, not an asserted theorem. The file contains no proof placeholder or axiom.

```lean
def RejectionBridge : Prop :=
  ∀ (n k : ℕ) (T : Finset Box),
    IsIncomparableTilingIn ![n,n,1] T → T.card = k →
    ∃ R ∈ candidates n k,
      R.toFinset = T.image shape ∧ R.length = k ∧ R.Nodup ∧
      packingSearch n R = true
```

Phase A stops here. No full candidate-set packing campaign is running.
