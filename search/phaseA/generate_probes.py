"""Untrusted generator for two bounded probes, literals and a checked join."""
import json,pathlib
HERE=pathlib.Path(__file__).resolve().parent
ROOT=HERE.parents[5]
DEST=ROOT/'lean-squares/AstraSquares/Exact'
HEAD='namespace AstraSquares.Exact\nopen AstraMath.Incomparable\nset_option maxRecDepth 1000000\nset_option maxHeartbeats 0\n'
sh=lambda r:'['+','.join('(1,%d,%d)'%tuple(s) for s in r)+']'
manifest=[]
def emit(name,body,imports=['AstraSquares.Exact.Split'],**meta):
 (DEST/(name+'.lean')).write_text(''.join('import '+i+'\n' for i in imports)+HEAD+body+'\nend AstraSquares.Exact\n')
 manifest.append(dict(module='AstraSquares.Exact.'+name,**meta))
def mask(n,a,b):return sum(((1<<b)-1)<<(x*n) for x in range(a))
def pieces(n,R):return tuple((i,a,b,mask(n,a,b)) for i,(s,l) in enumerate(R) for a,b in ([(s,l)] if s==l else [(s,l),(l,s)]))
def children(n,F,P):
 k=(F&-F).bit_length()-1;x,y=divmod(k,n)
 return [(o,F^(o[3]<<k),tuple(p for p in P if p[0]!=o[0])) for o in P if x+o[1]<=n and y+o[2]<=n and F&(o[3]<<k)==o[3]<<k]
def tree(n,F,P):
 assert F and P, 'A complete placement would invalidate a negative probe'
 ch=children(n,F,P)
 subs=[tree(n,f,p) if p else dict(free=f,pieces=p,nodes=1,tests=0,children=[]) for o,f,p in ch]
 assert all(t['free'] for t in subs)
 return dict(free=F,pieces=P,nodes=1+sum(t['nodes'] for t in subs),tests=len(P)+sum(t['tests'] for t in subs),children=list(zip([o for o,f,p in ch],subs)))
def state(n,R,t):
 rem=list(dict.fromkeys(p[0] for p in t['pieces']))
 return '⟨%d, anchorPieces ![%d,%d,1] %s⟩'%(t['free'],n,n,sh([R[i] for i in rem]))
def literal_piece(R,o):
 i,a,b,m=o;s,l=R[i]
 return '⟨(1,%d,%d),%d,%d,1,%d⟩'%(s,l,a,b,m)
