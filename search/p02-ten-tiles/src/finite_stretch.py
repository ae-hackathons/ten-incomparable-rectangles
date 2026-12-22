"""Witness generator: stretch known tilings by duplicating cell column cx and cell row cy t times.

Duplicating a column of cells (and a row of cells) always yields a
tiling of the (n + t) square; only incomparability can fail. For small n we only need a
witness for one specific size, so every (cx, cy, t) is tried and incomparability is checked
directly; every emitted witness is then re-checked by check.check (literal cells, all axis
permutations).
"""

from __future__ import annotations

import argparse
import json
from pathlib import Path

from check import check, iter_records


def stretch(pieces: list[list[int]], cx: int, cy: int, t: int) -> list[list[int]]:
    out = []
    for x, y, _, w, h, _ in pieces:
        x1, y1 = x + w, y + h
        nx = x + (t if x > cx else 0)
        ny = y + (t if y > cy else 0)
        nx1 = x1 + (t if x1 > cx else 0)
        ny1 = y1 + (t if y1 > cy else 0)
        out.append([nx, ny, 0, nx1 - nx, ny1 - ny, 1])
    return out


def antichain(pieces: list[list[int]]) -> bool:
    pairs = [tuple(sorted(p[3:5])) for p in pieces]
    for i, (a, b) in enumerate(pairs):
        for c, d in pairs[:i]:
            if (a <= c and b <= d) or (c <= a and d <= b):
                return False
    return True


def main() -> None:
    p = argparse.ArgumentParser()
    p.add_argument("files", nargs="+", type=Path)
    p.add_argument("--k", type=int, default=10)
    p.add_argument("--targets", type=int, nargs="+", required=True)
    p.add_argument("--out", type=Path, required=True)
    a = p.parse_args()
    found: dict[int, dict] = {}
    for f in a.files:
        for cont, pieces in iter_records(f):
            if len(pieces) != a.k:
                continue
            n = cont[0]
            for target in a.targets:
                t = target - n
                if t < 1 or target in found:
                    continue
                for cx in range(n):
                    for cy in range(n):
                        ps = stretch(pieces, cx, cy, t)
                        if antichain(ps):
                            check([target, target, 1], ps, a.k)
                            found[target] = {"type": "tiling", "container": [target, target, 1], "pieces": ps,
                                             "from": {"file": str(f), "n": n, "pieces": pieces,
                                                      "cut_x": cx, "cut_y": cy, "t": t}}
                            break
                    if target in found:
                        break
    a.out.write_text("".join(json.dumps(found[k]) + "\n" for k in sorted(found)))
    print(json.dumps({"targets": a.targets, "found": sorted(found)}))


if __name__ == "__main__":
    main()
