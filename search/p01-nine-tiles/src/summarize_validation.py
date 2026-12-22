"""Reconcile complete runs as canonical witness sets, never just counts."""
import json
import sys
from pathlib import Path
from check import check,canonical,orbit
out=Path('results/validation')

def ws(path):
    values=[]
    if not path.exists():return values
    for line in path.read_text().splitlines():
        w=json.loads(line)
        if w.get('type','tiling')!='tiling':continue
        if 'boxes' in w:w=dict(container=w['dims'],pieces=w['boxes'])
        if '--check-geometry' in sys.argv:check(w)
        values.append(w)
    assert len(values)==len({canonical(w) for w in values}), ('duplicate output',str(path))
    return values

def keys(values,k=None,expand=False):
    s=set()
    for w in values:
        if k is None or len(w['pieces'])==k:s.update(orbit(w) if expand else [canonical(w)])
    return s

def complete(name):
    p=out/(name+'.meta.json')
    if not p.exists():return False
    m=json.loads(p.read_text())
    return m['rc']==0 and any(s.get('status')=='done' or s.get('complete') is True for s in m['stats'])

checks=[]
def compare(name,a,b,ready=True):
    checks.append(dict(name=name,status=('PASS' if a==b else 'FAIL') if ready else 'INCOMPLETE',left=len(a),right=len(b)))

def best(name):
    for candidate in ['retry-'+name,'shape-'+name,name]:
        if complete(candidate):return candidate
    return name

probe=ws(Path('results/probe/t28.jsonl'))
base27=ws(Path('results/provenance/count-27x27-final.jsonl'))
compare('count cap off at 27 vs archived unmodified search',keys(ws(out/(best('modified27')+'.jsonl'))),keys(base27),complete(best('modified27')))
compare('count cap off at 28 vs archived unmodified probe',keys(ws(out/(best('modified28')+'.jsonl'))),keys(probe),complete(best('modified28')))
compare('exactly nine at 28 vs filtered probe',keys(ws(out/(best('exact9-28')+'.jsonl'))),keys(probe,9),complete(best('exact9-28')))
compare('independent 27 vs orbit-expanded unmodified',keys(ws(out/'independent27.jsonl')),keys(base27,expand=True),complete('independent27'))
compare('independent nine at 28 vs orbit-expanded probe',keys(ws(out/'independent28.jsonl'),9),keys(probe,9,expand=True),complete('independent28'))
compare('staircase exact nine at 28 vs probe',keys(ws(out/'stair-28-k9.jsonl')),keys(probe,9),complete('stair-28-k9'))
for p in sorted(out.glob('prefix*.json')):
    if not p.stem.removeprefix('prefix').isdigit():continue
    prefix=p.stem
    baseline=prefix+'-incomp-original-default'
    for exe in ('incomp-original','incomp'):
        for mode in ('default','all','volume','fit'):
            name=f'{prefix}-{exe}-{mode}'
            compare(name+' filtered nine vs unmodified default',keys(ws(out/(name+'.jsonl')),9),keys(ws(out/(baseline+'.jsonl')),9),complete(name) and complete(baseline))
for name in ['unpruned-exact9-28','all-off-shape-original28','all-off-shape-exact9-28']:
    if (out/(name+'.meta.json')).exists():
        compare(name+' filtered nine vs probe',keys(ws(out/(name+'.jsonl')),9),keys(probe,9),complete(name))
        if name == 'all-off-shape-original28':
            compare(name+' all counts vs probe',keys(ws(out/(name+'.jsonl'))),keys(probe),complete(name))
(out/'comparisons.json').write_text(json.dumps(checks,indent=2)+'\n')
summary={}
for p in sorted(out.glob('*.meta.json')):
    m=json.loads(p.read_text());summary[m.get('name',p.stem)]=dict(rc=m.get('rc'),counts=m.get('counts'),complete=complete(m.get('name',p.stem)))
(out/'summary.json').write_text(json.dumps(summary,indent=2)+'\n')
lines=['# Computational validation status', '', 'A timeout is incomplete, never a negative result.', '', '| Comparison | Status | Sets compared |', '|---|---|---|']
for x in checks:lines.append(f"| {x['name']} | {x['status']} | {x['left']} / {x['right']} |")
lines+=['', '## Range checks', '', '| Test | Completed cases |', '|---|---|']
def positive(name,k):
    p=out/(name+'.meta.json')
    if not p.exists():return False
    m=json.loads(p.read_text())
    return m['rc']==0 and m['counts'].get(str(k),0)>0
for title,ns,pattern,k in [('seeded nine-tile first-found',range(28,41),'seeded-first9-{}',9),('seeded eight-tile first-found',range(27,34),'seeded-k8-{}',8),('seeded seven-tile first-found',range(34,35),'seeded-k7-{}',7)]:
    passed=[n for n in ns if positive(pattern.format(n),k)]
    lines.append(f'| {title} | {passed} |')
neg7=[]
for n in range(27,34):
    names=[f'k7-{n}',f'shape-k7-{n}',f'long-shape-k7-{n}',f'final-shape-k7-{n}',f'stair-{n}-k7',f'stair-complete-k7-{n}']
    if any(complete(name) and not ws(out/(name+'.jsonl')) for name in names):neg7.append(n)
lines.append(f'| exhaustive seven-tile negatives | {neg7} |')
for title,patterns in [('modified p01 seven-tile negatives', ['k7-{}','shape-k7-{}','long-shape-k7-{}','final-shape-k7-{}']),
                       ('independent staircase seven-tile negatives', ['stair-{}-k7','stair-complete-k7-{}'])]:
    ns=[n for n in range(27,34) if any(complete(p.format(n)) and not ws(out/(p.format(n)+'.jsonl')) for p in patterns)]
    lines.append(f'| {title} | {ns} |')
neg8=any(complete(name) and not ws(out/(name+'.jsonl')) for name in ['k8-26','shape-k8-26','long-shape-k8-26','stair-k8-26'])
lines.append(f'| exhaustive eight-tile negative at 26 | {neg8} |')
(out/'status.md').write_text('\n'.join(lines)+'\n')
print(json.dumps(checks[:5],indent=2))
print('comparisons',len(checks),{k:sum(x['status']==k for x in checks) for k in ('PASS','FAIL','INCOMPLETE')})
if any(x['status']=='FAIL' for x in checks):raise SystemExit(1)
