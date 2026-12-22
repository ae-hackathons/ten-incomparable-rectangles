#!/usr/bin/env python3
"""Figure: kernel CPU time per packing module against the C search nodes it checks.
Drawn through the house style module (ae-research-deck/figstyle.py, paper preset).
Every number is read from measurements.csv (written by summarize_b1.py)."""
import csv
import pathlib
import sys

sys.path.insert(0, str(pathlib.Path.home() / '.claude/skills/ae-research-deck'))
import figstyle as fs  # noqa: E402

HERE = pathlib.Path(__file__).resolve().parent
rows = [r for r in csv.DictReader((HERE / 'measurements.csv').open()) if r['c_nodes'] and r['exit_code'] == '0']
fs.apply('paper')
fig, ax = fs.figure()
for side, color, label in [('Pack27.', fs.C['orange'], 'side 27 (all chunk modules)'),
                           ('Pack28.', fs.C['teal'], 'side 28 (calibration modules)')]:
    pts = [(int(r['c_nodes']) / 1000, float(r['cpu_s'])) for r in rows if side in r['module']]
    ax.plot([p[0] for p in pts], [p[1] for p in pts], 'o', color=color, label=f'{label}, {len(pts)} modules')
ax.set_xlabel('C search nodes checked in the module (thousands)')
ax.set_ylabel('Lean CPU seconds per module')
ax.set_xlim(left=0)
ax.set_ylim(bottom=0)
ax.legend(loc='upper left')
print(fs.finish(fig, HERE / 'figures', 'cpu-vs-nodes'))
