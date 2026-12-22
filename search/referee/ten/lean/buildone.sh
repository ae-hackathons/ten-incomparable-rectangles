#!/bin/bash
# usage: buildone.sh Module.Path  (builds one module single-threaded into scratch build dir, pausing sky2 while running)
S=/tmp/scratch/scratchpad
LEAN=$HOME/.elan/toolchains/leanprover--lean4---v4.37.1/bin/lean
export LEAN_PATH=$(cat $S/lean/leanpath.txt)
MOD=$1; REL=${MOD//./\/}
SKY=$(pgrep -f "sky2p 28 28 40 0" | head -1)
[ -n "$SKY" ] && kill -STOP $SKY
trap '[ -n "$SKY" ] && kill -CONT $SKY' EXIT
mkdir -p $(dirname $S/lean/build/$REL)
cd $S/lean/copy
# watchdog: kill lean if RSS exceeds limit (KB)
LIMIT=${LIMIT_MB:-1950}
( /usr/bin/time -l nice -n 19 $LEAN -j1 -R $S/lean/copy -o $S/lean/build/$REL.olean -i $S/lean/build/$REL.ilean $REL.lean > $S/lean/$MOD.out 2> $S/lean/$MOD.time; echo "exit $?" >> $S/lean/$MOD.out ) &
W=$!
sleep 1
PEAK=0
while kill -0 $W 2>/dev/null; do
  P=$(pgrep -f "^$LEAN -j1 -R" | head -1)
  if [ -n "$P" ]; then M=$(top -l 1 -pid $P -stats mem 2>/dev/null | tail -1 | tr -d ' +'); MB=$(python3 -c "import sys;v=sys.argv[1];u=v[-1];n=float(v[:-1]) if u in 'KMGB' else 0;print(int(n*{'K':1/1024,'M':1,'G':1024,'B':1/1048576}.get(u,0)))" "$M" 2>/dev/null); [ -n "$MB" ] && [ "$MB" -gt "$PEAK" ] && PEAK=$MB; if [ -n "$MB" ] && [ "$MB" -gt "$LIMIT" ]; then echo "WATCHDOG KILL footprint_mb=$MB" >> $S/lean/$MOD.out; kill $P; fi; fi
  sleep 1
done
echo "sampled_peak_footprint_mb=$PEAK" >> $S/lean/$MOD.out
