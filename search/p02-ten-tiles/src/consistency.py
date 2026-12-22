"""Cross-check that the family and witnesses are the same everywhere they appear:
results/families-n34.jsonl (index 0), src/main.py, the Lean sources TenFamily.lean and
TenWitnesses.lean (parsed back from text), and results/witnesses-29-33.jsonl.
"""

from __future__ import annotations

import json
import re
from pathlib import Path

from check import check
from family_detect import instantiate
from main import family, witnesses

PILOT = Path(__file__).resolve().parents[1]
LEAN = PILOT.parents[3] / "lean-squares" / "AstraSquares"


def lean_boxes(text: str, name: str, t: int | None) -> set[tuple[int, ...]]:
    body = re.search(rf"def {name}\b[^\n]*?Finset Box :=\s*\{{(.*?)\}}", text, flags=re.S).group(1)
    out = set()
    for tup in re.findall(r"⟨([^⟩]*)⟩", body):
        vals = []
        for f in tup.split(","):
            f = f.strip()
            vals.append(eval(f, {"__builtins__": {}}, {"t": t}))  # terms are like 13+t or 29
        out.add(tuple(vals))
    return out


def main() -> None:
    fam = json.loads((PILOT / "results/families-n34.jsonl").read_text().splitlines()[0])
    ftext = (LEAN / "TenFamily.lean").read_text()
    for t in range(0, 60):
        cont, ps = instantiate(fam, t)
        a = {tuple(p) for p in ps}
        b = {tuple(p) for p in family(34 + t)}
        c = lean_boxes(ftext, "tenFamily", t)
        assert a == b == c, t
        check(cont, ps, 10)
    wtext = (LEAN / "TenWitnesses.lean").read_text()
    w = witnesses()
    assert sorted(w) == list(range(29, 34))
    for n, ps in w.items():
        assert {tuple(p) for p in ps} == lean_boxes(wtext, f"tenWitness{n}", None), n
        check([n, n, 1], ps, 10)
    print(json.dumps({"family_json_eq_main_eq_lean_for_t": "0..59", "witnesses_json_eq_lean": sorted(w),
                      "ok": True}))


if __name__ == "__main__":
    main()
