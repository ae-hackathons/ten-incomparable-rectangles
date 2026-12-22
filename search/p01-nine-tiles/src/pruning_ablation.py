"""Complete-root pruning ablation using the existing p01 shape-set mode.

Each invocation occupies one CPU slot and has a fixed 20-minute time cap.
"""
import argparse
import time
from validate import OUT, run

p = argparse.ArgumentParser()
p.add_argument('--original', action='store_true')
p.add_argument('--wait-and-both', action='store_true',
               help='Wait for finish_validation.py to release its CPU slot, then test both binaries serially')
a = p.parse_args()
deadline = time.monotonic() + 6000
if a.wait_and_both:
    wait_end = time.monotonic() + 3600
    while not (OUT / 'unpruned-exact9-28.meta.json').exists():
        if time.monotonic() >= wait_end:
            raise SystemExit('CPU-slot wait reached its one-hour cap; no search started')
        time.sleep(5)
for original in ([True, False] if a.wait_and_both else [a.original]):
    cap = min(1200, int(deadline - time.monotonic() - 10))
    if cap < 1:
        raise SystemExit('Global ablation cap reached')
    exe = 'src/incomp-original' if original else 'src/incomp'
    name = 'all-off-shape-original28' if original else 'all-off-shape-exact9-28'
    cmd = [exe, '--dim', '2', '28', '28', '--shape-set-first', '--no-prune', 'all', '--seconds', str(cap)]
    if not original:
        cmd += ['--exactly-k', '9']
    run(name, cmd, cap)
