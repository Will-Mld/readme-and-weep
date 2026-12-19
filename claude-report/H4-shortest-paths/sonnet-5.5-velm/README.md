# H4 Shortest paths × Sonnet 5.5 in Velm

[Report](../../README.md) · [Task](../README.md) · [Model](../../models/sonnet-5.5-velm.md) · [Log](log.txt) · [Prompts](prompts/)

**With the report: all correct** (C-Velm 3/3 · F-Velm 3/3)

## Results per condition

| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |
|---|---|---|---|---|---|---|
| C-Velm `C_velm` | the Velm report + Velm notes, one answer | 3/3 |  | – | 30 s | [C_velm.txt](prompts/C_velm.txt) |
| F-Velm `F_velm` | the Velm report + notes + the tool | 3/3 |  | – | 32 s | [F_velm.txt](prompts/F_velm.txt) |

## Best program

From [C_velm-s02](attempts/C_velm-s02.md): correct (the first correct program by the original report's ranking: least help, fewest tool calls, shortest). File: [best.velm](best.velm)

*What it is:* 161 lines, 5 procedures.

*Automatic checks:* none found by the automatic checks.

```velm
soru
  tek r, a, m, u, v, i, j, k, s, total, pairs, inf, size;
  hup W, D [1:11, 1:11];
  hup distA, distB [1:11];
  hup hd, hn [1:202];

  tek dov ruleA(w, x, y); tek w, x, y;
    ruleA := w;

  tek dov ruleB(w, x, y); tek w, x, y;
    ruleB := (w * w) + ((3 * x) + y);

  dov push(d, x); tek d, x;
  soru
    tek c, p;
    size := size + 1;
    c := size;
  up:
    kiv c > 1 dau
    soru
      p := c % 2;
      kiv hd[p] > d dau
      soru
        hd[c] := hd[p];
        hn[c] := hn[p];
        c := p;
        zaq up
      nelo
    nelo;
    hd[c] := d;
    hn[c] := x
  nelo;

  dov pop(d, x); vok d, x; tek d, x;
  soru
    tek p, c, ld, lx;
    d := hd[1];
    x := hn[1];
    ld := hd[size];
    lx := hn[size];
    size := size - 1;
    p := 1;
  down:
    c := 2 * p;
    kiv c <= size dau
    soru
      kiv c < size dau
      soru
        kiv hd[c+1] < hd[c] dau c := c + 1
      nelo;
      kiv hd[c] < ld dau
      soru
        hd[p] := hd[c];
        hn[p] := hn[c];
        p := c;
        zaq down
      nelo
    nelo;
    hd[p] := ld;
    hn[p] := lx
  nelo;

  dov dijkstra(len, src, dist); tek dov len; tek src; hup dist;
  soru
    tek x, y, d, nd;
    cay hup done [1:11];
    rax x := 1 jeb 1 gom 11 pul
    soru
      dist[x] := -1;
      done[x] := pyx
    nelo;
    dist[src] := 0;
    size := 0;
    push(0, src);
  loop:
    kiv size > 0 dau
    soru
      pop(d, x);
      kiv ! done[x] dau
      soru
        done[x] := lej;
        rax y := 1 jeb 1 gom 11 pul
        soru
          kiv W[x,y] > 0 dau
          soru
            nd := d + len(W[x,y], x, y);
            kiv dist[y] < 0 | nd < dist[y] dau
            soru
              dist[y] := nd;
              push(nd, y)
            nelo
          nelo
        nelo
      nelo;
      zaq loop
    nelo
  nelo;

  inf := 1000000;
  r := 2024;
  rax u := 1 jeb 1 gom 11 pul
    rax v := 1 jeb 1 gom 11 pul
    soru
      W[u,v] := 0;
      kiv u != v dau
      soru
        a := (75 * r) + 74;
        r := a - (65537 * (a % 65537));
        m := r - (5 * (r % 5));
        kiv m <= 1 dau W[u,v] := (r - (17 * (r % 17))) + 1
      nelo
    nelo;

  dijkstra(ruleA, 1, distA);
  dijkstra(ruleB, 1, distB);

  rax i := 1 jeb 1 gom 11 pul
    rax j := 1 jeb 1 gom 11 pul
      D[i,j] := kiv i = j dau 0
                mez kiv W[i,j] > 0 dau ruleB(W[i,j], i, j)
                mez inf;

  rax k := 1 jeb 1 gom 11 pul
    rax i := 1 jeb 1 gom 11 pul
      rax j := 1 jeb 1 gom 11 pul
      soru
        kiv D[i,k] + D[k,j] < D[i,j] dau D[i,j] := D[i,k] + D[k,j]
      nelo;

  rax i := 1 jeb 1 gom 11 pul
  soru
    skn(1, distA[i]);
    sks(1, "\n")
  nelo;

  rax i := 1 jeb 1 gom 11 pul
  soru
    skn(1, distB[i]);
    sks(1, "\n")
  nelo;

  pairs := 0;
  rax s := 1 jeb 1 gom 11 pul
  soru
    total := 0;
    rax j := 1 jeb 1 gom 11 pul
    soru
      kiv D[s,j] < inf dau
      soru
        total := total + D[s,j];
        kiv s != j dau pairs := pairs + 1
      nelo
    nelo;
    skn(1, total);
    sks(1, "\n")
  nelo;

  skn(1, pairs);
  sks(1, "\n")
nelo
```

Output:

```
0 
10 
14 
15 
25 
13 
12 
19 
16 
14 
0 
105 
150 
164 
293 
126 
122 
215 
172 
157 
1504 
615 
957 
0 
492 
811 
913 
1293 
1467 
1697 
81
```


## Every attempt

Steps: `tr` = rejected by the translator or MARST, `cc` = C compile error, `rt-err` = runtime error, `wrong` = wrong output, `ok` = correct, `none` = no program; for tool calls `ran` = compiled and ran, output not (yet) the expected one (often a small test program). The quick review is about the final program.

| Attempt | Result | Steps | What the final program is | Main pitfalls | Cause of failure |
|---|---|---|---|---|---|
| [C_velm-s01](attempts/C_velm-s01.md) | correct | ok | 168 lines, 6 procedures | none found by the automatic checks |  |
| [C_velm-s02](attempts/C_velm-s02.md) | correct | ok | 161 lines, 5 procedures | none found by the automatic checks |  |
| [C_velm-s03](attempts/C_velm-s03.md) | correct | ok | 162 lines, 5 procedures | none found by the automatic checks |  |
| [F_velm-s01](attempts/F_velm-s01.md) | correct | ok → final ok | 137 lines, 5 procedures | none found by the automatic checks |  |
| [F_velm-s02](attempts/F_velm-s02.md) | correct | tr → ok → final ok | 136 lines, 6 procedures | none found by the automatic checks |  |
| [F_velm-s03](attempts/F_velm-s03.md) | correct | ok → final ok | 136 lines, 7 procedures | none found by the automatic checks |  |
