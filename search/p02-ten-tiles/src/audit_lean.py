"""Audit the ten-tile Lean build: frozen Defs hash, sources unchanged since build,
no prohibited proof constructs, and every transitive axiom inventory within the baseline.
"""

from __future__ import annotations

import hashlib
import json
import re
from pathlib import Path

PILOT = Path(__file__).resolve().parents[1]
PROJECT = PILOT.parents[3] / "lean-squares"
LOGS = PILOT / "results" / "lean"
FROZEN = "be0d3874c85540325b1c96535bdfaf4393ea71680406640b2f3f5908abb3ffb5"
MODULES = ["TenStatement", "TenFamily", "TenWitnesses", "Ten", "TenAudit"]
ALLOWED = {"propext", "Classical.choice", "Quot.sound"}
PROHIBITED = r"\b(sorry|admit|native_decide|bv_decide|ofReduceBool|ofReduceNat|implemented_by|extern|axiom)\b"


def sha(p: Path) -> str:
    return hashlib.sha256(p.read_bytes()).hexdigest()


def main() -> None:
    defs = PROJECT / "AstraMath/Incomparable/Defs.lean"
    assert sha(defs) == FROZEN, "frozen Defs.lean changed"
    hashes = {}
    for m in MODULES:
        src = PROJECT / f"AstraSquares/{m}.lean"
        meta = json.loads((LOGS / f"{m}.meta.json").read_text())
        assert meta["status"] == 0, m
        assert meta["source_sha256"] == sha(src), f"{m} changed since its build"
        text = re.sub(r"/-.*?-/|--[^\n]*", "", src.read_text(), flags=re.S)
        assert not re.search(PROHIBITED, text), f"prohibited construct in {m}"
        imports = re.findall(r"^import (\S+)", src.read_text(), flags=re.M)
        assert all(i == "AstraMath.Incomparable.Defs" or i.startswith("AstraSquares.Ten") for i in imports), imports
        hashes[f"AstraSquares/{m}.lean"] = sha(src)
    log = (LOGS / "TenAudit.log").read_text()
    found = dict(re.findall(r"'([^']+)' depends on axioms: \[([^\]]*)\]", log))
    for name, axioms in found.items():
        got = {x.strip() for x in axioms.split(",") if x.strip()}
        assert got <= ALLOWED, (name, got)
    for key in ["AstraSquares.ten_tiles_from_29", "AstraSquares.tenTilesFrom29_proved",
                "AstraSquares.tenFamily_is_tiling"] + [f"AstraSquares.tenWitness{n}_is_tiling" for n in range(29, 34)]:
        assert key in found, key
    assert ("def AstraSquares.TenTilesFrom29 : Prop :=" in log
            and "AstraMath.Incomparable.IsIncomparableTilingIn ![n, n, 1] T ∧ T.card = 10" in log)
    assert "error" not in log.lower().replace("errors", ""), "error in audit log"
    out = {"frozen_defs_sha256": FROZEN, "axioms": found, "source_hashes": hashes,
           "imports_only_defs_and_ten_modules": True, "prohibited_constructs": "none"}
    (LOGS / "audit.json").write_text(json.dumps(out, indent=2) + "\n")
    print(f"PASS: {len(found)} transitive axiom inventories within {sorted(ALLOWED)}; "
          "frozen Defs hash; sources match builds; no prohibited constructs")


if __name__ == "__main__":
    main()
