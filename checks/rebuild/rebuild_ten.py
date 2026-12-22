"""Planner's independent rebuild of the ten-tile exact theorem (written 2026-12-21, before the side-28 run ended).

Recompiles, from source, every lean-squares module in the import closure of the target into a FRESH build
directory (default outside iCloud), with only the shared Mathlib package oleans on LEAN_PATH. Nothing is read from
or written to the project's own `.lake/build`. Then prints the final statement and its axioms from the fresh build.

Usage:
  python3 rebuild_ten.py --dry-run
  python3 rebuild_ten.py --build ~/data/astra-math/rebuild-ten-planner --workers 10
"""
from __future__ import annotations

import argparse
import concurrent.futures as cf
import datetime
import hashlib
import json
import os
import pathlib
import re
import subprocess
import sys
import threading
import time

HERE = pathlib.Path(__file__).resolve().parent
ROOT = HERE.parents[5]
PROJECT = ROOT / "lean-squares"
TOOLCHAIN = pathlib.Path.home() / ".elan/toolchains/leanprover--lean4---v4.37.1"
PACKAGES = ["Cli", "batteries", "Qq", "aesop", "proofwidgets", "importGraph", "LeanSearchClient", "plausible", "mathlib"]
IMPORT_RE = re.compile(r"^\s*import\s+(.+)$")


def source_of(module: str) -> pathlib.Path:
    return PROJECT / pathlib.Path(*module.split(".")).with_suffix(".lean")


def imports_of(module: str) -> list[str]:
    out = []
    for line in source_of(module).read_text().splitlines():
        t = line.strip()
        if not t or t.startswith("--"):
            continue
        m = IMPORT_RE.match(line)
        if not m:
            break  # imports must precede everything else in a Lean 4 file
        out.extend(m.group(1).split())
    return [x for x in out if source_of(x).exists()]


def closure(target: str) -> dict[str, list[str]]:
    deps: dict[str, list[str]] = {}
    stack = [target]
    while stack:
        m = stack.pop()
        if m in deps:
            continue
        deps[m] = imports_of(m)
        stack.extend(deps[m])
    return deps