for n,K,sid in [(28,10,46),(27,9,418)]:
 summary=next(x for x in json.loads((HERE/'c-summary.json').read_text()) if (x['n'],x['k'])==(n,K))
 R=summary['hardest']['shapes'];P=pieces(n,R);F=(1<<(n*n))-1
 branches=[]
 for line in (HERE/f'c-branches-{n}-{K}.log').read_text().splitlines():
  if line.startswith('branch '):
   q=line.split();branches.append(dict(si=int(q[4]),a=int(q[8]),b=int(q[6]),nodes=int(q[10])))
 # Shorter first-placement shard for 28, hardest first-placement shard for 27.
 selected=min(branches,key=lambda b:b['nodes']) if n==28 else max(branches,key=lambda b:b['nodes'])
 o=next(o for o in P if o[:3]==(selected['si'],selected['a'],selected['b']))
 t=tree(n,F^o[3],tuple(p for p in P if p[0]!=o[0]))
 assert t['nodes']==selected['nodes'],(n,t['nodes'],selected)
 emit(f'Probe{n}Defs',f'def probe{n} : AnchorState := {state(n,R,t)}',n=n,k=K,set_id=sid,kind='probe_defs')
 fuel=K # one used; remaining length + 1 = K
 emit(f'Probe{n}',f'theorem probe{n}_false : probe{n}.search ![{n},{n},1] {fuel} = false := by decide +kernel\n#print axioms probe{n}_false',imports=[f'AstraSquares.Exact.Probe{n}Defs'],n=n,k=K,set_id=sid,kind='negative_probe',c_nodes=t['nodes'],orientation_tests=t['tests'],first_placement=selected)
 # Alternative second-placement leaves for the same selected first-placement shard.
 leafmods=[];thms=[]
 for j,(o2,ch) in enumerate(t['children']):
  mod=f'Probe{n}Child{j}';thm=f'probe{n}_child{j}';leafmods.append('AstraSquares.Exact.'+mod);thms.append(thm)
  pc=literal_piece(R,o2)
  emit(mod,f'theorem {thm} : (probe{n}.next {pc}).search ![{n},{n},1] {fuel-1} = false := by decide +kernel\n#print axioms {thm}',imports=[f'AstraSquares.Exact.Probe{n}Defs'],n=n,k=K,set_id=sid,kind='negative_child',c_nodes=ch['nodes'])
 L='['+','.join(literal_piece(R,o2) for o2,ch in t['children'])+']'
 term='List.forall_mem_nil _'
 for thm in reversed(thms):term='List.forall_mem_cons.mpr ⟨'+thm+', '+term+'⟩'
 emit(f'Probe{n}Join',f'theorem probe{n}_joined : probe{n}.search ![{n},{n},1] {fuel} = false := by\n  apply AnchorState.false_of_children probe{n} ![{n},{n},1] {fuel-1} (by decide +kernel) {L} (by decide +kernel)\n  exact {term}\n#print axioms probe{n}_joined',imports=[f'AstraSquares.Exact.Probe{n}Defs']+leafmods,n=n,k=K,set_id=sid,kind='join',c_nodes=1)
 # A small but genuine residual branching join, separate from the timed large probe.
 if n==28:
  todo=[t];small=None
  while todo:
   v=todo.pop()
   if 2<=len(v['children']) and v['nodes']<50:small=v;break
   todo.extend(ch for _,ch in v['children'])
  assert small
  remaining=len(set(p[0] for p in small['pieces']));sf=remaining+1
  lines=[f'def smallJoinState : AnchorState := {state(n,R,small)}']
  for j,(o2,ch) in enumerate(small['children']):
   lines.append(f'theorem small_child{j} : (smallJoinState.next {literal_piece(R,o2)}).search ![28,28,1] {sf-1} = false := by decide +kernel')
  L='['+','.join(literal_piece(R,o2) for o2,ch in small['children'])+']'
  term='List.forall_mem_nil _'
  for j in reversed(range(len(small['children']))):term='List.forall_mem_cons.mpr ⟨small_child'+str(j)+', '+term+'⟩'
  lines.extend([f'theorem small_join : smallJoinState.search ![28,28,1] {sf} = false := by',f'  apply AnchorState.false_of_children smallJoinState ![28,28,1] {sf-1} (by decide +kernel) {L} (by decide +kernel)','  exact '+term,'#print axioms small_join'])
  emit('SmallJoin','\n'.join(lines),kind='small_join',c_nodes=small['nodes'],children=len(small['children']))
# Literal table elaboration is separate from computing it in the kernel.
rows=[]
for line in (HERE/'c-28-10.log').read_text().splitlines():
 if line.startswith('set '):rows.append([list(map(int,q.split(','))) for q in line.split()[5:]])
emit('LiteralTable28','def literalTable28 : List (List Shape) := ['+','.join(sh(R) for R in rows)+']',imports=['AstraSquares.Exact.Candidates'],kind='literal_elaboration',sets=len(rows))
(HERE/'probe-manifest.json').write_text(json.dumps(manifest,indent=2)+'\n')
for m in manifest:
 if m['kind'] in ['negative_probe','small_join']:print(json.dumps(m))
# Coalesce the optional second-placement proofs to amortize imports. Each proof
# still checks one child; joins reference the same statements as before.
for n in [28,27]:
 children_meta=[m for m in list(manifest) if m.get('n')==n and m['kind']=='negative_child']
 batches=[];batch=[];nodes=0
 for m in children_meta:
  if batch and nodes+m['c_nodes']>4000:batches.append(batch);batch=[];nodes=0
  batch.append(m);nodes+=m['c_nodes']
 if batch:batches.append(batch)
 batchmods=[]
 for i,batch in enumerate(batches):
  bodies=[]
  for m in batch:
   s=(DEST/(m['module'].rsplit('.',1)[-1]+'.lean')).read_text()
   bodies.append(s.split(HEAD,1)[1].rsplit('end AstraSquares.Exact',1)[0])
  name=f'Probe{n}Batch{i}';batchmods.append('AstraSquares.Exact.'+name)
  emit(name,'\n'.join(bodies),imports=[f'AstraSquares.Exact.Probe{n}Defs'],kind='negative_batch',n=n,k=batch[0]['k'],set_id=batch[0]['set_id'],c_nodes=sum(m['c_nodes'] for m in batch),children=[m['module'] for m in batch])
 join=DEST/f'Probe{n}Join.lean';s=join.read_text();s='\n'.join(l for l in s.splitlines() if not l.startswith(f'import AstraSquares.Exact.Probe{n}Child'))+'\n'
 join.write_text(''.join('import '+m+'\n' for m in batchmods)+s)
(HERE/'probe-manifest.json').write_text(json.dumps(manifest,indent=2)+'\n')
