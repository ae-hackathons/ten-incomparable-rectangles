import sys, runpy, io, contextlib, copy
LEANDIR=sys.argv[1]
sys.argv=['x',LEANDIR]
buf=io.StringIO()
with contextlib.redirect_stdout(buf):
    g=runpy.run_path('tencheck.py')
check=g['check']; WIT=g['WIT']; fam=g['fam']
w=copy.deepcopy(WIT[29])
w[0][3]+=1; print('widen tile:',check(w,29))
w=copy.deepcopy(WIT[29]); w[0],w[1]=[0,0,0,1,25,1],[0,25,0,18,4,1]; print('unchanged:',check(w,29))
# make comparable: replace tile (11,12) by (12,12)-ish shapes keeping area wrong
w=copy.deepcopy(WIT[29]); w[8][3]=12; print('shape change:',check(w,29))
print('wrong n:',check(WIT[29],30))
f=fam(0); f[9][4]+=1; print('family mutated:',check(f,34))
print('family at n=33 (t=-1):',check(fam(-1),33))
