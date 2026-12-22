#!/usr/bin/env python3
"""Untrusted generator for Pack{n}/All.lean: all candidate sets of side n refuted,
stated against the kernel-certified literal table cand{n}."""
import json, pathlib, sys
HERE = pathlib.Path(__file__).resolve().parent
DEST = HERE.parents[5] / 'lean-squares/AstraSquares/Exact'
HEAD = 'namespace AstraSquares.Exact\nopen AstraMath.Incomparable\nset_option maxRecDepth 1000000\nset_option maxHeartbeats 0\n'
for n, cmod in [(27, 'AstraSquares.Exact.Cand.C27'), (28, 'AstraSquares.Exact.Cand.C28Join')]:
    m = json.loads((HERE / f'pack{n}-manifest.json').read_text())
    m.sort(key=lambda s: s['set'])
    assert [s['set'] for s in m] == list(range(1, len(m) + 1))
    names = [f'p{n}s{s["set"]}' for s in m]
    term = 'List.forall_mem_nil _'
    for x in reversed(names):
        term = f'List.forall_mem_cons.mpr ⟨{x}_packing, {term}⟩'
    body = (f'theorem cand{n}_eq_sets : cand{n} = [' + ', '.join(x + 'R' for x in names) + '] := by decide +kernel\n'
            f'/-- Every certified side-{n} candidate set fails to pack. -/\n'
            f'theorem packing{n}_all : ∀ R ∈ cand{n}, packingSearch {n} R = false := by\n'
            f'  rw [cand{n}_eq_sets]\n  exact {term}\n#print axioms packing{n}_all')
    imports = [cmod] + [s['join'] for s in m]
    (DEST / f'Pack{n}' / 'All.lean').write_text(''.join('import ' + i + '\n' for i in imports) + HEAD + body + '\nend AstraSquares.Exact\n')
    print(n, len(m))
