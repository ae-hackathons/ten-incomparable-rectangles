# p01-nine-tiles — astra-squares

Status: universal positive theorem proved; independent statement reviews pending.
PLAN.md is frozen; amendments D1–D6 govern this work.

The affine family is proved in Lean to have exactly nine incomparable tiles for every square side n≥28. Its coordinates
are recorded in `results/family.json` and formalized in the separate
`lean-squares/AstraSquares/` project. The theorem is
`AstraSquares.nine_tiles_from_28`, with transitive axioms only
`propext`, `Classical.choice`, and `Quot.sound`. See the
[report](results/report.md) for formulas, exact theorem names, validation and
remaining review requirements. Time-limited validation is not a negative result.

All requested boundary checks pass. Complete n=28 coordinate-set comparisons
agree across the original, modified and independent programs, including full
shape-set searches with all optional pruning disabled. The final reconciliation
has 201 passing comparisons, no failures, and one additional incomplete direct
traversal; its complete alternative and all timeouts are documented in the report.
All search processes have exited.

## Search and validation

`src/incomp.c` is a copy of the validated cube pilot search with `--exactly-k K`.
`src/incomp-original.c` is the byte-identical upstream source. Build with:

```sh
clang -O3 -std=c11 -Wall -Wextra -Werror src/incomp.c -o src/incomp
clang -O3 -std=c11 -Wall -Wextra -Werror src/incomp-original.c -o src/incomp-original
python3 src/validate.py
```

Every search has an internal deadline and an external wall cap. The validation
driver runs searches serially. One Lean process can run alongside it, with one
thread and an 11 GB memory cap; no third CPU-heavy job is started.

The new pruning rule is only a count cap. After k pieces have been placed, an
uncovered cell requires at least one further positive-area piece, so the branch
cannot complete with exactly k pieces. Complete coverage is accepted only if
the count is exactly k. The optional shape-set enumerator uses the same cap on
selected shapes. No new remaining-area or remaining-piece-count bound is used.
The original volume subset-sum and overlap checks are unchanged; their proofs
and format documentation are archived in
[the upstream README](results/provenance/search-upstream-README.md). Setting no k
leaves the original search behavior unchanged. Origin symmetry is also unchanged;
its output is not a single representative per full dihedral orbit.

`src/check.py` independently checks literal cell coverage, positivity, containment,
distinctness, and all six axis permutations for every ordered pair. It also
canonicalizes arrangements and expands square symmetries for set comparisons.
`src/validate.py` archives commands, completion status, counts, and checked witnesses.
The legacy negative logs and exact source hashes are in `results/provenance/`.

## Family and Lean

`python3 -m src.main --out results/family-instances` writes checked witnesses
for n=28..40 through the pilot entry point.

`python3 src/discover.py` searches all horizontal/vertical single-cut stretches
of the archived n=28 witnesses. For each candidate it checks incomparability at
all integer intervals determined by crossings of affine side lengths, including
the final unbounded interval. It then independently checks sampled full tilings.
This discovery calculation is not the universal proof; the Lean family theorem
provides that proof.

```sh
python3 src/build_lean.py Defs Smoke Bridge Geometry Statement Family Audit Root
python3 src/audit_lean.py
```

The driver runs one Lean module at a time with a 240-second cap per module. It
never runs `lake update` or modifies the frozen `Defs.lean`. No work is placed in
the other worker's `lean/` project.

Any eventual “iff n≥28” claim must label its halves: the positive half is the
Lean family theorem; the negative half uses external exhaustive computation and
Georgiou's Theorem 1 and uniqueness result at n=27. No general finiteness claim
is used. Two blind statement reviews remain required before claiming the
plan's fully reviewed outcome.

## Independent staircase cross-check

`src/staircase.c` is a separate square-specific set-first program. Sort each
rectangle's sides as a≤b. For incomparable shapes, increasing a forces b to
strictly decrease; equal short or long sides would make a pair comparable.
Conversely every strict staircase is pairwise incomparable. The selector visits
every such finite set exactly once, extending it with each larger short side
and smaller long side. Each shape must fit in the square, so its long side is
at most n. It skips only a choice whose area would exceed n², and stops adding
shapes at the requested count; both are necessary conditions. A complete set
must have area exactly n² and exactly k shapes (or at least two when k is off).
There is no residual-area upper bound or residual-piece-count bound.

For each set, the packer tries every unused shape and both distinct orientations
at the first unfilled cell. In any completion, the tile covering that cell must
have its lower-left corner there: an earlier lower coordinate would force it to
cover an already filled cell. Each placement is tested for containment and
non-overlap. At depth k, disjoint contained rectangles have total area n², so
every integer cell is covered. Origin sorting is the same square symmetry
reduction as p01 and can be disabled. Thus the emitted coordinate set can be
compared directly with the original probe, or with the independent p02 output
with symmetry disabled. This program is a further cross-check, not a substitute
for labelling incomplete validations of the modified p01 executable.

Build the staircase cross-check with
`clang -O3 -std=c11 -Wall -Wextra -Werror src/staircase.c -o src/staircase`.
Run `python3 src/finish_validation.py` in the second CPU slot only after Lean
exits; it has a four-hour global cap and a cap on each search. Reconcile finished
runs with `python3 src/summarize_validation.py`. Full-root runs, seeded searches,
first-found exits, and incomplete runs remain separate in the saved metadata.
