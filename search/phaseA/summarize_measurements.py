"""Summarize saved receipts. Never treat a failed or unrun module as checked."""
import csv,json,pathlib
HERE=pathlib.Path(__file__).resolve().parent
runs=[json.loads(x) for x in (HERE/'lean-runs.jsonl').read_text().splitlines()]
last={r['module']:r for r in runs}
manifest=json.loads((HERE/'probe-manifest.json').read_text())
meta={r['module']:r for r in manifest}
rows=[]
for r in runs:
 child=r.get('child_resource') or {}
 m=meta.get(r['module'],{})
 rows.append(dict(module=r['module'],kind=m.get('kind','support'),n=m.get('n'),k=m.get('k'),set_id=m.get('set_id'),c_nodes=m.get('c_nodes'),exit_code=r['exit_code'],elapsed=r['elapsed_wall'],user=child.get('user'),system=child.get('sys'),cpu=(child['user']+child['sys']) if child else None,peak_rss_bytes=child.get('peak_rss_bytes',r.get('peak_sampled_tree_rss_bytes')),stop_reason=r.get('stop_reason')))
with (HERE/'measurements.csv').open('w') as f:
 w=csv.DictWriter(f,fieldnames=list(rows[0]));w.writeheader();w.writerows(rows)
calibration={}
for n in [28,27]:
 main='AstraSquares.Exact.Probe'+str(n)
 selected=[r for r in rows if r['module']==main and r['exit_code']==0]
 if not selected:
  selected=[r for r in rows if r['n']==n and r['kind'] in ['negative_child','negative_batch'] and r['exit_code']==0]
 if selected:
  nodes=sum(r['c_nodes'] for r in selected)
  cpu=sum(r['cpu'] for r in selected)
  elapsed=sum(r['elapsed'] for r in selected)
  calibration[n]=dict(modules=[r['module'] for r in selected],c_nodes=nodes,cpu_seconds=cpu,elapsed_seconds=elapsed,cpu_seconds_per_c_node=cpu/nodes,elapsed_seconds_per_c_node=elapsed/nodes,longest_shard_elapsed=max(r['elapsed'] for r in selected),peak_rss_bytes=max(r['peak_rss_bytes'] for r in selected))
for n,rate in calibration.items():
 names=['AstraSquares.Exact.Probe'+str(n)+'Defs']+(['AstraSquares.Exact.Probe27Join'] if n==27 else [])
 overhead=[r for r in rows if r['module'] in names and r['exit_code']==0]
 rate['overhead_modules']=[r['module'] for r in overhead]
 rate['bundle_cpu_seconds']=rate['cpu_seconds']+sum(r['cpu'] for r in overhead)
 rate['bundle_elapsed_seconds']=rate['elapsed_seconds']+sum(r['elapsed'] for r in overhead)
 rate['bundle_cpu_seconds_per_c_node']=rate['bundle_cpu_seconds']/rate['c_nodes']
 rate['bundle_elapsed_seconds_per_c_node']=rate['bundle_elapsed_seconds']/rate['c_nodes']
projection=[]
for work in json.loads((HERE/'c-summary.json').read_text()):
 if work['k'] not in [9,10]:continue
 rate=calibration.get(28 if work['k']==10 else 27)
 if rate:
  projection.append(dict(n=work['n'],k=work['k'],sets=work['sets'],c_nodes=work['nodes'],cpu_core_hours=work['nodes']*rate['cpu_seconds_per_c_node']/3600,elapsed_worker_hours=work['nodes']*rate['elapsed_seconds_per_c_node']/3600,calibration_side=28 if work['k']==10 else 27,bundled_cpu_core_hours=work['nodes']*rate['bundle_cpu_seconds_per_c_node']/3600,bundled_elapsed_worker_hours=work['nodes']*rate['bundle_elapsed_seconds_per_c_node']/3600))
(HERE/'projection.json').write_text(json.dumps(dict(calibration=calibration,projection=projection),indent=2)+'\n')
print(json.dumps(dict(calibration=calibration,projection=projection),indent=2))
