"""Untrusted reference for inspecting positive-search cost and emitted witnesses."""
import json,pathlib,time
HERE=pathlib.Path(__file__).resolve().parent
sets=json.loads((HERE/'control-shapes.json').read_text());results=[]
for n,k in [(29,10),(27,8)]:
 R=sets[f'{n}-{k}'];P=tuple((i,a,b,sum(((1<<b)-1)<<(x*n) for x in range(a))) for i,(_,s,l) in enumerate(R) for a,b in ([(s,l)] if s==l else [(s,l),(l,s)]))
 nodes=[0]
 def go(free,P):
  nodes[0]+=1
  if not free:return [] if not P else None
  q=(free&-free).bit_length()-1;x,y=divmod(q,n)
  for i,a,b,m in P:
   if x+a>n or y+b>n:continue
   mm=m<<q
   if free&mm!=mm:continue
   out=go(free^mm,tuple(p for p in P if p[0]!=i))
   if out is not None:return [(x,y,0,a,b,1)]+out
  return None
 start=time.monotonic();L=go((1<<(n*n))-1,P);assert L
 row=dict(n=n,k=k,nodes_before_first_solution=nodes[0],seconds=time.monotonic()-start,boxes=L)
 results.append(row);print(json.dumps(row),flush=True)
(HERE/'reference-controls.json').write_text(json.dumps(results,indent=2)+'\n')
