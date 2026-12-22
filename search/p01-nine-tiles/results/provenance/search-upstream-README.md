# Exact incomparable-box search

Build with `clang -O3 -std=c11 -Wall -Wextra -Werror src/incomp.c -o src/incomp` from the pilot directory. The implementation uses C11 and the standard library. `check.py`, `enum_indep.py`, and `split_manifest.py` use only the Python standard library and share no implementation code with C. `find_known.py` is an optional, separate positive-witness helper requiring OR-Tools; it is never used for a nonexistence claim.

## Model and completeness

Cells have index `x + X*y + X*Y*z`. Every tiling reported has at least two pieces. The one-piece container is explored and rejected at the leaf; no theorem about minimum piece counts is used. Shapes have sorted positive integer sides; a shape is generated only if some orientation fits the container. All distinct side permutations are enumerated (two in 2D, up to six in 3D), with duplicates removed only when side lengths coincide. For unequal containers, each orientation is separately checked against the axis bounds.

**Corner-first completeness.** Let `u` be the least-index empty cell, and let `B` be its box in any completion. If the lower corner of `B` is smaller than `u` in coordinate `j`, replace just coordinate `j` of `u` by that lower coordinate. The resulting cell is in `B`, has a strictly smaller index, and is already occupied, a contradiction. Thus `B` is anchored at `u`. Trying every allowed shape and every distinct orientation there preserves every completion. Induction proves completeness, and the deterministic anchor gives each geometric tiling exactly one placement order.

**Sorted comparison.** For sorted tuples `a,b`, some axis permutation of `b` componentwise dominates `a` if and only if `a_i <= b_i` for every `i`: if `a_k > b_k`, the `d-k+1` entries of `a` at least `a_k` cannot be assigned to the at most `d-k` entries of `b` exceeding `b_k`. The reverse implication uses the identity assignment. The compatibility bitset removes exactly the shapes comparable in either direction, including the shape itself. Thus each shape is used at most once. The independent checker and independent enumerator instead test permutations directly.

**Cube-only symmetry.** A global axis permutation sends the origin piece's dimensions into non-decreasing order and preserves a cube (a square in 2D). Requiring that order preserves existence. It does not select exactly one representative per full symmetry orbit: reflections and residual axis symmetries remain. `--count-all` counts the orientations admitted by the selected symmetry mode; use `--no-symmetry` for all geometric arrangements. Unequal containers automatically disable this reduction.

**Non-triviality bound (A1).** Suppose all `k` incomparable pieces of an `n`-cube have a side `n`. Their sorted shapes are `(a_i,b_i,n)`, with `a_i<=b_i`. Incomparability forces all `a_i` distinct and, when ordered by increasing `a_i`, all `b_i` strictly decreasing. Hence `a_k>=k`, `b_k>=k`, and `n>=b_1>=b_k+k-1>=2k-1`. Therefore `n<=12` permits at most six such pieces; any tiling with at least seven pieces must contain a piece whose three sides are strictly below `n`. The code reports this property directly and never uses the bound or the literature's seven-piece lower bound for pruning.

## The only two pruning rules

* **0/1 volume subset sum:** any completion uses a subset of the still-available shapes once each, so its remaining volume must be a reachable sum of their volumes. Descending-word bitset updates implement 0/1 selection, capped at the remaining volume. A successful sum may include geometrically impossible shapes; retaining these only weakens the test. No shape is removed for failing to fit at the current anchor.
* **Anchor free-region fit:** a candidate intersecting an occupied cell or extending outside the container cannot belong to a disjoint completion. The fast implementation tests row masks; disabling this optimization falls back to literal cell-by-cell legality checking, because allowing overlaps would change the problem rather than merely disable pruning.

`--no-prune volume`, `--no-prune fit`, and `--no-prune all` disable the named optimization(s); bare `--no-prune` disables both. Synonyms are `--no-volume-prune` and `--no-fit-prune`. In mutant mode, shapes remain available and volume subset sum is bypassed because 0/1 selection would then be unsound.

## Commands and formats

```sh
src/incomp --dim 2 13 22 --first
src/incomp --dim 3 3 5 9 --no-symmetry --count-all
src/incomp --dim 3 2 2 2 --mutant --first
src/incomp --dim 3 7 7 7 --shape-set-first --count-all
src/incomp --dim 3 7 7 7 --no-prune volume --seconds 60
python3 src/check.py results/witnesses/3x5x9.json
python3 src/enum_indep.py 3 5 9
src/incomp --dim 3 3 5 9 --replay results/witnesses/3x5x9.json
```

