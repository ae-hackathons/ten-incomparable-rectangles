import itertools, sys
import numpy as np

def family(n):
    t = n - 28
    return [(0,0,1,28+t),(1,0,2,25+t),(3,0,7,17+t),(10,0,18+t,6),(10,6,9+t,11+t),
            (19+t,6,5,19+t),(24+t,6,4,22+t),(3,17+t,16+t,8),(1,25+t,23+t,3)]

def fits(a, b):
    # a fits in b allowing quarter turn (axis-parallel)
    (aw, ah), (bw, bh) = a, b
    return (aw <= bw and ah <= bh) or (aw <= bh and ah <= bw)

def fits3(a, b):
    # 3D boxes (w,h,1), any axis permutation
    A = (a[0], a[1], 1); B = (b[0], b[1], 1)
    return any(all(A[i] <= B[p[i]] for i in range(3)) for p in itertools.permutations(range(3)))

def check(n):
    T = family(n)
    errs = []
    if len(set(T)) != 9: errs.append("not 9 distinct")
    grid = np.zeros((n, n), dtype=np.int32)
    for (x,y,w,h) in T:
        if w <= 0 or h <= 0: errs.append(f"nonpositive {x,y,w,h}")
        if x < 0 or y < 0 or x+w > n or y+h > n: errs.append(f"outside {x,y,w,h}")
        grid[x:x+w, y:y+h] += 1
    if not (grid == 1).all(): errs.append(f"cover/overlap fail: min {grid.min()} max {grid.max()}")
    if sum(w*h for _,_,w,h in T) != n*n: errs.append("area")
    shapes = [(w,h) for _,_,w,h in T]
    for i in range(9):
        for j in range(9):
            if i != j:
                f2 = fits(shapes[i], shapes[j]); f3 = fits3(shapes[i], shapes[j])
                if f2 != f3: errs.append("2d/3d mismatch")
                if f2: errs.append(f"comparable {shapes[i]} in {shapes[j]}")
    return errs

bad = 0
for n in list(range(28, 1001)) + [5000]:
    e = check(n)
    if e: bad += 1; print(n, e[:3])
print("checked 28..1000 and 5000; failures:", bad)
# also: does the family 'work' for n<28 if one plugged negative t? (sanity: should fail)
for n in range(20, 28):
    t = n-28
    T = family(n)
    ok = all(w>0 and h>0 for _,_,w,h in T)
    print(n, "positive sizes" if ok else "nonpositive", check(n)[:2] if ok else "")
