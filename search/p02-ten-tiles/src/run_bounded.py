"""Run one search command at background priority with a hard wall cap.

The command is wrapped as `taskpolicy -b nice -n 15 <command>`. Stdout goes to
<out>.jsonl, stderr to <out>.err, and <out>.meta.json records the exact command,
cap, elapsed time, exit status, binary SHA-256 and (for JSON-lines output) the
tally of tilings by piece count plus the program's own summary line.
"""

from __future__ import annotations

import argparse
import collections
import hashlib
import json
import subprocess
import time
from datetime import datetime, timezone
from pathlib import Path


def sha256(path: Path) -> str | None:
    return hashlib.sha256(path.read_bytes()).hexdigest() if path.is_file() else None


def tally(jsonl: Path) -> tuple[dict[str, int], list[dict]]:
    counts: collections.Counter[int] = collections.Counter()
    summaries: list[dict] = []
    for line in jsonl.read_text().splitlines():
        if not line.startswith("{"):
            continue
        rec = json.loads(line)
        if rec.get("type") == "tiling":
            pieces = rec.get("pieces", rec.get("boxes"))
            counts[len(pieces)] += 1
        elif rec.get("type") in ("summary", "stats", "done"):
            summaries.append(rec)
        elif "nodes" in rec:
            summaries.append(rec)
    return {str(k): v for k, v in sorted(counts.items())}, summaries


def main() -> None:
    p = argparse.ArgumentParser()
    p.add_argument("--seconds", type=int, required=True)
    p.add_argument("--out", type=Path, required=True, help="output stem (no suffix)")
    p.add_argument("command", nargs=argparse.REMAINDER)
    a = p.parse_args()
    cmd = a.command[1:] if a.command and a.command[0] == "--" else a.command
    a.out.parent.mkdir(parents=True, exist_ok=True)
    wrapped = ["taskpolicy", "-b", "nice", "-n", "15", *cmd]
    started = datetime.now(timezone.utc).isoformat()
    t0 = time.monotonic()
    out_path = a.out.with_suffix(".jsonl")
    err_path = a.out.with_suffix(".err")
    with out_path.open("w") as o, err_path.open("w") as e:
        try:
            r = subprocess.run(wrapped, stdout=o, stderr=e, timeout=a.seconds)
            status: int | str = r.returncode
        except subprocess.TimeoutExpired:
            status = "wall-cap-timeout"
    counts, summaries = tally(out_path)
    meta = {
        "command": wrapped,
        "binary_sha256": sha256(Path(cmd[0])),
        "cap_seconds": a.seconds,
        "started_utc": started,
        "elapsed_seconds": time.monotonic() - t0,
        "status": status,
        "tilings_by_piece_count": counts,
        "summaries": summaries,
    }
    a.out.with_suffix(".meta.json").write_text(json.dumps(meta, indent=2) + "\n")
    print(json.dumps({"out": str(a.out), "status": status, "counts": counts}))
    raise SystemExit(0 if status == 0 else 1)


if __name__ == "__main__":
    main()
