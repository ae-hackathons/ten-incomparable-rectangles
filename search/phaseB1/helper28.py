#!/usr/bin/env python3
"""Planner 2026-12-21 23:45 Rio: second scheduler for the side-28 campaign, run alongside campaign28.py without
restarting it. Same dependency plan (campaign28.plan) and the same runner (run_lean.py), which now holds a per-module
lock and skips modules that already have a successful record for their current source hash. So the two schedulers
never build one module twice, and nothing already built is redone.

campaign28 takes the largest ready chunk modules first; this helper takes the smallest first, so they meet only at
the end. The helper also picks up what campaign28 marked failed (the 3 modules that hit the old 600 s limit), their
joins, Pack28.All and TenExactly.

It avoids any module currently being compiled by an older runner process (found from the running `lean -o` paths),
and starts a module only when free + inactive memory exceeds MIN_FREE_GB.

Usage: helper28.py --workers 2
"""
import argparse
import importlib.util
import pathlib
import re
import subprocess
import threading
import time

HERE = pathlib.Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location("campaign28", HERE / "campaign28.py")
campaign = importlib.util.module_from_spec(spec)
spec.loader.exec_module(campaign)
MIN_FREE_GB = 15.0


def free_gb() -> float:
    out = subprocess.run(["vm_stat"], capture_output=True, text=True).stdout
    pages = 0
    for key in ("Pages free", "Pages inactive", "Pages speculative"):
        m = re.search(key + r":\s+(\d+)", out)
        if m:
            pages += int(m.group(1))
    return pages * 16384 / 1e9


def compiling_now() -> set:
    out = subprocess.run(["ps", "-Ao", "command"], capture_output=True, text=True).stdout
    mods = set()
    for line in out.splitlines():
        m = re.search(r"/lib/lean/(AstraSquares/\S+?)\.olean", line) if "lean -M" in line else None
        if m:
            mods.add(m.group(1).replace("/", "."))
    return mods


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--workers", type=int, default=2)
    ap.add_argument("--dry-run", action="store_true")
    a = ap.parse_args()
    deps, cost = campaign.plan()
    lock = threading.Lock()
    mine: set = set()
    gave_up: set = set()
    if a.dry_run:
        built = campaign.built()
        busy = compiling_now()
        ready = sorted([m for m in deps if m not in built and m not in busy and all(d in built for d in deps[m])], key=lambda m: (cost[m] > 0, cost[m], m))
        print(f"{len(deps)} modules, {len(built & set(deps))} built, compiling now: {sorted(busy)}")
        print(f"{len(ready)} ready; first: {ready[:5]}; free+inactive {free_gb():.1f} GB")
        return

    def pick():
        built = campaign.built()
        busy = compiling_now() | mine
        ready = [m for m in deps if m not in built and m not in busy and m not in gave_up
                 and all(d in built for d in deps[m])]
        # joins and defs (cost 0) first, then the smallest chunk modules
        ready.sort(key=lambda m: (cost[m] > 0, cost[m], m))
        return ready, built

    def worker():
        while True:
            with lock:
                ready, built = pick()
                if all(m in built for m in deps):
                    return
                k = ready[0] if ready and free_gb() > MIN_FREE_GB else None
                if k:
                    mine.add(k)
            if not k:
                time.sleep(20)
                continue
            p = subprocess.run(["python3", str(HERE / "run_lean.py"), k, "--wait"], capture_output=True, text=True)
            print(p.stdout.splitlines()[0] if p.stdout else f"{k} (no output, rc={p.returncode})", flush=True)
            with lock:
                mine.discard(k)
                if p.returncode != 0:
                    gave_up.add(k)

    ts = [threading.Thread(target=worker) for _ in range(a.workers)]
    for t in ts:
        t.start()
    for t in ts:
        t.join()
    print("helper done: all side-28 modules and TenExactly built", flush=True)


if __name__ == "__main__":
    main()
