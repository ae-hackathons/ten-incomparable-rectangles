"""Generate the ten-tile Lean modules from the checked family and witnesses.

Writes (new files only) into lean-squares/AstraSquares/:
  TenStatement.lean  the statement TenTilesFrom29 (a definition, not an axiom)
  TenFamily.lean     the affine family for n = 34 + t and its symbolic proof
  TenWitnesses.lean  explicit witnesses for n = 29..33 and their proofs
  Ten.lean           ten_tiles_from_29 and tenTilesFrom29_proved
  TenAudit.lean      transitive #print axioms and the fully qualified statement
The generated text is deterministic; the tactic scripts mirror AstraSquares/Family.lean.
"""

from __future__ import annotations

import argparse
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent
PROJECT = HERE.parents[4] / "lean-squares" / "AstraSquares"


def term(c: list[int]) -> str:
    a, b = c
    if b == 0:
        return str(a)
    if b == 1:
        return f"{a}+t"
    return f"{a}+{b}*t"


def finset_body(boxes: list[str]) -> str:
    return "{" + ",\n   ".join(boxes) + "}"


def proofs(name: str, side: str, k: int, arg: str, argdecl: str) -> str:
    """Tactic proofs for the finset `name arg` tiling ![side, side, 1]."""
    alts = " | ".join(["rfl"] * k)
    app = f"{name}{(' ' + arg) if arg else ''}"
    return f"""
theorem {name}_covers{argdecl} (p : Cell)
    (hp : ∀ i, p i < (![{side}, {side}, 1] : Cell) i) :
    ∃ B ∈ {app}, B.Contains p := by
  have h0 := hp 0
  have h1 := hp 1
  have h2 := hp 2
  change p 0 < {side} at h0
  change p 1 < {side} at h1
  change p 2 < 1 at h2
  simp [{name}, Box.Contains, Box.corner, Box.side, Fin.forall_fin_succ]
  omega

theorem {name}_card{argdecl} : ({app}).card = {k} := by
  simp (disch := simp only [Finset.mem_insert, Finset.mem_singleton, Box.mk.injEq]; omega) only
    [{name}, Finset.card_insert_of_notMem, Finset.card_singleton]

theorem {name}_inside{argdecl} : ∀ B ∈ {app}, B.Inside ![{side}, {side}, 1] := by
  intro B hB
  simp only [{name}, Finset.mem_insert, Finset.mem_singleton] at hB
  rcases hB with {alts} <;>
    simp [Box.Inside, Box.corner, Box.side, Fin.forall_fin_succ] <;> omega

set_option maxHeartbeats 4000000 in
theorem {name}_incomparable{argdecl} :
    ∀ A ∈ {app}, ∀ B ∈ {app}, A ≠ B → Incomparable A B := by
  intro A hA B hB hne
  simp only [{name}, Finset.mem_insert, Finset.mem_singleton] at hA hB
  rcases hA with {alts} <;>
    rcases hB with {alts} <;>
    first
    | exact (hne rfl).elim
    | (simp (disch := omega) only [Incomparable, ten_fits_flat_iff]; omega)

set_option maxHeartbeats 4000000 in
theorem {name}_disjoint{argdecl} :
    ∀ A ∈ {app}, ∀ B ∈ {app}, A ≠ B → A.Disjoint B := by
  intro A hA B hB hne p hp
  simp only [{name}, Finset.mem_insert, Finset.mem_singleton] at hA hB
  rcases hA with {alts} <;>
    rcases hB with {alts} <;>
    simp_all [Box.Contains, Box.corner, Box.side, Fin.forall_fin_succ] <;> omega

theorem {name}_is_tiling{argdecl} : IsIncomparableTilingIn ![{side}, {side}, 1] ({app}) :=
  ⟨by rw [{name}_card]; decide, {name}_inside{(' ' + arg) if arg else ''}, {name}_incomparable{(' ' + arg) if arg else ''},
    {name}_disjoint{(' ' + arg) if arg else ''}, {name}_covers{(' ' + arg) if arg else ''}⟩
"""


