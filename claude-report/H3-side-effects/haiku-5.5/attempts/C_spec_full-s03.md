# H3 By-name side effects · Haiku 5.5 · C_spec_full · sample 3

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_spec_full.txt) · [Reasoning summary](C_spec_full-s03.reasoning.md) · [Program files](C_spec_full-s03/)

**Result:** correct · time 85 s · 19,186 output tokens

Condition C: full Revised Report + notes. Batch `hard-haiku`.

## Answer: correct

**Quick review.** *What it is:* 118 lines, 9 procedures. *Main pitfalls:* none found by the automatic checks.

File: [answer.alg](C_spec_full-s03/answer.alg)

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

Program output:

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


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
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

I could not compile or run this program, so the output is unverified. The program uses `%` for integer division, since the ALGOL 60 report has no `mod` operator. The helper `md` builds the non-negative modulus from it.
````

</details>
