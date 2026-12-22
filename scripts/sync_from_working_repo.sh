#!/usr/bin/env bash
# Refresh this publication repo from the working repo (the source of truth).
#
# Usage: scripts/sync_from_working_repo.sh
#   W=/path/to/astra-open-problem scripts/sync_from_working_repo.sh
#
# W defaults to ../../../smallest-incomparable-cube/code/astra-open-problem relative to this repo (the two entries
# share one working repo). Nothing in W is modified. Copies the Lean project (without .lake/), the search programs and
# their outputs, and the checks. Run it again before pushing to pick up the independent rebuild's receipts and the
# exact-threshold referee report if they were still being written.
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
W="${W:-$REPO/../../../smallest-incomparable-cube/code/astra-open-problem}"
[ -d "$W/lean-squares" ] || { echo "working repo not found: set W" >&2; exit 1; }
W="$(cd "$W" && pwd)"

SQ="$W/directions/incomparable-squares"
P1="$SQ/pilots/p01-nine-tiles"
P2="$SQ/pilots/p02-ten-tiles"
P3="$SQ/pilots/p03-exact-thresholds"
PA="$P3/results/phaseA"
PB="$P3/results/phaseB1"

# Compiled programs, caches, lock files and OS files never enter the repo.
EXCLUDES=(--exclude '.DS_Store' --exclude '__pycache__/' --exclude '*.pyc' --exclude '*.dSYM/' --exclude '*.o'
          --exclude 'a.out' --exclude '.lake/' --exclude '.gitkeep' --exclude '*.lock' --exclude '*.bak-*'
          --exclude 'incomp' --exclude 'incomp-original' --exclude 'staircase' --exclude 'recheck'
          --exclude 'gridsearch' --exclude 'structsearch' --exclude 'structsearch2')

copy_dir() {  # copy_dir SRC DEST [extra rsync args...]; DEST mirrors SRC
  local src="$1" dest="$2"; shift 2
  mkdir -p "$dest"
  rsync -a --delete "${EXCLUDES[@]}" "$@" "$src/" "$dest/"
}

copy_files() {  # copy_files DEST_DIR FILE...; files that do not exist yet are skipped with a note
  local dest="$1"; shift
  mkdir -p "$dest"
  for f in "$@"; do
    if [ -e "$f" ]; then cp -p "$f" "$dest/"; else echo "  (not yet present: ${f#"$W"/})"; fi
  done
}

echo "== lean/"
copy_files "$REPO/lean" "$W/lean-squares/lakefile.toml" "$W/lean-squares/lean-toolchain" \
  "$W/lean-squares/lake-manifest.json" "$W/lean-squares/AstraSquares.lean"
copy_dir "$W/lean-squares/AstraMath" "$REPO/lean/AstraMath"
copy_dir "$W/lean-squares/AstraSquares" "$REPO/lean/AstraSquares"
# The AstraMath files are copies of the cube project's; their hashes show they are byte-identical to it.
(cd "$REPO/lean" && find AstraMath -type f -name '*.lean' -print0 | LC_ALL=C sort -z | xargs -0 shasum -a 256) \
  > "$REPO/lean/AstraMath.sha256"

echo "== search/"
copy_dir "$SQ/referee" "$REPO/search/referee" --exclude '/*.md'
copy_files "$REPO/search/phaseA" "$PA/setsearch.c" "$PA/candidate_work.c" "$PA/run_c.py" "$PA/run_lean.py" \
  "$PA/lean_child.py" "$PA/generate_probes.py" "$PA/reference_controls.py" "$PA/summarize_measurements.py" \
  "$PA"/c-*.log "$PA/c-summary.json" "$PA/candidate-counts.json" "$PA/control-shapes.json" \
  "$PA/reference-controls.json" "$PA/probe-manifest.json"
