#!/usr/bin/env python3
"""Untrusted generator for sharded packing refutations (Phase B1).

Reads the C splitter output (splitsearch.c, Lean child order) and writes, per candidate set:
  Pack{n}/S{id}Defs.lean   shape list, root state, one def per split state (index-addressed)
  Pack{n}/S{id}M{j}.lean   chunk theorems `X.rangeFalse d fuel a b = true := by decide +kernel`
  Pack{n}/S{id}Join.lean   bottom-up joins ending in `packingSearch n R = false`
Nothing here is trusted: every fact is re-checked by the Lean kernel.
Usage: gen_pack.py N K SPLITLOG CHUNK_T MODULE_BUDGET [set ids ...] [--check-leaves K]
"""
import argparse, json, pathlib, random

HERE = pathlib.Path(__file__).resolve().parent
ROOT = HERE.parents[5]
DEST = ROOT / 'lean-squares/AstraSquares/Exact'
HEAD = 'namespace AstraSquares.Exact\nopen AstraMath.Incomparable\nset_option maxRecDepth 1000000\nset_option maxHeartbeats 0\n'


# ---------- exact replica of the Lean search (Search.lean / Split.lean) ----------
def rect_mask(n, a, b):
    return sum(((1 << b) - 1) << (x * n) for x in range(a))


def pieces(n, R):
    out = []
    for i, (s, l) in enumerate(R):
        for a, b in ([(s, l)] if s == l else [(s, l), (l, s)]):
            out.append((i, a, b, rect_mask(n, a, b)))
    return tuple(out)


def choices(n, F, P):
    k = (F & -F).bit_length() - 1
    x, y = divmod(k, n)
    return [o for o in P if x + o[1] <= n and y + o[2] <= n and F & (o[3] << k) == o[3] << k]


def nxt(n, F, P, o):
    k = (F & -F).bit_length() - 1
    return F ^ (o[3] << k), tuple(p for p in P if p[0] != o[0])


def count(n, F, P):
    if F == 0:
        return 1
    return 1 + sum(count(n, *nxt(n, F, P, o)) for o in choices(n, F, P))


# ---------- parse splitter output ----------
def parse(path):
    sets = {}
    cur = None
    for line in pathlib.Path(path).read_text().splitlines():
        q = line.split()
        if q[0] == 'set':
            cur = int(q[1])
            sets[cur] = dict(id=cur, nodes=int(q[3]), shapes=[tuple(map(int, s.split(','))) for s in q[5:]], tree={})
        elif q[0] == 'node':
            sid = int(q[1])
            p = () if q[2] == '-' else tuple(int(x) for x in q[2].split('.'))
            sets[sid]['tree'][p] = dict(nodes=int(q[4]), kind=q[5])
    return sets


def name(n, sid, p):
    return f'p{n}s{sid}' + ''.join(f'_{i}' for i in p)


def build(n, K, S, chunk_t, check_leaves, rng):
    tree = S['tree']
    R = S['shapes']
    root = ((1 << (n * n)) - 1, pieces(n, R))
    states = {(): root}
    splits = [p for p in tree if tree[p]['kind'] == 'split']  # preorder
    plan = []  # per split node: list of ranges
    for p in splits:
        F, P = states[p]
        ch = choices(n, F, P)
        kids = sorted((q for q in tree if len(q) == len(p) + 1 and q[:len(p)] == p), key=lambda q: q[-1])
        assert [q[-1] for q in kids] == list(range(len(ch))), (S['id'], p, len(kids), len(ch))
        for q, o in zip(kids, ch):
            states[q] = nxt(n, F, P, o)
        assert sum(tree[q]['nodes'] for q in kids) + 1 == tree[p]['nodes'], (S['id'], p)
        ranges = []
        cur = None
        for q in kids:
            c = tree[q]['nodes']
            if tree[q]['kind'] == 'split':
                if cur:
                    ranges.append(cur)
                    cur = None
                ranges.append(dict(kind='split', a=q[-1], b=q[-1] + 1, nodes=c, child=q))
            else:
                if cur and cur['nodes'] + c > chunk_t:
                    ranges.append(cur)
                    cur = None
                if not cur:
                    cur = dict(kind='chunk', a=q[-1], b=q[-1] + 1, nodes=0)
                cur['b'] = q[-1] + 1
                cur['nodes'] += c
        if cur:
            ranges.append(cur)
        plan.append(dict(path=p, depth=len(p), m=len(ch), ranges=ranges, nodes=tree[p]['nodes']))
    # optional spot check of leaf counts with the Python replica
    leaves = [q for q in tree if tree[q]['kind'] == 'leaf']
    for q in rng.sample(leaves, min(check_leaves, len(leaves))):
        par = q[:-1]
        F, P = states[par]
        o = choices(n, F, P)[q[-1]]
        assert count(n, *nxt(n, F, P, o)) == tree[q]['nodes'], (S['id'], q)
    return plan


def emit(path, body, imports):
    path.write_text(''.join('import ' + i + '\n' for i in imports) + HEAD + body + '\nend AstraSquares.Exact\n')


