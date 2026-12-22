# Research plan: p01-nine-tiles (third problem)

*Status: `approved` (2026-12-20 21:40 Rio, with amendments D1-D6 after Astra review 1). Nothing runs until status is `approved` and the direction decision log has a line for it.*

## In brief

**The question.** Which n x n squares can be tiled by exactly 9 pairwise incomparable integer rectangles?
(Croft-Falconer-Guy C5 assert, without proof, that for each k >= 7 only finitely many n fail; Georgiou, arXiv
2609.19536 v2, settles k = 7 (exactly n >= 34) and k = 8 (exactly n >= 27) and leaves k >= 9 open.)

**What we already know.** No square of side <= 26 has any incomparable tiling and 27 has only the 8-tile set
(Georgiou; reproduced by both cube programs). Probe 2026-12-20 21:05 (program 1, complete enumeration of 28 x 28,
symmetry-reduced, 5,489,292,791 nodes, status done, `results/probe/`): 24 nine-tile and 8 eight-tile tilings. So the
smallest 9-tile square is 28, and (Georgiou has 10 tiles at 29) the smallest 10-tile square is 29.

**Claim to establish.** A square of side n has a 9-tile incomparable tiling **iff n >= 28**. Positive half: proved in
Lean for every n >= 28. Negative half (n <= 27): two independent exhaustive programs plus Georgiou, not re-proved in
Lean (stated as such).

## 1. Method

1. **Search tool:** a copy of p01's C search (2D mode) with an exactly-k-pieces option (prune when the piece count
   would exceed k or the remaining area cannot be covered by the remaining number of pieces with allowed shapes);
   validated before use (below). Enumerate 9-tile tilings for n = 28..40 (first-found per n, and complete counts
   where cheap).
2. **Affine family:** find one or a few arrangements whose coordinates are affine in n (as Georgiou's Propositions 4
   and 5 for 7 and 8 tiles), covering all n >= N0, by stretching a found tiling along chosen cut lines; check symbolic
   incomparability (sorted short sides strictly increasing while long sides strictly decrease, or any certificate of
   pairwise incomparability valid for all n >= N0). Explicit witnesses for 28 <= n < N0.
3. **Lean:** in the cube project, as a new file group `AstraMath/Squares/` importing the frozen `Defs.lean`: statement
   `∀ n, 28 ≤ n → ∃ T, IsIncomparableTilingIn ![n, n, 1] T ∧ T.card = 9` (pieces are boxes of height 1; 3-axis
   permutations reduce to quarter-turns since every third side is 1), proved by the affine family (coverage,
   disjointness and incomparability for symbolic n by `omega`/`decide`) and kernel-checked witnesses for small n. The
   statement goes to two blind reviews (Astra and Claude) before it counts.
4. **Stretch:** the same for 10 tiles (exactly n >= 29?) if time allows.

## 2. Validation (before trusting the search tool)

- With the piece-count option off, identical output to p01 on squares 27 and 28 (counts per piece number).
- With k = 8: reproduce Georgiou's existence of 8-tile tilings for every n in 27..33 and none at 26; with k = 7: none
  below 34 for n in 27..33, one at 34.
- 28 x 28 with k = 9: the 24 tilings of the probe exactly (symmetry-reduced), and the same set (orbit-expanded) from
  p02's independent program without symmetry.

## 3. Outcome rules (in order)

1. A validation failure stops claims until fixed.
2. If an affine family plus witnesses covers every n >= 28 and the Lean proof builds with the allowed axioms and the
   statement passes both blind reviews: result = "exactly n >= 28" (positive half in Lean, negative half by computer).
3. If no family is found in time: result = "28 is the smallest 9-tile square", with Lean-checked witnesses for every n
   found (state the range), plus the finiteness argument for large n from the literature.
4. The referee reads the result before it is called one.

## 4. Budget

One Astra worker at a time (`astra-squares`), gpt-6-astra high, capped at 12% of the weekly Codex allowance for this
direction; pause if weekly use passes 45%. CPU: at most 2 cores at nice 10 (the side-9 Lean run has priority). Lean
builds for this direction: at most 1 concurrent process, <= 12 GB.

## 5. Amendments after Astra review 1 (adopted; they override sections 1-4)

- **D1 Encoding bridge first:** a Lean lemma that, for boxes (a, b, 1) and (c, d, 1) with positive sides, `Fits`
  (3-axis permutations) holds iff the sorted planar pairs compare coordinatewise, including planar sides equal to 1;
  and that height-1 boxes tiling `![n, n, 1]` correspond to rectangles tiling the n x n square (coverage, interior
  disjointness, cardinality, positivity). The statement is reviewed only after this lemma exists.
- **D2 Search completeness:** the exactly-k option uses only a piece-count cap (prune when more than k pieces would
  be placed) unless any further rule has a written proof; acceptance requires full coverage and exactly k pieces;
  canonical witness sets compared against the unmodified search with pruning on and off and symmetry handled
  consistently; every emitted witness checked by the independent checker.
- **D3 Family certificate:** explicit coordinate formulas and the exact domain; integrality, positive sides,
  containment, coverage, disjointness, nine distinct tiles and all pairwise incomparabilities proved for every n in
  the domain (watch for side-order changes, equality at thresholds, residue classes); everything affine in n so
  `omega` applies (no products of variables). Prototype one symbolic coverage proof in the first hour.
- **D4 Negative half external and labelled:** n <= 27 rests on Georgiou's Theorem 1 (no square <= 26) and his
  uniqueness result at 27 (only the 8-tile set), reproduced by both cube programs (revisions and logs archived);
  every "iff" statement says which half is Lean and which is computation.
- **D5 No finiteness claim:** the compress-and-strip argument is not cited as established; the fallback is the
  minimality (28) plus individually certified sizes.
- **D6 Scope and time:** 10 tiles dropped; no routine complete counts. Worker-hours: 1 validation and encoding, 1
  family discovery, 2 formalization, 1 review and report. **Family cutoff Monday 2026-12-21 14:00 Rio**; after that the
  fallback. Lean for this track lives in the separate project `lean-squares/` (its own build folder outside iCloud,
  Mathlib shared read-only, a byte-identical copy of the frozen `Defs.lean`), so it never contends with the side-9 run.

## Review record

- **2026-12-20, Astra 6.3 review 1** (`review-astra-1.md`): CONTESTED; required changes adopted as D1-D6.
- **Approved** 2026-12-20 21:40 Rio by the Planner with D1-D6; logged in the direction README.
