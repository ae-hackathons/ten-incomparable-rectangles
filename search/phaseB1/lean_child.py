import json,os,pathlib,subprocess,sys
receipt=pathlib.Path(sys.argv[1])
priority=os.getpriority(os.PRIO_PROCESS,0)
if priority < 10:
 receipt.write_text(json.dumps(dict(exit_code=77,peak_rss_bytes=0,user=0,sys=0,nice=priority,error='nice priority below required minimum'))+'\n')
 raise SystemExit(77)
p=subprocess.Popen(sys.argv[2:])
_,status,r=os.wait4(p.pid,0)
p.returncode=os.waitstatus_to_exitcode(status)
receipt.write_text(json.dumps(dict(exit_code=p.returncode,nice=priority,peak_rss_bytes=r.ru_maxrss,user=r.ru_utime,sys=r.ru_stime))+'\n')
raise SystemExit(p.returncode)
