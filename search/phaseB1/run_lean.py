#!/usr/bin/env python3
"""Phase B1 bounded Lean runner (copy of the Phase A runner with a new window).

At most two Lean processes across all invocations (two shared slot locks).
Each module: lean -M 5500 under /usr/bin/nice -n 10, 6 GB process-tree and
per-module time watchdog, absolute cutoff 2026-12-22 22:00 UTC (E8 gate, Tue 19:00 Rio; was 2026-12-21 23:30 UTC in Phase B1).
--wait blocks until a slot is free instead of failing.
"""
import argparse, ctypes, datetime, fcntl, hashlib, json, os, pathlib, signal, subprocess, time

HERE = pathlib.Path(__file__).resolve().parent
ROOT = HERE.parents[5]
PROJECT = ROOT / 'lean-squares'
BUILD = PROJECT / '.lake/build/lib/lean'
TOOLCHAIN = pathlib.Path.home() / '.elan/toolchains/leanprover--lean4---v4.37.1'
DEADLINE = datetime.datetime(2026, 12, 22, 22, 0, 0, tzinfo=datetime.timezone.utc).timestamp()  # Planner 2026-12-21 08:35 Rio: E8 gate Tue 19:00 Rio
LOGDIR = HERE / 'logs'
# Concurrent Lean processes allowed across all runner invocations (Phase B1 limit: 2; Planner raised to 4 on
# 2026-12-21 23:45 Rio, Mac on mains power overnight, 21 GB unused memory, side 9 keeps priority at nice 5).
SLOTS = 4


def acquire(wait):
    while True:
        for i in range(SLOTS):
            f = (HERE / f'lean-slot-{i}.lock').open('w')
            try:
                fcntl.flock(f, fcntl.LOCK_EX | fcntl.LOCK_NB)
                return f
            except BlockingIOError:
                f.close()
        if not wait:
            raise SystemExit('Two Phase B1 Lean processes already active')
        if time.time() > DEADLINE:
            raise SystemExit('cutoff reached while waiting for a slot')
        time.sleep(3)


def already_built(module, source_hash):
    f = HERE / 'lean-runs.jsonl'
    if not f.exists():
        return False
    for line in f.read_text().splitlines():
        try:
            r = json.loads(line)
        except Exception:
            continue
        if (r.get('module') == module and r.get('exit_code') == 0 and not r.get('stop_reason')
                and r.get('source_sha256') == source_hash):
            return True
    return False


