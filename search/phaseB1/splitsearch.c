/* Phase B1 splitter. Candidate enumeration is copied unchanged from the Phase A
   instrumented setsearch.c (referee's fourth program), so set ids and order match.
   Packing: the same skyline search, but children are visited in the Lean order of
   AstraSquares.Exact.anchorSearch: shapes in candidate order, orientation (a=S,b=L)
   before (a=L,b=S), where Lean's x axis is the skyline height axis and Lean's y axis is
   the column axis. Node = one call of tile(), as in setsearch.c.
   Mode: splitsearch W K T [setid]
   For every candidate set (or only setid), recursively split the packing tree:
   a node whose subtree has <= T nodes is emitted as a leaf, otherwise as a split node
   and its children are processed. Lines:
     set <id> nodes <N> shapes s,l ...
     node <id> <path> nodes <count> leaf|split
   where path is '-' for the root, else '.'-joined child indices in Lean choice order. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#define MAXD 128
static int W, H, K, Smax, Lmax, setfilter = -1;
static long long T;
static int S[32], L[32];
static long long sets, total_nodes;
static int hgt[MAXD], used[32], filled;
static long long cnt;

static void tile(void) {
  cnt++;
  if (filled == W * H) return;
  int y = H + 1, x = -1;
  for (int c = 0; c < W; c++) if (hgt[c] < y) { y = hgt[c]; x = c; }
  int run = 0; while (x + run < W && hgt[x + run] == y) run++;
  for (int t = 0; t < K; t++) {
    if (used[t]) continue;
    for (int o = 0; o < 2; o++) {
      /* Lean orientation o: 0 -> (a,b) = (S,L); 1 -> (L,S). a = height, b = width. */
      if (o && S[t] == L[t]) continue;
      int h = o ? L[t] : S[t], w = o ? S[t] : L[t];
      if (w > run || y + h > H) continue;
      used[t] = 1;
      for (int c = x; c < x + w; c++) hgt[c] += h;
      filled += w * h;
      tile();
      filled -= w * h;
      for (int c = x; c < x + w; c++) hgt[c] -= h;
      used[t] = 0;
    }
  }
}

static char pathbuf[4096];

static long long count_here(void) { cnt = 0; tile(); return cnt; }

static void split(int plen) {
  long long n = count_here();
  printf("node %lld %s nodes %lld %s\n", sets, plen ? pathbuf : "-", n, n <= T ? "leaf" : "split");
  if (n <= T) return;
  if (filled == W * H) return;
  int y = H + 1, x = -1;
  for (int c = 0; c < W; c++) if (hgt[c] < y) { y = hgt[c]; x = c; }
  int run = 0; while (x + run < W && hgt[x + run] == y) run++;
  int idx = 0;
  for (int t = 0; t < K; t++) {
    if (used[t]) continue;
    for (int o = 0; o < 2; o++) {
      if (o && S[t] == L[t]) continue;
      int h = o ? L[t] : S[t], w = o ? S[t] : L[t];
      if (w > run || y + h > H) continue;
      used[t] = 1;
      for (int c = x; c < x + w; c++) hgt[c] += h;
      filled += w * h;
      int add = sprintf(pathbuf + plen, plen ? ".%d" : "%d", idx);
      split(plen + add);
      pathbuf[plen] = 0;
      filled -= w * h;
      for (int c = x; c < x + w; c++) hgt[c] -= h;
      used[t] = 0;
      idx++;
    }
  }
}

static void choose(int i, long long area) {
  long long target = (long long)W * H;
  if (i == K) {
    if (area != target) return;
    sets++;
    if (setfilter >= 0 && sets != setfilter) return;
    memset(hgt, 0, sizeof hgt); memset(used, 0, sizeof used); filled = 0;
    long long n = count_here();
    total_nodes += n;
    printf("set %lld nodes %lld shapes", sets, n);
    for (int j = 0; j < K; j++) printf(" %d,%d", S[j], L[j]);
    printf("\n");
    pathbuf[0] = 0;
    split(0);
    return;
  }
  int smin = i ? S[i - 1] + 1 : 1;
  int lmax = i ? L[i - 1] - 1 : Lmax;
  for (int s = smin; s <= Smax; s++) {
    int r = K - i - 1;
    for (int l = lmax; l >= s; l--) {
      if (l - r < s + r) break;
      long long a = area + (long long)s * l;
      long long lo = 0, hi = 0;
      for (int j = 1; j <= r; j++) {
        long long sj = s + j, lj = s + r + (r - j);
        lo += sj * lj;
        long long lu = l - j, su = l - r - (r - j); if (su > Smax) su = Smax; if (su > lu) su = lu;
        hi += su * lu;
      }
      if (a + lo > target) continue;
      if (a + hi < target) break;
      S[i] = s; L[i] = l;
      choose(i + 1, a);
    }
  }
}

int main(int argc, char **argv) {
  if (argc < 4) return 1;
  W = H = atoi(argv[1]); K = atoi(argv[2]); T = atoll(argv[3]);
  if (argc > 4) setfilter = atoi(argv[4]);
  Smax = Lmax = W;
  if (W >= MAXD || K > 30 || K < 2) return 1;
  choose(0, 0);
  printf("W=%d K=%d T=%lld candidate_sets=%lld tile_nodes=%lld\n", W, K, T, sets, total_nodes);
  return 0;
}
