#!/usr/bin/env python3
"""Untrusted exact replica of AstraSquares.Exact.Candidates.chooseCandidates (Lean order),
with a work model: states visited and (s,l) pair tests per subtree."""


def remaining_lower(s, r):
    return sum((s + j + 1) * (s + r + (r - (j + 1))) for j in range(r))


def nsub(a, b):
    return a - b if a > b else 0


def remaining_upper(n, l, r):
    return sum(min(n, min(nsub(nsub(l, r), nsub(r, j + 1)), nsub(l, j + 1))) * nsub(l, j + 1) for j in range(r))


def first_level(n, pl, r, smin, lmax, area):
    out = []
    for ds in range(nsub(n + 1, smin)):
        s = smin + ds
        for dl in range(nsub(lmax + 1, s)):
            l = lmax - dl
            if s + 2 * r <= l and (not pl or area + s * l + remaining_lower(s, r) <= n * n) and n * n <= area + s * l + remaining_upper(n, l, r):
                out.append((s, l))
    return out


def pairs_tested(n, smin, lmax):
    return sum(nsub(lmax + 1, smin + ds) for ds in range(nsub(n + 1, smin)))


def choose(n, pl, k, smin, lmax, area):
    """Returns (list of candidate lists, states, pair tests)."""
    if k == 0:
        return ([[]] if area == n * n else []), 1, 0
    r = k - 1
    res, states, pairs = [], 1, pairs_tested(n, smin, lmax)
    for s, l in first_level(n, pl, r, smin, lmax, area):
        sub, st, pr = choose(n, pl, r, s + 1, l - 1, area + s * l)
        res += [[(s, l)] + x for x in sub]
        states += st
        pairs += pr
    return res, states, pairs


if __name__ == '__main__':
    import sys
    for n in range(20, 30):
        c, st, pr = choose(n, True, 10, 1, n, 0)
        print(n, len(c), st, pr)
