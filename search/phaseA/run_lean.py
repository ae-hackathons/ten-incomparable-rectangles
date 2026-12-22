#!/usr/bin/env python3
"""Serial, bounded Lean runner. Run at most two instances; shared slot locks enforce it."""
import argparse,ctypes,datetime,fcntl,hashlib,json,os,pathlib,re,signal,subprocess,time
HERE=pathlib.Path(__file__).resolve().parent
ROOT=HERE.parents[5]
PROJECT=ROOT/'lean-squares'
BUILD=PROJECT/'.lake/build/lib/lean'
TOOLCHAIN=pathlib.Path.home()/'.elan/toolchains/leanprover--lean4---v4.37.1'
DEADLINE=datetime.datetime(2026,12,21,12,7,40,tzinfo=datetime.timezone.utc).timestamp()
def run(module,limit):
 slots=[]
 for i in range(2):
  f=(HERE/f'lean-slot-{i}.lock').open('w')
  try:fcntl.flock(f,fcntl.LOCK_EX|fcntl.LOCK_NB)
  except BlockingIOError:f.close();continue
  slots.append(f);break
 if not slots:raise SystemExit('Two Phase A Lean processes already active')
 src=pathlib.Path(*module.split('.')).with_suffix('.lean')
 dst=(BUILD/src).with_suffix('.olean');dst.parent.mkdir(parents=True,exist_ok=True)
 env=os.environ.copy()
 packages=PROJECT/'.lake/packages'
 names=['Cli','batteries','Qq','aesop','proofwidgets','importGraph','LeanSearchClient','plausible','mathlib']
 env['LEAN_PATH']=':'.join([str((packages/n/'.lake/build/lib/lean').resolve()) for n in names]+[str(BUILD),str(TOOLCHAIN/'lib/lean')])
 log=HERE/(module+'.log');err=HERE/(module+'.time')
 receipt=HERE/(module+'.resource.json')
 receipt.unlink(missing_ok=True)
 cmd=['/usr/bin/time','-l','/usr/bin/nice','-n','10',os.sys.executable,str(HERE/'lean_child.py'),str(receipt),str(TOOLCHAIN/'bin/lean'),'-M','5500','-o',str(dst),str(src)]
 source_hash=hashlib.sha256((PROJECT/src).read_bytes()).hexdigest()
 start=time.monotonic();peak=0;reason=None
 with log.open('w') as out,err.open('w') as stderr:
  proc=subprocess.Popen(cmd,cwd=PROJECT,env=env,stdout=out,stderr=stderr,start_new_session=True)
  usage=None
  while True:
   done,status,ru=os.wait4(proc.pid,os.WNOHANG)
   if done:
    proc.returncode=os.waitstatus_to_exitcode(status);usage=ru;break
   lib=ctypes.CDLL('/usr/lib/libproc.dylib',use_errno=True)
   own=[proc.pid];mem=0
   for pid in own:
    arr=(ctypes.c_int*64)()
    count=lib.proc_listchildpids(pid,arr,ctypes.sizeof(arr))
    own.extend(x for x in arr[:max(0,count)] if x>0 and x not in own)
    buf=ctypes.create_string_buffer(1024)
    size=lib.proc_pidinfo(pid,4,0,buf,1024)
    if size>=16:mem+=ctypes.cast(buf,ctypes.POINTER(ctypes.c_uint64))[1]
   peak=max(peak,mem)
   if mem>6_000_000_000:reason='6 GB shard limit'
   elif time.monotonic()-start>limit:reason='module time limit'
   elif time.time()>DEADLINE:reason='three-hour deadline'
   if reason:
    os.killpg(proc.pid,signal.SIGTERM)
    try:proc.wait(timeout=3)
    except subprocess.TimeoutExpired:os.killpg(proc.pid,signal.SIGKILL);proc.wait()
    break
   time.sleep(1)
 elapsed=time.monotonic()-start
 child=json.loads(receipt.read_text()) if receipt.exists() else None
 data=dict(module=module,source_sha256=source_hash,command=cmd,exit_code=child['exit_code'] if child else proc.returncode,timing_wrapper_exit_code=proc.returncode,child_resource=child,elapsed_wall=elapsed,peak_sampled_tree_rss_bytes=peak,stop_reason=reason,finished_utc=datetime.datetime.now(datetime.timezone.utc).isoformat(),time_output=err.read_text(),rusage_peak_rss_bytes=usage.ru_maxrss if usage else None,rusage_user=usage.ru_utime if usage else None,rusage_sys=usage.ru_stime if usage else None)
 with (HERE/'lean-runs.jsonl').open('a') as f:f.write(json.dumps(data)+'\n')
 print(json.dumps({k:data[k] for k in ['module','exit_code','elapsed_wall','child_resource','stop_reason']}),flush=True)
 print(log.read_text()[-7000:],flush=True)
 for f in slots:f.close()
 return child['exit_code'] if child else (proc.returncode or 1)
if __name__=='__main__':
 ap=argparse.ArgumentParser();ap.add_argument('modules',nargs='+');ap.add_argument('--seconds',type=int,default=600);a=ap.parse_args()
 for m in a.modules:
  if run(m,a.seconds):raise SystemExit(1)
