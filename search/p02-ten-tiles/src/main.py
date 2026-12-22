"""Materialise the ten-tile construction for a range of n; --out keeps the pilot contract.

n >= 34: the affine family (t = n - 34). 29 <= n <= 33: the explicit witnesses in
results/witnesses-29-33.jsonl. Every tiling written is checked by check.check.
"""

from __future__ import annotations

import argparse
import json
from pathlib import Path

if __package__:
    from .check import check
else:
    from check import check

PILOT = Path(__file__).resolve().parents[1]
N0 = 34


def family(n: int) -> list[list[int]]:
    if type(n) is not int or n < N0:
        raise ValueError(f"the family has domain integer n >= {N0}")
    t = n - N0
    return [
        [0, 0, 0, 34 + t, 1, 1],
        [0, 1, 0, 2, 33 + t, 1],
        [2, 1, 0, 27 + t, 4, 1],
        [2, 5, 0, 3, 29 + t, 1],
        [5, 5, 0, 18 + t, 9, 1],
        [5, 14, 0, 8, 20 + t, 1],
        [13, 14, 0, 10 + t, 13 + t, 1],
        [13, 27 + t, 0, 21 + t, 7, 1],
        [23 + t, 5, 0, 6, 22 + t, 1],
        [29 + t, 1, 0, 5, 26 + t, 1],
    ]


def witnesses() -> dict[int, list[list[int]]]:
    path = PILOT / "results" / "witnesses-29-33.jsonl"
    out = {}
    for line in path.read_text().splitlines():
        rec = json.loads(line)
        out[rec["container"][0]] = rec["pieces"]
    return out


def tiling(n: int) -> list[list[int]]:
    if n >= N0:
        return family(n)
    w = witnesses()
    if n not in w:
        raise ValueError("no ten-tile tiling exists for n <= 28 (complete enumeration)")
    return w[n]


def main() -> None:
    p = argparse.ArgumentParser()
    p.add_argument("--out", type=Path, required=True)
    p.add_argument("--min", type=int, default=29)
    p.add_argument("--max", type=int, default=60)
    a = p.parse_args()
    if not 29 <= a.min <= a.max:
        p.error("need 29 <= min <= max")
    a.out.mkdir(parents=True, exist_ok=True)
    with (a.out / "witnesses.jsonl").open("w") as fh:
        for n in range(a.min, a.max + 1):
            pieces = tiling(n)
            check([n, n, 1], pieces, 10)
            fh.write(json.dumps({"type": "tiling", "container": [n, n, 1], "pieces": pieces}) + "\n")
    metrics = {"min": a.min, "max": a.max, "checked": a.max - a.min + 1, "pieces": 10, "family_base": N0}
    (a.out / "metrics.json").write_text(json.dumps(metrics, indent=2) + "\n")
    print(f"checked ten-tile tilings for n = {a.min}..{a.max}")


if __name__ == "__main__":
    main()
