# H3 By-name side effects × Sonnet 5.5 in Velm

[Report](../../README.md) · [Task](../README.md) · [Model](../../models/sonnet-5.5-velm.md) · [Log](log.txt) · [Prompts](prompts/)

**With the report: all correct** (C-Velm 3/3 · F-Velm 3/3)

## Results per condition

| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |
|---|---|---|---|---|---|---|
| C-Velm `C_velm` | the Velm report + Velm notes, one answer | 3/3 |  | – | 32 s | [C_velm.txt](prompts/C_velm.txt) |
| F-Velm `F_velm` | the Velm report + notes + the tool | 3/3 |  | – | 35 s | [F_velm.txt](prompts/F_velm.txt) |

## Best program

From [C_velm-s02](attempts/C_velm-s02.md): correct (the first correct program by the original report's ranking: least help, fewest tool calls, shortest). File: [best.velm](best.velm)

*What it is:* 113 lines, 9 procedures.

*Automatic checks:* none found by the automatic checks.

```velm
soru
  tek c, i, j, k, m, v, r, q;
  tek hup w[1:9];

  tek dov md(a, n); tek a, n;
  soru tek h;
    h := a - (n * (a % n));
    kiv h < 0 dau h := h + n;
    md := h
  nelo;

  tek dov F(x); tek x;
  soru
    c := c + 1;
    F := (x * c) + 3
  nelo;

  tek dov S(d, lo, hi, e); vok d, e; tek d, lo, hi, e;
  soru tek total;
    total := 0;
    d := lo;
  again:
    kiv d <= hi dau
    soru
      total := total + e;
      d := d + 1;
      zaq again
    nelo;
    S := total
  nelo;

  tek dov Mx(d, lo, hi, e); vok d, e; tek d, lo, hi, e;
  soru tek best, cur;
    d := lo;
    best := e;
    d := d + 1;
  again:
    kiv d <= hi dau
    soru
      cur := e;
      kiv cur > best dau best := cur;
      d := d + 1;
      zaq again
    nelo;
    Mx := best
  nelo;

  tek dov It(d, init, n, e); vok d, e; tek d, init, n, e;
  soru tek p;
    d := init;
    rax p := 1 jeb 1 gom n + 1 pul d := e;
    It := d
  nelo;

  tek dov Inc(x, s); vok x; tek x, s;
  soru
    x := x + s;
    Inc := x
  nelo;

  tek dov Rc(n, x); vok x; tek n, x;
  soru
    kiv n = 0 dau Rc := x + x
    mez Rc := Rc(n - 1, (3 * x) - n)
  nelo;

  dov Swap(x, y); vok x, y; tek x, y;
  soru tek t;
    t := x;
    x := y;
    y := t
  nelo;

  dov out(a); tek a;
  soru
    skn(1, a);
    sks(1, "\n")
  nelo;

  c := i := j := k := m := v := 0;
  rax q := 1 jeb 1 gom 9 pul
    w[q] := md((5 * (q * q)) + ((3 * q) + 2), 11);

  r := S(i, 1, 6, F(i) + (w[i] * i));
  out(r); out(c);

  r := S(i, 1, 4, S(j, i, 5, (F(j - i) * 2) - j));
  out(r); out(c);

  r := It(v, 3, 6, md(((7 * v) - F(v)) + (3 * v), 10007));
  out(r); out(c);

  r := Mx(k, 1, 7, S(i, 1, k, (F(i) * k) - w[i]));
  out(r); out(c);

  r := Rc(5, F(2));
  out(r); out(c);

  r := Rc(4, S(i, 1, 3, F(i) + i));
  out(r); out(c);

  m := 10;
  r := S(i, 1, 5, (3 * i) + (Inc(m, i) * 2));
  out(r); out(m);

  i := 3;
  Swap(i, w[i]);
  out(i);
  rax q := 1 jeb 1 gom 9 pul out(w[q]);

  out(c)
nelo
```

Output:

```
220 
6 
552 
20 
5014 
26 
10300 
54 
54310 
56 
60304 
62 
215 
25 
1 
3 
6 
1 
6 
10 
2 
4 
5 
62
```


## Every attempt

Steps: `tr` = rejected by the translator or MARST, `cc` = C compile error, `rt-err` = runtime error, `wrong` = wrong output, `ok` = correct, `none` = no program; for tool calls `ran` = compiled and ran, output not (yet) the expected one (often a small test program). The quick review is about the final program.

| Attempt | Result | Steps | What the final program is | Main pitfalls | Cause of failure |
|---|---|---|---|---|---|
| [C_velm-s01](attempts/C_velm-s01.md) | correct | ok | 123 lines, 8 procedures | 2 ALGOL word(s) written from memory instead of Velm (step) |  |
| [C_velm-s02](attempts/C_velm-s02.md) | correct | ok | 113 lines, 9 procedures | none found by the automatic checks |  |
| [C_velm-s03](attempts/C_velm-s03.md) | correct | ok | 113 lines, 9 procedures | none found by the automatic checks |  |
| [F_velm-s01](attempts/F_velm-s01.md) | correct | ok → final ok | 85 lines, 9 procedures | 2 ALGOL word(s) written from memory instead of Velm (step) |  |
| [F_velm-s02](attempts/F_velm-s02.md) | correct | ok → final ok | 74 lines, 9 procedures | none found by the automatic checks |  |
| [F_velm-s03](attempts/F_velm-s03.md) | correct | ok → final ok | 75 lines, 9 procedures | none found by the automatic checks |  |
