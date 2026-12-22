/*
 * recheck.c -- independent exhaustive search for incomparable box tilings
 * (pilot p02-independent-recheck). Written from the problem definition only.
 *
 * PROBLEM. The container is [0,X)x[0,Y)x[0,Z) of unit cells (a 2D a x b rectangle is X=a, Y=b,
 * Z=1). A box is [x,x+a)x[y,y+b)x[z,z+c), a,b,c >= 1; its shape is sort(a,b,c). Box A fits in
 * box B iff shape(A) <= shape(B) componentwise; A and B are comparable iff one fits in the other
 * (so equal shapes are comparable). An incomparable tiling is a partition of the container into
 * at least two boxes whose shapes are pairwise incomparable (hence pairwise distinct).
 *
 * SEARCH STATE. A node is a partial tiling P: pairwise disjoint boxes in the container whose
 * shapes are pairwise incomparable and differ from the container's own shape. A shape is ALLOWED
 * at P if it is comparable to no shape of P and is not the container shape. A CANDIDATE for a
 * free cell e is any box (any size, any position) that contains e, lies entirely in free cells
 * and has an allowed shape.
 *
 * BRANCHING RULE (fewest candidates among corner cells; not "least empty cell in x-fastest order").
 *   A free cell e is a CORNER of octant (dx,dy,dz) in {+1,-1}^3 if its three neighbours
 *   e - dx*ex, e - dy*ey, e - dz*ez are all blocked (filled, or outside the container). A box
 *   that contains e and avoids blocked cells cannot reach past e in directions -dx,-dy,-dz (its
 *   sides are intervals), so it is exactly e + (dx*[0,a)) x (dy*[0,b)) x (dz*[0,c)) for some
 *   (a,b,c). Hence the candidates of a corner cell are enumerated, and counted EXACTLY, by
 *   walking (a,b,c) over the free "staircase" from e in that octant and keeping allowed shapes.
 *   At every node all corner cells of all 8 octants are scanned, their exact candidate counts are
 *   computed, and we branch on a corner cell of minimum count (ties: first in scan order), trying
 *   every one of its candidates. A corner cell exists whenever a free cell exists: the free cell
 *   that is least in (z,y,x) lexicographic order has its -x,-y,-z neighbours all blocked.
 *   (In --job k mode the ROOT cell is fixed to (0,0,0), octant (+,+,+), and only its k-th
 *   candidate is taken; the union of all jobs k = 0..R-1 is the full root branching. Below the
 *   root the rule above is used unchanged.)
 *
 * COMPLETENESS (every tiling is reached, and exactly once). Let T be an incomparable tiling of the
 * container with P a subset of T, and let e be the cell chosen at P. Exactly one box B of T
 * contains e. B is not in P (e is free) and is disjoint from the boxes of P (T is a partition),
 * so B lies in free cells; shape(B) is incomparable to every shape of P (T is an antichain) and
 * is not the container shape (T has >= 2 boxes, and a box of the container's shape would be the
 * whole container). So B is a candidate of e, and the branch placing B gives a node P+B that is
 * still a subset of T, with fewer free cells. By induction on the number of free cells, T is
 * reached; with no free cell left the node is T itself. Every other branch at P places a box
 * B' != B containing e, and B' is not in T (only one box of T contains e), so no node below it is
 * a subset of T: each tiling is found exactly once, so the counts are exact (no symmetry
 * reduction is used). Every reported leaf is an incomparable tiling: boxes are disjoint (placed
 * on free cells only), cover everything (no free cell left), have pairwise incomparable shapes
 * (each new shape was allowed) and number at least two (the container shape is never allowed).
 *
 * PRUNING (each valid by one line):
 *  (P1) A corner cell with zero candidates: no T contains P, since T's box covering it would be one.
 *  (P2) Volume: the boxes of T \ P have pairwise distinct allowed shapes whose volumes sum to the
 *       free volume F, so F must be a 0/1 subset sum of the volumes of the allowed shapes.
 *
 * MUTATION (--mutate): comparability is ignored (no placement ever disallows a shape; only the
 * container shape stays excluded, i.e. ">= 2 boxes" is kept). Because shapes may then repeat,
 * (P2) is applied in its repetition-allowed form (unbounded subset sum). Used to show that the
 * program reports the tilings it finds (e.g. 2x2x2 by unit cubes).
 *
 * --audit re-derives, at every node, the allowed set and per-size masks from scratch, and
 * brute-forces the candidate count of the chosen cell over ALL boxes containing it; any mismatch
 * aborts. It also re-checks each reported tiling from scratch.
 *
 * Build: clang -O3 -march=native -o recheck recheck.c
 * Usage: recheck X Y Z [--first] [--print] [--job k] [--root-count] [--mutate] [--audit]
 *                      [--max-seconds T]
 * Output: JSON lines; tilings as {"type":"tiling",...}, then one {"type":"summary",...}.
 */
