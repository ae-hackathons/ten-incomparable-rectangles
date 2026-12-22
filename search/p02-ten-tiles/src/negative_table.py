"""Tabulate program 2's complete square enumerations (n = 1..30) by piece count.

Every tiling record is re-checked with check.check; a run counts only if program 2's own
summary says complete and not timed out, and the wrapper exit status is 0.
"""

from __future__ import annotations

import collections
import json
from pathlib import Path

from check import check, iter_records

RUNS = Path(__file__).resolve().parents[1] / "results" / "runs"


def main() -> None:
    rows = []
    for n in range(1, 31):
        stem = RUNS / f"p2-n{n}-complete"
        meta = json.loads(stem.with_suffix(".meta.json").read_text())
        summ = meta["summaries"][-1]
        counts: collections.Counter[int] = collections.Counter()
        for cont, ps in iter_records(stem.with_suffix(".jsonl")):
            check(cont, ps)
            counts[len(ps)] += 1
        ok = meta["status"] == 0 and summ["complete"] and not summ["timed_out"]
        assert ok, n
        assert sum(counts.values()) == summ["solutions"], n
        rows.append({"n": n, "job": stem.name, "complete": ok, "nodes": summ["nodes"],
                     "seconds": summ["seconds"], "tilings": summ["solutions"],
                     "by_piece_count": {str(k): v for k, v in sorted(counts.items())},
                     "ten_tile": counts.get(10, 0)})
    out = RUNS.parent / "negative-table.json"
    out.write_text(json.dumps(rows, indent=2) + "\n")
    for r in rows:
        print(r["n"], r["nodes"], r["seconds"], r["by_piece_count"])
    assert all(r["ten_tile"] == 0 for r in rows if r["n"] <= 28)
    print("no ten-tile tiling for any n <= 28; checked", sum(r["tilings"] for r in rows), "tilings")


if __name__ == "__main__":
    main()
