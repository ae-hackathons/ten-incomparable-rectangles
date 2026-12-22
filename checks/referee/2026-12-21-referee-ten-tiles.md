# Adversarial referee: ten tiles (Claude, fresh context), 2026-12-21 ~05:55 Rio

Claim attacked: "an n x n square can be tiled by exactly 10 pairwise incomparable integer rectangles iff n >= 29"
(positive half in Lean: `AstraSquares.ten_tiles_from_29`, `AstraSquares.tenTilesFrom29_proved`; negative half by
computation and Georgiou 2026). The referee's scripts and run outputs are in `referee/ten/`.

**REFEREE: NOT BROKEN**

1. [checked-ok] Lean, fresh build. I copied the sources of `lean-squares/` to scratch. The hashes of Defs and the five
   Ten files equal the authors' build records. I compiled them with `lean -j1`, one module at a time (Defs,
   TenStatement, TenFamily, TenWitnesses, Ten, TenAudit, plus a referee file), into a private build directory. Only
   the shared package oleans (Mathlib and its dependencies) were on the path. The shared `squares-lake/build` was
   neither read nor written, so the Ten oleans were regenerated and re-checked by the kernel. Every module exited 0
   with linter warnings only. Full-name type: `∀ (n : ℕ), 29 ≤ n → ∃ (T : Finset AstraMath.Incomparable.Box),
   AstraMath.Incomparable.IsIncomparableTilingIn ![n, n, 1] T ∧ T.card = 10`, and
   `tenTilesFrom29_proved : AstraSquares.TenTilesFrom29`. `#print axioms` gives [propext, Classical.choice,
   Quot.sound] for both theorems. It gives the same for a referee restatement written outside every namespace, with no
   `open` and fully qualified frozen names (`ten/lean/TenCheck.lean`), so nothing local can shadow `Box`, `Fits` or
   `IsIncomparableTilingIn`. `#print` of the frozen definitions shows the Defs.lean text. I grepped Defs and the five
   Ten files and found no sorry, admit, axiom, native_decide, bv_decide, ofReduceBool, implemented_by, extern, unsafe,
   debug options, macros, instances or attributes. The only options set are `maxHeartbeats 4000000` and pp options.
   The only new declarations are `TenTilesFrom29`, `ten_fits_flat_iff`, `tenFamily` and `tenWitness29..33`, with
   their lemmas. The Ten modules import only Defs and each other. Defs.lean has sha256
   be0d3874c85540325b1c96535bdfaf4393ea71680406640b2f3f5908abb3ffb5, byte-identical to
   `lean/AstraMath/Incomparable/Defs.lean`. On the encoding: the boxes have height one inside `![n, n, 1]`.
   `ten_fits_flat_iff` (kernel-checked) proves that 3-axis `Fits` equals the sorted planar test, so `Incomparable` is
   exactly the quarter-turn notion, and distinct congruent boxes count as comparable.

2. [checked-ok] Construction, checked with my own checker (`ten/tencheck.py`). It reads the tile literals straight
   from TenFamily.lean and TenWitnesses.lean and uses no author code. It covers the family at n = 34..1000 and
   n = 1500, 2000, 5000, 10007, 123456 (972 instances) and the five witnesses for n = 29..33. Every instance passes:
   every tile lies inside the square with positive sides, total area n^2, exact cover (cell painting, or a row sweep
   above n = 1200), 10 distinct boxes with 10 distinct shapes, and all 90 ordered pairs incomparable. Symbolically,
   every difference between two x-edges, or two y-edges, keeps a constant sign for t >= 1. So the arrangement is
   combinatorially fixed and cover and disjointness at t = 1 carry over to every t >= 1 (t = 0 is checked directly).
   The short sides 1..9 are constant, with long sides 34, 33, 29, 27, 26, 22, 21, 20, 18 (+t), and the centre is
   (10+t, 13+t). These shapes are pairwise incomparable for every t >= 0. The checker catches mutations: a widened
   tile, a wrong n, a perturbed family tile, and t = -1 all fail. `witnesses-29-33.jsonl` equals the Lean witnesses.

3. [checked-ok] n = 28, third program. I used the previous referee's sky2.c (sha256 07ccafb5...), changed only to
   print every solution (`ten/sky2p.c`), under `nice -n 19` on one core. The run completed in 13,456,795,110 nodes
   and 4,159 s CPU (04:04 to 05:33 Rio). It found exactly 64 tilings: 16 with 8 tiles, 48 with 9 tiles, none with 10
   and none with any other count. The 64 placed tilings are identical to program 2's `p2-n28-complete.jsonl`
   (`ten/compare28.txt`). They use three tile sets: one 8-tile set and two 9-tile sets. Sanity check on 13 x 22: 4
   seven-tile tilings, as before (`ten/sanity_13x22.txt`, `ten/run28.txt`).

4. [checked-ok] n = 27 and 28, fourth program, using a different method (`ten/setsearch.c`). It first lists every set
   of K pairwise incomparable rectangles that fit in the square with total area n^2, pruning with sound area bounds.
   It then counts all tilings by each set. For K = 10: n = 27 has 7 candidate sets and 0 tilings; n = 28 has 167
   candidate sets and 0 tilings. I validated it against independent counts:
   - 13 x 22 with K = 7: 4.
   - n = 27: K = 8 gives 16 and K = 9 gives 0.
   - n = 28: K = 8 gives 16 and K = 9 gives 48, as sky2p found.
   - n = 29 with K = 10 gives 8, and n = 30 with K = 10 gives 56. Both match program 2's ten-tile lists tiling by
     tiling and contain the Lean witnesses (`ten/compare29_30.txt`).
   - n = 33 with K = 7 gives 0 and n = 34 with K = 7 gives 8, which fits Georgiou's seven-tile threshold of 34.
   All outputs are in `ten/setsearch_runs.txt`.

