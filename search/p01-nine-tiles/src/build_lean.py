"""Sequential Lean driver: one thread, 11 GB, 240s per module, exact logs."""
import subprocess,sys,time,json,os,signal,hashlib
from pathlib import Path
root=Path(__file__).resolve().parents[1]; project=root.parents[3]/'lean-squares'
logs=root/'results/lean';logs.mkdir(exist_ok=True)
for f in sys.argv[1:]:
    module = 'AstraMath/Incomparable/Defs' if f == 'Defs' else ('AstraSquares' if f == 'Root' else f'AstraSquares/{f}')
    source_hash=hashlib.sha256((project/(module+'.lean')).read_bytes()).hexdigest()
    (project/('.lake/build/lib/lean/'+module+'.olean')).parent.mkdir(parents=True,exist_ok=True)
    cmd=['lake','env','lean','-j','1','-M','11000','-o',f'.lake/build/lib/lean/{module}.olean',f'{module}.lean']
    start=time.monotonic()
    with (logs/(f+'.log')).open('w') as out:
        p=subprocess.Popen(cmd,cwd=project,stdout=out,stderr=subprocess.STDOUT,start_new_session=True)
        try: rc=p.wait(timeout=240)
        except subprocess.TimeoutExpired:os.killpg(p.pid,signal.SIGKILL);p.wait();rc='timeout'
    print(f,rc,(logs/(f+'.log')).read_text(),flush=True)
    (logs/(f+'.meta.json')).write_text(json.dumps(dict(command=cmd,seconds=time.monotonic()-start,status=rc,source_sha256=source_hash),indent=2)+'\n')
    if rc!=0:raise SystemExit(1)
