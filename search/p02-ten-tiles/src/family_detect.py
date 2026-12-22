"""Find affine (stretchable) families inside a list of found tilings.

A family with side n = n0 + t whose coordinates are affine in t with nonnegative
integer slopes must, along every row, have widths whose slopes sum to 1, so in
every row exactly one tile grows in width (slope 1) and all others have slope 0;
likewise for columns and heights. The t^2 coefficient of the area is 1, so
exactly one tile ("central") grows in both directions.

Incomparability for all large t forces (see results/report.md, "Why the family
has this shape"): every non-central tile grows along its long side only, and
the central tile has the strictly largest short side and strictly smallest long
side. Under these conditions incomparability at t = 0 implies it for all t >= 0.

For each tiling this script tries every growth assignment allowed by those
necessary conditions (square tiles may grow either way), checks that each row
meets exactly one width-growing tile and each column exactly one height-growing
tile, derives each tile's x/y offsets (the number of width-growing tiles to its
left, resp. height-growing tiles below), requires them to be the same in every
row/column the tile spans, and emits the family.
"""

from __future__ import annotations

import argparse
import itertools
import json
from pathlib import Path

from check import check, iter_records


def instantiate(fam: dict, t: int) -> tuple[list[int], list[list[int]]]:
    n = fam["n0"] + t
    pieces = [
        [p["x"][0] + p["x"][1] * t, p["y"][0] + p["y"][1] * t, 0,
         p["w"][0] + p["w"][1] * t, p["h"][0] + p["h"][1] * t, 1]
        for p in fam["tiles"]
    ]
    return [n, n, 1], pieces


def detect(n: int, rects: list[tuple[int, int, int, int]]) -> list[dict]:
    k = len(rects)
    short = [min(w, h) for _, _, w, h in rects]
    long_ = [max(w, h) for _, _, w, h in rects]
    c = max(range(k), key=lambda i: short[i])
    if any(i != c and (short[i] >= short[c] or long_[i] <= long_[c]) for i in range(k)):
        return []
    opts = []
    for i, (_, _, w, h) in enumerate(rects):
        if i == c:
            opts.append([(1, 1)])
        elif w > h:
            opts.append([(1, 0)])
        elif h > w:
            opts.append([(0, 1)])
        else:
            opts.append([(1, 0), (0, 1)])
    out = []
    for growth in itertools.product(*opts):
        gx = [g[0] for g in growth]
        gy = [g[1] for g in growth]
        ok = True
        for y in range(n):
            if sum(gx[i] for i, (_, ry, _, h) in enumerate(rects) if ry <= y < ry + h) != 1:
                ok = False
                break
        if not ok:
            continue
        for x in range(n):
            if sum(gy[i] for i, (rx, _, w, _) in enumerate(rects) if rx <= x < rx + w) != 1:
                ok = False
                break
        if not ok:
            continue
        ox, oy = [], []
        for i, (x0, y0, w0, h0) in enumerate(rects):
            offs = {
                sum(gx[j] for j, (x1, y1, w1, h1) in enumerate(rects)
                    if y1 <= y < y1 + h1 and x1 + w1 <= x0)
                for y in range(y0, y0 + h0)
            }
            offs_y = {
                sum(gy[j] for j, (x1, y1, w1, h1) in enumerate(rects)
                    if x1 <= x < x1 + w1 and y1 + h1 <= y0)
                for x in range(x0, x0 + w0)
            }
            if len(offs) != 1 or len(offs_y) != 1:
                ok = False
                break
            ox.append(offs.pop())
            oy.append(offs_y.pop())
        if not ok:
            continue
        tiles = [
            {"x": [x, ox[i]], "y": [y, oy[i]], "w": [w, gx[i]], "h": [h, gy[i]]}
            for i, (x, y, w, h) in enumerate(rects)
        ]
        out.append({"n0": n, "tiles": tiles})
    return out


def main() -> None:
    p = argparse.ArgumentParser()
    p.add_argument("files", nargs="+", type=Path)
    p.add_argument("--k", type=int, default=10)
    p.add_argument("--check-up-to", type=int, default=20, help="check t = 0..T exhaustively")
    p.add_argument("--out", type=Path)
    a = p.parse_args()
    found = []
    seen = set()
    total = 0
    for f in a.files:
        for container, pieces in iter_records(f):
            if len(pieces) != a.k:
                continue
            total += 1
            n = container[0]
            rects = [(q[0], q[1], q[3], q[4]) for q in pieces]
            for fam in detect(n, rects):
                key = json.dumps(sorted(json.dumps(t, sort_keys=True) for t in fam["tiles"]))
                if key in seen:
                    continue
                seen.add(key)
                for t in range(a.check_up_to + 1):
                    cont, ps = instantiate(fam, t)
                    check(cont, ps, a.k)
                fam["source"] = str(f)
                found.append(fam)
    print(json.dumps({"tilings_examined": total, "families": len(found)}))
    if a.out:
        a.out.write_text("".join(json.dumps(fam) + "\n" for fam in found))


if __name__ == "__main__":
    main()
