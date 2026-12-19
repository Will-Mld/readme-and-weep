# H3 By-name side effects × Opus 5.5

[Report](../../README.md) · [Task](../README.md) · [Model](../../models/opus-5.5.md) · [Log](log.txt) · [Prompts](prompts/)

**All correct** (C 5/5)

## Results per condition

| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |
|---|---|---|---|---|---|---|
| C `C_spec_full` | full Revised Report + notes | 5/5 |  | – | 23 s | [C_spec_full.txt](prompts/C_spec_full.txt) |

## Best program

From [C_spec_full-s02](attempts/C_spec_full-s02.md): correct (the first correct program by the original report's ranking: least help, fewest tool calls, shortest). File: [best.alg](best.alg)

*What it is:* 128 lines, 9 procedures.

*Automatic checks:* borrowed from other languages: `print`/`writeln` calls.

```algol
begin
  integer c, i, j, k, m, v, q;
  integer array w[1:8];

  integer procedure modulo(a, b);
    value a, b; integer a, b;
  begin
    integer r;
    r := a - (a % b) * b;
    if r < 0 then r := r + b;
    modulo := r
  end modulo;

  procedure print(n);
    value n; integer n;
  begin
    outinteger(1, n);
    outstring(1, "\n")
  end print;

  integer procedure F(x);
    value x; integer x;
  begin
    c := c + 1;
    F := x * c + 3
  end F;

  integer procedure S(d, lo, hi, e);
    value lo, hi; integer d, lo, hi, e;
  begin
    integer total, t;
    total := 0;
    d := lo;
  loop:
    if d <= hi then
    begin
      t := e;
      total := total + t;
      d := d + 1;
      goto loop
    end;
    S := total
  end S;

  integer procedure Mx(d, lo, hi, e);
    value lo, hi; integer d, lo, hi, e;
  begin
    integer best, t;
    d := lo;
    best := e;
    d := d + 1;
  loop:
    if d <= hi then
    begin
      t := e;
      if t > best then best := t;
      d := d + 1;
      goto loop
    end;
    Mx := best
  end Mx;

  integer procedure It(d, init, n, e);
    value init, n; integer d, init, n, e;
  begin
    integer p;
    d := init;
    for p := 1 step 1 until n do d := e;
    It := d
  end It;

  integer procedure Inc(x, s);
    value s; integer x, s;
  begin
    x := x + s;
    Inc := x
  end Inc;

  integer procedure Rc(n, x);
    value n; integer n, x;
  begin
    if n = 0 then Rc := x + x
    else Rc := Rc(n - 1, 3 * x - n)
  end Rc;

  procedure Swap(x, y);
    integer x, y;
  begin
    integer t;
    t := x;
    x := y;
    y := t
  end Swap;

  c := 0; i := 0; j := 0; k := 0; m := 0; v := 0;
  for q := 1 step 1 until 8 do
    w[q] := modulo(5 * q * q + 3 * q + 2, 11);

  print(S(i, 1, 6, F(i) + w[i] * i));
  print(c);

  print(S(i, 1, 4, S(j, i, 5, F(j - i) * 2 - j)));
  print(c);

  print(It(v, 3, 6, modulo(7 * v - F(v) + 3 * v, 10007)));
  print(c);

  print(Mx(k, 1, 7, S(i, 1, k, F(i) * k - w[i])));
  print(c);

  print(Rc(5, F(2)));
  print(c);

  print(Rc(4, S(i, 1, 3, F(i) + i)));
  print(c);

  m := 10;
  print(S(i, 1, 5, 3 * i + Inc(m, i) * 2));
  print(m);

  i := 3;
  Swap(i, w[i]);
  print(i);
  for q := 1 step 1 until 8 do print(w[q]);

  print(c)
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
| [C_spec_full-s01](attempts/C_spec_full-s01.md) | correct | ok | 135 lines, 9 procedures | none found by the automatic checks |  |
| [C_spec_full-s02](attempts/C_spec_full-s02.md) | correct | ok | 128 lines, 9 procedures | borrowed from other languages: `print`/`writeln` calls |  |
| [C_spec_full-s03](attempts/C_spec_full-s03.md) | correct | ok | 130 lines, 9 procedures | none found by the automatic checks |  |
| [C_spec_full-s04](attempts/C_spec_full-s04.md) | correct | ok | 134 lines, 9 procedures | borrowed from other languages: `print`/`writeln` calls |  |
| [C_spec_full-s05](attempts/C_spec_full-s05.md) | correct | ok | 128 lines, 9 procedures | borrowed from other languages: `print`/`writeln` calls |  |
