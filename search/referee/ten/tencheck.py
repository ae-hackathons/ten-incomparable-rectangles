"""Referee's independent checker for the ten-tile construction.
Reads tile literals straight from the Lean sources (TenFamily.lean, TenWitnesses.lean);
does not import any author code."""
import re, sys
from fractions import Fraction

LEANDIR = sys.argv[1]

def parse_boxes(block):
    tups = re.findall(r'⟨([^⟩]*)⟩', block)
    out = []
    for t in tups:
        parts = [p.strip() for p in t.split(',')]
        assert len(parts) == 6, parts
        out.append(parts)
    return out

def affine(expr):
    """parse 'c', 't', 'c+t', 'c + t' into (const, slope)."""
    e = expr.replace(' ', '')
    m = re.fullmatch(r'(\d+)(\+t)?', e)
    if m:
        return (int(m.group(1)), 1 if m.group(2) else 0)
    if e == 't':
        return (0, 1)
    m = re.fullmatch(r't\+(\d+)', e)
    if m:
        return (int(m.group(1)), 1)
    raise ValueError(expr)

fam_src = open(f'{LEANDIR}/TenFamily.lean').read()
m = re.search(r'def tenFamily \(t : ℕ\) : Finset Box :=\s*\{(.*?)\}', fam_src, re.S)
FAM = [[affine(p) for p in b] for b in parse_boxes(m.group(1))]
assert len(FAM) == 10
# the square side in the Lean statement of tenFamily_is_tiling
m2 = re.search(r'IsIncomparableTilingIn !\[(\d+)\+t, (\d+)\+t, 1\] \(tenFamily t\)', fam_src)
N0 = int(m2.group(1)); assert int(m2.group(2)) == N0
wit_src = open(f'{LEANDIR}/TenWitnesses.lean').read()
WIT = {}
for k, body in re.findall(r'def tenWitness(\d+) : Finset Box :=\s*\{(.*?)\}', wit_src, re.S):
    WIT[int(k)] = [[int(p) for p in b] for b in parse_boxes(body)]
    # check the statement side matches k
    assert re.search(rf'tenWitness{k}_is_tiling : IsIncomparableTilingIn !\[{k}, {k}, 1\]', wit_src)
print('family base n0 =', N0, '; witnesses for', sorted(WIT))

def comparable(A, B):
    a, b = sorted(A); c, d = sorted(B)
    return (a <= c and b <= d) or (c <= a and d <= b)

def check(boxes, n):
    """boxes: list of (x,y,z,w,h,c). Returns list of problems."""
    probs = []
    if len(boxes) != 10: probs.append(f'count {len(boxes)}')
    if len(set(map(tuple, boxes))) != len(boxes): probs.append('duplicate boxes')
    for (x, y, z, w, h, c) in boxes:
        if not (w > 0 and h > 0 and c == 1 and z == 0): probs.append(f'bad sides {(x,y,z,w,h,c)}')
        if not (x >= 0 and y >= 0 and x + w <= n and y + h <= n): probs.append(f'outside {(x,y,w,h)}')
    if sum(w * h for (_, _, _, w, h, _) in boxes) != n * n: probs.append('area')
    # exact cover via row-interval painting (O(n * tiles)) plus full paint for small n
    if n <= 1200:
        grid = bytearray(n * n)
        for (x, y, z, w, h, c) in boxes:
            for yy in range(max(0, y), min(n, y + h)):
                row = yy * n
                for xx in range(max(0, x), min(n, x + w)):
                    grid[row + xx] += 1
        if any(v != 1 for v in grid): probs.append('cover not exact')
    else:
        # sweep: for every row, the x-intervals of tiles meeting it must partition [0,n)
        ys = sorted({0, n} | {y for b in boxes for y in (b[1], b[1] + b[4])})
        for i in range(len(ys) - 1):
            yy = ys[i]
            iv = sorted((b[0], b[0] + b[3]) for b in boxes if b[1] <= yy < b[1] + b[4])
            pos = 0
            for a, e in iv:
                if a != pos: probs.append(f'row {yy} gap/overlap'); break
                pos = e
            if pos != n: probs.append(f'row {yy} end {pos}')
    shapes = [(b[3], b[4]) for b in boxes]
    if len({tuple(sorted(s)) for s in shapes}) != 10: probs.append('repeated shape')
    bad = 0
    for i in range(10):
        for j in range(10):
            if i != j and comparable(shapes[i], shapes[j]): bad += 1
    if bad: probs.append(f'{bad} comparable ordered pairs')
    return probs

