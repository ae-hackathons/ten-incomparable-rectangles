"""Summarise program 1's first-found exactly-10 runs (results/runs/first10-*), checking each find."""

from __future__ import annotations

import json
from pathlib import Path

from check import check, iter_records

RUNS = Path(__file__).resolve().parents[1] / "results" / "runs"


def main() -> None:
    rows = []
    for n in range(29, 37):
        stem = RUNS / f"first10-{n}"
        if not stem.with_suffix(".meta.json").exists():
            rows.append({"n": n, "job": stem.name, "ran": False})
            continue
        meta = json.loads(stem.with_suffix(".meta.json").read_text())
        stats = [json.loads(x) for x in stem.with_suffix(".err").read_text().splitlines() if x.startswith("{")]
        found = 0
        for cont, ps in iter_records(stem.with_suffix(".jsonl")):
            check(cont, ps, 10)
            found += 1
        s = stats[-1] if stats else {}
        rows.append({"n": n, "job": stem.name, "ran": True, "exit": meta["status"], "found_checked": found,
                     "program_status": s.get("status"), "nodes": s.get("nodes"), "seconds": s.get("seconds")})
    out = RUNS.parent / "first-found.json"
    out.write_text(json.dumps(rows, indent=2) + "\n")
    for r in rows:
        print(r)


if __name__ == "__main__":
    main()
