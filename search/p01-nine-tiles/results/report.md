# p01-nine-tiles — universal positive theorem proved

Worker: astra-squares. **Every integer square side n≥28 has an explicit
nine-tile incomparable tiling, proved in Lean against the frozen definitions.**
The encoding bridge, Euclidean bridge, family proof and combined axiom audit
pass. The exact theorem and its complete domain appear below. The two blind
statement reviews and referee acceptance remain outstanding; this report does
not claim the plan's fully reviewed outcome.

## Theorem and explicit family

The requested positive statement is `AstraSquares.NineTilesFrom28` in
[Statement.lean](../../../../../lean-squares/AstraSquares/Statement.lean).
The proved theorem in [Family.lean](../../../../../lean-squares/AstraSquares/Family.lean)
is `AstraSquares.nine_tiles_from_28`:

```lean
∀ n : ℕ, 28 ≤ n → ∃ T : Finset Box,
  IsIncomparableTilingIn ![n,n,1] T ∧ T.card = 9
```

Let **t=n−28**, an arbitrary natural number. Each row gives `(x,y,width,height)`;
all boxes additionally have `z=0` and height in the third dimension `c=1`.

| Tile | x | y | width | height |
|---|---:|---:|---:|---:|
| 1 | 0 | 0 | 1 | 28+t |
| 2 | 1 | 0 | 2 | 25+t |
| 3 | 3 | 0 | 7 | 17+t |
| 4 | 10 | 0 | 18+t | 6 |
| 5 | 10 | 6 | 9+t | 11+t |
| 6 | 19+t | 6 | 5 | 19+t |
| 7 | 24+t | 6 | 4 | 22+t |
| 8 | 3 | 17+t | 16+t | 8 |
| 9 | 1 | 25+t | 23+t | 3 |

The exact domain is every integer **n≥28**, with **N0=28**, no residue classes
and no exceptional small sizes. The construction comes from stretching the first
archived n=28 witness across x=10 and y=6. All coordinates and side lengths are
affine in t. `src/main.py` materializes the formulas; independent certificates
for every n=28..40 are in `results/family-instances/witnesses.jsonl`.

The sorted side pairs, ordered by short side, are

```
(1,28+t), (2,25+t), (3,23+t), (4,22+t), (5,19+t),
(6,18+t), (7,17+t), (8,16+t), (9+t,11+t).
```

Short sides strictly increase and long sides strictly decrease for every t≥0.
Coverage can be read from six vertical strips with x-endpoints
`0,1,3,10,19+t,24+t,28+t`; each strip is filled by vertically stacked tiles.
The Lean coverage prototype already checks symbolically, without enumerating t.

![Nine-tile family at n=28 and n=40](family.svg)

## Lean family proof

`AstraSquares.family_is_tiling` proves positivity, containment, coverage,
disjointness and pairwise incomparability for every natural stretch parameter.
`AstraSquares.family_card` proves that the explicit finset has nine distinct
boxes. `AstraSquares.nine_tiles_from_28` combines them at exactly the requested
statement. The full Family module compiled successfully; its transitive axiom
output is:

```
'AstraSquares.family_covers' depends on axioms: [propext, Classical.choice, Quot.sound]
'AstraSquares.family_is_tiling' depends on axioms: [propext, Classical.choice, Quot.sound]
'AstraSquares.nine_tiles_from_28' depends on axioms: [propext, Classical.choice, Quot.sound]
```

The raw output and capped command are in [lean/Family.log](lean/Family.log) and
[lean/Family.meta.json](lean/Family.meta.json). No finite-witness gap remains:
N0=28. The symbolic coverage prototype compiled during the first hour of Lean
work. The proof uses linear arithmetic for arbitrary t; sampled witnesses are
not premises of the theorem.

## Encoding bridge

The following bridge lemmas have compiled with transitive axioms exactly
`[propext, Classical.choice, Quot.sound]` in
[Bridge.lean](../../../../../lean-squares/AstraSquares/Bridge.lean):

- `AstraSquares.fits_box_iff`: arbitrary three-axis fitting of positive
  height-one boxes iff sorted planar side pairs compare coordinatewise.
  Planar sides equal to one are included.
- `AstraSquares.planar_tiling_iff`: the complete planar lattice-cell tiling
  predicate iff the image finset is a tiling in the frozen box definitions.
