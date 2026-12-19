# H2 Modular algebra × Opus 5.5 in Velm

[Report](../../README.md) · [Task](../README.md) · [Model](../../models/opus-5.5-velm.md) · [Log](log.txt) · [Prompts](prompts/)

**With the report: all correct** (C-Velm 5/5 · E-Velm 2/3 · F-Velm 5/5)

## Results per condition

| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |
|---|---|---|---|---|---|---|
| C-Velm `C_velm` | the Velm report + Velm notes, one answer | 5/5 |  | – | 42 s | [C_velm.txt](prompts/C_velm.txt) |
| E-Velm `E_velm` | the Velm notes + the tool, no report | 2/3 |  | runtime error 1 | 112 s | [E_velm.txt](prompts/E_velm.txt) |
| F-Velm `F_velm` | the Velm report + notes + the tool | 5/5 |  | – | 53 s | [F_velm.txt](prompts/F_velm.txt) |

## Best program

From [C_velm-s02](attempts/C_velm-s02.md): correct (the first correct program by the original report's ranking: least help, fewest tool calls, shortest). File: [best.velm](best.velm)

*What it is:* 163 lines, 4 procedures.

*Automatic checks:* none found by the automatic checks.

```velm
soru
  tek p, i, j, k, x, f, s, t, det, dg, dh, dt, q;
  tek hup A, C[1:7, 1:7], M[1:7, 1:14], piv[1:7];
  tek hup U, V, G, H, R, W[0:12];

  tek dov md(a); tek a;
  soru tek r;
    r := a - ((a % p) * p);
    kiv r < 0 dau r := r + p;
    md := r
  nelo;

  tek dov inv(a); tek a;
  soru tek r, e, b;
    r := 1; e := p - 2; b := md(a);
  LP: kiv e > 0 dau
    soru
      kiv (e - (2 * (e % 2))) = 1 dau r := md(r * b);
      b := md(b * b);
      e := e % 2;
      zaq LP
    nelo;
    inv := r
  nelo;

  dov pr(v); tek v;
  soru
    skn(1, v);
    sks(1, "\n")
  nelo;

  dov ml(a, d, r); tek hup a; tek d, r;
  soru tek n;
    a[d+1] := a[d];
    rax n := d jeb -1 gom 0 pul
      a[n] := md(a[n-1] - (r * a[n]));
    a[0] := md((-r) * a[0])
  nelo;

  p := 32003;

  x := 12345;
  rax i := 1 jeb 1 gom 7 pul
    rax j := 1 jeb 1 gom 7 pul
    soru
      x := md((x * x) + ((7 * x) + 3));
      A[i,j] := x;
      M[i,j] := x;
      M[i,j+7] := kiv i = j dau 1 mez 0
    nelo;
  rax i := 1 jeb 1 gom 7 pul
    M[i,7] := md((3 * (i * i)) + ((7 * i) + 1));

  det := 1;
  rax k := 1 jeb 1 gom 7 pul
  soru
    piv[k] := M[k,k];
    det := md(det * piv[k]);
    f := inv(piv[k]);
    rax j := 1 jeb 1 gom 14 pul
      M[k,j] := md(M[k,j] * f);
    rax i := 1 jeb 1 gom 7 pul
    soru
      kiv i != k dau
      soru
        f := M[i,k];
        rax j := 1 jeb 1 gom 14 pul
          M[i,j] := md(M[i,j] - (f * M[k,j]))
      nelo
    nelo
  nelo;

  pr(det);
  rax i := 1 jeb 1 gom 7 pul pr(M[i,7]);
  rax j := 8 jeb 1 gom 14 pul pr(M[1,j]);

  rax i := 1 jeb 1 gom 7 pul
    rax j := 1 jeb 1 gom 7 pul
    soru
      s := 0;
      rax k := 1 jeb 1 gom 7 pul
        s := md(s + (A[i,k] * A[k,j]));
      C[i,j] := s
    nelo;
  s := 0; t := 0;
  rax i := 1 jeb 1 gom 7 pul
  soru
    t := md(t + C[i,i]);
    rax j := 1 jeb 1 gom 7 pul
      s := md(s + C[i,j])
  nelo;
  pr(t);
  pr(s);

  rax i := 1 jeb 1 gom 7 pul pr(piv[i]);

  rax i := 0 jeb 1 gom 12 pul
    U[i] := V[i] := G[i] := H[i] := R[i] := W[i] := 0;

  U[0] := 1;
  ml(U, 0, 3);
  ml(U, 1, -7);
  ml(U, 2, 12);
  ml(U, 3, -4);

  V[0] := 9; V[1] := 5; V[2] := 1;
  ml(V, 2, 3);
  ml(V, 3, 12);
  ml(V, 4, 2);

  rax i := 0 jeb 1 gom 10 pul
    R[i] := md((29 * (i * (i * i))) + ((17 * i) + 5));
  rax i := 9 jeb -1 gom 3 pul
  soru
    f := R[i];
    rax j := 0 jeb 1 gom 5 pul
      R[(i-4)+j] := md(R[(i-4)+j] - (f * U[j]))
  nelo;
  rax i := 0 jeb 1 gom 4 pul pr(R[i]);

  rax i := 0 jeb 1 gom 12 pul
  soru
    G[i] := V[i];
    H[i] := U[i]
  nelo;
  dg := 5; dh := 4;
EU:
  f := inv(H[dh]);
  rax i := dg jeb -1 gom dh - 1 pul
  soru
    q := md(G[i] * f);
    rax j := 0 jeb 1 gom dh + 1 pul
      G[(i-dh)+j] := md(G[(i-dh)+j] - (q * H[j]))
  nelo;
  dt := dh - 1;
DE:
  kiv dt >= 0 dau
  soru
    kiv G[dt] = 0 dau
    soru
      dt := dt - 1;
      zaq DE
    nelo
  nelo;
  rax j := 0 jeb 1 gom 12 pul
  soru
    t := G[j];
    G[j] := H[j];
    H[j] := t
  nelo;
  dg := dh;
  dh := dt;
  kiv dh >= 0 dau zaq EU;
  f := inv(G[dg]);
  pr(md(G[0] * f));
  pr(md(G[1] * f));

  rax i := 0 jeb 1 gom 5 pul
    rax j := 0 jeb 1 gom 6 pul
      W[i+j] := md(W[i+j] + (U[i] * V[j]));
  rax i := 0 jeb 1 gom 10 pul pr(W[i])
nelo
```

Output:

```
26900 
27141 
17936 
28075 
8942 
23418 
31100 
18962 
10874 
15853 
31490 
6811 
3072 
10032 
567 
23151 
20438 
18796 
25190 
28821 
9121 
22200 
28370 
9775 
30471 
36 
31988 
18879 
27403 
5657 
30364 
7958 
2120 
1333 
31940 
31987 
1
```


## Every attempt

Steps: `tr` = rejected by the translator or MARST, `cc` = C compile error, `rt-err` = runtime error, `wrong` = wrong output, `ok` = correct, `none` = no program; for tool calls `ran` = compiled and ran, output not (yet) the expected one (often a small test program). The quick review is about the final program.

| Attempt | Result | Steps | What the final program is | Main pitfalls | Cause of failure |
|---|---|---|---|---|---|
| [C_velm-s01](attempts/C_velm-s01.md) | correct | ok | 169 lines, 4 procedures | none found by the automatic checks |  |
| [C_velm-s02](attempts/C_velm-s02.md) | correct | ok | 163 lines, 4 procedures | none found by the automatic checks |  |
| [C_velm-s03](attempts/C_velm-s03.md) | correct | ok | 168 lines, 4 procedures | 2 ALGOL word(s) written from memory instead of Velm (STEP) |  |
| [C_velm-s04](attempts/C_velm-s04.md) | correct | ok | 196 lines, 9 procedures | none found by the automatic checks |  |
| [C_velm-s05](attempts/C_velm-s05.md) | correct | ok | 175 lines, 5 procedures | none found by the automatic checks |  |
| [E_velm-s01](attempts/E_velm-s01.md) | correct | tr×6 → rt-err×2 → ran → ok → final ok | 146 lines, 9 procedures | none found by the automatic checks |  |
| [E_velm-s02](attempts/E_velm-s02.md) | runtime error | tr×13 → rt-err×2 → final rt-err | 178 lines, 6 procedures | runtime error: fault: value of subscript expression not within declared bounds of array | missed-rule: rule 4/3 (bounds/limit): subscript fault in procedure sum line 29 (arrays a[0:8,..]); exact cause unclear |
| [E_velm-s03](attempts/E_velm-s03.md) | correct | ran → tr×5 → ran → rt-err → ran → tr → ran → final ok | 141 lines, 5 procedures | none found by the automatic checks |  |
| [F_velm-s01](attempts/F_velm-s01.md) | correct | ran → final ok | 128 lines, 6 procedures | none found by the automatic checks |  |
| [F_velm-s02](attempts/F_velm-s02.md) | correct | ran → final ok | 145 lines, 9 procedures | none found by the automatic checks |  |
| [F_velm-s03](attempts/F_velm-s03.md) | correct | ran → final ok | 130 lines, 7 procedures | none found by the automatic checks |  |
| [F_velm-s04](attempts/F_velm-s04.md) | correct | ran → final ok | 132 lines, 7 procedures | none found by the automatic checks |  |
| [F_velm-s05](attempts/F_velm-s05.md) | correct | ran → final ok | 127 lines, 6 procedures | none found by the automatic checks |  |