#include <limits.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>

typedef uint32_t u32;
typedef uint64_t u64;

#define MAXX 30       /* x-extent is a bit mask in a u32 */
#define MAXYZ 256     /* max Y and Z */
#define MAXROWS 4096  /* max Y*Z */
#define MAXS 2048     /* max number of shapes */
#define MAXW (MAXS / 64)
#define MAXV 8192     /* max container volume */
#define MAXVW (MAXV / 64 + 2)

static int X, Y, Z, YZ, V0, NS, NW, CONT;
static int shp[MAXS][3], svol[MAXS];
static u64 comp[MAXS][MAXW];       /* comp[s] = set of shapes comparable to s (s included) */
static int *sidx;                  /* oriented size (a,b,c) -> shape index */
static int norient[MAXS];
static int orient[MAXS][6][3];     /* orientations of each shape that fit the container */
static u32 E[MAXROWS];             /* E[z*Y+y] bit x set <=> cell (x,y,z) is free */
static u64 *allowed;               /* [depth][NW] allowed-shape bitsets */
static u32 *allowA;                /* [depth][YZ]: (c-1)*Y+(b-1) -> mask over a of allowed sizes */
static int (*placed)[6];
static u32 *cand;                  /* [depth][maxcand] packed candidate sizes */
static int maxdepth, maxcand;

static int mutate, audit, stop_first, print_sols, job = -1, root_count_only;
static int no_volume_prune, tie_last; /* ablation / robustness switches */
static double max_seconds;
static u64 nodes, sols;
static int aborted;
static struct timespec t_start;

static double elapsed(void) {
  struct timespec t;
  clock_gettime(CLOCK_MONOTONIC, &t);
  return (t.tv_sec - t_start.tv_sec) + 1e-9 * (t.tv_nsec - t_start.tv_nsec);
}

static void die(const char *msg) {
  fprintf(stderr, "FATAL: %s\n", msg);
  exit(2);
}

#define SIDX(a, b, c) sidx[((a) * (Y + 1) + (b)) * (Z + 1) + (c)]
#define BIT(set, i) (((set)[(i) >> 6] >> ((i) & 63)) & 1ULL)

static void sort3(int *v) {
  int t;
  if (v[0] > v[1]) { t = v[0]; v[0] = v[1]; v[1] = t; }
  if (v[1] > v[2]) { t = v[1]; v[1] = v[2]; v[2] = t; }
  if (v[0] > v[1]) { t = v[0]; v[0] = v[1]; v[1] = t; }
}

static int leq3(const int *s, const int *t) { return s[0] <= t[0] && s[1] <= t[1] && s[2] <= t[2]; }