- `AstraSquares.tiling_has_planar_preimage`: every tiling of `![n,n,1]` comes
  from a rectangle finset of exactly the same cardinality.

`AstraSquares.coverage_real_iff` proves equivalence with coverage of the closed
Euclidean square (including its boundary); `AstraSquares.interior_disjoint_iff`
proves equivalence with disjoint open interiors. `AstraSquares.geometric_box_iff`
combines these with the height-one bridge for every positive n. These theorems
are in [Geometry.lean](../../../../../lean-squares/AstraSquares/Geometry.lean) and concern
integer-coordinate rectangles; no arbitrary-placement integrality theorem is
formalized. All twelve declarations in `results/lean/Audit.log` have exactly the
three permitted transitive axioms. The project root also compiles. The machine
audit in `results/lean/audit.json` verifies the axioms, source hashes, absence of
prohibited proof constructs, and the frozen Defs hash.

## Computational validation

The copied p01 search adds only `--exactly-k K`, a count cap and exact-count
acceptance. No new area bound was introduced. The original pruning rules and
origin symmetry convention are unchanged. The independent witness checker
checks every cell and all six axis permutations for every ordered tile pair.
The comparator self-test passed 1,450 cases and the checker rejected five
deliberately corrupted certificates.
The final audit independently rechecks all **526 emitted witness records from
288 search runs** and matches each run's recorded counts; see
[final-witness-audit.json](validation/final-witness-audit.json).

The required complete root comparisons all pass:

| Run | Complete output | Canonical-set comparison |
|---|---|---|
| Modified p01, k off, n=27 | 8 eight-tile arrangements | Byte-identical to archived unmodified p01 |
| Modified p01, k off, n=28 | 8 eight-tile + 24 nine-tile arrangements | Byte-identical to archived unmodified probe |
| Modified p01, k=9, n=28 | 24 nine-tile arrangements | Byte-identical to the probe filtered to nine tiles |
| Independent p02, n=27, no symmetry | 16 eight-tile arrangements | Exactly the orbit expansion of p01 |
| Independent p02, n=28, no symmetry | 16 eight-tile + 48 nine-tile arrangements | Nine-tile set exactly the orbit expansion of the probe |
| Separate staircase enumerator, k=9, n=28 | 24 nine-tile arrangements | Exactly the probe's nine-tile coordinate set |

The disabled-cap n=27 and n=28 runs visit exactly the original node counts,
2,546,675,176 and 5,489,292,791 respectively. The exact-nine n=28 run also visits
5,489,292,791 nodes. Completion metadata and commands are saved under
`validation/retry-*.meta.json`; byte comparisons are in
[disabled-k-byte-identity.json](validation/disabled-k-byte-identity.json) and
[exact-nine-byte-identity.json](validation/exact-nine-byte-identity.json).

All **198 core canonical-set comparisons pass**: the six root comparisons above
and 192 prefix comparisons at n=28. The latter use each of the 24 nine-tile
probe witnesses' first three pieces, both original and modified programs,
and default/no-volume/no-fit/no-pruning configurations. All these completions
finish and return the same nine-tile sets. Separately, eight full-root 13×22
runs (both programs and all four pruning configurations) finish with exactly
the same four seven-tile arrangements. These tests compare coordinates, not
just counts. Origin sorting does not choose a single representative of each
full dihedral orbit; the 24 nine-tile outputs at n=28 form six such orbits and
two shape sets.

The full n=28 comparison with **all optional pruning disabled** also completes
using the existing shape-set-first mode. The unmodified program returns all
32 probe arrangements (8 eight-tile and 24 nine-tile); the modified program
with k=9 returns exactly the same 24 nine-tile arrangements. Both complete
coordinate sets agree with the corresponding probe sets, and the modified
output is byte-identical to the original output filtered to nine pieces;
see [all-off-byte-identity.json](validation/all-off-byte-identity.json). The commands and
completion records are
[all-off-shape-original28.meta.json](validation/all-off-shape-original28.meta.json)
and [all-off-shape-exact9-28.meta.json](validation/all-off-shape-exact9-28.meta.json).
Together with the original program's all-count comparison, these add three
passing comparisons: the final total is **201 PASS, 0 FAIL, 1 INCOMPLETE**.
The incomplete comparison is the separate direct traversal described below;
it is not used as an exhaustive certificate.

