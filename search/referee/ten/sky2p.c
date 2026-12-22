/* Referee's independent exhaustive search: tilings of an n x n square by pairwise
   incomparable integer rectangles (quarter turns allowed; congruent = comparable).
   Skyline / bottom-left-first-empty-cell backtracking, no symmetry reduction,
   no area pruning. Counts arrangements by number of tiles. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#define MAXN 64
#define MAXK 64
static int n, H, kmax, h[MAXN];
static int cnt_s[MAXK], cnt_l[MAXK];
static int ts[MAXK], tl[MAXK], tx[MAXK], ty[MAXK], tw[MAXK], th[MAXK];
static long long nodes, sols[MAXK+1];
static int printk = -1, printed = 0;
static int filled;

static int comparable(int s1, int l1, int s2, int l2) {
  return (s1 <= s2 && l1 <= l2) || (s2 <= s1 && l2 <= l1);
}
static void verify(int k) {
  static int g[MAXN][MAXN];
  memset(g, 0, sizeof g);
  for (int i = 0; i < k; i++)
    for (int a = tx[i]; a < tx[i] + tw[i]; a++)
      for (int b = ty[i]; b < ty[i] + th[i]; b++) {
        if (a >= n || b >= H) { fprintf(stderr, "OUT\n"); exit(2); }
        g[a][b]++;
      }
  for (int a = 0; a < n; a++) for (int b = 0; b < H; b++)
    if (g[a][b] != 1) { fprintf(stderr, "BAD COVER\n"); exit(2); }
  for (int i = 0; i < k; i++) for (int j = i + 1; j < k; j++)
    if (comparable(ts[i], tl[i], ts[j], tl[j])) { fprintf(stderr, "COMPARABLE\n"); exit(2); }
}
static void rec(int k) {
  nodes++;
  if (filled == n * H) {
    if (k >= 2) {
      verify(k);
      sols[k]++;
      if (printk == 0 || (k == printk && printed < 3)) {
        printed++;
        printf("  k=%d:", k);
        for (int i = 0; i < k; i++) printf(" (%d,%d,%d,%d)", tx[i], ty[i], tw[i], th[i]);
        printf("\n"); fflush(stdout);
      }
    }
    return;
  }
  if (k >= kmax) return;
  int y = H + 1, x = -1;
  for (int c = 0; c < n; c++) if (h[c] < y) { y = h[c]; x = c; }
  int L = 0;
  while (x + L < n && h[x + L] == y) L++;
  for (int w = 1; w <= L; w++) {
    for (int hh = 1; hh <= H - y; hh++) {
      int s = w < hh ? w : hh, l = w < hh ? hh : w;
      if (w == n && hh == H) continue; /* single whole-square tile: never part of k>=2 tiling */
      int ok = 1;
      for (int i = 0; i < k; i++) if (comparable(s, l, ts[i], tl[i])) { ok = 0; break; }
      if (!ok) continue;
      ts[k] = s; tl[k] = l; tx[k] = x; ty[k] = y; tw[k] = w; th[k] = hh;
      for (int c = x; c < x + w; c++) h[c] += hh;
      filled += w * hh;
      rec(k + 1);
      filled -= w * hh;
      for (int c = x; c < x + w; c++) h[c] -= hh;
    }
  }
}
int main(int argc, char **argv) {
  n = atoi(argv[1]); H = atoi(argv[2]); kmax = atoi(argv[3]);
  if (argc > 4) printk = atoi(argv[4]);
  memset(h, 0, sizeof h); filled = 0; nodes = 0;
  memset(sols, 0, sizeof sols);
  rec(0);
  printf("W=%d H=%d kmax=%d nodes=%lld", n, H, kmax, nodes);
  for (int k = 2; k <= kmax; k++) if (sols[k]) printf(" k%d=%lld", k, sols[k]);
  printf("\n");
  return 0;
}
