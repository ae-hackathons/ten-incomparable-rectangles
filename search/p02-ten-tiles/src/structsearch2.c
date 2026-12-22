/*
 * structsearch2.c -- targeted search for STRETCHABLE incomparable square tilings.
 *
 * Used only to FIND candidate base tilings for an affine family; every output is
 * re-checked by the independent checker (check.py) and by family_detect.py, so this
 * program's completeness is never relied on for any claim.
 *
 * Shapes allowed (from the necessary conditions in family_detect.py):
 *   - one "central" tile with sides (SC, LC), SC <= LC, which grows in both directions;
 *   - one tile for each short side s in the list S (all s < SC), with long side l in
 *     (LC, N]; it is placed WIDE (w = l, h = s; it will grow in width) or TALL
 *     (w = s, h = l; it will grow in height).
 * Incomparability is then exactly: long sides strictly decrease as short sides increase.
 * Structure pruning: every row meets at most one width-growing tile (wide or central),
 * every column at most one height-growing tile (tall or central); at a complete tiling
 * both counts must be exactly one everywhere.
 *
 * Extra pruning in this version (structsearch2; disable with --no-run-prune): a row that
 * has no width-growing tile yet must still contain a horizontal run of free cells at least
 * as long as the shortest width any unused tile could have when placed width-growing
 * (a fully covered row therefore needs exactly one); the same for columns, vertically.
 *
 * Usage: structsearch2 N SC LC s1,s2,...,sm [--first] [--seconds T] [--no-run-prune]
 * Output: JSON lines {"type":"tiling","container":[N,N,1],"pieces":[[x,y,0,w,h,1],...]}
 *         then one {"type":"summary",...}.
 */
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>

typedef uint64_t U;
#define MAXN 63
#define MAXK 32

static int N, SC, LC, K, m, S[MAXK], first_only;
static double max_seconds;
static U board[MAXN], colb[MAXN];
static int run_prune = 1;
static int gx[MAXN], gy[MAXN];
static int usedL[MAXK + 1]; /* usedL[i] = long side of tile with short S[i], 0 if unused; index m = central */
static int px[MAXK], py[MAXK], pw[MAXK], ph[MAXK];
static uint64_t nodes, sols;
static int stopped, timed_out;
static struct timespec t0;

static double elapsed(void) {
  struct timespec t;
  clock_gettime(CLOCK_MONOTONIC, &t);
  return (t.tv_sec - t0.tv_sec) + 1e-9 * (t.tv_nsec - t0.tv_nsec);
}

static U mask(int x, int w) { return (w >= 64 ? ~(U)0 : (((U)1 << w) - 1)) << x; }

static int fits(int x, int y, int w, int h) {
  if (x + w > N || y + h > N) return 0;
  U mk = mask(x, w);
  for (int r = y; r < y + h; r++)
    if (board[r] & mk) return 0;
  return 1;
}

static void flip(int x, int y, int w, int h) {
  U mk = mask(x, w);
  for (int r = y; r < y + h; r++) board[r] ^= mk;
  U mc = mask(y, h);
  for (int c = x; c < x + w; c++) colb[c] ^= mc;
}

/* does the bit set `f` contain L consecutive ones? */
static int has_run(U f, int L) {
  if (L <= 0) return 1;
  if (L > 64) return 0;
  U y = f;
  int len = 1;
  while (y && 2 * len <= L) { y &= y >> len; len *= 2; }
  if (y && L > len) y &= y >> (L - len);
  return y != 0;
}

/* growth bookkeeping; returns 0 if a row/column would get a second growing tile */
static int can_grow(int x, int y, int w, int h, int growx, int growy) {
  if (growx)
    for (int r = y; r < y + h; r++)
      if (gx[r]) return 0;
  if (growy)
    for (int c = x; c < x + w; c++)
      if (gy[c]) return 0;
  return 1;
}
static void add_grow(int x, int y, int w, int h, int growx, int growy, int d) {
  if (growx)
    for (int r = y; r < y + h; r++) gx[r] += d;
  if (growy)
    for (int c = x; c < x + w; c++) gy[c] += d;
}

/* allowed long-side interval for short side index i given placed tiles (S sorted ascending) */
static void lrange(int i, int *lo, int *hi) {
  *lo = LC + 1;
  *hi = N;
  for (int j = 0; j < m; j++) {
    if (!usedL[j]) continue;
    if (j < i && usedL[j] - 1 < *hi) *hi = usedL[j] - 1;   /* smaller short => larger long */
    if (j > i && usedL[j] + 1 > *lo) *lo = usedL[j] + 1;   /* larger short => smaller long */
  }
}

static void emit(int d) {
  for (int r = 0; r < N; r++)
    if (gx[r] != 1) return;
  for (int c = 0; c < N; c++)
    if (gy[c] != 1) return;
  sols++;
  printf("{\"type\":\"tiling\",\"container\":[%d,%d,1],\"pieces\":[", N, N);
  for (int i = 0; i < d; i++) printf("%s[%d,%d,0,%d,%d,1]", i ? "," : "", px[i], py[i], pw[i], ph[i]);
  printf("]}\n");
  fflush(stdout);
  if (first_only) stopped = 1;
}