static void build_shapes(void) {
  int d[3] = {X, Y, Z};
  sort3(d);
  int *lookup = calloc((size_t)(d[0] + 1) * (d[1] + 1) * (d[2] + 1), sizeof(int));
  NS = 0;
  for (int p = 1; p <= d[0]; p++)
    for (int q = p; q <= d[1]; q++)
      for (int r = q; r <= d[2]; r++) {
        if (NS >= MAXS) die("too many shapes");
        shp[NS][0] = p; shp[NS][1] = q; shp[NS][2] = r;
        svol[NS] = p * q * r;
        lookup[(p * (d[1] + 1) + q) * (d[2] + 1) + r] = NS;
        NS++;
      }
  NW = (NS + 63) / 64;
  memset(comp, 0, sizeof(comp));
  for (int s = 0; s < NS; s++)
    for (int t = 0; t < NS; t++)
      if (leq3(shp[s], shp[t]) || leq3(shp[t], shp[s])) comp[s][t >> 6] |= 1ULL << (t & 63);
  sidx = malloc(sizeof(int) * (size_t)(X + 1) * (Y + 1) * (Z + 1));
  for (int i = 0; i < (X + 1) * (Y + 1) * (Z + 1); i++) sidx[i] = -1;
  memset(norient, 0, sizeof(norient));
  for (int a = 1; a <= X; a++)
    for (int b = 1; b <= Y; b++)
      for (int c = 1; c <= Z; c++) {
        int v[3] = {a, b, c};
        sort3(v);
        if (v[0] > d[0] || v[1] > d[1] || v[2] > d[2]) die("sorted size exceeds sorted container");
        int s = lookup[(v[0] * (d[1] + 1) + v[1]) * (d[2] + 1) + v[2]];
        SIDX(a, b, c) = s;
        if (norient[s] >= 6) die("orientation overflow");
        orient[s][norient[s]][0] = a; orient[s][norient[s]][1] = b; orient[s][norient[s]][2] = c;
        norient[s]++;
      }
  for (int s = 0; s < NS; s++)
    if (norient[s] == 0) die("shape without orientation");
  CONT = SIDX(X, Y, Z);
  free(lookup);
}

static void masks_from_allowed(const u64 *al, u32 *aA) {
  for (int c = 1; c <= Z; c++)
    for (int b = 1; b <= Y; b++) {
      u32 m = 0;
      for (int a = 1; a <= X; a++)
        if (BIT(al, SIDX(a, b, c))) m |= 1u << (a - 1);
      aA[(c - 1) * Y + (b - 1)] = m;
    }
}

/* (P2) volume test */
static int volume_ok(const u64 *al, int F) {
  if (mutate) { /* shapes may repeat: unbounded subset sum */
    static unsigned char reach[MAXV + 1];
    memset(reach, 0, (size_t)F + 1);
    reach[0] = 1;
    for (int s = 0; s <= F; s++) {
      if (!reach[s]) continue;
      for (int t = 0; t < NS; t++)
        if (BIT(al, t) && s + svol[t] <= F) reach[s + svol[t]] = 1;
    }
    return reach[F];
  }
  static u64 R[MAXVW];
  long tot = 0;
  for (int w = 0; w < NW; w++) {
    u64 m = al[w];
    while (m) {
      int t = w * 64 + __builtin_ctzll(m);
      m &= m - 1;
      if (svol[t] <= F) tot += svol[t];
    }
  }
  if (tot < F) return 0;
  int nwv = F / 64 + 1;
  memset(R, 0, sizeof(u64) * (size_t)nwv);
  R[0] = 1;
  for (int w = 0; w < NW; w++) {
    u64 m = al[w];
    while (m) {
      int t = w * 64 + __builtin_ctzll(m);
      m &= m - 1;
      int v = svol[t];
      if (v > F) continue;
      int ws = v >> 6, bs = v & 63;
      for (int i = nwv - 1; i >= ws; i--) {
        u64 x = R[i - ws] << bs;
        if (bs && i - ws - 1 >= 0) x |= R[i - ws - 1] >> (64 - bs);
        R[i] |= x;
      }
      if ((R[F >> 6] >> (F & 63)) & 1ULL) return 1;
    }
  }
  return 0;
}

/* number of consecutive free cells in row mask e starting at bit x going in direction dx */
static inline int run_len(u32 e, int x, int dx) {
  return dx > 0 ? __builtin_ctz(~(e >> x)) : __builtin_clz(~(e << (31 - x)));
}

