/* Referee's fourth program (tile-set method, independent of sky2's all-tiles skyline search).
   Step 1: enumerate every set of K pairwise incomparable integer rectangles s_i x l_i (s_i <= l_i) that fit in a
   W x H box (s <= min(W,H), l <= max(W,H)) and have total area W*H. Pairwise incomparable with distinct sorted
   shapes means: sorted by short side, short sides strictly increase and long sides strictly decrease.
   Sound bounds: after choosing tiles 1..i (s_i, l_i), the r = K - i remaining tiles satisfy
     s_j >= s_i + (j - i),  l_j >= s_K + (K - j) >= s_i + (K - i) + (K - j)      (lower bounds)
     l_j <= l_i - (j - i),  s_j <= l_K - (K - j) <= l_i - (K - i) - (K - j)      (upper bounds, also s_j <= Smax)
   Step 2: for each set, count all tilings of the box using each tile once (either orientation), by filling the
   lowest-then-leftmost uncovered cell with a tile whose lower-left corner is that cell. Every tiling is counted
   once. Solutions verified cell by cell. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#define MAXD 128
static int W, H, K, Smax, Lmax;
static int S[32], L[32];
static long long sets, tilings, tnodes;
static int hgt[MAXD], used[32], px[32], py[32], pw[32], ph[32], filled;
static int printsol = 1;
static void verify(void) {
  static int g[MAXD][MAXD];
  memset(g, 0, sizeof g);
  for (int i = 0; i < K; i++) for (int a = px[i]; a < px[i] + pw[i]; a++) for (int b = py[i]; b < py[i] + ph[i]; b++) {
    if (a >= W || b >= H) { fprintf(stderr, "OUT\n"); exit(2); } g[a][b]++; }
  for (int a = 0; a < W; a++) for (int b = 0; b < H; b++) if (g[a][b] != 1) { fprintf(stderr, "BAD\n"); exit(2); }
  for (int i = 0; i < K; i++) for (int j = i + 1; j < K; j++) {
    int s1 = pw[i] < ph[i] ? pw[i] : ph[i], l1 = pw[i] < ph[i] ? ph[i] : pw[i];
    int s2 = pw[j] < ph[j] ? pw[j] : ph[j], l2 = pw[j] < ph[j] ? ph[j] : pw[j];
    if ((s1 <= s2 && l1 <= l2) || (s2 <= s1 && l2 <= l1)) { fprintf(stderr, "CMP\n"); exit(2); } }
}
static void tile(int k) {
  tnodes++;
  if (filled == W * H) {
    verify(); tilings++;
    if (printsol) { printf("  sol:"); for (int i = 0; i < K; i++) printf(" (%d,%d,%d,%d)", px[i], py[i], pw[i], ph[i]); printf("\n"); }
    return;
  }
  int y = H + 1, x = -1;
  for (int c = 0; c < W; c++) if (hgt[c] < y) { y = hgt[c]; x = c; }
  int run = 0; while (x + run < W && hgt[x + run] == y) run++;
  for (int t = 0; t < K; t++) {
    if (used[t]) continue;
    for (int o = 0; o < 2; o++) {
      int w = o ? L[t] : S[t], h = o ? S[t] : L[t];
      if (o && S[t] == L[t]) continue;
      if (w > run || y + h > H) continue;
      used[t] = 1; px[k] = x; py[k] = y; pw[k] = w; ph[k] = h;
      for (int c = x; c < x + w; c++) hgt[c] += h;
      filled += w * h;
      long long child_start = tnodes;
      tile(k + 1);
      if (k == 0 && ((W == 28 && K == 10 && sets == 46) || (W == 27 && K == 9 && sets == 418)))
        printf("branch set %lld shape %d w %d h %d nodes %lld\n", sets, t, w, h, tnodes-child_start);
      filled -= w * h;
      for (int c = x; c < x + w; c++) hgt[c] -= h;
      used[t] = 0;
    }
  }
}
static void choose(int i, long long area) {
  /* tiles 0..i-1 chosen; choose tile i */
  long long target = (long long)W * H;
  if (i == K) {
    if (area != target) return;
    sets++;
    memset(hgt, 0, sizeof hgt); memset(used, 0, sizeof used); filled = 0;
    long long before = tnodes;
    tile(0);
    printf("set %lld nodes %lld shapes", sets, tnodes-before);
    for (int j=0;j<K;j++) printf(" %d,%d",S[j],L[j]);
    printf("\n");
    return;
  }
  int smin = i ? S[i - 1] + 1 : 1;
  int lmax = i ? L[i - 1] - 1 : Lmax;
  for (int s = smin; s <= Smax; s++) {
    int r = K - i - 1; /* tiles after this one */
    for (int l = lmax; l >= s; l--) {
      /* need room: tiles after have s' > s and l' < l with l_K >= s_K: requires l - r >= s + r */
      if (l - r < s + r) break; /* smaller l only worse */
      long long a = area + (long long)s * l;
      /* lower bound on the rest */
      long long lo = 0, hi = 0;
      for (int j = 1; j <= r; j++) {
        long long sj = s + j, lj = s + r + (r - j);
        lo += sj * lj;
        long long lu = l - j, su = l - r - (r - j); if (su > Smax) su = Smax; if (su > lu) su = lu;
        hi += su * lu;
      }
      if (a + lo > target) continue;      /* larger l makes it worse? no: lo independent of l; a grows with l */
      if (a + hi < target) break;         /* smaller l: a and hi both shrink */
      S[i] = s; L[i] = l;
      choose(i + 1, a);
    }
  }
}
int main(int argc, char **argv) {
  W = atoi(argv[1]); H = atoi(argv[2]); K = atoi(argv[3]);
  if (argc > 4) printsol = atoi(argv[4]);
  Smax = W < H ? W : H; Lmax = W < H ? H : W;
  if (W >= MAXD || H >= MAXD || K > 30 || K < 2) return 1;
  choose(0, 0);
  printf("W=%d H=%d K=%d candidate_sets=%lld tilings=%lld tile_nodes=%lld\n", W, H, K, sets, tilings, tnodes);
  return 0;
}