def generate(n, K, S, plan, budget, write=True):
    sid = S['id']
    R = S['shapes']
    d = f'![{n},{n},1]'
    pkg = f'Pack{n}'
    (DEST / pkg).mkdir(exist_ok=True)
    mod = lambda x: f'AstraSquares.Exact.{pkg}.{x}'
    rootfuel = K + 1
    defs = [f'def {name(n, sid, ())}R : List Shape := [' + ','.join(f'(1,{s},{l})' for s, l in R) + ']',
            f'def {name(n, sid, ())} : AnchorState := ⟨2^({n}*{n})-1, anchorPieces {d} {name(n, sid, ())}R⟩']
    for node in plan:
        for r in node['ranges']:
            if r['kind'] == 'split':
                q = r['child']
                defs.append(f'def {name(n, sid, q)} : AnchorState := {name(n, sid, q[:-1])}.child {d} {q[-1]}')
    # chunk theorems grouped into modules in preorder
    modules = []
    cur, curn = [], 0
    for node in plan:
        fuel = rootfuel - node['depth'] - 1
        for r in node['ranges']:
            if r['kind'] != 'chunk':
                continue
            r['thm'] = f"{name(n, sid, node['path'])}_r{r['a']}_{r['b']}"
            stmt = (f"theorem {r['thm']} : {name(n, sid, node['path'])}.rangeFalse {d} {fuel} {r['a']} {r['b']} = true := by decide +kernel")
            if cur and curn + r['nodes'] > budget:
                modules.append((cur, curn))
                cur, curn = [], 0
            cur.append(stmt)
            curn += r['nodes']
            r['module_index'] = len(modules)
    if cur:
        modules.append((cur, curn))
    names = [f'S{sid}M{j:02d}' for j in range(len(modules))]
    # joins, children before parents (reverse preorder)
    joins = []
    for node in reversed(plan):
        fuel = rootfuel - node['depth'] - 1
        X = name(n, sid, node['path'])
        acc = None
        lo = 0
        for r in node['ranges']:
            if r['kind'] == 'chunk':
                t = r['thm']
            else:
                t = f"(AnchorState.rangeFalse_single (S := {X}) (d := {d}) (fuel := {fuel}) (i := {r['a']}) {name(n, sid, r['child'])}_false)"
            if acc is None:
                acc = t
            else:
                acc = f"(AnchorState.rangeFalse_append (a := 0) (b := {r['a']}) (c := {r['b']}) (by decide) (by decide) {acc} {t})"
            lo = r['b']
        assert lo == node['m']
        joins.append(f"theorem {X}_false : {X}.search {d} ({fuel}+1) = false :=\n"
                     f"  AnchorState.false_of_rangeFalse_len {X} {d} {fuel} {node['m']} (by decide +kernel) (by decide +kernel)\n    {acc}")
    top = name(n, sid, ())
    joins.append(f"theorem {top}_packing : packingSearch {n} {top}R = false := by\n"
                 f"  unfold packingSearch productionFuel\n  exact {top}_false\n#print axioms {top}_packing")
    shards = [dict(theorem=r['thm'], module=mod(names[r['module_index']]), nodes=r['nodes'], state=name(n, sid, node['path']),
                   depth=node['depth'], a=r['a'], b=r['b']) for node in plan for r in node['ranges'] if r['kind'] == 'chunk']
    manifest = dict(shard_list=shards, set=sid, shapes=R, nodes=S['nodes'], defs=mod(f'S{sid}Defs'), join=mod(f'S{sid}Join'),
                    modules=[dict(module=mod(nm), nodes=c, theorems=len(t)) for nm, (t, c) in zip(names, modules)],
                    split_nodes=len(plan), chunks=sum(len(t) for t, _ in modules),
                    largest_chunk=max([r['nodes'] for node in plan for r in node['ranges'] if r['kind'] == 'chunk'] or [S['nodes']]))
    if write:
        emit(DEST / pkg / f'S{sid}Defs.lean', '\n'.join(defs), ['AstraSquares.Exact.RangeSplit'])
        for nm, (t, c) in zip(names, modules):
            emit(DEST / pkg / f'{nm}.lean', '\n'.join(t), [mod(f'S{sid}Defs')])
        emit(DEST / pkg / f'S{sid}Join.lean', '\n'.join(joins), [mod(nm) for nm in names] or [mod(f'S{sid}Defs')])
    return manifest


if __name__ == '__main__':
    ap = argparse.ArgumentParser()
    ap.add_argument('n', type=int)
    ap.add_argument('k', type=int)
    ap.add_argument('splitlog')
    ap.add_argument('chunk_t', type=int)
    ap.add_argument('budget', type=int)
    ap.add_argument('sets', type=int, nargs='*')
    ap.add_argument('--check-leaves', type=int, default=20)
    ap.add_argument('--no-write', action='store_true')
    ap.add_argument('--manifest')
    a = ap.parse_args()
    rng = random.Random(0)
    sets = parse(a.splitlog)
    ids = a.sets or sorted(sets)
    out = []
    for sid in ids:
        S = sets[sid]
        if not S['tree']:
            continue
        if S['tree'][()]['kind'] == 'leaf':
            plan = [dict(path=(), depth=0, m=None, ranges=[], nodes=S['nodes'])]
            raise SystemExit('root leaf not supported; lower threshold')
        plan = build(a.n, a.k, S, a.chunk_t, a.check_leaves, rng)
        m = generate(a.n, a.k, S, plan, a.budget, write=not a.no_write)
        out.append(m)
        print(json.dumps({k: m[k] for k in ['set', 'nodes', 'split_nodes', 'chunks', 'largest_chunk']} | dict(modules=len(m['modules']))), flush=True)
    if a.manifest:
        pathlib.Path(a.manifest).write_text(json.dumps(out, indent=1) + '\n')