/* Exact candidate count of corner cell (x,y,z) of octant (dx,dy,dz); stops once >= limit. */
static int corner_count(const u32 *aA, int x, int y, int z, int dx, int dy, int dz, int limit) {
  int prev[MAXYZ + 1];
  int maxb = dy > 0 ? Y - y : y + 1;
  int maxc = dz > 0 ? Z - z : z + 1;
  int lastb = maxb, cnt = 0;
  for (int b = 1; b <= maxb; b++) prev[b] = 64;
  for (int c = 1; c <= maxc && lastb > 0; c++) {
    const u32 *row = E + (z + dz * (c - 1)) * Y;
    const u32 *am = aA + (c - 1) * Y;
    int rowmin = 64, b;
    for (b = 1; b <= lastb; b++) {
      int r = run_len(row[y + dy * (b - 1)], x, dx);
      if (r < rowmin) rowmin = r;
      int A = prev[b] < rowmin ? prev[b] : rowmin; /* max a with box (a,b,c) free */
      if (A == 0) break;
      prev[b] = A;
      cnt += __builtin_popcount(am[b - 1] & ((1u << A) - 1u));
      if (cnt >= limit) return cnt;
    }
    lastb = b - 1;
  }
  return cnt;
}

/* Same walk, listing every candidate size packed as a | b<<10 | c<<20. */
static int corner_enum(const u32 *aA, int x, int y, int z, int dx, int dy, int dz, u32 *out) {
  int prev[MAXYZ + 1];
  int maxb = dy > 0 ? Y - y : y + 1;
  int maxc = dz > 0 ? Z - z : z + 1;
  int lastb = maxb, n = 0;
  for (int b = 1; b <= maxb; b++) prev[b] = 64;
  for (int c = 1; c <= maxc && lastb > 0; c++) {
    const u32 *row = E + (z + dz * (c - 1)) * Y;
    const u32 *am = aA + (c - 1) * Y;
    int rowmin = 64, b;
    for (b = 1; b <= lastb; b++) {
      int r = run_len(row[y + dy * (b - 1)], x, dx);
      if (r < rowmin) rowmin = r;
      int A = prev[b] < rowmin ? prev[b] : rowmin;
      if (A == 0) break;
      prev[b] = A;
      u32 m = am[b - 1] & ((1u << A) - 1u);
      while (m) {
        int a = __builtin_ctz(m) + 1;
        m &= m - 1;
        out[n++] = (u32)a | ((u32)b << 10) | ((u32)c << 20);
      }
    }
    lastb = b - 1;
  }
  return n;
}

static inline void toggle_box(int x0, int y0, int z0, int a, int b, int c) {
  u32 m = ((1u << a) - 1u) << x0;
  for (int zz = z0; zz < z0 + c; zz++)
    for (int yy = y0; yy < y0 + b; yy++) E[zz * Y + yy] ^= m;
}

static int box_free(int x0, int y0, int z0, int a, int b, int c) {
  u32 m = ((1u << a) - 1u) << x0;
  for (int zz = z0; zz < z0 + c; zz++)
    for (int yy = y0; yy < y0 + b; yy++)
      if ((E[zz * Y + yy] & m) != m) return 0;
  return 1;
}

/* audit: brute-force count of candidates of cell (x,y,z) over all boxes containing it */
static long brute_count(const u64 *al, int x, int y, int z) {
  long cnt = 0;
  for (int a = 1; a <= X; a++)
    for (int b = 1; b <= Y; b++)
      for (int c = 1; c <= Z; c++) {
        if (!BIT(al, SIDX(a, b, c))) continue;
        for (int x0 = x - a + 1; x0 <= x; x0++) {
          if (x0 < 0 || x0 + a > X) continue;
          for (int y0 = y - b + 1; y0 <= y; y0++) {
            if (y0 < 0 || y0 + b > Y) continue;
            for (int z0 = z - c + 1; z0 <= z; z0++) {
              if (z0 < 0 || z0 + c > Z) continue;
              if (box_free(x0, y0, z0, a, b, c)) cnt++;
            }
          }
        }
      }
  return cnt;
}

static int cell_blocked(int x, int y, int z) {
  if (x < 0 || x >= X || y < 0 || y >= Y || z < 0 || z >= Z) return 1;
  return !((E[z * Y + y] >> x) & 1u);
}

