# H3 By-name side effects × Sonnet 5.5

[Report](../../README.md) · [Task](../README.md) · [Model](../../models/sonnet-5.5.md) · [Log](log.txt) · [Prompts](prompts/)

**All correct** (C 3/3)

## Results per condition

| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |
|---|---|---|---|---|---|---|
| C `C_spec_full` | full Revised Report + notes | 3/3 |  | – | 19 s | [C_spec_full.txt](prompts/C_spec_full.txt) |

## Best program

From [C_spec_full-s03](attempts/C_spec_full-s03.md): correct (the first correct program by the original report's ranking: least help, fewest tool calls, shortest). File: [best.alg](best.alg)

*What it is:* 118 lines, 9 procedures.

*Automatic checks:* none found by the automatic checks.

```algol
begin
  integer c, i, j, k, m, v, r, t;
  integer array w[1:8];

  procedure pr(a); value a; integer a;
  begin
    outinteger(1, a);
    outstring(1, "\n")
  end;

  integer procedure md(a, b); value a, b; integer a, b;
  begin
    integer q;
    q := a - (a % b) * b;
    if q < 0 then q := q + b;
    md := q
  end;

  integer procedure F(x); value x; integer x;
  begin
    c := c + 1;
    F := x * c + 3
  end;

  integer procedure S(d, lo, hi, e); value lo, hi; integer d, lo, hi, e;
  begin
    integer total;
    total := 0;
    d := lo;
  L:
    if d <= hi then
    begin
      total := total + e;
      d := d + 1;
      goto L
    end;
    S := total
  end;

  integer procedure Mx(d, lo, hi, e); value lo, hi; integer d, lo, hi, e;
  begin
    integer best, cur;
    d := lo;
    best := e;
    d := d + 1;
  L:
    if d <= hi then
    begin
      cur := e;
      if cur > best then best := cur;
      d := d + 1;
      goto L
    end;
    Mx := best
  end;

  integer procedure It(d, init, n, e); value init, n; integer d, init, n, e;
  begin
    integer q;
    d := init;
    for q := 1 step 1 until n do d := e;
    It := d
  end;

  integer procedure Inc(x, s); value s; integer x, s;
  begin
    x := x + s;
    Inc := x
  end;

  integer procedure Rc(n, x); value n; integer n, x;
  begin
    if n = 0 then Rc := x + x
    else Rc := Rc(n - 1, 3 * x - n)
  end;

  procedure Swap(x, y); integer x, y;
  begin
    integer tmp;
    tmp := x;
    x := y;
    y := tmp
  end;

  c := 0; i := 0; j := 0; k := 0; m := 0; v := 0;
  for t := 1 step 1 until 8 do
    w[t] := md(5 * t * t + 3 * t + 2, 11);

  r := S(i, 1, 6, F(i) + w[i] * i);
  pr(r); pr(c);

  r := S(i, 1, 4, S(j, i, 5, F(j - i) * 2 - j));
  pr(r); pr(c);

  r := It(v, 3, 6, md(7 * v - F(v) + 3 * v, 10007));
  pr(r); pr(c);

  r := Mx(k, 1, 7, S(i, 1, k, F(i) * k - w[i]));
  pr(r); pr(c);

  r := Rc(5, F(2));
  pr(r); pr(c);

  r := Rc(4, S(i, 1, 3, F(i) + i));
  pr(r); pr(c);

  m := 10;
  r := S(i, 1, 5, 3 * i + Inc(m, i) * 2);
  pr(r); pr(m);

  i := 3;
  Swap(i, w[i]);
  pr(i);
  for t := 1 step 1 until 8 do pr(w[t]);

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
| [C_spec_full-s01](attempts/C_spec_full-s01.md) | correct | ok | 122 lines, 9 procedures | borrowed from other languages: `print`/`writeln` calls |  |
| [C_spec_full-s02](attempts/C_spec_full-s02.md) | correct | ok | 127 lines, 9 procedures | none found by the automatic checks |  |
| [C_spec_full-s03](attempts/C_spec_full-s03.md) | correct | ok | 118 lines, 9 procedures | none found by the automatic checks |  |