static void search(int d, int remaining_area) {
  if (stopped) return;
  nodes++;
  if ((nodes & 0xFFFF) == 0 && max_seconds > 0 && elapsed() > max_seconds) {
    stopped = 1;
    timed_out = 1;
    return;
  }
  int ay = -1, ax = -1;
  for (int r = 0; r < N; r++) {
    U fr = ~board[r] & mask(0, N);
    if (fr) {
      ay = r;
      ax = __builtin_ctzll(fr);
      break;
    }
  }
  if (ay < 0) {
    if (d == K) emit(d);
    return;
  }
  if (d == K) return;
  /* area bounds over unused tiles */
  int amin = 0, amax = 0;
  for (int i = 0; i < m; i++) {
    if (usedL[i]) continue;
    int lo, hi;
    lrange(i, &lo, &hi);
    if (lo > hi) return;
    amin += S[i] * lo;
    amax += S[i] * hi;
  }
  if (!usedL[m]) {
    amin += SC * LC;
    amax += SC * LC;
  }
  if (remaining_area < amin || remaining_area > amax) return;
  if (run_prune) {
    /* shortest possible growing extent of any unused tile (central: SC; others: their lo) */
    int minext = 1 << 30;
    if (!usedL[m]) minext = SC;
    for (int i = 0; i < m; i++) {
      if (usedL[i]) continue;
      int lo, hi;
      lrange(i, &lo, &hi);
      if (lo < minext) minext = lo;
    }
    U full = mask(0, N);
    for (int r = 0; r < N; r++)
      if (!gx[r] && !has_run(~board[r] & full, minext)) return;
    for (int c = 0; c < N; c++)
      if (!gy[c] && !has_run(~colb[c] & full, minext)) return;
  }
  /* free run length at anchor */
  int run = 0;
  while (ax + run < N && !(board[ay] & ((U)1 << (ax + run)))) run++;
  /* central tile */
  if (!usedL[m]) {
    for (int o = 0; o < 2 && !stopped; o++) {
      int w = o ? LC : SC, h = o ? SC : LC;
      if (o && SC == LC) break;
      if (w > run || !fits(ax, ay, w, h) || !can_grow(ax, ay, w, h, 1, 1)) continue;
      flip(ax, ay, w, h);
      add_grow(ax, ay, w, h, 1, 1, 1);
      usedL[m] = LC;
      px[d] = ax; py[d] = ay; pw[d] = w; ph[d] = h;
      search(d + 1, remaining_area - w * h);
      usedL[m] = 0;
      add_grow(ax, ay, w, h, 1, 1, -1);
      flip(ax, ay, w, h);
    }
  }
  for (int i = 0; i < m && !stopped; i++) {
    if (usedL[i]) continue;
    int lo, hi, s = S[i];
    lrange(i, &lo, &hi);
    for (int l = lo; l <= hi && !stopped; l++) {
      for (int o = 0; o < 2 && !stopped; o++) {
        int w = o ? s : l, h = o ? l : s, growx = !o, growy = o;
        if (w > run || !fits(ax, ay, w, h) || !can_grow(ax, ay, w, h, growx, growy)) continue;
        flip(ax, ay, w, h);
        add_grow(ax, ay, w, h, growx, growy, 1);
        usedL[i] = l;
        px[d] = ax; py[d] = ay; pw[d] = w; ph[d] = h;
        search(d + 1, remaining_area - w * h);
        usedL[i] = 0;
        add_grow(ax, ay, w, h, growx, growy, -1);
        flip(ax, ay, w, h);
      }
    }
  }
}

static int cmpint(const void *a, const void *b) { return *(const int *)a - *(const int *)b; }

int main(int argc, char **argv) {
  if (argc < 5) {
    fprintf(stderr, "usage: structsearch2 N SC LC s1,s2,... [--first] [--seconds T] [--no-run-prune]\n");
    return 2;
  }
  N = atoi(argv[1]);
  SC = atoi(argv[2]);
  LC = atoi(argv[3]);
  for (char *tok = strtok(argv[4], ","); tok; tok = strtok(NULL, ",")) S[m++] = atoi(tok);
  for (int i = 5; i < argc; i++) {
    if (!strcmp(argv[i], "--first")) first_only = 1;
    else if (!strcmp(argv[i], "--seconds") && i + 1 < argc) max_seconds = atof(argv[++i]);
    else if (!strcmp(argv[i], "--no-run-prune")) run_prune = 0;
    else { fprintf(stderr, "bad option %s\n", argv[i]); return 2; }
  }
  qsort(S, m, sizeof(int), cmpint);
  K = m + 1;
  if (N < 2 || N > MAXN || SC > LC || m < 1 || m >= MAXK) { fprintf(stderr, "bad parameters\n"); return 2; }
  for (int i = 0; i < m; i++)
    if (S[i] < 1 || S[i] >= SC || (i && S[i] == S[i - 1])) { fprintf(stderr, "bad short sides\n"); return 2; }
  clock_gettime(CLOCK_MONOTONIC, &t0);
  search(0, N * N);
  printf("{\"type\":\"summary\",\"program\":\"structsearch2\",\"run_prune\":%d,\"n\":%d,\"central\":[%d,%d],\"shorts\":[", run_prune, N, SC, LC);
  for (int i = 0; i < m; i++) printf("%s%d", i ? "," : "", S[i]);
  printf("],\"nodes\":%llu,\"solutions\":%llu,\"seconds\":%.3f,\"complete\":%s,\"timed_out\":%s}\n",
         (unsigned long long)nodes, (unsigned long long)sols, elapsed(),
         (stopped && !first_only) || timed_out ? "false" : (stopped ? "false" : "true"),
         timed_out ? "true" : "false");
  return timed_out ? 3 : 0;
}