/* audit: the scanned cell really is a corner of its octant, and its (possibly truncated) count
   agrees with the brute-force count over all boxes containing it */
static void audit_corner(const u64 *al, int x, int y, int z, int dx, int dy, int dz, int limit,
                         int cnt) {
  if (cell_blocked(x, y, z)) die("audit: corner cell not free");
  if (!cell_blocked(x - dx, y, z) || !cell_blocked(x, y - dy, z) || !cell_blocked(x, y, z - dz))
    die("audit: corner cell has a free neighbour on a blocked side");
  long bc = brute_count(al, x, y, z);
  if (cnt < limit ? (bc != cnt) : (bc < limit)) die("audit: corner count mismatch");
}

/* audit: independent 0/1 (or unbounded, with --mutate) subset-sum by plain dynamic programming */
static int audit_volume(const u64 *al, int F) {
  unsigned char *r = calloc((size_t)F + 1, 1);
  r[0] = 1;
  for (int t = 0; t < NS; t++) {
    if (!BIT(al, t)) continue;
    int v = svol[t];
    if (mutate) {
      for (int s = v; s <= F; s++) if (r[s - v]) r[s] = 1;
    } else {
      for (int s = F; s >= v; s--) if (r[s - v]) r[s] = 1;
    }
  }
  int ok = r[F];
  free(r);
  return ok;
}

static void audit_state(int d) {
  /* allowed set recomputed from the placed boxes */
  u64 al[MAXW];
  u32 *aA = malloc(sizeof(u32) * (size_t)YZ);
  memset(al, 0, sizeof(al));
  for (int t = 0; t < NS; t++) {
    int ok = (t != CONT);
    if (!mutate)
      for (int i = 0; i < d && ok; i++) {
        int s = SIDX(placed[i][3], placed[i][4], placed[i][5]);
        if (BIT(comp[s], t)) ok = 0;
      }
    if (ok) al[t >> 6] |= 1ULL << (t & 63);
  }
  for (int w = 0; w < NW; w++)
    if (al[w] != allowed[(size_t)d * NW + w]) die("audit: allowed set mismatch");
  masks_from_allowed(al, aA);
  for (int i = 0; i < YZ; i++)
    if (aA[i] != allowA[(size_t)d * YZ + i]) die("audit: size mask mismatch");
  free(aA);
}

static void audit_tiling(int d) {
  static unsigned char cov[MAXV];
  memset(cov, 0, (size_t)V0);
  if (d < 2) die("audit: tiling with < 2 boxes");
  for (int i = 0; i < d; i++) {
    int *p = placed[i];
    for (int zz = p[2]; zz < p[2] + p[5]; zz++)
      for (int yy = p[1]; yy < p[1] + p[4]; yy++)
        for (int xx = p[0]; xx < p[0] + p[3]; xx++) cov[(zz * Y + yy) * X + xx]++;
    if (!mutate)
      for (int j = 0; j < i; j++) {
        int s = SIDX(placed[i][3], placed[i][4], placed[i][5]);
        int t = SIDX(placed[j][3], placed[j][4], placed[j][5]);
        if (BIT(comp[s], t)) die("audit: comparable pair in tiling");
      }
  }
  for (int i = 0; i < V0; i++)
    if (cov[i] != 1) die("audit: cell not covered exactly once");
}

static void found(int d) {
  sols++;
  if (audit) audit_tiling(d);
  if (print_sols || stop_first) {
    printf("{\"type\":\"tiling\",\"dims\":[%d,%d,%d],\"boxes\":[", X, Y, Z);
    for (int i = 0; i < d; i++)
      printf("%s[%d,%d,%d,%d,%d,%d]", i ? "," : "", placed[i][0], placed[i][1], placed[i][2],
             placed[i][3], placed[i][4], placed[i][5]);
    printf("]}\n");
    fflush(stdout);
  }
}

