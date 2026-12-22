"""One final bounded retry of unfinished required p01 boundary cases.

Run only after retry_boundaries.py exits, in its vacated CPU slot.
"""
import json
import time
from validate import OUT, run

deadline = time.monotonic() + 3600

def complete(name):
    path = OUT / (name + '.meta.json')
    if not path.exists():
        return False
    meta = json.loads(path.read_text())
    return meta['rc'] == 0 and any(s.get('status') == 'done' for s in meta['stats'])

for n in range(27, 34):
    if any(complete(p + str(n)) for p in ['k7-', 'shape-k7-', 'long-shape-k7-', 'final-shape-k7-']):
        continue
    cap = min(1800, int(deadline - time.monotonic() - 10))
    if cap < 1:
        raise SystemExit('global one-hour boundary cap reached')
    run(f'final-shape-k7-{n}', ['src/incomp', '--dim', '2', str(n), str(n),
        '--shape-set-first', '--no-volume-prune', '--exactly-k', '7',
        '--seconds', str(cap)], cap)