def run(module, limit, wait):
    if time.time() > DEADLINE:
        raise SystemExit('cutoff reached')
    # Planner 2026-12-21 23:45: one builder per module at a time (blocking lock), and skip a module that already
    # has a successful record for its current source hash, so a second scheduler can run alongside campaign28.
    (HERE / 'module-locks').mkdir(exist_ok=True)
    mlock = (HERE / 'module-locks' / (module + '.lock')).open('w')
    fcntl.flock(mlock, fcntl.LOCK_EX)
    src = pathlib.Path(*module.split('.')).with_suffix('.lean')
    dst = (BUILD / src).with_suffix('.olean')
    if dst.exists() and already_built(module, hashlib.sha256((PROJECT / src).read_bytes()).hexdigest()):
        print(json.dumps(dict(module=module, exit_code=0, elapsed_wall=0, stop_reason=None, skipped='already built')), flush=True)
        mlock.close()
        return 0
    slot = acquire(wait)
    LOGDIR.mkdir(exist_ok=True)
    dst.parent.mkdir(parents=True, exist_ok=True)
    env = os.environ.copy()
    packages = PROJECT / '.lake/packages'
    names = ['Cli', 'batteries', 'Qq', 'aesop', 'proofwidgets', 'importGraph', 'LeanSearchClient', 'plausible', 'mathlib']
    env['LEAN_PATH'] = ':'.join([str((packages / n / '.lake/build/lib/lean').resolve()) for n in names] + [str(BUILD), str(TOOLCHAIN / 'lib/lean')])
    log = LOGDIR / (module + '.log')
    err = LOGDIR / (module + '.time')
    receipt = LOGDIR / (module + '.resource.json')
    receipt.unlink(missing_ok=True)
    cmd = ['/usr/bin/time', '-l', '/usr/bin/nice', '-n', '10', os.sys.executable, str(HERE / 'lean_child.py'), str(receipt),
           str(TOOLCHAIN / 'bin/lean'), '-M', '5500', '-o', str(dst), str(src)]
    source_hash = hashlib.sha256((PROJECT / src).read_bytes()).hexdigest()
    start = time.monotonic()
    started_utc = datetime.datetime.now(datetime.timezone.utc).isoformat()
    peak = 0
    reason = None
    lib = ctypes.CDLL('/usr/lib/libproc.dylib', use_errno=True)
    with log.open('w') as out, err.open('w') as stderr:
        proc = subprocess.Popen(cmd, cwd=PROJECT, env=env, stdout=out, stderr=stderr, start_new_session=True)
        usage = None
        while True:
            done, status, ru = os.wait4(proc.pid, os.WNOHANG)
            if done:
                proc.returncode = os.waitstatus_to_exitcode(status)
                usage = ru
                break
            own = [proc.pid]
            mem = 0
            for pid in own:
                arr = (ctypes.c_int * 64)()
                count = lib.proc_listchildpids(pid, arr, ctypes.sizeof(arr))
                own.extend(x for x in arr[:max(0, count)] if x > 0 and x not in own)
                buf = ctypes.create_string_buffer(1024)
                size = lib.proc_pidinfo(pid, 4, 0, buf, 1024)
                if size >= 16:
                    mem += ctypes.cast(buf, ctypes.POINTER(ctypes.c_uint64))[1]
            peak = max(peak, mem)
            if mem > 6_000_000_000:
                reason = '6 GB shard limit'
            elif time.monotonic() - start > limit:
                reason = 'module time limit'
            elif time.time() > DEADLINE:
                reason = 'E8 cutoff 2026-12-22 22:00 UTC'
            if reason:
                os.killpg(proc.pid, signal.SIGTERM)
                try:
                    proc.wait(timeout=3)
                except subprocess.TimeoutExpired:
                    os.killpg(proc.pid, signal.SIGKILL)
                    proc.wait()
                break
            time.sleep(1)
    elapsed = time.monotonic() - start
    child = json.loads(receipt.read_text()) if receipt.exists() else None
    data = dict(module=module, source_sha256=source_hash, command=cmd,
                exit_code=child['exit_code'] if child else proc.returncode,
                timing_wrapper_exit_code=proc.returncode, child_resource=child, elapsed_wall=elapsed,
                peak_sampled_tree_rss_bytes=peak, stop_reason=reason, started_utc=started_utc,
                finished_utc=datetime.datetime.now(datetime.timezone.utc).isoformat(),
                time_output=err.read_text())
    with (HERE / 'lean-runs.jsonl').open('a') as f:
        f.write(json.dumps(data) + '\n')
    summary = {k: data[k] for k in ['module', 'exit_code', 'elapsed_wall', 'stop_reason']}
    if child:
        summary.update(cpu=round(child['user'] + child['sys'], 2), rss_gb=round(child['peak_rss_bytes'] / 1e9, 3))
    print(json.dumps(summary), flush=True)
    text = log.read_text()
    print(text[-4000:], flush=True)
    slot.close()
    return child['exit_code'] if child else (proc.returncode or 1)


if __name__ == '__main__':
    ap = argparse.ArgumentParser()
    ap.add_argument('modules', nargs='+')
    ap.add_argument('--seconds', type=int, default=1800)  # Planner 2026-12-21 13:50 Rio: was 600; contention on battery made 100k-node modules exceed 10 min
    ap.add_argument('--wait', action='store_true')
    ap.add_argument('--keep-going', action='store_true')
    a = ap.parse_args()
    failed = []
    for m in a.modules:
        if run(m, a.seconds, a.wait):
            failed.append(m)
            if not a.keep_going:
                raise SystemExit(1)
    if failed:
        print('FAILED', failed, flush=True)
        raise SystemExit(1)
