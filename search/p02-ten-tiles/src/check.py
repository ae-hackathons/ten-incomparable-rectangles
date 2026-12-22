"""Independent exhaustive certificate checker for planar incomparable tilings.

A certificate is a container [n, m, 1] and pieces [x, y, z, a, b, c]. The checker
paints every lattice cell literally (no interval reasoning), so coverage and
disjointness are checked cell by cell, and it tests comparability by trying all
six axis permutations of the 3D side triples (no sorting shortcut).
"""

from __future__ import annotations

import argparse
import itertools
import json
from pathlib import Path

PERMS = list(itertools.permutations(range(3)))


class CertificateError(Exception):
    pass


def require(cond: bool, msg: str) -> None:
    if not cond:
        raise CertificateError(msg)


def fits(a: list[int], b: list[int]) -> bool:
    """Box with sides a fits in box with sides b under some axis permutation."""
    return any(all(a[i] <= b[s[i]] for i in range(3)) for s in PERMS)


def check(container: list[int], pieces: list[list[int]], k: int | None = None) -> None:
    require(len(container) == 3 and all(type(v) is int and v > 0 for v in container), "container")
    nx, ny, nz = container
    require(len(pieces) >= 2, "fewer than two pieces")
    require(k is None or len(pieces) == k, f"piece count {len(pieces)} != {k}")
    require(len({tuple(p) for p in pieces}) == len(pieces), "duplicate piece")
    grid = [[[-1] * nx for _ in range(ny)] for _ in range(nz)]
    for idx, p in enumerate(pieces):
        require(len(p) == 6 and all(type(v) is int for v in p), "piece format")
        for i in range(3):
            require(p[i] >= 0 and p[i + 3] > 0 and p[i] + p[i + 3] <= container[i], f"piece {p} outside")
        for z in range(p[2], p[2] + p[5]):
            for y in range(p[1], p[1] + p[4]):
                row = grid[z][y]
                for x in range(p[0], p[0] + p[3]):
                    require(row[x] == -1, f"overlap at {(x, y, z)}")
                    row[x] = idx
    for z in range(nz):
        for y in range(ny):
            require(all(v != -1 for v in grid[z][y]), f"uncovered cell in row y={y}")
    for a, b in itertools.permutations(pieces, 2):
        require(not fits(a[3:], b[3:]), f"comparable pair {a} {b}")


def iter_records(path: Path):
    for line in path.read_text().splitlines():
        if not line.startswith("{"):
            continue
        rec = json.loads(line)
        if rec.get("type", "tiling") != "tiling":
            continue
        container = rec.get("container", rec.get("dims"))
        pieces = rec.get("pieces", rec.get("boxes"))
        yield container, pieces


def main() -> None:
    p = argparse.ArgumentParser()
    p.add_argument("files", nargs="+", type=Path)
    p.add_argument("--k", type=int)
    a = p.parse_args()
    n = 0
    for f in a.files:
        for container, pieces in iter_records(f):
            if a.k is not None and len(pieces) != a.k:
                continue
            check(container, pieces, a.k)
            n += 1
    print(json.dumps({"checked": n, "ok": True}))


if __name__ == "__main__":
    main()
