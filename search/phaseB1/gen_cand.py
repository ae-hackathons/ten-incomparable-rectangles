#!/usr/bin/env python3
"""Untrusted generator for kernel-checked candidate tables (k = 10).
Writes AstraSquares/Exact/Cand/{Small,C27,C28Lits,C28M*,C28Join}.lean.
Side 28 is sharded recursively: a node whose modelled pair-test cost exceeds P is split
with `chooseCandidates_split`; leaves are `decide +kernel` equalities to literals.
Usage: gen_cand.py P MODULE_BUDGET"""
import json, pathlib, sys
from cand import choose, first_level, pairs_tested

HERE = pathlib.Path(__file__).resolve().parent
ROOT = HERE.parents[5]
DEST = ROOT / 'lean-squares/AstraSquares/Exact/Cand'
HEAD = 'namespace AstraSquares.Exact\nopen AstraMath.Incomparable\nset_option maxRecDepth 1000000\nset_option maxHeartbeats 0\n'
K = 10


def lit(L):
    return '[' + ','.join('[' + ','.join(f'(1,{s},{l})' for s, l in x) + ']' for x in L) + ']'


def emit(name, body, imports):
    (DEST / f'{name}.lean').write_text(''.join('import ' + i + '\n' for i in imports) + HEAD + body + '\nend AstraSquares.Exact\n')


def main(P, budget):
    DEST.mkdir(exist_ok=True)
    # sides 0..26: empty
    emit('Small', 'theorem candidates_10_eq_nil : ∀ n < 27, candidates n 10 = [] := by decide +kernel\n'
         '#print axioms candidates_10_eq_nil', ['AstraSquares.Exact.Candidates'])
    c27, _, pr27 = choose(27, True, K, 1, 27, 0)
    emit('C27', f'def cand27 : List (List Shape) := {lit(c27)}\n'
         'theorem candidates_27_10 : candidates 27 10 = cand27 := by decide +kernel\n'
         '#print axioms candidates_27_10', ['AstraSquares.Exact.Candidates'])
    # side 28
    n = 28
    nodes = []  # preorder

    def visit(path, k, smin, lmax, area):
        res, st, cost = choose(n, True, k, smin, lmax, area)
        nm = 'c28' + ''.join(f'_{s}_{l}' for s, l in path)
        node = dict(name=nm, path=path, k=k, smin=smin, lmax=lmax, area=area, cost=cost, states=st, sets=len(res), res=res)
        nodes.append(node)
        if cost > P and k > 0:
            node['kind'] = 'split'
            node['children'] = []
            for s, l in first_level(n, True, k - 1, smin, lmax, area):
                node['children'].append(visit(path + [(s, l)], k - 1, s + 1, l - 1, area + s * l))
        else:
            node['kind'] = 'leaf'
        return node

    root = visit([], K, 1, n, 0)
    assert len(root['res']) == 167
    lits = [f"def {x['name']}_lit : List (List Shape) := {lit(x['res'])}" for x in nodes]
    lits.append(f"def cand28 : List (List Shape) := {lit(root['res'])}")
    emit('C28Lits', '\n'.join(lits), ['AstraSquares.Exact.CandidateSplit'])
    leaves = [x for x in nodes if x['kind'] == 'leaf']
    mods, cur, curc = [], [], 0
    for x in leaves:
        stmt = (f"theorem {x['name']} : chooseCandidates 28 true {x['k']} {x['smin']} {x['lmax']} {x['area']} = "
                f"{x['name']}_lit := by decide +kernel")
        if cur and curc + x['cost'] > budget:
            mods.append((cur, curc))
            cur, curc = [], 0
        cur.append(stmt)
        curc += x['cost']
    if cur:
        mods.append((cur, curc))
    names = [f'C28M{j:02d}' for j in range(len(mods))]
    for nm, (t, c) in zip(names, mods):
        emit(nm, '\n'.join(t), ['AstraSquares.Exact.Cand.C28Lits'])
    joins = []
    for x in reversed([y for y in nodes if y['kind'] == 'split']):
        q = ', '.join(f"(({c['path'][-1][0]},{c['path'][-1][1]}), {c['name']}_lit)" for c in x['children'])
        hq = 'List.forall_mem_nil _'
        for c in reversed(x['children']):
            hq = f"List.forall_mem_cons.mpr ⟨{c['name']}, {hq}⟩"
        joins.append(
            f"theorem {x['name']} : chooseCandidates 28 true {x['k']} {x['smin']} {x['lmax']} {x['area']} = {x['name']}_lit :=\n"
            f"  (chooseCandidates_split (n := 28) (pl := true) (r := {x['k'] - 1}) (smin := {x['smin']}) (lmax := {x['lmax']}) (area := {x['area']})\n"
            f"    [{q}]\n    (by decide +kernel)\n    ({hq})).trans (by decide +kernel)")
    joins.append('theorem candidates_28_10 : candidates 28 10 = cand28 :=\n  c28.trans (by decide +kernel)\n#print axioms candidates_28_10')
    emit('C28Join', '\n'.join(joins), ['AstraSquares.Exact.Cand.' + m for m in names])
    summary = dict(P=P, budget=budget, side27_cost=pr27, nodes=len(nodes), leaves=len(leaves),
                   splits=len(nodes) - len(leaves), max_leaf_cost=max(x['cost'] for x in leaves),
                   modules=[dict(module='AstraSquares.Exact.Cand.' + m, cost=c, theorems=len(t)) for m, (t, c) in zip(names, mods)])
    (HERE / 'cand28-plan.json').write_text(json.dumps(summary, indent=1) + '\n')
    print(json.dumps({k: v for k, v in summary.items() if k != 'modules'}), len(mods), [c for _, c in mods])


if __name__ == '__main__':
    main(int(sys.argv[1]), int(sys.argv[2]))
