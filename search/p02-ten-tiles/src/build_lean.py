"""Sequential `lake build` driver for the ten-tile modules: one module per lake call.

Each call builds exactly one new module whose imports are already built, so at most
one Lean process runs at a time. Runs at background priority with a wall cap, samples
the peak resident memory of the lean child, and archives the log and a meta record
(command, seconds, status, peak RSS, source SHA-256) under results/lean/.
"""

from __future__ import annotations

import hashlib
import json
import os
import signal
import subprocess
import sys
import time
from pathlib import Path

PILOT = Path(__file__).resolve().parents[1]
PROJECT = PILOT.parents[3] / "lean-squares"
LOGS = PILOT / "results" / "lean"
CAP_SECONDS = 2400


def peak_rss_kb(root_pid: int) -> int:
    """Total RSS (KB) of the process tree under root_pid."""
    out = subprocess.run(["ps", "-axo", "pid=,ppid=,rss="], capture_output=True, text=True).stdout
    children: dict[int, list[int]] = {}
    rss: dict[int, int] = {}
    for line in out.splitlines():
        pid, ppid, r = (int(v) for v in line.split())
        children.setdefault(ppid, []).append(pid)
        rss[pid] = r
    total, stack = 0, [root_pid]
    while stack:
        p = stack.pop()
        total += rss.get(p, 0)
        stack.extend(children.get(p, []))
    return total


def build(module: str) -> int:
    LOGS.mkdir(parents=True, exist_ok=True)
    src = PROJECT / (module.replace(".", "/") + ".lean")
    source_hash = hashlib.sha256(src.read_bytes()).hexdigest()
    cmd = ["taskpolicy", "-b", "nice", "-n", "15", "lake", "build", module]
    short = module.split(".")[-1]
    start = time.monotonic()
    peak = 0
    with (LOGS / f"{short}.log").open("w") as out:
        p = subprocess.Popen(cmd, cwd=PROJECT, stdout=out, stderr=subprocess.STDOUT, start_new_session=True)
        status: int | str
        while True:
            try:
                status = p.wait(timeout=5)
                break
            except subprocess.TimeoutExpired:
                peak = max(peak, peak_rss_kb(p.pid))
                if time.monotonic() - start > CAP_SECONDS:
                    os.killpg(p.pid, signal.SIGKILL)
                    p.wait()
                    status = "timeout"
                    break
    meta = {"command": cmd, "cwd": str(PROJECT), "seconds": time.monotonic() - start, "status": status,
            "peak_rss_mb_sampled": round(peak / 1024, 1), "source_sha256": source_hash}
    (LOGS / f"{short}.meta.json").write_text(json.dumps(meta, indent=2) + "\n")
    print(module, status, f"{meta['seconds']:.1f}s", f"{meta['peak_rss_mb_sampled']} MB", flush=True)
    return 0 if status == 0 else 1


if __name__ == "__main__":
    for m in sys.argv[1:]:
        if build(m):
            print((LOGS / f"{m.split('.')[-1]}.log").read_text())
            raise SystemExit(1)
