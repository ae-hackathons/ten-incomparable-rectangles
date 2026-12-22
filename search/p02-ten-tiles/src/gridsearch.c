/*
 * gridsearch.c -- enumerate STRETCHABLE incomparable square tilings combinatorially.
 *
 * Used only to FIND candidate base tilings for an affine family; every output is
 * re-checked by check.py (cells and all axis permutations) and by family_detect.py,
 * so this program's completeness is never relied on for a claim.
 *
 * Model (derived in results/report.md, "Why the family has this shape"). In a family
 * n = n0 + t with affine coordinates, the width-growing tiles ("row tiles", plus the
 * central tile) partition the rows and the height-growing tiles ("column tiles", plus the
 * central tile) partition the columns. Every row tile therefore spans the central tile's
 * columns and every column tile spans the central tile's rows, so the square is a grid:
 * grid columns = column tiles and the central column, left to right; grid rows = row tiles
 * and the central row, bottom to top. In each of the four quadrants around the central
 * cell, a column tile at distance d from the centre reaches e_d grid rows into the
 * quadrant, with e_1 <= e_2 <= ... (outer column tiles reach farther); the row tiles fill
 * the rest. Every such grid is a valid tiling whose central column and row can be
 * stretched by t; it is incomparable for all t >= 0 iff at t = 0 the sorted side pairs form
 * an antichain, each column tile is taller than wide, each row tile wider than tall, and
 * the central tile has the largest short side and the smallest long side.
 *
 * Profile: n0, central sides (SC <= LC), and the k-1 distinct short sides S (< SC) of the
 * other tiles; a column tile's short side is its width, a row tile's is its height.
 *
 * Usage: gridsearch N0 SC LC s1,...,sm [--first]
 * Output: JSON lines {"type":"tiling","container":[N0,N0,1],"pieces":[[x,y,0,w,h,1],...]}
 *         then {"type":"summary",...}.
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define MAXT 16
#define MAXSEQ 1000

static int N0, SC, LC, m, S[MAXT], first_only, stop;
static long long checked, sols;

/* nondecreasing sequences of length len with values in [0, maxv] */
static int seqs[MAXT][MAXT][MAXSEQ][MAXT];
static int nseq[MAXT][MAXT];
static void gen(int len, int maxv, int pos, int lo, int *cur) {
  if (pos == len) {
    int idx = nseq[len][maxv]++;
    if (idx >= MAXSEQ) { fprintf(stderr, "MAXSEQ\n"); exit(2); }
    memcpy(seqs[len][maxv][idx], cur, sizeof(int) * MAXT);
    return;
  }
  for (int v = lo; v <= maxv; v++) { cur[pos] = v; gen(len, maxv, pos + 1, v, cur); }
}

/* current arrangement: left columns (distance 1..L), right (1..R), below rows (1..D), above (1..A) */
static int wc, hc, L, R, D, A;
static int lw[MAXT], rw[MAXT], bh[MAXT], ah[MAXT];
static int pL[MAXT + 1], pR[MAXT + 1], pB[MAXT + 1], pA[MAXT + 1];

static int count_lt(const int *e, int len, int r) { /* #{d : e_d < r}; e nondecreasing, so a prefix */
  int c = 0;
  while (c < len && e[c] < r) c++;
  return c;
}

static void emit(const int *eL, const int *fL, const int *eR, const int *fR) {
  int X0 = pL[L], Y0 = pB[D];
  sols++;
  printf("{\"type\":\"tiling\",\"container\":[%d,%d,1],\"pieces\":[", N0, N0);
  printf("[%d,%d,0,%d,%d,1]", X0, Y0, wc, hc);
  for (int d = 1; d <= L; d++) {
    int x = X0 - pL[d], y = Y0 - pB[eL[d - 1]], h = hc + pB[eL[d - 1]] + pA[fL[d - 1]];
    printf(",[%d,%d,0,%d,%d,1]", x, y, lw[d - 1], h);
  }
  for (int d = 1; d <= R; d++) {
    int x = X0 + wc + pR[d - 1], y = Y0 - pB[eR[d - 1]], h = hc + pB[eR[d - 1]] + pA[fR[d - 1]];
    printf(",[%d,%d,0,%d,%d,1]", x, y, rw[d - 1], h);
  }
  for (int r = 1; r <= D; r++) {
    int ml = count_lt(eL, L, r), mr = count_lt(eR, R, r);
    printf(",[%d,%d,0,%d,%d,1]", X0 - pL[ml], Y0 - pB[r], wc + pL[ml] + pR[mr], bh[r - 1]);
  }
  for (int r = 1; r <= A; r++) {
    int ml = count_lt(fL, L, r), mr = count_lt(fR, R, r);
    printf(",[%d,%d,0,%d,%d,1]", X0 - pL[ml], Y0 + hc + pA[r - 1], wc + pL[ml] + pR[mr], ah[r - 1]);
  }
  printf("]}\n");
  fflush(stdout);
  if (first_only) stop = 1;
}

/* long side indexed by short side value: longOf[s] = long side of the tile with short side s */
static int longOf[256];

static int antichain_ok(void) {
  /* shorts are S (ascending) then SC; need long strictly decreasing, central's long LC last */
  int prev = 1 << 30;
  for (int i = 0; i < m; i++) {
    int l = longOf[S[i]];
    if (l >= prev) return 0;
    prev = l;
  }
  return LC < prev;
}