5. [checked-ok] For k = 10, n <= 26 needs no computation. Ten pairwise incomparable rectangles have distinct short
   sides, so the i-th smallest is at least i. Their long sides strictly decrease, and the last is at least the largest
   short side. So their area is at least sum over i = 1..10 of i(20 - i) = 715 > 676 = 26^2 (Georgiou's Corollary 2
   gives the same bound). The negative half for k = 10 therefore does not rest on Georgiou's Theorem 1; only n = 27
   and 28 need search. At n = 27, Georgiou, program 2, the previous referee's sky2 run and setsearch agree. At
   n = 28, programs 1 and 2, sky2p and setsearch agree.

6. [minor] Novelty and prior art.
   - Georgiou, arXiv 2609.19536 v1 (17 Sep 2026), section 3.4 and Figure 2, already showed ten-tile tilings of the
     29, 30 and 31 squares, as first-found witnesses not claimed to be minimal.
   - v2 (21 Nov 2026, the latest) drops the figures but notes that the first version listed them. Its section 5 says
     "For k≥9 they remain open". Neither version says anything about ten tiles at n = 28 or gives a ten-tile
     threshold.
   - So existence at n = 29 is not new. The new content is the exact answer {n >= 29}: the family for every n >= 34,
     the Lean proof, and the nonexistence at n = 28. The p02 `report.md` does not cite the v1 witnesses (`PLAN.md`
     does), and the write-up must.
   - Z. He, Zenodo 25040606, is deleted (HTTP 410, no reachable archive). Search snippets say it claims that for
     every k >= 7, all sufficiently large squares have a k-tile tiling, with N(9) = 70. I found no value for N(10).
     So "every large n" for k = 10 is claimed in prior (unrefereed, unreadable) work, and the write-up must not
     present the large-n family as the first.
   - The exact threshold 29 for k = 10 appears nowhere I could find: arXiv, Zenodo, MathOverflow, OEIS, GitHub and
     the general web (isitsolved.com gave nothing on the topic). I found no 2026 AI-solved claim for k = 10.

7. [minor] Scope of "iff". Only "if" is in Lean. "Only if" rests on three things: the area bound for n <= 26
   (elementary, not formalized), exhaustive computation at n = 27 and 28, and the reduction of arbitrary tilings to
   lattice tilings. The reduction is standard and sound. A finite tiling of a rectangle by rectangles is axis-parallel,
   since the lowest vertex of a tilted tile would need a tilted neighbour reaching lower. With integer sides,
   induction on the lowest-leftmost uncovered corner shows that every corner is a lattice point (Georgiou's
   Observation 1 and Lemma 2). This reduction is not formalized either. Every headline should keep the split, for
   example: "n >= 29 (Lean); n <= 28 impossible (area bound below 27, exhaustive computation at 27 and 28)". Only 7
   and 167 candidate tile sets exist at n = 27 and 28, so a kernel-checked negative half looks within reach.

8. [minor] Scope of the definition. The result depends on reading "fits" with quarter turns only (sides parallel).
   That is the Croft-Falconer-Guy and Georgiou convention, and the one stated in the claim. If arbitrary rotations
   were allowed, the family would break. For t >= 51 (n >= 85), the 1 x (34+t) strip turned 45 degrees has a square
   bounding box of side (35+t)/sqrt(2), so it fits inside the (10+t) x (13+t) centre tile. Every statement should
   keep "sides parallel" or "quarter turns".

9. [minor] Process. The planner's "clean rebuild" ran `lake build` in a copy whose `.lake` points at the shared
   `squares-lake`, which already holds up-to-date traces. It therefore probably did not recompile the Ten modules, and
   a real recompile would have written into the shared build. This referee build was a genuine recompile from
   source. The report's "peak <= 4.9 GB" is resident memory under parallel elaboration. Single-threaded, the peak
   private footprint was 1.51 GB (TenWitnesses). The maximum resident set was 4.45 GB, almost all of it read-only
   mapped Mathlib oleans. The searches ran on one core: sky2p was suspended whenever Lean or setsearch ran, apart
   from one short overlap with a Python check.

Residual risks: the negative half has no formal proof. n = 27 and 28 rest on exhaustive searches, now by four
programs. Two of them were written by referees and one uses a different method, and they agree tiling by tiling
wherever they print tilings. All of them share the lattice reduction and the definition of comparability. The area
bound for n <= 26 takes two lines but is not formalized. Georgiou's paper is not peer reviewed, though it is no
longer load-bearing for k = 10 below 27. The deleted Zenodo text could not be read. The shared Mathlib oleans were
trusted, not rebuilt, and I did not run a lean4checker replay. The prior-art search covered web-indexed sources only:
Knuth's TAOCP 4B exercises 374-376 and Croft-Falconer-Guy C5 were not read in full.

## Planner's note on finding 9 (2026-12-21 05:55 Rio)

Finding 9 is contradicted by the evidence. The planner's copy (`scratchpad/verify-ten`) had its own `.lake/build`
directory; only `.lake/packages` (Mathlib and dependencies) was a symlink to the shared packages. The copy's
`.lake/build/lib/lean/AstraSquares/Ten*.olean` files were written by that build at 03:54 (TenStatement), 03:55
(TenFamily), 03:59 (TenWitnesses, 13 MB) and 04:00 (Ten), so the Ten modules were re-elaborated and kernel-checked
there, and nothing was written into the shared `squares-lake`. The referee's own single-threaded recompile is a second
independent rebuild. Findings 1 to 8 stand; findings 6, 7 and 8 are taken into the write-up.
