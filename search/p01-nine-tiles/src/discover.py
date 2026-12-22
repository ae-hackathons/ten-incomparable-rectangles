"""Search single horizontal/vertical cut stretches, checking all t >= 0 exactly."""
import json
from pathlib import Path
from fractions import Fraction
from check import check

def stretch(w,cx,cy,t):
    ps=[]
    for x,y,z,a,b,c in w['pieces']:
        u=x+a;v=y+b
        xx=x+(t if x>cx else 0); yy=y+(t if y>cy else 0)
        ps.append([xx,yy,z,u+(t if u>cx else 0)-xx,v+(t if v>cy else 0)-yy,c])
    return dict(container=[w['container'][0]+t]*2+[1],pieces=ps)

def valid(w,cx,cy):
    p0=stretch(w,cx,cy,0)['pieces'];p1=stretch(w,cx,cy,1)['pieces']
    sides=[(p[i],q[i]-p[i]) for p,q in zip(p0,p1) for i in (3,4)]
    # All comparisons change only at crossings of affine side functions.
    times={0}
    for b,s in sides:
        for c,r in sides:
            if s!=r:
                root=Fraction(c-b,s-r)
                if root>=0:
                    times.update([int(root),int(root)+1])
    times.add(max(times)+1)
    for t in times:
        ps=stretch(w,cx,cy,t)['pieces']
        for i,p in enumerate(ps):
            a,b=sorted(p[3:5])
            for q in ps[:i]:
                c,d=sorted(q[3:5])
                if (a<=c and b<=d) or (c<=a and d<=b):return False
    return True

if __name__=='__main__':
    for j,line in enumerate(Path('results/probe/t28.jsonl').read_text().splitlines()):
        w=json.loads(line)
        if len(w['pieces'])!=9:continue
        for cx in range(28):
            for cy in range(28):
                if valid(w,cx,cy):
                    out={'probe_index':j,'base_n':28,'cut':[cx,cy], 'base':w,'at29':stretch(w,cx,cy,1)}
                    Path('results/family.json').write_text(json.dumps(out,indent=2)+'\n')
                    for t in [0,1,2,12,100]:check(stretch(w,cx,cy,t),9)
                    print(json.dumps(out));raise SystemExit
    print('No single-cut family from probe')
