"""Existing set-first mode with volume optimization off; one CPU slot, 60 min cap."""
import json,time
from pathlib import Path
from validate import run,OUT

end=time.monotonic()+3600

def done(name):
    p=OUT/(name+'.meta.json')
    if not p.exists():return False
    m=json.loads(p.read_text())
    return m['rc']==0 and any(s.get('status')=='done' for s in m['stats'])

def bounded(name,n,k,cap):
    cap=min(cap,int(end-time.monotonic()-10))
    if cap<1:raise SystemExit('60-minute cap reached')
    cmd=['src/incomp','--dim','2',str(n),str(n),'--shape-set-first','--no-volume-prune','--seconds',str(cap)]
    if k:cmd+=['--exactly-k',str(k)]
    run(name,cmd,cap)

def unfinished_root_counts():
    for original,n,k in [('modified28',28,0),('exact9-28',28,9)]:
        retry='retry-'+original
        if ((OUT/(retry+'.meta.json')).exists() and not done(retry) and not done(original)
                and not (OUT/('shape-'+original+'.meta.json')).exists()):
            bounded('shape-'+original,n,k,1200)

unfinished_root_counts()
if not done('k8-26'):
    bounded('shape-k8-26',26,8,300)
for n in range(27,34):
    if not done(f'k7-{n}'):
        bounded(f'shape-k7-{n}',n,7,300)
unfinished_root_counts()