Seeded first-found searches with the modified program produced checked
nine-tile witnesses for every n=28..40, eight-tile
witnesses for every n=27..33, and a seven-tile witness at n=34. The seed is only
the first three tiles; the remaining pieces are found by the search. The
staircase enumerator also completed the eight-tile negative check at n=26.

All requested boundary checks pass in the modified p01 program:

| Pieces | Square sides | Result and scope |
|---|---|---|
| 8 | 26 | Exhaustive search completed, zero tilings |
| 8 | 27..33 | One checked seeded first-found witness at every size |
| 7 | 27..33 | Exhaustive searches completed, zero tilings at every size |
| 7 | 34 | One checked seeded first-found witness |
| 9 | 28..40 | One checked seeded first-found witness at every size |

The completed negative boundary runs use the existing shape-set-first mode
with volume pruning disabled. Their metadata is `shape-k8-26`, `shape-k7-27`
through `shape-k7-30`, `long-shape-k7-31`, `long-shape-k7-32`, and
`final-shape-k7-33`. The last visits 3,098,929,015 nodes and completes with zero
tilings. The independent staircase enumerator additionally completes the
seven-tile negative checks at n=27..32; its n=33 trial reaches its 300-second
cap and is not used as a negative certificate.

The initial unseeded first-found searches for n=28..40 hit their 90-second
caps. They are not successful unseeded searches or complete enumerations;
the seeded searches and explicit family certificates are recorded separately.
Older shorter root runs also timed out and are superseded by the completed
root comparisons above. Every run retains its own exit code, command, elapsed
time and stdout; the full reconciliation is in
[validation/status.md](validation/status.md),
[validation/comparisons.json](validation/comparisons.json) and
[validation/summary.json](validation/summary.json). No time-limited run is
evidence of nonexistence. The additional direct n=28 exact-nine traversal
with all optional pruning disabled reaches its 1,800-second cap after emitting
17 valid witnesses. It remains incomplete, even though the full shape-set-first
pruning comparisons above complete. All search processes have now exited.

## External negative half and scope

Any eventual statement “nine tiles iff n≥28” has two different sources:
**the positive half is the Lean family proof; the negative half is external
computation and literature**, not a Lean exclusion theorem. For positive n≤26
and for the uniqueness of the eight-tile set at n=27, the external reference is
[Georgiou, arXiv 2609.19536v2, Theorem 1 and Proposition 3](https://arxiv.org/html/2609.19536v2).
The two cube programs' existing negative logs and source hashes are archived
under `results/provenance/`;
[negative-range-audit.json](provenance/negative-range-audit.json) records complete
zero-tiling results for both programs at every n=1..26. The p02 square-specific
log is extracted in [p02-square-extract.txt](provenance/p02-square-extract.txt).
A fresh independent complete n=27 run is also saved.
The n=0 degenerate case is excluded by positivity and containment; no separate
Lean exclusion theorem for it is asserted here. No general finiteness argument
is used or claimed.

## Review status and reproducibility

The two blind statement reviews (Astra and Claude) and referee acceptance have
not been performed. [review-request.md](review-request.md) supplies the blind
statement review packet; [self-review.md](self-review.md) is this worker's
own review and does not replace either independent verdict. There is no Lean
negative theorem, no Lean classification iff, no formal arbitrary-placement integrality
reduction, and no ten-tile investigation in this pilot.

From the pilot directory, reproduce the family and verify the existing audit:

```sh
python3 -m src.main --out results/family-instances
python3 src/summarize_validation.py
python3 src/audit_lean.py
```

To rebuild the Lean modules sequentially (one thread, 11 GB, 240 seconds per
module), use `python3 src/build_lean.py Defs Smoke Bridge Geometry Statement Family Audit Root`.
Source and toolchain provenance is archived in `provenance/`; each search has
an internal time cap and an external wall cap. At most two search processes
ran concurrently, and at most one Lean process ran at a time.

PLAN.md and the frozen Defs.lean have not been edited. The Defs SHA-256 is
`be0d3874c85540325b1c96535bdfaf4393ea71680406640b2f3f5908abb3ffb5`.
