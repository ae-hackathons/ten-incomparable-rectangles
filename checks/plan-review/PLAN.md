# Research plan: p03-exact-thresholds (both halves in Lean)

*Status: `approved` (2026-12-21 06:06 Rio, with amendments E1-E10 after Astra review 1, CONTESTED). Nothing runs until
status is `approved` and the direction decision log has a line for it.*

## In brief

**The question.** We already proved in Lean that every square of side 29 or more can be cut into exactly 10
rectangles, no one fitting inside another, and that every square of side 28 or more can be cut into exactly 9. The
other direction (smaller squares cannot) is only checked by computer programs today. Can the Lean kernel check that
direction too, so that "exactly when the side is at least 29" (and 28 for nine pieces) is a single Lean theorem?

**Why we expect yes.** Ten rectangles that pairwise don't fit inside each other cover at least 715 unit squares, more
than a 26 x 26 square has. So only sides 27 and 28 need a search. Listing the possible sets of ten shapes first leaves
7 sets at side 27 and 167 at side 28, and a C program rules all of them out in 2 seconds. For nine pieces the area
argument leaves sides 23 to 27; the same C program needs about 9 seconds for side 27. The Lean kernel is much slower
than C, but these searches are small.

**How we test it.** Write a Lean search that lists every candidate shape set and tries to pack each one, prove that
the search misses nothing, and let the kernel run it. First on side 27 with ten pieces to measure the kernel's speed,
then the rest.

**What we do with the answer.** If both theorems build and pass the same reviews as before, the write-up says
"proved in Lean, both directions" for the squares. If the kernel is too slow, the write-up keeps today's wording
(positive half in Lean, negative half by computation) and we report the measured speed.

## 1. Statements (to be frozen before any proof work)

In a new file `lean-squares/AstraSquares/ExactStatement.lean`, importing only the frozen `AstraMath.Incomparable.Defs`
(sha256 be0d3874…):

```lean
def TenTilesExactly : Prop :=
  ∀ n : ℕ, (∃ T : Finset Box, IsIncomparableTilingIn ![n, n, 1] T ∧ T.card = 10) ↔ 29 ≤ n
def NineTilesExactly : Prop :=
  ∀ n : ℕ, (∃ T : Finset Box, IsIncomparableTilingIn ![n, n, 1] T ∧ T.card = 9) ↔ 28 ≤ n
```

Both go to two blind statement reviews (Astra 6.3 and Claude, each seeing only `problem.md`, `Defs.lean` and the
statement file) before proof work counts. The `←` directions are the existing `ten_tiles_from_29` and
`nine_tiles_from_28`.

## 2. Method for the `→` directions (negative halves)

1. **Reduction (proved).** From `IsIncomparableTilingIn ![n,n,1] T` with `T.card = k`: every box has `z = 0`, `c = 1`;
   the multiset of planar shapes (short side, long side) has k distinct, pairwise incomparable entries, each with long
   side ≤ n, and areas summing to n² (cells of the boxes partition the n·n·1 container cells). Generalise the cube
   lemmas `tiling_cells`, `shape_mem_allShapes`, `tiling_shapeSets` from `fun _ => n` to `![n, n, 1]`, or prove planar
   copies.
2. **Candidate sets (proved complete).** A computable `candidates n k : List (List Shape)` enumerating, in increasing
   short side, every list of k pairwise incomparable shapes with long side ≤ n and total area n², with the sound bounds
   of the referee's `setsearch.c` (short sides strictly increase, long sides strictly decrease, remaining-area lower
   and upper bounds). Theorem: any shape set arising from step 1 is a member. For k = 10 and n ≤ 26, and k = 9 and
   n ≤ 22, the list is empty (this is the area bound, obtained by computation, no separate proof).
3. **Packing check (proved sound).** For each candidate set, a planar anchored search (lowest-leftmost free cell,
   each shape used exactly once, both orientations, `Nat` bitmask over n·n cells) adapted from the cube's
   `Bitmask`/`GroupedMask` (`maskFits_complete`, `groupedSearch_complete`). Theorem: if a tiling with exactly these
   shapes exists, the search returns true. The kernel evaluates it to false (`decide +kernel`; no `native_decide`,
   `bv_decide`, `ofReduceBool`).
4. **Assembly.** `ten_tiles_exactly : TenTilesExactly` and (stretch) `nine_tiles_exactly : NineTilesExactly`. For each
   n below the threshold the theorem is a finite case split (n = 0..28), each case closed by steps 1-3; n = 0 and
   small n fall out of `Inside` or the empty candidate list.