copy_files "$REPO/search/phaseB1" "$PB/splitsearch.c" "$PB/cand.py" "$PB/gen_all.py" "$PB/gen_cand.py" \
  "$PB/gen_pack.py" "$PB/run_lean.py" "$PB/lean_child.py" "$PB/campaign28.py" "$PB/helper28.py" \
  "$PB/summarize_b1.py" "$PB/figure_rate.py" "$PB/pack27-manifest.json" "$PB/pack28-manifest.json" \
  "$PB/pack28-shards.csv" "$PB/cand28-plan.json" "$PB/queue27.txt" "$PB/queue27.out" "$PB/gen28.out" \
  "$PB/calib28.out" "$PB/rates.json" "$PB/split-27-10-T3000.log" "$PB/split-28-10-T3000.log"
for p in "$P1" "$P2"; do
  name="$(basename "$p")"
  copy_dir "$p/src" "$REPO/search/$name/src"
  copy_dir "$p/results" "$REPO/search/$name/results" --exclude '/statement-review/' \
    --exclude '/planner-verification-ten.md'
  copy_files "$REPO/search/$name" "$p/PLAN.md" "$p/README.md"
done

echo "== checks/"
copy_dir "$P1/results/statement-review" "$REPO/checks/statement-review/nine"
copy_dir "$P2/results/statement-review" "$REPO/checks/statement-review/ten"
copy_dir "$P3/results/statement-review" "$REPO/checks/statement-review/exact"
copy_files "$REPO/checks" "$P2/results/planner-verification-ten.md"
copy_files "$REPO/checks/referee" "$SQ/referee/2026-12-21-referee-nine-tiles.md" \
  "$SQ/referee/2026-12-21-referee-ten-tiles.md" "$SQ/referee/2026-12-22-referee-ten-exact.md"
copy_files "$REPO/checks/plan-review" "$P3/PLAN.md" "$P3/review/feasibility.md" "$P3/review/methodologist.md"
copy_files "$REPO/checks/phaseA" "$PA/REPORT.md" "$PA/BRIEF.md" "$PA/worker-final.md" "$PA/lean-runs.jsonl" \
  "$PA/measurements.csv" "$PA/projection.json" "$PA/source-hashes.json" "$PA/dependency-hashes.json" \
  "$PA/frozen-hashes.json" "$PA/archived-source-hashes.json" "$PA/environment-notes.json" "$PA/quota-checks.jsonl"
copy_files "$REPO/checks/phaseB1" "$PB/REPORT.md" "$PB/lean-runs.jsonl" "$PB/campaign28.log" "$PB/helper28.log" \
  "$PB/measurements.csv" "$PB/source-hashes.json"
copy_dir "$PB/figures" "$REPO/checks/phaseB1/figures"
# Per-module compile logs (each ends with the module's #print axioms output), time and memory records.
copy_dir "$PB/logs" "$REPO/checks/phaseB1/logs"
mkdir -p "$REPO/checks/phaseA/logs"
rsync -a --delete "${EXCLUDES[@]}" --include 'AstraSquares.*' --include 'AstraMath.*' --exclude '*' \
  "$PA/" "$REPO/checks/phaseA/logs/"
copy_files "$REPO/checks/rebuild" "$P3/results/rebuild/rebuild_ten.py" "$P3/results/rebuild/rebuild-ten-planner.jsonl" \
  "$P3/results/rebuild/rebuild-planner-console.log"

echo "== check: no compiled binaries, no file over 95 MB"
find "$REPO" -path "$REPO/.git" -prune -o -path "$REPO/lean/.lake" -prune -o -type f -print0 \
  | xargs -0 file | grep -E "Mach-O|ELF|PE32" && { echo "binary found" >&2; exit 1; } || true
find "$REPO" -path "$REPO/.git" -prune -o -type f -size +95M -print | grep . && { echo "file over 95 MB" >&2; exit 1; } || true
echo "done"

# Remove the author's local folder paths from the copied records (publication rule).
python3 "$REPO/scripts/scrub_local_paths.py"
