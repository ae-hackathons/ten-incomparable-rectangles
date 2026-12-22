"""Run one command with a hard wall cap, archive its exact command and status."""
import argparse,json,subprocess,time
from pathlib import Path
p=argparse.ArgumentParser();p.add_argument('--seconds',type=int,required=True);p.add_argument('--out',type=Path,required=True);p.add_argument('command',nargs=argparse.REMAINDER)
a=p.parse_args();a.out.parent.mkdir(parents=True,exist_ok=True);start=time.monotonic()
with a.out.with_suffix('.stdout').open('w') as o,a.out.with_suffix('.stderr').open('w') as e:
    try:r=subprocess.run(a.command,stdout=o,stderr=e,timeout=a.seconds);status=r.returncode
    except subprocess.TimeoutExpired:status='timeout'
a.out.with_suffix('.meta.json').write_text(json.dumps(dict(command=a.command,cap_seconds=a.seconds,elapsed=time.monotonic()-start,status=status),indent=2)+'\n')
print(a.out,status)
raise SystemExit(0 if status==0 else 1)