def build_one(module: str, build: pathlib.Path, seconds: int, logdir: pathlib.Path) -> dict:
    src = source_of(module).relative_to(PROJECT)
    dst = (build / src).with_suffix(".olean")
    dst.parent.mkdir(parents=True, exist_ok=True)
    env = os.environ.copy()
    pk = PROJECT / ".lake/packages"
    env["LEAN_PATH"] = ":".join([str((pk / n / ".lake/build/lib/lean").resolve()) for n in PACKAGES] + [str(build), str(TOOLCHAIN / "lib/lean")])
    cmd = ["/usr/bin/nice", "-n", "10", str(TOOLCHAIN / "bin/lean"), "-M", "5500", "-o", str(dst), str(src)]
    start = time.monotonic()
    with (logdir / f"{module}.log").open("w") as out:
        p = subprocess.Popen(cmd, cwd=PROJECT, env=env, stdout=out, stderr=subprocess.STDOUT, start_new_session=True)
        reason = None
        while True:
            pid, status, ru = os.wait4(p.pid, os.WNOHANG)
            if pid:
                rc = os.waitstatus_to_exitcode(status)
                break
            if time.monotonic() - start > seconds:
                reason = "time limit"
                os.killpg(p.pid, 15)
            time.sleep(0.5)
    return dict(module=module, exit_code=rc, stop_reason=reason, wall=round(time.monotonic() - start, 2),
                user=round(ru.ru_utime, 2), sys=round(ru.ru_stime, 2), peak_rss_gb=round(ru.ru_maxrss / 1e9, 3),
                source_sha256=hashlib.sha256(source_of(module).read_bytes()).hexdigest(),
                finished_utc=datetime.datetime.now(datetime.timezone.utc).isoformat())


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--target", default="AstraSquares.TenExactly")
    ap.add_argument("--build", default=str(pathlib.Path.home() / "data/astra-math/rebuild-ten-planner"))
    ap.add_argument("--workers", type=int, default=2)
    ap.add_argument("--seconds", type=int, default=1800)
    ap.add_argument("--dry-run", action="store_true")
    ap.add_argument("--resume", action="store_true", help="continue in an existing build dir: skip modules with a successful receipt for the same source hash and an olean present")
    a = ap.parse_args()
    deps = closure(a.target)
    print(f"{len(deps)} modules in the closure of {a.target}", flush=True)
    if a.dry_run:
        kinds: dict[str, int] = {}
        for m in deps:
            k = ".".join(m.split(".")[:3])
            kinds[k] = kinds.get(k, 0) + 1
        for k, v in sorted(kinds.items(), key=lambda kv: -kv[1])[:12]:
            print(f"  {v:5d} {k}")
        return
    build = pathlib.Path(a.build).expanduser()
    if build.exists() and any(build.iterdir()) and not a.resume:
        raise SystemExit(f"refusing to reuse a non-empty build dir without --resume: {build}")
    build.mkdir(parents=True, exist_ok=True)
    logdir = HERE / ("logs-" + build.name)
    logdir.mkdir(exist_ok=True)
    receipts = HERE / f"{build.name}.jsonl"
    done: set[str] = set()
    if a.resume and receipts.exists():
        for line in receipts.read_text().splitlines():
            r = json.loads(line)
            m = r["module"]
            olean = (build / source_of(m).relative_to(PROJECT)).with_suffix(".olean")
            if (m in deps and r["exit_code"] == 0 and not r["stop_reason"] and olean.exists()
                    and r["source_sha256"] == hashlib.sha256(source_of(m).read_bytes()).hexdigest()):
                done.add(m)
        print(f"resume: {len(done)} modules already rebuilt in {build}", flush=True)
    failed: set[str] = set()
    running: set[str] = set()
    lock = threading.Lock()

    def ready() -> list[str]:
        return [m for m in deps if m not in done and m not in failed and m not in running and all(d in done for d in deps[m])]

    with cf.ThreadPoolExecutor(max_workers=a.workers) as ex:
        futs: dict[cf.Future, str] = {}
        while True:
            with lock:
                for m in ready()[: a.workers - len(running)]:
                    running.add(m)
                    futs[ex.submit(build_one, m, build, a.seconds, logdir)] = m
            if not futs:
                break
            fin, _ = cf.wait(list(futs), return_when=cf.FIRST_COMPLETED)
            for f in fin:
                m = futs.pop(f)
                r = f.result()
                with receipts.open("a") as out:
                    out.write(json.dumps(r) + "\n")
                with lock:
                    running.discard(m)
                    (done if r["exit_code"] == 0 and not r["stop_reason"] else failed).add(m)
                    blocked = {x for x in deps if x not in done and any(d in failed for d in deps[x])}
                    failed.update(blocked)
    print(f"built {len(done)}, failed {len(failed)}", flush=True)
    if failed:
        print("FAILED:", sorted(failed)[:20], flush=True)
        raise SystemExit(1)
    check = logdir / "final_check.lean"
    check.write_text(f"import {a.target}\n#print AstraSquares.TenTilesExactly\n#check @AstraSquares.ten_tiles_exactly\n"
                     "#print axioms AstraSquares.ten_tiles_exactly\n")
    env = os.environ.copy()
    pk = PROJECT / ".lake/packages"
    env["LEAN_PATH"] = ":".join([str((pk / n / ".lake/build/lib/lean").resolve()) for n in PACKAGES] + [str(build), str(TOOLCHAIN / "lib/lean")])
    out = subprocess.run([str(TOOLCHAIN / "bin/lean"), str(check)], cwd=PROJECT, env=env, capture_output=True, text=True)
    (logdir / "final_check.out").write_text(out.stdout + out.stderr)
    print(out.stdout + out.stderr, flush=True)


if __name__ == "__main__":
    main()
