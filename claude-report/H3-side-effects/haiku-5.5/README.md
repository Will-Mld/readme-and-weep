# H3 By-name side effects × Haiku 5.5

[Report](../../README.md) · [Task](../README.md) · [Model](../../models/haiku-5.5.md) · [Log](log.txt) · [Prompts](prompts/)

**Mixed** (C 2/3)

## Results per condition

| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |
|---|---|---|---|---|---|---|
| C `C_spec_full` | full Revised Report + notes | 2/3 |  | rejected by the translator 1 | 67 s | [C_spec_full.txt](prompts/C_spec_full.txt) |

## Best program

From [C_spec_full-s03](attempts/C_spec_full-s03.md): correct (the first correct program by the original report's ranking: least help, fewest tool calls, shortest). File: [best.alg](best.alg)

*What it is:* 118 lines, 9 procedures.

*Automatic checks:* none found by the automatic checks.

```algol
begin
  integer c, i, j, k, m, v, g;
  integer array w[1:8];

  integer procedure F(x);
    value x; integer x;
  begin
    c := c + 1;
    F := x * c + 3
  end;

  integer procedure md(a, b);
    value a, b; integer a, b;
  begin
    integer r;
    r := a - (a % b) * b;
    if r < 0 then r := r + b;
    md := r
  end;

  integer procedure S(d, lo, hi, e);
    value lo, hi; integer d, lo, hi, e;
  begin
    integer total;
    total := 0;
    for d := lo step 1 until hi do
      total := total + e;
    S := total
  end;

  integer procedure Mx(d, lo, hi, e);
    value lo, hi; integer d, lo, hi, e;
  begin
    integer best, tmp;
    best := 0 - maxint;
    for d := lo step 1 until hi do
    begin
      tmp := e;
      if tmp > best then best := tmp
    end;
    Mx := best
  end;

  integer procedure It(d, init, n, e);
    value init, n; integer d, init, n, e;
  begin
    integer q;
    d := init;
    for q := 1 step 1 until n do
      d := e;
    It := d
  end;

  integer procedure Inc(x, s);
    value s; integer x, s;
  begin
    x := x + s;
    Inc := x
  end;

  integer procedure Rc(n, x);
    value n; integer n, x;
  begin
    if n = 0 then Rc := x + x
    else Rc := Rc(n - 1, 3 * x - n)
  end;

  procedure Swap(x, y);
    integer x, y;
  begin
    integer t;
    t := x;
    x := y;
    y := t
  end;

  procedure pr(x);
    value x; integer x;
  begin
    outinteger(1, x);
    outstring(1, "\n")
  end;

  c := 0; i := 0; j := 0; k := 0; m := 0; v := 0;
  for g := 1 step 1 until 8 do
    w[g] := md(5 * g * g + 3 * g + 2, 11);

  pr(S(i, 1, 6, F(i) + w[i] * i));
  pr(c);

  pr(S(i, 1, 4, S(j, i, 5, F(j - i) * 2 - j)));
  pr(c);

  pr(It(v, 3, 6, md(7 * v - F(v) + 3 * v, 10007)));
  pr(c);

  pr(Mx(k, 1, 7, S(i, 1, k, F(i) * k - w[i])));
  pr(c);

  pr(Rc(5, F(2)));
  pr(c);

  pr(Rc(4, S(i, 1, 3, F(i) + i)));
  pr(c);

  m := 10;
  pr(S(i, 1, 5, 3 * i + Inc(m, i) * 2));
  pr(m);

  i := 3;
  Swap(i, w[i]);
  pr(i);
  for g := 1 step 1 until 8 do
    pr(w[g]);

  pr(c)
end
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
| [C_spec_full-s01](attempts/C_spec_full-s01.md) | rejected by the translator | tr | 125 lines, 8 procedures | 48 MARST errors; the text does not start with `begin` (a `program` header, a title or prose before it) (`prog.alg:52: error: invalid start of program or precompiled procedure`); syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:30: error: invalid use of delimiter 'while'`) | syntax: 'while d <= hi do' statement (no such statement in ALGOL 60; only 'for .. while') |
| [C_spec_full-s02](attempts/C_spec_full-s02.md) | correct | ok | 140 lines, 9 procedures | none found by the automatic checks |  |
| [C_spec_full-s03](attempts/C_spec_full-s03.md) | correct | ok | 118 lines, 9 procedures | none found by the automatic checks |  |