static void arrange(void) {
  pL[0] = pR[0] = pB[0] = pA[0] = 0;
  for (int i = 0; i < L; i++) pL[i + 1] = pL[i] + lw[i];
  for (int i = 0; i < R; i++) pR[i + 1] = pR[i] + rw[i];
  for (int i = 0; i < D; i++) pB[i + 1] = pB[i] + bh[i];
  for (int i = 0; i < A; i++) pA[i + 1] = pA[i] + ah[i];
  for (int a = 0; a < nseq[L][D] && !stop; a++) {
    const int *eL = seqs[L][D][a];
    for (int b = 0; b < nseq[L][A] && !stop; b++) {
      const int *fL = seqs[L][A][b];
      int ok = 1;
      for (int d = 0; d < L; d++) {
        int h = hc + pB[eL[d]] + pA[fL[d]];
        if (h <= LC) { ok = 0; break; }
        longOf[lw[d]] = h;
      }
      if (!ok) continue;
      for (int c = 0; c < nseq[R][D] && !stop; c++) {
        const int *eR = seqs[R][D][c];
        for (int e = 0; e < nseq[R][A] && !stop; e++) {
          const int *fR = seqs[R][A][e];
          int ok2 = 1;
          for (int d = 0; d < R; d++) {
            int h = hc + pB[eR[d]] + pA[fR[d]];
            if (h <= LC) { ok2 = 0; break; }
            longOf[rw[d]] = h;
          }
          if (!ok2) continue;
          for (int r = 1; r <= D && ok2; r++) {
            int w = wc + pL[count_lt(eL, L, r)] + pR[count_lt(eR, R, r)];
            if (w <= LC) ok2 = 0;
            longOf[bh[r - 1]] = w;
          }
          for (int r = 1; r <= A && ok2; r++) {
            int w = wc + pL[count_lt(fL, L, r)] + pR[count_lt(fR, R, r)];
            if (w <= LC) ok2 = 0;
            longOf[ah[r - 1]] = w;
          }
          checked++;
          if (ok2 && antichain_ok()) emit(eL, fL, eR, fR);
        }
      }
    }
  }
}

/* permutations with a central marker: order[] holds values, -1 marks the central position */
static void permute(int *a, int n, int k, void (*cb)(int *, int)) {
  if (stop) return;
  if (k == n) { cb(a, n); return; }
  for (int i = k; i < n; i++) {
    int t = a[k]; a[k] = a[i]; a[i] = t;
    permute(a, n, k + 1, cb);
    t = a[k]; a[k] = a[i]; a[i] = t;
  }
}

static int rowvals[MAXT], nrow;

static void row_cb(int *a, int n) {
  int c = 0;
  while (a[c] != -1) c++;
  D = c;
  A = n - c - 1;
  for (int i = 0; i < D; i++) bh[i] = a[c - 1 - i]; /* distance 1 = adjacent to central */
  for (int i = 0; i < A; i++) ah[i] = a[c + 1 + i];
  arrange();
}

static void col_cb(int *a, int n) {
  int c = 0;
  while (a[c] != -1) c++;
  L = c;
  R = n - c - 1;
  for (int i = 0; i < L; i++) lw[i] = a[c - 1 - i];
  for (int i = 0; i < R; i++) rw[i] = a[c + 1 + i];
  int tmp[MAXT];
  memcpy(tmp, rowvals, sizeof(int) * nrow);
  permute(tmp, nrow, 0, row_cb);
}

int main(int argc, char **argv) {
  if (argc < 5) { fprintf(stderr, "usage: gridsearch N0 SC LC s1,...,sm [--first]\n"); return 2; }
  N0 = atoi(argv[1]);
  SC = atoi(argv[2]);
  LC = atoi(argv[3]);
  for (char *tok = strtok(argv[4], ","); tok; tok = strtok(NULL, ",")) S[m++] = atoi(tok);
  for (int i = 5; i < argc; i++) {
    if (!strcmp(argv[i], "--first")) first_only = 1;
    else { fprintf(stderr, "bad option\n"); return 2; }
  }
  for (int i = 0; i < m; i++)
    for (int j = i + 1; j < m; j++)
      if (S[j] < S[i]) { int t = S[i]; S[i] = S[j]; S[j] = t; }
  if (m + 1 >= MAXT || SC > LC) { fprintf(stderr, "bad parameters\n"); return 2; }
  for (int i = 0; i < m; i++)
    if (S[i] < 1 || S[i] >= SC || (i && S[i] == S[i - 1])) { fprintf(stderr, "bad short sides\n"); return 2; }
  int cur[MAXT] = {0};
  for (int len = 0; len < MAXT; len++)
    for (int mx = 0; mx < MAXT; mx++)
      if (len + mx <= 12) gen(len, mx, 0, 0, cur);
  for (int orient = 0; orient < 2 && !stop; orient++) {
    if (orient && SC == LC) break;
    wc = orient ? LC : SC;
    hc = orient ? SC : LC;
    for (int mask = 0; mask < (1 << m) && !stop; mask++) {
      int colv[MAXT], nc = 0, sumc = 0;
      nrow = 0;
      int sumr = 0;
      for (int i = 0; i < m; i++) {
        if (mask >> i & 1) { colv[nc++] = S[i]; sumc += S[i]; }
        else { rowvals[nrow++] = S[i]; sumr += S[i]; }
      }
      if (sumc + wc != N0 || sumr + hc != N0) continue;
      colv[nc++] = -1;
      rowvals[nrow++] = -1;
      permute(colv, nc, 0, col_cb);
    }
  }
  printf("{\"type\":\"summary\",\"program\":\"gridsearch\",\"n\":%d,\"central\":[%d,%d],\"shorts\":[", N0, SC, LC);
  for (int i = 0; i < m; i++) printf("%s%d", i ? "," : "", S[i]);
  printf("],\"arrangements_checked\":%lld,\"solutions\":%lld,\"complete\":%s}\n", checked, sols,
         stop ? "false" : "true");
  return 0;
}
