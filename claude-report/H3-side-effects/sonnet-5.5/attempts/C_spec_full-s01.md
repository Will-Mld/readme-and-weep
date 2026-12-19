# H3 By-name side effects · Sonnet 5.5 · C_spec_full · sample 1

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_spec_full.txt) · [Reasoning summary](C_spec_full-s01.reasoning.md) · [Program files](C_spec_full-s01/)

**Result:** correct · time 19 s · 2,436 output tokens

Condition C: full Revised Report + notes. Batch `hard-sonnet`.

## Answer: correct

**Quick review.** *What it is:* 122 lines, 9 procedures. *Main pitfalls:* borrowed from other languages: `print`/`writeln` calls.

File: [answer.alg](C_spec_full-s01/answer.alg)

```algol
begin
  integer c, i, j, k, m, v, t;
  integer array w[1:8];

  procedure print(a); value a; integer a;
  begin
    outinteger(1, a);
    outstring(1, "\n")
  end;

  integer procedure md(a, n); value a, n; integer a, n;
  begin
    integer r;
    r := a - (a % n) * n;
    if r < 0 then r := r + n;
    md := r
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
      go to L
    end;
    S := total
  end;

  integer procedure Mx(d, lo, hi, e); value lo, hi; integer d, lo, hi, e;
  begin
    integer best, cur;
    d := lo;
    best := e;
  L:
    d := d + 1;
    if d <= hi then
    begin
      cur := e;
      if cur > best then best := cur;
      go to L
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
    integer t;
    t := x;
    x := y;
    y := t
  end;

  c := 0;
  i := 0;
  j := 0;
  k := 0;
  m := 0;
  v := 0;
  for t := 1 step 1 until 8 do
    w[t] := md(5 * t * t + 3 * t + 2, 11);

  print(S(i, 1, 6, F(i) + w[i] * i));
  print(c);

  print(S(i, 1, 4, S(j, i, 5, F(j - i) * 2 - j)));
  print(c);

  print(It(v, 3, 6, md(7 * v - F(v) + 3 * v, 10007)));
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
  for t := 1 step 1 until 8 do print(w[t]);

  print(c)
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
  integer c, i, j, k, m, v, t;
  integer array w[1:8];

  procedure print(a); value a; integer a;
  begin
    outinteger(1, a);
    outstring(1, "\n")
  end;

  integer procedure md(a, n); value a, n; integer a, n;
  begin
    integer r;
    r := a - (a % n) * n;
    if r < 0 then r := r + n;
    md := r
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
      go to L
    end;
    S := total
  end;

  integer procedure Mx(d, lo, hi, e); value lo, hi; integer d, lo, hi, e;
  begin
    integer best, cur;
    d := lo;
    best := e;
  L:
    d := d + 1;
    if d <= hi then
    begin
      cur := e;
      if cur > best then best := cur;
      go to L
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
    integer t;
    t := x;
    x := y;
    y := t
  end;

  c := 0;
  i := 0;
  j := 0;
  k := 0;
  m := 0;
  v := 0;
  for t := 1 step 1 until 8 do
    w[t] := md(5 * t * t + 3 * t + 2, 11);

  print(S(i, 1, 6, F(i) + w[i] * i));
  print(c);

  print(S(i, 1, 4, S(j, i, 5, F(j - i) * 2 - j)));
  print(c);

  print(It(v, 3, 6, md(7 * v - F(v) + 3 * v, 10007)));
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
  for t := 1 step 1 until 8 do print(w[t]);

  print(c)
end
```
````

</details>
