# Phase A brief (Astra worker `astra-exact`), 2026-12-21

You are the Worker for pilot p03-exact-thresholds. Read first, in full: `directions/incomparable-squares/pilots/p03-exact-thresholds/PLAN.md`
(sections 1-8; section 8 amendments E1-E10 override everything above them), `review/methodologist.md`,
`review/feasibility.md`, and the cube files you will port: `lean/AstraMath/Incomparable/{Defs,Check,Shapes,Bitmask,AnchoredMask,ShapeSearch}.lean`
and `directions/incomparable-cube/pilots/p03-lean-nonexistence/src/generate_side9.py` (how side 9 shards and joins).
Also `directions/incomparable-squares/referee/ten/setsearch.c` (the C set-first search whose bounds `candidates` copies).

## Scope: Phase A only (E6). Do NOT start full kernel runs over all candidate sets.

1. **Dependencies (E10).** Copy the cube library files you need byte-identically into `lean-squares/AstraMath/Incomparable/`
   (record sha256 of each against `lean/...`), add them to `lean-squares/lakefile.toml` globs. NEVER edit anything under
   `lean/` or `~/data/astra-math/lake` (the side-9 run is building there). `Defs.lean` must keep sha256
   be0d3874c85540325b1c96535bdfaf4393ea71680406640b2f3f5908abb3ffb5. `AstraSquares/ExactStatement.lean` is frozen
   (sha256 b6c7dbd7…): do not edit it.
2. **Encoding (E2).** Planar anchored search ported from `AnchoredMask.lean`, with cell index generalised to the container
   (`p0*d1*d2 + p1*d2 + p2`, 784 bits at 28 x 28). New files under `lean-squares/AstraSquares/Exact/`.
3. **Candidates.** Computable `candidates n k` with the bounds of `setsearch.c`. `#eval` counts must equal: k = 10: n = 27 → 7,
   28 → 167, 29 → 971; k = 9: n = 22 → 0, 23 → 2, 24 → 50, 25 → 257, 26 → 956, 27 → 3,023, 28 → 8,677; k = 8: n = 27 → 20,819.
   Time candidate-list generation by kernel (`decide +kernel` of a length or equality fact) separately from elaborating a
   literal table.
4. **Freeze the interface (E3).** State, as a `def ... : Prop` in `AstraSquares/Exact/Interface.lean` (no proof yet, no
   `sorry`, no axiom), the end-to-end rejection bridge: a tiling of `![n,n,1]` with `T.card = k` gives a member of
   `candidates n k` representing exactly `T.image shape` on which the packing search returns `true`. If you finish early,
   start proving it, but proofs are not required in Phase A.
5. **Controls (E4, E5).** A witness-returning variant of the search; checked with the `Check.lean` checkers by `decide +kernel`:
   (a) finds a tiling for the shape list of the n = 29 witness in `AstraSquares/TenWitnesses.lean`; (b) for Georgiou's
   8-tile set at n = 27 (get it from `setsearch 27 27 8 1`); (c) a known-impossible input returns `false`. The two
   mutations of E5.
6. **Probe shards (E6, E7).** Instrument `setsearch.c` (a copy under `results/phaseA/`) to print per-set tile nodes; pick the
   hardest n = 28, k = 10 set and a hard n = 27, k = 9 set. Run each as kernel-checked negative modules (split by first
   placement if a module exceeds 10 minutes or 6 GB), plus the highest cell index, plus one checked child-to-parent join.
   Record per module: elapsed, CPU, peak RSS (`/usr/bin/time -l`).
7. **Projection.** From the measurements, a table: kernel seconds per C node per set; projected total worker-hours for
   (i) all k = 10 sets at n = 27, 28 and (ii) all k = 9 sets at n = 23..27, with the longest single shard and memory.

## Limits (hard)
- At most 2 Lean processes at a time, total RSS <= 20 GB; run them under `nice -n 10`. Kill any of yours above 10 GB.
- Never kill, renice or touch processes you did not start (side-9 `run_side9.py`, `lean` workers, WS(5) `campaign.py`).
- Allowed in proofs: no `sorry`, `admit`, `axiom`, `native_decide`, `bv_decide`, `ofReduceBool`, `implemented_by`, `extern`.
- Codex: check `bash scripts/codex_quota.sh` every hour; stop and write the report if the weekly use reaches 41%.
- Wall time: stop by 3 hours after you start, finished or not.
- No git commits, no network writes, no posts.

## Deliverable
`directions/incomparable-squares/pilots/p03-exact-thresholds/results/phaseA/REPORT.md`: what was built (files, hashes), the
counts check, controls and mutations (pass/fail with commands), the probe table (module, set, C nodes, elapsed, CPU, peak
RSS), the projection, what failed or surprised you, and the exact interface `def`. Plain prose, no em dashes. Then stop.
