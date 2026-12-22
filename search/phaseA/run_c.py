import subprocess,time,json,pathlib
out=pathlib.Path(__file__).resolve().parent
summary=[]
for n,k in [(27,10),(28,10),(23,9),(24,9),(25,9),(26,9),(27,9),(27,8)]:
 start=time.monotonic()
 proc=subprocess.run(['/usr/bin/nice','-n','10','/private/tmp/p03-phaseA-setsearch',str(n),str(n),str(k),'1' if k==8 else '0'],capture_output=True,text=True,check=True)
 (out/f'c-{n}-{k}.log').write_text(proc.stdout)
 rows=[]
 for line in proc.stdout.splitlines():
  if line.startswith('set '):
   q=line.split();rows.append(dict(id=int(q[1]),nodes=int(q[3]),shapes=[list(map(int,s.split(','))) for s in q[5:]]))
 record=dict(n=n,k=k,seconds=time.monotonic()-start,sets=len(rows),nodes=sum(r['nodes'] for r in rows),hardest=max(rows,key=lambda r:r['nodes']) if rows else None,summary=proc.stdout.splitlines()[-1])
 summary.append(record)
 (out/'c-summary.json').write_text(json.dumps(summary,indent=2)+'\n')
 print(json.dumps(record),flush=True)
