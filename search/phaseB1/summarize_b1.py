#!/usr/bin/env python3
"""Summarize Phase B1 Lean runs: latest record per module, per-node rates, side-28 projection."""
import csv, json, pathlib

HERE = pathlib.Path(__file__).resolve().parent
runs = [json.loads(l) for l in (HERE / 'lean-runs.jsonl').read_text().splitlines()]
latest = {}
for r in runs:
    latest[r['module']] = r
nodes = {}
for n in (27, 28):
    for s in json.loads((HERE / f'pack{n}-manifest.json').read_text()):
        for x in s['modules']:
            nodes[x['module']] = x['nodes']
rows = []
for m, r in latest.items():
    c = r['child_resource'] or {}
    rows.append(dict(module=m, exit_code=r['exit_code'], stop_reason=r['stop_reason'] or '',
                     elapsed_s=round(r['elapsed_wall'], 2), cpu_s=round(c.get('user', 0) + c.get('sys', 0), 2),
                     peak_rss_gb=round(c.get('peak_rss_bytes', 0) / 1e9, 3), c_nodes=nodes.get(m, ''),
                     started_utc=r.get('started_utc', ''), source_sha256=r['source_sha256']))
with open(HERE / 'measurements.csv', 'w', newline='') as f:
    w = csv.DictWriter(f, fieldnames=list(rows[0].keys()))
    w.writeheader()
    w.writerows(rows)
# import baseline: Defs modules (imports + a few defs)
base = [x['cpu_s'] for x in rows if x['module'].endswith('Defs') and x['exit_code'] == 0]
b = sum(base) / len(base)
out = {}
for n in (27, 28):
    ch = [x for x in rows if x['c_nodes'] and f'Pack{n}.' in x['module'] and x['exit_code'] == 0]
    if not ch:
        continue
    N = sum(x['c_nodes'] for x in ch)
    cpu = sum(x['cpu_s'] for x in ch)
    el = sum(x['elapsed_s'] for x in ch)
    out[n] = dict(chunk_modules=len(ch), c_nodes=N, cpu_s=round(cpu, 1), elapsed_s=round(el, 1),
                  cpu_per_node=cpu / N, elapsed_per_node=el / N,
                  kernel_cpu_per_node=(cpu - b * len(ch)) / N, max_rss_gb=max(x['peak_rss_gb'] for x in ch))
out['import_baseline_cpu_s'] = b
# side-28 projection from the side-28 calibration rate when present, else side 27
rate = out.get(28, out.get(27))
m28 = json.loads((HERE / 'pack28-manifest.json').read_text())
mods = [x for s in m28 for x in s['modules']]
total_nodes = sum(x['nodes'] for x in mods)
chunk_cpu = sum(b + x['nodes'] * rate['kernel_cpu_per_node'] for x in mods)
other_cpu = 2 * len(m28) * 8.0  # Defs and Joins, measured 4-12 s each
proj = dict(rate_source='side 28 calibration' if 28 in out else 'side 27', total_chunk_nodes=total_nodes,
            chunk_modules=len(mods), defs_and_joins=2 * len(m28),
            cpu_hours=round((chunk_cpu + other_cpu) / 3600, 2),
            longest_module_s=round(b + max(x['nodes'] for x in mods) * rate['kernel_cpu_per_node'], 1))
for w in (2, 10):
    proj[f'wall_hours_{w}_workers_no_contention'] = round((chunk_cpu + other_cpu) / w / 3600 + proj['longest_module_s'] / 3600, 2)
out['side28_projection'] = proj
(HERE / 'rates.json').write_text(json.dumps(out, indent=1) + '\n')
print(json.dumps(out, indent=1))
