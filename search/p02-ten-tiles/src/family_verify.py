"""Exhaustively check an affine family for n = n0 .. n0 + T with the independent checker.

Reads one family (JSON with n0 and tiles {x,y,w,h: [constant, slope]}), materialises the
tiling for every t = 0..T, checks each with check.check (literal cells, all six axis
permutations), and writes the instances and a metrics summary.
"""

from __future__ import annotations

import argparse
import json
import time
from pathlib import Path

from check import check
from family_detect import instantiate


def formula(c: list[int]) -> str:
    a, b = c
    return str(a) if b == 0 else (f"{a}+t" if b == 1 else f"{a}+{b}t")


def main() -> None:
    p = argparse.ArgumentParser()
    p.add_argument("family", type=Path, help="JSON-lines file of families")
    p.add_argument("--index", type=int, default=0)
    p.add_argument("--up-to", type=int, default=200, help="check t = 0..T")
    p.add_argument("--k", type=int, default=10)
    p.add_argument("--outdir", type=Path, required=True)
    a = p.parse_args()
    fam = json.loads(a.family.read_text().splitlines()[a.index])
    a.outdir.mkdir(parents=True, exist_ok=True)
    t0 = time.monotonic()
    lines = []
    for t in range(a.up_to + 1):
        cont, pieces = instantiate(fam, t)
        check(cont, pieces, a.k)
        lines.append(json.dumps({"type": "tiling", "t": t, "container": cont, "pieces": pieces}))
    (a.outdir / "witnesses.jsonl").write_text("\n".join(lines) + "\n")
    table = [
        {"x": formula(q["x"]), "y": formula(q["y"]), "w": formula(q["w"]), "h": formula(q["h"])}
        for q in fam["tiles"]
    ]
    metrics = {
        "n0": fam["n0"],
        "checked_n_from": fam["n0"],
        "checked_n_to": fam["n0"] + a.up_to,
        "instances_checked": a.up_to + 1,
        "all_ok": True,
        "seconds": time.monotonic() - t0,
        "tiles": table,
    }
    (a.outdir / "metrics.json").write_text(json.dumps(metrics, indent=2) + "\n")
    print(json.dumps({k: v for k, v in metrics.items() if k != "tiles"}))


if __name__ == "__main__":
    main()
