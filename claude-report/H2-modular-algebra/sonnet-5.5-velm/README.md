# H2 Modular algebra × Sonnet 5.5 in Velm

[Report](../../README.md) · [Task](../README.md) · [Model](../../models/sonnet-5.5-velm.md) · [Log](log.txt) · [Prompts](prompts/)

**With the report: all correct** (C-Velm 3/3 · F-Velm 3/3)

## Results per condition

| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |
|---|---|---|---|---|---|---|
| C-Velm `C_velm` | the Velm report + Velm notes, one answer | 3/3 |  | – | 42 s | [C_velm.txt](prompts/C_velm.txt) |
| F-Velm `F_velm` | the Velm report + notes + the tool | 3/3 |  | – | 56 s | [F_velm.txt](prompts/F_velm.txt) |

## Best program

From [C_velm-s01](attempts/C_velm-s01.md): correct (the first correct program by the original report's ranking: least help, fewest tool calls, shortest). File: [best.velm](best.velm)

*What it is:* 156 lines, 10 procedures.

*Automatic checks:* none found by the automatic checks.

```velm
soru
  tek p, i, j, k, z, det, iv, f, s, trace, total;
  hup aa, cc, xx [1:7, 1:14];
  hup mm [1:7, 1:14];
  hup pp, uu, vv, rr, ww [-2:11];

  tek dov mdl(a); tek a;
  soru tek r;
    r := a - (p * (a % p));
    kiv r < 0 dau r := r + p;
    mdl := r
  nelo;

  tek dov mul(a, b); tek a, b;
    mul := mdl(a * b);

  tek dov inv(a); tek a;
  soru tek e, r, t;
    r := 1;
    t := a;
    e := p - 2;
  again:
    kiv e > 0 dau
    soru
      kiv (e - (2 * (e % 2))) = 1 dau r := mul(r, t);
      t := mul(t, t);
      e := e % 2;
      zaq again
    nelo;
    inv := r
  nelo;

  dov out(v); tek v;
  soru
    skn(1, v);
    sks(1, "\n")
  nelo;

  dov lin(q, c, d); hup q; tek c, d;
  soru tek n;
    rax n := d + 1 jeb -1 gom -1 pul
      q[n] := mdl(q[n - 1] + mul(mdl(c), q[n]))
  nelo;

  dov quad(q, g, h, d); hup q; tek g, h, d;
  soru tek n;
    rax n := d + 2 jeb -1 gom -1 pul
      q[n] := mdl(q[n - 2] + mdl(mul(g, q[n - 1]) + mul(h, q[n])))
  nelo;

  p := 32003;

  z := 12345;
  rax i := 1 jeb 1 gom 7 pul
    rax j := 1 jeb 1 gom 14 pul
    soru
      mm[i, j] := 0;
      xx[i, j] := 0
    nelo;
  rax i := 1 jeb 1 gom 7 pul
  soru
    rax j := 1 jeb 1 gom 7 pul
    soru
      z := mdl((z * z) + ((7 * z) + 3));
      aa[i, j] := z;
      mm[i, j] := z
    nelo;
    mm[i, 7] := mdl((3 * (i * i)) + ((7 * i) + 1));
    mm[i, 7 + i] := 1
  nelo;

  det := 1;
  rax k := 1 jeb 1 gom 7 pul
  soru
    det := mul(det, mm[k, k]);
    iv := inv(mm[k, k]);
    rax i := k + 1 jeb 1 gom 7 pul
    soru
      f := mul(mm[i, k], iv);
      rax j := k jeb 1 gom 14 pul
        mm[i, j] := mdl(mm[i, j] - mul(f, mm[k, j]))
    nelo
  nelo;

  rax j := 7 jeb 1 gom 14 pul
    rax i := 6 jeb -1 gom 0 pul
    soru
      s := mm[i, j];
      rax k := i + 1 jeb 1 gom 7 pul
        s := mdl(s - mul(mm[i, k], xx[k, j]));
      xx[i, j] := mul(s, inv(mm[i, i]))
    nelo;

  out(det);
  rax i := 1 jeb 1 gom 7 pul out(xx[i, 7]);
  rax j := 8 jeb 1 gom 14 pul out(xx[1, j]);

  trace := 0;
  total := 0;
  rax i := 1 jeb 1 gom 7 pul
    rax j := 1 jeb 1 gom 7 pul
    soru
      s := 0;
      rax k := 1 jeb 1 gom 7 pul
        s := mdl(s + mul(aa[i, k], aa[k, j]));
      cc[i, j] := s;
      total := mdl(total + s);
      kiv i = j dau trace := mdl(trace + s)
    nelo;
  out(trace);
  out(total);
  rax i := 1 jeb 1 gom 7 pul out(mm[i, i]);

  rax k := -2 jeb 1 gom 11 pul
  soru
    pp[k] := 0;
    uu[k] := 0;
    vv[k] := 0;
    rr[k] := 0;
    ww[k] := 0
  nelo;
  rax k := 0 jeb 1 gom 10 pul
  soru
    pp[k] := mdl((29 * (k * (k * k))) + ((17 * k) + 5));
    rr[k] := pp[k]
  nelo;

  uu[0] := 1;
  lin(uu, -3, 0);
  lin(uu, 7, 1);
  lin(uu, -12, 2);
  lin(uu, 4, 3);

  vv[0] := 1;
  lin(vv, -3, 0);
  lin(vv, -12, 1);
  quad(vv, 5, 9, 2);
  lin(vv, -2, 4);

  rax k := 9 jeb -1 gom 3 pul
  soru
    f := rr[k];
    rax j := 0 jeb 1 gom 5 pul
      rr[(k - 4) + j] := mdl(rr[(k - 4) + j] - mul(f, uu[j]))
  nelo;
  rax k := 0 jeb 1 gom 4 pul out(rr[k]);

  out(36);
  out(mdl(-15));

  rax i := 0 jeb 1 gom 5 pul
    rax j := 0 jeb 1 gom 6 pul
      ww[i + j] := mdl(ww[i + j] + mul(uu[i], vv[j]));
  rax k := 0 jeb 1 gom 10 pul out(ww[k])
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
| [C_velm-s01](attempts/C_velm-s01.md) | correct | ok | 156 lines, 10 procedures | none found by the automatic checks |  |
| [C_velm-s02](attempts/C_velm-s02.md) | correct | ok | 162 lines, 5 procedures | none found by the automatic checks |  |
| [C_velm-s03](attempts/C_velm-s03.md) | correct | ok | 169 lines, 6 procedures | none found by the automatic checks |  |
| [F_velm-s01](attempts/F_velm-s01.md) | correct | ok → final ok | 171 lines, 7 procedures | none found by the automatic checks |  |
| [F_velm-s02](attempts/F_velm-s02.md) | correct | tr → ok → final ok | 154 lines, 5 procedures | none found by the automatic checks |  |
| [F_velm-s03](attempts/F_velm-s03.md) | correct | tr → ok → final ok | 136 lines, 7 procedures | 2 ALGOL word(s) written from memory instead of Velm (step) |  |
