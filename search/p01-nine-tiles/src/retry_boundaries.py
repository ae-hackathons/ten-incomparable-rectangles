"""Retry only unfinished p01 boundary tests, in one CPU slot, at most one hour."""
import argparse,json,time
from validate import run,OUT
p=argparse.ArgumentParser();p.add_argument('--seconds',type=int,default=3600)
a=p.parse_args();end=time.monotonic()+a.seconds

def done(name):
    f=OUT/(name+'.meta.json')
    if not f.exists():return False
    m=json.loads(f.read_text())
    return m['rc']==0 and any(s.get('status')=='done' for s in m['stats'])

for n,k in [(26,8)]+[(n,7) for n in range(27,34)]:
    if done(f'k{k}-{n}') or done(f'shape-k{k}-{n}'):continue
    cap=min(900,int(end-time.monotonic()-10))
    if cap<1:raise SystemExit('global boundary retry cap reached')
    run(f'long-shape-k{k}-{n}',['src/incomp','--dim','2',str(n),str(n),'--shape-set-first',
        '--no-volume-prune','--exactly-k',str(k),'--seconds',str(cap)],cap)