## 3. Validation (before trusting a "false")

- **Positive controls in the same code path:** the packing check must return **true** on (a) the 10-tile set of each
  of the five witnesses n = 29..33, (b) Georgiou's 8-tile set at n = 27, (c) both 9-tile shape sets at n = 28. A check
  that cannot find a known tiling stops the run.
- **Candidate counts:** `#eval` of `candidates` (untrusted) must equal the referee's `setsearch` counts: K = 10:
  n = 27 → 7, n = 28 → 167, n = 29 → 971; K = 9: n = 27 → 3,023, n = 28 → 8,677; K = 8: n = 27 → 20,819; plus K = 9 for
  n = 22..26, run in C on 2026-12-21 06:00 (referee's `setsearch.c`, recompiled): n = 22 → 0, 23 → 2, 24 → 50,
  25 → 257, 26 → 956 candidate sets, 0 tilings each; tile nodes 0.10 M, 2.45 M, 13.9 M, 54.6 M (k = 9 total for
  n = 23..27 ≈ 250 M).
- **Mutation:** dropping one bound from `candidates`, or allowing a repeated shape, must change a count or break a
  proof, not pass silently.

## 4. Outcome rules (in order)

1. Any validation failure stops claims until fixed.
2. `ten_tiles_exactly` builds, `#print axioms` shows at most propext, Classical.choice, Quot.sound, no forbidden
   tokens, Defs hash frozen, both statement reviews MATCH, planner rebuild passes, referee NOT BROKEN → write-up says
   "exactly n ≥ 29, both directions in Lean".
3. The same for `nine_tiles_exactly` (stretch) → "exactly n ≥ 28, both directions in Lean".
4. If either is not complete and verified by **Tue 2026-12-22 22:00 Rio**, the write-up keeps the current split
   wording for it and reports what was proved (e.g. sides 27 and 28 by kernel, n ≤ 26 by area).

## 5. Compute, budget, kill criteria

- **Speed probe first:** n = 27, k = 10 (7 sets, 1.5 M tile nodes in C). Measure kernel seconds per C node; project
  n = 28 k = 10 (36 M nodes) and k = 9 n = 23..27 (≈ 180 M at n = 27).
- **Cores:** side 9 has first claim. Until it finishes (projected Mon ~21:00 Rio): at most 2 concurrent Lean
  processes, nice 10, ≤ 12 GB each. After side 9: up to 12 cores for this track, still nice 10 (WS(5) keeps its 8).
- **Kill:** if the probe projects > 60 core-hours for n = 28 k = 10, stop the k = 10 kernel search (keep the split
  wording). If k = 9 projects > 120 core-hours, drop the stretch. If the shared build or side 9 shows a memory failure
  attributable to this track, stop this track first.
- **Codex:** one Astra worker (gpt-6-astra, high), capped at 6% of the weekly allowance for this track (now 36%);
  everything pauses at 45%, stops at 70%. If the cap is reached mid-way, a Claude subagent may finish the proof work.

## 6. Claims register

- If outcome 2: "Lean 4 proves that an n x n square can be cut into exactly 10 pairwise incomparable integer rectangles
  (sides parallel, quarter turns allowed) if and only if n ≥ 29." Limits that forbid stronger sentences: tiles are
  integer lattice boxes by definition (the reduction from real tilings is standard, Georgiou's Lemma 2, not
  formalised); existence at 29-31 was already shown by Georgiou v1; Z. He's deleted Zenodo upload reportedly claims
  all large n for k ≥ 7.
- If outcome 4: "n ≤ 26 is ruled out by area (kernel-checked) and n = 27, 28 by four independent programs".
- Never: "first to show 29 works", "for real-valued or tilted rectangles".

## 7. Novelty guard

- Georgiou, arXiv 2609.19536 (2026): exact thresholds for k = 7 and 8 by computer, not formalised; k ≥ 9 open.
- Knuth, TAOCP 4B (7.2.2.1 exercises on incomparable rectangles): smallest square 27; no exactly-k thresholds.
- No formal (Lean, Coq, Isabelle) proof of any incomparable-rectangle threshold found in the prior-art sweeps
  (`literature/search/k9-prior-art.md`, referee reports).

## 8. Amendments after Astra review 1 (adopted; they override sections 1-7)

- **E1 (fallback wording, both reviewers, high).** Every partial claim names a built, audited theorem. Without one,
  the write-up keeps "n <= 26: elementary area bound, not formalised; n = 27, 28: four independent programs". The
  phrase "kernel-checked" appears only next to a theorem that passed the outcome-2 checks.
- **E2 (search algorithm, feasibility high; methodologist medium).** Port the side-9 implementation
  `AnchoredMask.lean` (`anchorSearch_complete`, `corner_first`, `boxMask_shift`), not `GroupedMask`. Re-index cells
  for a general container, `cellIndex d p = p0*d1*d2 + p1*d2 + p2` (784 bits for `![28,28,1]`, not ~22,000), and
  re-prove the encoding lemmas for it. Prove the anchor lemma (the tile covering the least free cell starts there)
  for the planar residual states before any timing is trusted.
- **E3 (end-to-end interface first, methodologist).** Milestone M1 is a fully typed rejection theorem: from
  `IsIncomparableTilingIn ![n,n,1] T` and `T.card = k`, the actual `candidates n k` contains a list representing
  exactly `T.image shape` (length k, no duplicates), and the packing search on that list returns `true`. Every
  hypothesis is discharged. The witness tilings for n = 29..33 must pass through this bridge (their shape lists are
  members of `candidates n 10`).
- **E4 (positive controls, both reviewers).** `true` from the search means "not refuted" (fuel or empty probes also
  give `true`). Positive controls use a separate witness-returning variant whose output is checked by the frozen
  checkers in `Check.lean` (`coverCells_sound`, `checkPairs_eq_true`, disjointness); a known-impossible input must
  return `false`; production fuel is shown to exceed the tile count with a lemma, not assumed.
- **E5 (mutations, both reviewers).** Replace the mutation rule: (a) an over-restrictive mutation that removes a known
  valid candidate (a witness's shape list at n = 29) must make the bridge or a count fail; (b) removing a pruning bound
  must leave the candidate list unchanged and increase the work counter.
- **E6 (integration probe first, feasibility).** Phase A (no full runs): in an isolated build, compile the encoding
  and the search hot path; one genuine positive completion; one negative shard from the hardest n = 28, k = 10 set
  and one from an n = 27, k = 9 set; exercise the highest cell index; time candidate-table generation separately
  from its elaboration; one checked child-to-parent join. Record elapsed, CPU and peak memory per module.
- **E7 (sharding).** Split per candidate set, and below that by first placements when a set exceeds 10 minutes or
  6 GB in Phase A, with checked joins as in `generate_side9.py`.
- **E8 (compute and deadline, feasibility high).** Before side 9 ends: at most 2 Lean processes, nice 10, total
  <= 20 GB. After side 9: at most 10 processes, total <= 60 GB. Replace fixed core-hour kills with a latest-finish
  rule: start a full run only if (sum of measured shard times / available processes) + longest shard + proof assembly
  + one planner rebuild + one referee rebuild ends before Tue 2026-12-22 19:00 Rio (3 h before the cutoff). Ten tiles
  first; nine tiles only with what remains after ten is verified (the reviewer's rough comparison puts nine at about
  290 worker-hours, so it is unlikely).
- **E9 (claims, methodologist).** Success wording: "Lean proves the equivalence for integer-lattice tilings (sides
  parallel, quarter turns allowed); the reduction from tilings with arbitrary corner coordinates and integer side
  lengths is the standard one (Georgiou, Lemma 2), not formalised."
- **E10 (dependencies).** `lean-squares` builds only `AstraMath.Incomparable.Defs` from the cube library. Copy the
  needed cube files byte-identically into `lean-squares/AstraMath/Incomparable/` (or add globs), record their hashes,
  and never edit the cube project's `lean/` tree (side 9 is building there).

## Review record

| reviewer | lens | verdict | file |
|---|---|---|---|
| Astra 6.3 (gpt-6-astra, high) | methodologist and logic | 1 high, 6 medium | `review/methodologist.md` |
| Astra 6.3 (gpt-6-astra, high) | feasibility and reused-code contract | 3 high, 5 medium | `review/feasibility.md` |
| Planner (lead) | | CONTESTED; all findings accepted as E1-E10; no high remains after the edits | this section |

Lead judgment: methodologist 1 (fallback wording) accepted as E1; 2 (true is not found) E4; 3 (bridge) E3; 4 (anchor
lemma) E2; 5 (mutations) E5; 6 (probe calibration, core arithmetic) E6, E8; 7 (claim wording) E9. Feasibility 1
(reuse contracts) E2, E10; 2 (algorithm) E2; 3 (calibration) E6; 4 (deadline) E8; 5 (memory, sharding) E7, E8;
6 (controls) E4; 7 (mutations) E5; 8 (fallback) E1. Approved for Phase A only; the full kernel runs need a
latest-finish calculation from Phase A's measurements (E8), logged in the decision log before they start.
