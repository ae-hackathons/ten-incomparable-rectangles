#!/usr/bin/env python3
"""PREPARED, NOT RUN in Phase B1. Dependency-aware build of the side-28 packing proofs
and the final assembly. Each module is compiled by run_lean.py (slot locks cap concurrency
at run_lean.SLOTS; raise SLOTS only when the Planner's E8 gate allows more processes).
Order: all Defs, then chunk modules longest first, each set's Join as soon as its chunks
are built, then Pack28.All, ExactStatement, TenNegative, TenExactly.
Modules with a successful record for their current source hash are skipped.
Usage: campaign28.py --workers W [--dry-run]"""
import argparse, hashlib, json, pathlib, subprocess, threading, time

HERE = pathlib.Path(__file__).resolve().parent
PROJECT = HERE.parents[5] / 'lean-squares'


def src_hash(m):
    f = PROJECT / pathlib.Path(*m.split('.')).with_suffix('.lean')
    return hashlib.sha256(f.read_bytes()).hexdigest() if f.exists() else None


def built():
    ok = set()
    f = HERE / 'lean-runs.jsonl'
    if f.exists():
        for line in f.read_text().splitlines():
            r = json.loads(line)
            if r['exit_code'] == 0 and r['source_sha256'] == src_hash(r['module']):
                ok.add(r['module'])
    return ok


def plan():
    m = json.loads((HERE / 'pack28-manifest.json').read_text())
    deps, cost = {}, {}
    for s in m:
        deps[s['defs']] = []
        cost[s['defs']] = 0
        for x in s['modules']:
            deps[x['module']] = [s['defs']]
            cost[x['module']] = x['nodes']
        deps[s['join']] = [x['module'] for x in s['modules']] or [s['defs']]
        cost[s['join']] = 0
    allm = 'AstraSquares.Exact.Pack28.All'
    deps[allm] = [s['join'] for s in m]
    deps['AstraSquares.ExactStatement'] = []
    deps['AstraSquares.Exact.TenNegative'] = ['AstraSquares.ExactStatement']
    deps['AstraSquares.TenExactly'] = [allm, 'AstraSquares.Exact.TenNegative']
    for k in deps:
        cost.setdefault(k, 0)
    return deps, cost


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--workers', type=int, default=2)
    ap.add_argument('--dry-run', action='store_true')
    a = ap.parse_args()
    deps, cost = plan()
    done = built()
    todo = [k for k in deps if k not in done]
    print(f'{len(deps)} modules, {len(done & set(deps))} already built, {len(todo)} to build, '
          f'{sum(cost[k] for k in todo)} C nodes to check', flush=True)
    if a.dry_run:
        return
    lock = threading.Lock()
    running, failed = set(), set()

    def ready():
        c = [k for k in todo if k not in done and k not in running and k not in failed
             and all(d in done for d in deps[k])]
        # Defs and joins first (cheap, unblock work), then longest chunk modules first.
        return sorted(c, key=lambda k: (cost[k] > 0, -cost[k]))

    def worker():
        while True:
            with lock:
                if all(k in done or k in failed for k in todo):
                    return
                r = ready()
                k = r[0] if r else None
                if k:
                    running.add(k)
            if not k:
                time.sleep(5)
                continue
            p = subprocess.run(['python3', str(HERE / 'run_lean.py'), k, '--wait'], capture_output=True, text=True)
            print(p.stdout.splitlines()[0] if p.stdout else k, flush=True)
            with lock:
                running.discard(k)
                (done if p.returncode == 0 else failed).add(k)
                # A failed module blocks its dependants transitively.
                while True:
                    blocked = {x for x in todo if x not in done and x not in failed
                               and any(d in failed for d in deps[x])}
                    if not blocked:
                        break
                    failed.update(blocked)

    ts = [threading.Thread(target=worker) for _ in range(a.workers)]
    for t in ts:
        t.start()
    for t in ts:
        t.join()
    print('done', len(done), 'failed', sorted(failed)[:20], flush=True)


if __name__ == '__main__':
    main()
