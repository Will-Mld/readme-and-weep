# H4 Shortest paths × Opus 5.5 in Velm

[Report](../../README.md) · [Task](../README.md) · [Model](../../models/opus-5.5-velm.md) · [Log](log.txt) · [Prompts](prompts/)

**With the report: all correct** (C-Velm 5/5 · E-Velm 3/3 · F-Velm 5/5 †)

## Results per condition

| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |
|---|---|---|---|---|---|---|
| C-Velm `C_velm` | the Velm report + Velm notes, one answer | 5/5 |  | – | 31 s | [C_velm.txt](prompts/C_velm.txt) |
| E-Velm `E_velm` | the Velm notes + the tool, no report | 3/3 |  | – | 101 s | [E_velm.txt](prompts/E_velm.txt) |
| F-Velm `F_velm` | the Velm report + notes + the tool | 5/5 † |  | – | 36 s | [F_velm.txt](prompts/F_velm.txt) |

† The tool failed to start in F_velm-s02, F_velm-s04; see [method](../../method.md#what-was-redone-or-left-out).

## Best program

From [C_velm-s01](attempts/C_velm-s01.md): correct (the first correct program by the original report's ranking: least help, fewest tool calls, shortest). File: [best.velm](best.velm)

*What it is:* 157 lines, 7 procedures.

*Automatic checks:* none found by the automatic checks.

```velm
soru
  tek hup W, D[1:11, 1:11], dist[1:11];
  tek r, u, v, k, sum, count, inf;

  tek dov mod(a, b); tek a, b;
    mod := a - ((a % b) * b);

  tek dov lenA(w, u, v); tek w, u, v;
    lenA := w;

  tek dov lenB(w, u, v); tek w, u, v;
    lenB := (w * w) + ((3 * u) + v);

  dov out(x); tek x;
  soru
    skn(1, x);
    sks(1, "\n")
  nelo;

  dov dijkstra(n, s, G, len, dst);
    tek n, s; tek hup G, dst; tek dov len;
  soru
    tek hup key, nod[1 : (n * n) + 2];
    cay hup done[1 : n + 1];
    tek size, p, q, d, nd;

    dov push(kk, x); tek kk, x;
    soru
      tek i, h;
      size := size + 1;
      i := size;
      up: kiv i > 1 dau
      soru
        h := i % 2;
        kiv key[h] > kk dau
        soru
          key[i] := key[h];
          nod[i] := nod[h];
          i := h;
          zaq up
        nelo
      nelo;
      key[i] := kk;
      nod[i] := x
    nelo;

    dov pop(kk, x); vok kk, x; tek kk, x;
    soru
      tek i, c, lk, lx;
      kk := key[1];
      x := nod[1];
      lk := key[size];
      lx := nod[size];
      size := size - 1;
      i := 1;
      down: c := 2 * i;
      kiv c <= size dau
      soru
        kiv c < size dau
        soru
          kiv key[c + 1] < key[c] dau c := c + 1
        nelo;
        kiv key[c] < lk dau
        soru
          key[i] := key[c];
          nod[i] := nod[c];
          i := c;
          zaq down
        nelo
      nelo;
      key[i] := lk;
      nod[i] := lx
    nelo;

    rax q := 1 jeb 1 gom n + 1 pul
    soru
      dst[q] := -1;
      done[q] := pyx
    nelo;
    dst[s] := 0;
    size := 0;
    push(0, s);
    next: kiv size > 0 dau
    soru
      pop(d, p);
      kiv ! done[p] dau
      soru
        done[p] := lej;
        rax q := 1 jeb 1 gom n + 1 pul
        soru
          kiv G[p, q] > 0 dau
          soru
            nd := d + len(G[p, q], p, q);
            kiv (dst[q] < 0) | (nd < dst[q]) dau
            soru
              dst[q] := nd;
              push(nd, q)
            nelo
          nelo
        nelo
      nelo;
      zaq next
    nelo
  nelo;

  inf := 100000000;
  r := 2024;
  rax u := 1 jeb 1 gom 11 pul
  rax v := 1 jeb 1 gom 11 pul
  soru
    W[u, v] := 0;
    kiv u != v dau
    soru
      r := mod((75 * r) + 74, 65537);
      kiv mod(r, 5) < 2 dau W[u, v] := mod(r, 17) + 1
    nelo
  nelo;

  dijkstra(10, 1, W, lenA, dist);
  rax v := 1 jeb 1 gom 11 pul out(dist[v]);

  dijkstra(10, 1, W, lenB, dist);
  rax v := 1 jeb 1 gom 11 pul out(dist[v]);

  rax u := 1 jeb 1 gom 11 pul
  rax v := 1 jeb 1 gom 11 pul
  soru
    D[u, v] := inf;
    kiv W[u, v] > 0 dau D[u, v] := lenB(W[u, v], u, v);
    kiv u = v dau D[u, v] := 0
  nelo;

  rax k := 1 jeb 1 gom 11 pul
  rax u := 1 jeb 1 gom 11 pul
  rax v := 1 jeb 1 gom 11 pul
  soru
    kiv (D[u, k] + D[k, v]) < D[u, v] dau
      D[u, v] := D[u, k] + D[k, v]
  nelo;

  count := 0;
  rax u := 1 jeb 1 gom 11 pul
  soru
    sum := 0;
    rax v := 1 jeb 1 gom 11 pul
    soru
      kiv D[u, v] < inf dau
      soru
        sum := sum + D[u, v];
        kiv u != v dau count := count + 1
      nelo
    nelo;
    out(sum)
  nelo;
  out(count)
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
| [C_velm-s01](attempts/C_velm-s01.md) | correct | ok | 157 lines, 7 procedures | none found by the automatic checks |  |
| [C_velm-s02](attempts/C_velm-s02.md) | correct | ok | 168 lines, 8 procedures | none found by the automatic checks |  |
| [C_velm-s03](attempts/C_velm-s03.md) | correct | ok | 170 lines, 8 procedures | none found by the automatic checks |  |
| [C_velm-s04](attempts/C_velm-s04.md) | correct | ok | 165 lines, 8 procedures | borrowed from other languages: `print`/`writeln` calls |  |
| [C_velm-s05](attempts/C_velm-s05.md) | correct | ok | 166 lines, 8 procedures | none found by the automatic checks |  |
| [E_velm-s01](attempts/E_velm-s01.md) | correct | tr×4 → ran → tr×6 → ran → rt-err → ran×2 → final ok | 169 lines, 9 procedures | 1 ALGOL word(s) written from memory instead of Velm (go) |  |
| [E_velm-s02](attempts/E_velm-s02.md) | correct | tr → ran×2 → tr → rt-err → tr → ran×2 → tr → ran×2 → rt-err → ran → ok → final ok | 147 lines, 7 procedures | none found by the automatic checks |  |
| [E_velm-s03](attempts/E_velm-s03.md) | correct | ran → tr → ran → tr×7 → ran×3 → rt-err → ok → final ok | 134 lines, 7 procedures | none found by the automatic checks |  |
| [F_velm-s01](attempts/F_velm-s01.md) | correct | ok → final ok | 116 lines, 8 procedures | none found by the automatic checks |  |
| [F_velm-s02](attempts/F_velm-s02.md) | correct | final ok | 141 lines, 8 procedures | none found by the automatic checks |  |
| [F_velm-s03](attempts/F_velm-s03.md) | correct | ok → final ok | 143 lines, 8 procedures | none found by the automatic checks |  |
| [F_velm-s04](attempts/F_velm-s04.md) | correct | final ok | 109 lines, 7 procedures | none found by the automatic checks |  |
| [F_velm-s05](attempts/F_velm-s05.md) | correct | ok → final ok | 155 lines, 9 procedures | none found by the automatic checks |  |
