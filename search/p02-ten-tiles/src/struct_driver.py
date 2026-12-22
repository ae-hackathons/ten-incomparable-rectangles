"""Run the targeted stretchable-tiling search for every admissible shape profile at one n0.

A stretchable k-tile family based at n0 has one central tile (sc, lc), sc <= lc, and
k - 1 further tiles with distinct short sides S, all < sc. Counting the t-coefficient of
the area gives sum(S) + sc + lc = 2 * n0 (see family_detect.py). This driver lists all
such profiles and runs src/structsearch on each (sequentially, background priority, capped).
"""

from __future__ import annotations

import argparse
import itertools
import json
import subprocess
from pathlib import Path

HERE = Path(__file__).resolve().parent


def profiles(n0: int, k: int) -> list[tuple[int, int, tuple[int, ...]]]:
    out = []
    for sc in range(k, n0 + 1):
        for S in itertools.combinations(range(1, sc), k - 1):
            lc = 2 * n0 - sum(S) - sc
            if sc <= lc <= n0:
                out.append((sc, lc, S))
    return out


def main() -> None:
    p = argparse.ArgumentParser()
    p.add_argument("n0", type=int)
    p.add_argument("--k", type=int, default=10)
    p.add_argument("--seconds", type=int, default=600)
    p.add_argument("--first", action="store_true")
    p.add_argument("--outdir", type=Path, required=True)
    p.add_argument("--list-only", action="store_true")
    p.add_argument("--program", default="structsearch", choices=["structsearch", "structsearch2", "gridsearch"])
    a = p.parse_args()
    profs = profiles(a.n0, a.k)
    print(json.dumps({"n0": a.n0, "k": a.k, "profiles": [[sc, lc, list(S)] for sc, lc, S in profs]}), flush=True)
    if a.list_only:
        return
    a.outdir.mkdir(parents=True, exist_ok=True)
    for sc, lc, S in profs:
        stem = a.outdir / f"{a.program}-n{a.n0}-c{sc}x{lc}-s{'-'.join(map(str, S))}"
        cmd = ["python3", str(HERE / "run_bounded.py"), "--seconds", str(a.seconds + 60), "--out", str(stem),
               "--", str(HERE / a.program), str(a.n0), str(sc), str(lc), ",".join(map(str, S))]
        if a.program != "gridsearch":
            cmd += ["--seconds", str(a.seconds)]
        if a.first:
            cmd.append("--first")
        r = subprocess.run(cmd, capture_output=True, text=True)
        print(r.stdout.strip(), flush=True)


if __name__ == "__main__":
    main()
