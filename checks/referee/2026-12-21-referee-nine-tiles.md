# Adversarial referee: nine tiles (Claude, fresh context), 2026-12-21 ~02:00 Rio

Claim attacked: "an n x n square can be tiled by exactly 9 pairwise incomparable integer rectangles iff n >= 28"
(positive half in Lean: `AstraSquares.nine_tiles_from_28`; negative half by computation and Georgiou 2026).
Saved by the Planner from the referee's hand-back; the referee's scripts and search outputs are in this folder.

**REFEREE: NOT BROKEN**

1. [checked-ok] Lean statement: fresh rebuild; full-name type is exactly the positive half; axioms only propext,
   Classical.choice, Quot.sound; no sorry/native_decide/axiom/extern; `fits_box_iff` proves the 3-axis/quarter-turn
   equivalence; Defs.lean hash matches the frozen copy.
2. [checked-ok] The family: own Python check for n = 28..1000 and n = 5000: exact coverage, 9 distinct tiles, positive
   sizes, inside the square, all 72 ordered pairs incomparable (2D and 3D tests agree); sorted short sides 1..8, 9+t
   strictly increase, long sides 28, 25, 23, 22, 19, 18, 17, 16, 11 (+t) strictly decrease for every t >= 0.
3. [checked-ok] Negative half: Georgiou v2 (latest) Theorem 1: no tiling for n <= 26 with any k >= 2; at n = 27
   Proposition 3 and section 4.3: only the 8-tile set (16 arrangements), "no other tile set, with any number of
   tiles". Both in-house programs agree. A third, separately written exhaustive search (lowest-leftmost empty cell, no
   symmetry reduction, no area pruning, no effective tile cap): zero tilings for n = 1..26; at n = 27, 6.04e9 nodes,
   exactly 16 tilings, all with 8 tiles; sanity 13 x 22: 4 seven-tile tilings (`run17_26.txt`, `run27.txt`).
4. [minor] Scope of "iff": only "if" is Lean; "only if" rests on an unreviewed computer-assisted preprint plus
   computation and on the reduction to integer axis-parallel placements (Georgiou's Observation 1 and Lemma 2), not
   formalized. Keep the split in every headline.
5. [minor] Novelty: Zenodo record 25040606 (Z. He, "Incomparable rectangle tilings with every prescribed number of
   pieces", v1.0, ~2026-12-10; deleted by Zenodo as spam 2026-12-18; no archived copy): search snippets say it claims
   that for every k >= 7 all sufficiently large squares have exactly-k tilings, with N(9) = 70. No exact threshold, so
   it does not cover the claim (28 <= n <= 69 unaddressed), but the write-up must mention it and must not claim the
   first nine-tile family for large n. Georgiou section 5 lists k >= 9 as open.
6. [minor] Not read: Knuth TAOCP 4B exercises 374-376, Yao-Reingold-Sands 1976, CFG C5 in full (per Georgiou, Knuth
   only remarks that nine rectangles would be too many below 27). MathOverflow, Math.SE, OEIS, arXiv: nothing settling.

Residual risks: the negative half has no formal proof (Georgiou's two programs, our two, the referee's one, all
agreeing; shared reduction to lattice placements, a standard result); Georgiou's paper is not peer-reviewed; the
deleted Zenodo text could not be read; the shared Mathlib build was trusted, not rebuilt.