static void search(int d, int F) {
  nodes++;
  if (max_seconds > 0 && (nodes & 0xFFFFF) == 0 && elapsed() > max_seconds) aborted = 1;
  if (aborted) return;
  if (F == 0) {
    found(d);
    return;
  }
  if (d + 1 >= maxdepth) die("depth overflow");
  const u64 *al = allowed + (size_t)d * NW;
  const u32 *aA = allowA + (size_t)d * YZ;
  if (audit) {
    audit_state(d);
    if (audit_volume(al, F) != volume_ok(al, F)) die("audit: volume test mismatch");
  }
  if (!no_volume_prune && !volume_ok(al, F)) return;

  int best = INT_MAX, bx = -1, by = -1, bz = -1, bdx = 1, bdy = 1, bdz = 1;
  int forced_root = (d == 0 && job >= 0);
  if (forced_root) {
    if (!(E[0] & 1u)) die("root cell not free");
    bx = by = bz = 0;
  } else {
    for (int z = 0; z < Z; z++)
      for (int y = 0; y < Y; y++) {
        u32 e = E[z * Y + y];
        if (!e) continue;
        u32 ym = y > 0 ? ~E[z * Y + y - 1] : ~0u;      /* -y neighbour blocked */
        u32 yp = y < Y - 1 ? ~E[z * Y + y + 1] : ~0u;  /* +y neighbour blocked */
        u32 zm = z > 0 ? ~E[(z - 1) * Y + y] : ~0u;
        u32 zp = z < Z - 1 ? ~E[(z + 1) * Y + y] : ~0u;
        u32 xm = ~(e << 1), xp = ~(e >> 1);
        u32 rem = e;
        for (int o = 0; o < 8 && rem; o++) {
          int dx = (o & 1) ? -1 : 1, dy = (o & 2) ? -1 : 1, dz = (o & 4) ? -1 : 1;
          u32 m = rem & (dx > 0 ? xm : xp) & (dy > 0 ? ym : yp) & (dz > 0 ? zm : zp);
          rem &= ~m;
          while (m) {
            int x = __builtin_ctz(m);
            m &= m - 1;
            int lim = (tie_last && best < INT_MAX) ? best + 1 : best;
            int cnt = corner_count(aA, x, y, z, dx, dy, dz, lim);
            if (audit) audit_corner(al, x, y, z, dx, dy, dz, lim, cnt);
            if (cnt < best || (tie_last && cnt == best)) {
              best = cnt; bx = x; by = y; bz = z; bdx = dx; bdy = dy; bdz = dz;
              if (best == 0) return; /* (P1) */
            }
          }
        }
      }
    if (bx < 0) die("no corner cell although free cells remain");
  }
  u32 *cl = cand + (size_t)d * maxcand;
  int n = corner_enum(aA, bx, by, bz, bdx, bdy, bdz, cl);
  if (audit) {
    if (!forced_root && n != best) die("audit: enum count != scan count");
    if (brute_count(al, bx, by, bz) != n) die("audit: brute-force candidate count mismatch");
  }
  if (forced_root && root_count_only) {
    printf("{\"type\":\"root_count\",\"dims\":[%d,%d,%d],\"root_candidates\":%d}\n", X, Y, Z, n);
    exit(0);
  }
  for (int i = 0; i < n; i++) {
    if (forced_root && i != job) continue;
    int a = cl[i] & 1023, b = (cl[i] >> 10) & 1023, c = (cl[i] >> 20) & 1023;
    int x0 = bdx > 0 ? bx : bx - a + 1;
    int y0 = bdy > 0 ? by : by - b + 1;
    int z0 = bdz > 0 ? bz : bz - c + 1;
    int s = SIDX(a, b, c);
    if (audit && !box_free(x0, y0, z0, a, b, c)) die("audit: candidate not free");
    toggle_box(x0, y0, z0, a, b, c);
    placed[d][0] = x0; placed[d][1] = y0; placed[d][2] = z0;
    placed[d][3] = a; placed[d][4] = b; placed[d][5] = c;
    u64 *al2 = allowed + (size_t)(d + 1) * NW;
    u32 *aA2 = allowA + (size_t)(d + 1) * YZ;
    memcpy(aA2, aA, sizeof(u32) * (size_t)YZ);
    if (!mutate) {
      for (int w = 0; w < NW; w++) {
        u64 newly = comp[s][w] & al[w];
        al2[w] = al[w] & ~comp[s][w];
        while (newly) {
          int t = w * 64 + __builtin_ctzll(newly);
          newly &= newly - 1;
          for (int k = 0; k < norient[t]; k++)
            aA2[(orient[t][k][2] - 1) * Y + (orient[t][k][1] - 1)] &= ~(1u << (orient[t][k][0] - 1));
        }
      }
    } else {
      memcpy(al2, al, sizeof(u64) * (size_t)NW);
    }
    search(d + 1, F - a * b * c);
    toggle_box(x0, y0, z0, a, b, c);
    if (aborted || (stop_first && sols)) return;
  }
}