HEADER = """namespace AstraSquares
open AstraMath.Incomparable
"""


def main() -> None:
    p = argparse.ArgumentParser()
    p.add_argument("--family", type=Path, required=True)
    p.add_argument("--family-index", type=int, default=0)
    p.add_argument("--witnesses", type=Path, required=True)
    p.add_argument("--project", type=Path, default=PROJECT)
    a = p.parse_args()
    fam = json.loads(a.family.read_text().splitlines()[a.family_index])
    n0 = fam["n0"]
    k = len(fam["tiles"])
    wit = [json.loads(line) for line in a.witnesses.read_text().splitlines() if line.strip()]
    sizes = [w["container"][0] for w in wit]
    assert sizes == list(range(29, n0)), (sizes, n0)
    targets = {name: a.project / f"{name}.lean"
               for name in ["TenStatement", "TenFamily", "TenWitnesses", "Ten", "TenAudit"]}
    for path in targets.values():
        assert not path.exists(), f"refusing to overwrite {path}"

    statement = f"""import AstraMath.Incomparable.Defs

{HEADER}
/-- Positive half of the ten-tile square assertion: for every n ≥ 29 the n × n square
(encoded as the container `![n, n, 1]` of height-one boxes) has a tiling by exactly ten
pairwise incomparable boxes. This is a proposition, not an axiom; its proof is
`AstraSquares.tenTilesFrom29_proved` in `AstraSquares.Ten`. The negative half (no such
tiling for n ≤ 28) is external computation and is not asserted here. -/
def TenTilesFrom29 : Prop :=
  ∀ n : ℕ, 29 ≤ n → ∃ T : Finset Box, IsIncomparableTilingIn ![n, n, 1] T ∧ T.card = 10

end AstraSquares
"""

    fits_lemma = """
/-- Encoding lemma for height-one boxes with positive planar sides: `Fits` (some
permutation of all three axes) holds iff the sorted planar side pairs compare
coordinatewise. Same statement and proof as `AstraSquares.fits_box_iff` in Bridge,
restated here so that the ten-tile modules depend only on the frozen definitions. -/
theorem ten_fits_flat_iff (x y a b u v c d : ℕ)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d) :
    Fits ⟨x,y,0,a,b,1⟩ ⟨u,v,0,c,d,1⟩ ↔ min a b ≤ min c d ∧ max a b ≤ max c d := by
  constructor
  · rintro ⟨σ, hσ⟩
    have h0 := hσ 0
    have h1 := hσ 1
    have h2 := hσ 2
    have h01 : σ 0 ≠ σ 1 := σ.injective.ne (by decide)
    have h02 : σ 0 ≠ σ 2 := σ.injective.ne (by decide)
    have h12 : σ 1 ≠ σ 2 := σ.injective.ne (by decide)
    generalize e0 : σ 0 = i0 at h0 h01 h02
    generalize e1 : σ 1 = i1 at h1 h01 h12
    generalize e2 : σ 2 = i2 at h2 h02 h12
    fin_cases i0 <;> fin_cases i1 <;> fin_cases i2 <;>
      simp_all [Box.side] <;> omega
  · intro h
    have h' : (a ≤ c ∧ b ≤ d) ∨ (a ≤ d ∧ b ≤ c) := by omega
    rcases h' with h' | h'
    · refine ⟨Equiv.refl _, ?_⟩
      intro i
      fin_cases i <;> simp_all [Box.side]
    · refine ⟨Equiv.swap 0 1, ?_⟩
      intro i
      fin_cases i <;> simp_all [Box.side, Equiv.swap_apply_def]
"""
    boxes = [f"⟨{term(q['x'])}, {term(q['y'])}, 0, {term(q['w'])}, {term(q['h'])}, 1⟩" for q in fam["tiles"]]
    family = f"""import AstraMath.Incomparable.Defs

{HEADER}{fits_lemma}
/-- The ten-tile family. The stretch parameter t is an arbitrary natural number and the
square has side {n0} + t: the central tile grows in both directions, every other tile
grows along its long side only. -/
def tenFamily (t : ℕ) : Finset Box :=
  {finset_body(boxes)}
{proofs("tenFamily", f"{n0}+t", k, "t", " (t : ℕ)")}
#print axioms tenFamily_is_tiling
end AstraSquares
"""

    wparts = []
    for w in wit:
        n = w["container"][0]
        wb = [f"⟨{q[0]}, {q[1]}, 0, {q[3]}, {q[4]}, 1⟩" for q in w["pieces"]]
        wparts.append(f"""
/-- Explicit ten-tile witness for the {n} × {n} square. -/
def tenWitness{n} : Finset Box :=
  {finset_body(wb)}
{proofs(f"tenWitness{n}", str(n), k, "", "")}""")
    witnesses = f"""import AstraSquares.TenFamily

{HEADER}{''.join(wparts)}
end AstraSquares
"""

    cases = " | ".join(["rfl"] * len(sizes))
    disj = " ∨ ".join(f"n = {n}" for n in sizes)
    bullets = "\n".join(f"    · exact ⟨tenWitness{n}, tenWitness{n}_is_tiling, tenWitness{n}_card⟩" for n in sizes)
    main_mod = f"""import AstraSquares.TenStatement
import AstraSquares.TenWitnesses

{HEADER}
/-- Positive half for ten tiles, with exactly the frozen tiling predicate: the family
`tenFamily` for n ≥ {n0} and the explicit witnesses for 29 ≤ n ≤ {n0 - 1}. -/
theorem ten_tiles_from_29 :
    ∀ n : ℕ, 29 ≤ n → ∃ T : Finset Box, IsIncomparableTilingIn ![n, n, 1] T ∧ T.card = 10 := by
  intro n hn
  by_cases h : {n0} ≤ n
  · obtain ⟨t, rfl⟩ := Nat.exists_eq_add_of_le h
    exact ⟨tenFamily t, tenFamily_is_tiling t, tenFamily_card t⟩
  · have h' : {disj} := by omega
    rcases h' with {cases}
{bullets}

theorem tenTilesFrom29_proved : TenTilesFrom29 := ten_tiles_from_29

#print axioms ten_tiles_from_29
#print axioms tenTilesFrom29_proved
end AstraSquares
"""

    audit_names = ["ten_fits_flat_iff", "tenFamily_covers", "tenFamily_card", "tenFamily_inside",
                   "tenFamily_incomparable", "tenFamily_disjoint", "tenFamily_is_tiling"]
    for n in sizes:
        audit_names += [f"tenWitness{n}_card", f"tenWitness{n}_is_tiling"]
    audit_names += ["ten_tiles_from_29", "tenTilesFrom29_proved"]
    prints = "\n".join(f"#print axioms {x}" for x in audit_names)
    audit = f"""import AstraSquares.Ten

{HEADER}
/-- The proved theorem has exactly the statement's type. -/
example : TenTilesFrom29 = (∀ n : ℕ, 29 ≤ n → ∃ T : Finset Box,
    IsIncomparableTilingIn ![n, n, 1] T ∧ T.card = 10) := rfl

set_option pp.fullNames true in
#print TenTilesFrom29

set_option pp.fullNames true in
set_option pp.funBinderTypes true in
#print TenTilesFrom29

set_option pp.fullNames true in
set_option pp.funBinderTypes true in
#check @ten_tiles_from_29

/-- The proof term of the statement is `ten_tiles_from_29`. -/
example : TenTilesFrom29 := tenTilesFrom29_proved

{prints}
end AstraSquares
"""
    contents = {"TenStatement": statement, "TenFamily": family, "TenWitnesses": witnesses,
                "Ten": main_mod, "TenAudit": audit}
    for name, text in contents.items():
        targets[name].write_text(text)
        print("wrote", targets[name])


if __name__ == "__main__":
    main()