Each stdout tiling is one JSON object with `dimension`, three `container` sides, and `pieces` as arrays `[x,y,z,a,b,c]`. In 2D, `z=0,c=1`. Stderr carries JSON statistics (nodes, tilings, elapsed seconds, nodes/second, pruning counts, completion status). `--first` stops at the first non-singleton; `--count-all` is the default. `--seconds S` sets a monotonic-clock deadline, checked every 4096 recursive nodes. A deadline or signal exits with status 3 and `incomplete`; an exhausted tree exits 0 and `done`; successful `--first` exits 0 and `first`. Statistics include initialization time; extremely small timings should not be overinterpreted. A suspended process cannot enforce a wall-clock deadline until resumed.

Supported containers have `1<=X<=64`, positive `Y,Z`, and volume at most 4096. Intended validated sizes are listed in the report. `--self-test` exhaustively checks the sorted comparator against permutation tests for sides through five, including equality. The independent enumerator materializes all placements, chooses the uncovered cell with the fewest live placements, and removes overlapping and comparable placements. It has no volume or corner-first pruning.

`--replay FILE` verifies each prefix of an explicit corner-first witness against current legality, availability, symmetry, and subset sum, including the empty and full prefixes. `--prefix-file FILE` checks a supplied prefix and exhaustively searches its continuations. The C reader accepts the six-integer piece arrays used in these generated files; it is not a general-purpose JSON library. For full schema and geometry validation use `check.py`.

The shape-set-first variant enumerates each antichain once in increasing shape-ID order, requiring total volume equal to the container, then invokes the same packing routine restricted to that set. In this variant `nodes` includes both antichain-enumeration and packing recursion, and `shape_sets` counts antichains sent to the packer. Node units therefore differ from the integrated variant.

## Independent parallel frontier

```sh
python3 src/split_manifest.py 7 7 7 --depth 2 > results/manifests/n7-depth2.jsonl
src/incomp --dim 3 7 7 7 --prefix-split 2 --manifest results/manifests/n7-depth2.jsonl --job 0/16
```

The Python generator enumerates the **unpruned** legal prefix tree. At depth two it emits a prefix; branches that complete or have no legal child before depth two are also emitted. Every tiling belongs to exactly one emitted prefix. Contiguous IDs are assigned independently of worker execution. Workers use zero-based `K/N` assignment (`id mod N = K`), replay explicitly listed pieces, and log each assigned ID as `done` or `incomplete`. A prefix disproved by volume pruning is a completed zero-node subtree. The worker header checks container, dimension, symmetry and split depth. C can independently emit its own raw frontier using `--prefix-split D` without `--manifest`; validation compares these frontiers as sets of explicit piece sequences.

`launch_parallel.py` generates the full manifest before starting workers, archives sources/binary/options/revision/hashes, streams every witness through the independent checker, and reconciles every expected ID. Missing or duplicate completions prevent a `done` result. A witness on a cube of side at most nine is saved as `results/FOUND-N.json`, independently checked, and causes the workers to stop. A time-limited run is never called exhaustive. The launcher itself was smoke-tested on n=6; full n=8 and n=9 runs are reserved for the user.

## Validation and benchmarks

`run_validations.sh` is the full suite entry point; `run_validations.py --help` exposes independently rerunnable bounded phases. `results/validation.md` contains the per-test status and exact commands, with raw stdout/stderr under `results/logs/`. The supplied secondary literature accounts are the comparison targets; this work does not claim to have inspected Jepsen's original theorem. A small standalone Lean file uses kernel `decide` (not native evaluation) for coverage and a recursive computation. It does not formalize C or prove search completeness.

`project_runtime.py N --seconds 600` generates a full independent depth-two manifest but executes only a fixed seeded stratified random sample. Eight equal-size strata sort prefixes by origin volume; sixteen prefixes are drawn without replacement from each. The same 128 subtrees are repeated for timing stability, never expanding into the rest of the frontier. The node estimator is `sum_h N_h * mean(nodes_h)`; estimated sampling variance is `sum_h N_h^2*(1-m_h/N_h)*sample_variance_h/m_h`. Time is estimated using median repeated time per sampled subtree and the same weights. The reported 16-core time is the ideal serial estimate divided by 16, excluding imbalance and setup. Repeats do not improve sampling confidence. A few very large subtrees can be missed; projections are not bounds or nonexistence results.