int main(int argc, char **argv) {
  if (argc < 4) {
    fprintf(stderr, "usage: %s X Y Z [--first] [--print] [--job k] [--root-count] [--mutate] "
                    "[--audit] [--no-volume-prune] [--tie-last] [--max-seconds T]\n", argv[0]);
    return 2;
  }
  X = atoi(argv[1]); Y = atoi(argv[2]); Z = atoi(argv[3]);
  for (int i = 4; i < argc; i++) {
    if (!strcmp(argv[i], "--first")) stop_first = 1;
    else if (!strcmp(argv[i], "--print")) print_sols = 1;
    else if (!strcmp(argv[i], "--mutate")) mutate = 1;
    else if (!strcmp(argv[i], "--audit")) audit = 1;
    else if (!strcmp(argv[i], "--no-volume-prune")) no_volume_prune = 1;
    else if (!strcmp(argv[i], "--tie-last")) tie_last = 1;
    else if (!strcmp(argv[i], "--root-count")) { root_count_only = 1; if (job < 0) job = 0; }
    else if (!strcmp(argv[i], "--job") && i + 1 < argc) job = atoi(argv[++i]);
    else if (!strcmp(argv[i], "--max-seconds") && i + 1 < argc) max_seconds = atof(argv[++i]);
    else { fprintf(stderr, "unknown argument %s\n", argv[i]); return 2; }
  }
  if (X < 1 || Y < 1 || Z < 1 || X > MAXX || Y > MAXYZ || Z > MAXYZ) die("bad dimensions");
  YZ = Y * Z;
  V0 = X * Y * Z;
  if (YZ > MAXROWS || V0 > MAXV) die("container too large");
  build_shapes();
  maxdepth = (mutate ? V0 : NS) + 3;
  maxcand = V0 + 1; /* at most one candidate per oriented size, <= X*Y*Z */
  allowed = calloc((size_t)maxdepth * NW, sizeof(u64));
  allowA = calloc((size_t)maxdepth * YZ, sizeof(u32));
  placed = calloc((size_t)maxdepth, sizeof(*placed));
  cand = calloc((size_t)maxdepth * maxcand, sizeof(u32));
  if (!allowed || !allowA || !placed || !cand) die("out of memory");
  for (int t = 0; t < NS; t++)
    if (t != CONT) allowed[t >> 6] |= 1ULL << (t & 63);
  masks_from_allowed(allowed, allowA);
  for (int i = 0; i < YZ; i++) E[i] = (X == 32) ? ~0u : ((1u << X) - 1u);
  clock_gettime(CLOCK_MONOTONIC, &t_start);
  search(0, V0);
  double secs = elapsed();
  int complete = !aborted && !(stop_first && sols);
  printf("{\"type\":\"summary\",\"dims\":[%d,%d,%d],\"mutate\":%d,\"audit\":%d,\"job\":%d,"
         "\"shapes\":%d,\"nodes\":%llu,\"solutions\":%llu,\"seconds\":%.3f,\"complete\":%s,"
         "\"stopped_at_first\":%s,\"timed_out\":%s,\"no_volume_prune\":%d,\"tie_last\":%d}\n",
         X, Y, Z, mutate, audit, job, NS, (unsigned long long)nodes, (unsigned long long)sols, secs,
         complete ? "true" : "false", (stop_first && sols) ? "true" : "false",
         aborted ? "true" : "false", no_volume_prune, tie_last);
  return 0;
}
