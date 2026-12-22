"""Compare program 2's complete n = 28 output with program 1's symmetry-reduced probe.

Program 2 has no symmetry reduction; program 1 keeps a subset of each dihedral
orbit. Expanding program 1's tilings under all 8 symmetries of the square must
give exactly program 2's set, for every piece count.
"""

from __future__ import annotations

import argparse
import collections
import itertools
import json
from pathlib import Path

from check import check, iter_records


def canon(pieces: list[list[int]]) -> tuple:
    return tuple(sorted((p[0], p[1], p[3], p[4]) for p in pieces))


def orbit(n: int, pieces: list[list[int]]) -> set[tuple]:
    out = set()
    for swap, rx, ry in itertools.product(range(2), repeat=3):
        ps = []
        for x, y, _, a, b, _ in pieces:
            if swap:
                x, y, a, b = y, x, b, a
            if rx:
                x = n - x - a
            if ry:
                y = n - y - b
            ps.append((x, y, a, b))
        out.add(tuple(sorted(ps)))
    return out


def main() -> None:
    p = argparse.ArgumentParser()
    p.add_argument("--program2", type=Path, required=True)
    p.add_argument("--program1", type=Path, required=True)
    p.add_argument("--out", type=Path, required=True)
    a = p.parse_args()
    p2: dict[int, set] = collections.defaultdict(set)
    p2_records = 0
    for cont, ps in iter_records(a.program2):
        check(cont, ps)
        p2[len(ps)].add(canon(ps))
        p2_records += 1
    p1: dict[int, set] = collections.defaultdict(set)
    p1_records = 0
    for cont, ps in iter_records(a.program1):
        check(cont, ps)
        p1[len(ps)] |= orbit(cont[0], ps)
        p1_records += 1
    keys = sorted(set(p1) | set(p2))
    result = {
        "program2_records": p2_records,
        "program2_distinct": sum(len(v) for v in p2.values()),
        "program1_records": p1_records,
        "per_piece_count": {
            str(k): {"program2": len(p2[k]), "program1_orbit_expanded": len(p1[k]),
                     "identical": p1[k] == p2[k]}
            for k in keys
        },
        "all_identical": all(p1[k] == p2[k] for k in keys),
        "ten_tile_tilings_program2": len(p2.get(10, set())),
    }
    a.out.write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result))


if __name__ == "__main__":
    main()
