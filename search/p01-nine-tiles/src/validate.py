"""Serial, time-bounded validation. Never equate a timeout with a negative result."""
import collections,hashlib,json,subprocess,time
from pathlib import Path
from check import check,canonical,orbit
ROOT=Path(__file__).resolve().parents[1]
OUT=ROOT/'results/validation';OUT.mkdir(exist_ok=True)

def run(name,cmd,cap=900):
    start=time.monotonic();o=OUT/(name+'.jsonl');e=OUT/(name+'.err')
    with o.open('w') as of,e.open('w') as ef:
        try:r=subprocess.run(cmd,stdout=of,stderr=ef,timeout=cap+10);rc=r.returncode
        except subprocess.TimeoutExpired:rc='timeout'
    ws=[];stats=[]
    for line in o.read_text().splitlines()+e.read_text().splitlines():
        try:w=json.loads(line)
        except json.JSONDecodeError:continue
        if w.get('type')=='tiling':
            if 'boxes' in w:w={'container':w['dims'],'pieces':w['boxes']}
            check(w);ws.append(w)
        else:stats.append(w)
    rec=dict(name=name,cmd=cmd,rc=rc,seconds=time.monotonic()-start,counts=dict(collections.Counter(len(w['pieces']) for w in ws)),stats=stats)
    (OUT/(name+'.meta.json')).write_text(json.dumps(rec,indent=2)+'\n')
    print(json.dumps(rec),flush=True)
    return ws,rc

def c(name,n,k=0,options=(),cap=900,exe='src/incomp'):
    return run(name,[exe,'--dim','2',str(n),str(n),'--seconds',str(cap)]+(['--exactly-k',str(k)] if k else [])+list(options),cap)

if __name__=='__main__':
    # Fast independent unsymmetrized reference runs first.
    independent='../../../incomparable-cube/pilots/p02-independent-recheck/src/recheck'
    for n in (27,28):run(f'independent{n}',[independent,str(n),str(n),'1','--print','--max-seconds','300'],300)
    c('modified27',27,cap=600)
    c('modified28',28,cap=1000)
    c('exact9-28',28,9,cap=1000)
    # Controlled partial-board completions compare cap-on/off and all pruning modes.
    probe=[json.loads(x) for x in (ROOT/'results/probe/t28.jsonl').read_text().splitlines()]
    for i,w in enumerate(probe):
        if len(w['pieces'])!=9:continue
        prefix=OUT/f'prefix{i}.json';prefix.write_text(json.dumps(dict(pieces=w['pieces'][:3])))
        for exe in ('src/incomp-original','src/incomp'):
            for mode in ('all','volume','fit','default'):
                args=['--prefix-file',str(prefix)]+([] if mode=='default' else ['--no-prune',mode])
                c(f'prefix{i}-{Path(exe).name}-{mode}',28,9 if exe.endswith('/incomp') else 0,args,30,exe)
    for n in range(26,34):c(f'k8-{n}',n,8,['--first'],180)
    for n in range(27,34):c(f'k7-{n}',n,7,cap=180)
    c('k7-34',34,7,['--first'],180)
    for n in range(28,41):c(f'first9-{n}',n,9,['--first'],90)
