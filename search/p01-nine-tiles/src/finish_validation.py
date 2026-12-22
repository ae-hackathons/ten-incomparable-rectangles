"""Second search slot after Lean finishes, globally capped at four hours."""
import json,time
from pathlib import Path
from validate import run,c,OUT
from check import check,canonical
from main import family

deadline=time.monotonic()+4*3600

def bounded(name,cmd,cap):
    remaining=int(deadline-time.monotonic()-15)
    if remaining<1:raise SystemExit('global four-hour validation cap reached')
    cap=min(cap,remaining)
    return run(name,cmd+['--seconds',str(cap)],cap)

def positive(n,k,rects,name):
    ps=[[x,y,0,w,h,1] for x,y,w,h in rects]
    ps.sort(key=lambda p:n*p[1]+p[0])
    w=dict(container=[n,n,1],pieces=ps);check(w,k)
    path=OUT/(name+'-certificate.json');path.write_text(json.dumps(w)+'\n')
    prefix=OUT/(name+'-seed.json');prefix.write_text(json.dumps(dict(pieces=ps[:3]))+'\n')
    ws,rc=bounded(name,['src/incomp','--dim','2',str(n),str(n),'--exactly-k',str(k),'--first','--prefix-file',str(prefix)],60)
    return ws,rc

def is_complete(name):
    p=OUT/(name+'.meta.json')
    if not p.exists():return False
    m=json.loads(p.read_text())
    return m['rc']==0 and any(s.get('status')=='done' for s in m['stats'])

# Nonempty full-root comparisons with every pruning mode, and count on/off.
ref=None;comparisons=[]
for exe in ('src/incomp-original','src/incomp'):
    for mode in ('default','all','fit','volume'):
        cmd=[exe,'--dim','2','13','22']
        if exe.endswith('/incomp'):cmd+=['--exactly-k','7']
        if mode!='default':cmd+=['--no-prune',mode]
        ws,rc=bounded(f'full13x22-{Path(exe).name}-{mode}',cmd,120)
        keys={canonical(w) for w in ws if len(w['pieces'])==7}
        if ref is None:ref=keys
        comparisons.append(dict(exe=exe,mode=mode,rc=rc,count=len(keys),equal=keys==ref))
        if rc==0:assert keys==ref
(OUT/'full13x22-comparison.json').write_text(json.dumps(comparisons,indent=2)+'\n')

for n in range(28,41):
    w=family(n)
    positive(n,9,[(x,y,a,b) for x,y,z,a,b,c in w['pieces']],f'seeded-first9-{n}')
# Geometric fixtures from Georgiou v2, Proposition 4; first three tiles only seed search.
for n in range(27,34):
    rs=[(0,0,1,n),(1,0,3,n-4),(1,n-4,n-6,4),(n-5,8,5,n-8),
        (4,n-10,n-9,6),(4,0,7,n-10),(11,0,n-11,8),(11,8,n-16,n-18)]
    positive(n,8,rs,f'seeded-k8-{n}')
n=34
positive(n,7,[(0,0,3,n-6),(3,0,10,n-14),(13,0,n-13,9),(13,9,n-20,n-23),
             (n-7,9,7,n-9),(3,n-14,n-10,8),(0,n-6,n-7,6)],'seeded-k7-34')
bounded('stair-k8-26',['src/staircase','26','--exactly-k','8'],180)
# Longer reruns only if the earlier required whole-root comparison was incomplete.
for original,n,k,cap in [('modified27',27,0,1900),('modified28',28,0,3800),('exact9-28',28,9,3800)]:
    if not is_complete(original):
        cmd=['src/incomp','--dim','2',str(n),str(n)]+(['--exactly-k',str(k)] if k else [])
        bounded('retry-'+original,cmd,cap)
for n in range(27,34):
    if not is_complete(f'k7-{n}') and not is_complete(f'stair-{n}-k7'):
        bounded(f'stair-complete-k7-{n}',['src/staircase',str(n),'--exactly-k','7'],300)
# A full-root pruning-off test of the same target, with explicit deadline.
bounded('unpruned-exact9-28',['src/incomp','--dim','2','28','28','--exactly-k','9','--no-prune','all'],1800)
