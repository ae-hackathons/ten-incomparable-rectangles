"""Deterministic explicit 10-tile witnesses for n = 29..33 (below the family's base 34).

Level 29 and 30: every 10-tile tiling from program 2's complete enumerations.
Level n + 1: every single-step stretch (duplicate one cell column and one cell row)
of a level-n tiling that stays pairwise incomparable. The witness for each n is the
lexicographically smallest canonical tiling of its level; each is re-checked by
check.check (literal cells and all six axis permutations).
"""

from __future__ import annotations

import argparse
import json
from pathlib import Path

from check import check, iter_records
from finite_stretch import antichain, stretch

Canon = tuple[tuple[int, ...], ...]


def canon(ps: list[list[int]]) -> Canon:
    return tuple(sorted(tuple(p) for p in ps))


def main() -> None:
    p = argparse.ArgumentParser()
    p.add_argument("--n29", type=Path, required=True)
    p.add_argument("--n30", type=Path, required=True)
    p.add_argument("--top", type=int, default=33)
    p.add_argument("--out", type=Path, required=True)
    p.add_argument("--summary", type=Path, required=True)
    a = p.parse_args()
    level: dict[int, dict[Canon, dict]] = {29: {}, 30: {}}
    for n, f in ((29, a.n29), (30, a.n30)):
        for cont, ps in iter_records(f):
            if len(ps) == 10:
                level[n][canon(ps)] = {"source": "program2-complete", "file": f.name}
    for n in range(29, a.top):
        nxt = level.setdefault(n + 1, {})
        for base in sorted(level[n]):
            for cx in range(n):
                for cy in range(n):
                    q = stretch([list(r) for r in base], cx, cy, 1)
                    if antichain(q):
                        nxt.setdefault(canon(q), {"source": "stretch", "from_n": n,
                                                  "from": [list(r) for r in base], "cut_x": cx, "cut_y": cy})
    lines, summary = [], {}
    for n in range(29, a.top + 1):
        best = min(level[n])
        pieces = [list(r) for r in best]
        check([n, n, 1], pieces, 10)
        for c in level[n]:
            check([n, n, 1], [list(r) for r in c], 10)
        lines.append(json.dumps({"type": "tiling", "container": [n, n, 1], "pieces": pieces,
                                 "provenance": level[n][best]}))
        summary[str(n)] = {"tilings_in_level": len(level[n]), "all_checked": True,
                           "witness_source": level[n][best]["source"]}
    a.out.write_text("\n".join(lines) + "\n")
    a.summary.write_text(json.dumps(summary, indent=2) + "\n")
    print(json.dumps(summary))


if __name__ == "__main__":
    main()