def fam(t):
    return [[c + s * t for (c, s) in b] for b in FAM]

ok = 0; fails = []
for n in list(range(N0, 1001)) + [1500, 2000, 5000, 10007, 123456]:
    p = check(fam(n - N0), n)
    if p: fails.append((n, p))
    else: ok += 1
print('family: pass', ok, 'fail', len(fails), fails[:3])
for k in sorted(WIT):
    p = check(WIT[k], k)
    print('witness', k, 'PASS' if not p else p, sorted(tuple(sorted((b[3], b[4]))) for b in WIT[k]))

# Symbolic argument for all t >= 1: every pairwise difference of x-edges (resp. y-edges) is c + s t;
# if its sign is the same for every t >= 1 the combinatorial arrangement (order type with ties) is
# constant on t >= 1, so cover/disjointness at t = 1 implies them for all t >= 1.
xe = [(b[0][0], b[0][1]) for b in FAM] + [((b[0][0] + b[3][0]), b[0][1] + b[3][1]) for b in FAM] + [(0, 0), (N0, 1)]
ye = [(b[1][0], b[1][1]) for b in FAM] + [((b[1][0] + b[4][0]), b[1][1] + b[4][1]) for b in FAM] + [(0, 0), (N0, 1)]
def sign_const(edges):
    for (c1, s1) in edges:
        for (c2, s2) in edges:
            c, s = c1 - c2, s1 - s2
            # sign of c + s t on t >= 1 constant iff (c+s) and s don't disagree
            v1 = c + s
            if s != 0 and v1 != 0 and (v1 > 0) != (s > 0): return False
            if s != 0 and v1 == 0: return False
    return True
print('order type of x-edges constant on t>=1:', sign_const(xe), '; y-edges:', sign_const(ye))
# Incomparability for all t >= 0: sorted sides as affine functions; check the min/max choice is
# fixed for t >= 0 and every comparability inequality fails for all t >= 0.
def sorted_aff(b):
    (wc, ws), (hc, hs) = b[3], b[4]
    # decide which is smaller for all t >= 0
    if wc <= hc and ws <= hs: return ((wc, ws), (hc, hs))
    if hc <= wc and hs <= ws: return ((hc, hs), (wc, ws))
    raise ValueError('min/max switches')
def le_all(p, q):  # p(t) <= q(t) for all t >= 0
    return p[0] <= q[0] and p[1] <= q[1]
def le_some(p, q):  # p(t) <= q(t) for some t >= 0
    return p[0] <= q[0] or p[1] <= q[1]
def gt_all(p, q):  # p(t) > q(t) for all t >= 0
    return p[0] > q[0] and p[1] >= q[1]
SA = [sorted_aff(b) for b in FAM]
allinc = True
for i in range(10):
    for j in range(10):
        if i == j: continue
        (a, b), (c, d) = SA[i], SA[j]
        # need: not (a<=c and b<=d) for every t>=0, i.e. a>c or b>d for each t; sufficient: a>c for all t or b>d for all t
        if not (gt_all(a, c) or gt_all(b, d)): allinc = False; print('pair', i, j, 'not provably incomparable', SA[i], SA[j])
print('incomparable for all t >= 0 (sufficient test):', allinc)
for b in SA: print('  sorted (short, long) as (const, slope):', b)
