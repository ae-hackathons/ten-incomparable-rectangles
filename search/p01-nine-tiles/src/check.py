"""Independent certificate checker: literal cells and all six axis permutations."""
import argparse
import itertools
import json
from pathlib import Path

if not __debug__:
    raise RuntimeError("The certificate checker requires Python assertions enabled")


def check(w, k=None):
    d = w['container']; ps = w['pieces']
    assert len(d) == 3 and all(type(v) is int and v > 0 for v in d)
    assert len(ps) >= 2 and (k is None or len(ps) == k)
    assert len({tuple(p) for p in ps}) == len(ps)
    occupied = set()
    for p in ps:
        assert len(p) == 6 and all(type(v) is int for v in p)
        assert all(p[i] >= 0 and p[i+3] > 0 and p[i]+p[i+3] <= d[i] for i in range(3))
        cells = set(itertools.product(*(range(p[i], p[i]+p[i+3]) for i in range(3))))
        assert not occupied.intersection(cells), 'overlap'
        occupied.update(cells)
    assert occupied == set(itertools.product(*(range(v) for v in d))), 'coverage'
    for a,b in itertools.permutations(ps, 2):
        assert not any(all(a[i+3] <= b[j+3] for i,j in enumerate(s))
                       for s in itertools.permutations(range(3))), 'comparable'
    return True


def canonical(w):
    return tuple(sorted(map(tuple,w['pieces'])))


def orbit(w):
    n,m,_ = w['container']; assert n == m
    out = set()
    for swap,rx,ry in itertools.product(range(2), repeat=3):
        ps=[]
        for x,y,z,a,b,c in w['pieces']:
            if swap: x,y,a,b = y,x,b,a
            if rx: x=n-x-a
            if ry: y=n-y-b
            ps.append((x,y,z,a,b,c))
        out.add(tuple(sorted(ps)))
    return out

if __name__ == '__main__':
    p=argparse.ArgumentParser();p.add_argument('files',nargs='+');p.add_argument('--k',type=int)
    a=p.parse_args(); count=0
    for f in a.files:
        for line in Path(f).read_text().splitlines():
            w=json.loads(line)
            if w.get('type','tiling') == 'tiling': check(w,a.k);count+=1
    print(json.dumps({'checked':count,'ok':True}))
