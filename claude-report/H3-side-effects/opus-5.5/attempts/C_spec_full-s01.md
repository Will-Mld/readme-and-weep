# H3 By-name side effects · Opus 5.5 · C_spec_full · sample 1

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_spec_full.txt) · [Reasoning summary](C_spec_full-s01.reasoning.md) · [Program files](C_spec_full-s01/)

**Result:** correct · time 24 s · 2,565 output tokens

Condition C: full Revised Report + notes. Batch `hard`.

## Answer: correct

**Quick review.** *What it is:* 135 lines, 9 procedures. *Main pitfalls:* none found by the automatic checks.

File: [answer.alg](C_spec_full-s01/answer.alg)

```algol
begin
  integer c, i, j, k, m, v, r;
  integer array w[1:8];

  integer procedure mod(a, b);
    value a, b; integer a, b;
  begin
    integer q;
    q := a - (a % b) * b;
    if q < 0 then q := q + b;
    mod := q
  end mod;

  procedure show(n);
    value n; integer n;
  begin
    outinteger(1, n);
    outstring(1, "\n")
  end show;

  integer procedure F(x);
    value x; integer x;
  begin
    c := c + 1;
    F := x * c + 3
  end F;

  integer procedure S(d, lo, hi, e);
    value lo, hi; integer d, lo, hi, e;
  begin
    integer total;
    total := 0;
    d := lo;
  loop:
    if d <= hi then
    begin
      total := total + e;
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
    integer q;
    d := init;
    for q := 1 step 1 until n do d := e;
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

  c := 0; j := 0; k := 0; m := 0; v := 0;
  for i := 1 step 1 until 8 do
    w[i] := mod(5 * i * i + 3 * i + 2, 11);
  i := 0;

  r := S(i, 1, 6, F(i) + w[i] * i);
  show(r);
  show(c);

  r := S(i, 1, 4, S(j, i, 5, F(j - i) * 2 - j));
  show(r);
  show(c);

  r := It(v, 3, 6, mod(7 * v - F(v) + 3 * v, 10007));
  show(r);
  show(c);

  r := Mx(k, 1, 7, S(i, 1, k, F(i) * k - w[i]));
  show(r);
  show(c);

  r := Rc(5, F(2));
  show(r);
  show(c);

  r := Rc(4, S(i, 1, 3, F(i) + i));
  show(r);
  show(c);

  m := 10;
  r := S(i, 1, 5, 3 * i + Inc(m, i) * 2);
  show(r);
  show(m);

  i := 3;
  Swap(i, w[i]);
  show(i);
  for j := 1 step 1 until 8 do show(w[j]);

  show(c)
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
  integer c, i, j, k, m, v, r;
  integer array w[1:8];

  integer procedure mod(a, b);
    value a, b; integer a, b;
  begin
    integer q;
    q := a - (a % b) * b;
    if q < 0 then q := q + b;
    mod := q
  end mod;

  procedure show(n);
    value n; integer n;
  begin
    outinteger(1, n);
    outstring(1, "\n")
  end show;

  integer procedure F(x);
    value x; integer x;
  begin
    c := c + 1;
    F := x * c + 3
  end F;

  integer procedure S(d, lo, hi, e);
    value lo, hi; integer d, lo, hi, e;
  begin
    integer total;
    total := 0;
    d := lo;
  loop:
    if d <= hi then
    begin
      total := total + e;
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
    integer q;
    d := init;
    for q := 1 step 1 until n do d := e;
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

  c := 0; j := 0; k := 0; m := 0; v := 0;
  for i := 1 step 1 until 8 do
    w[i] := mod(5 * i * i + 3 * i + 2, 11);
  i := 0;

  r := S(i, 1, 6, F(i) + w[i] * i);
  show(r);
  show(c);

  r := S(i, 1, 4, S(j, i, 5, F(j - i) * 2 - j));
  show(r);
  show(c);

  r := It(v, 3, 6, mod(7 * v - F(v) + 3 * v, 10007));
  show(r);
  show(c);

  r := Mx(k, 1, 7, S(i, 1, k, F(i) * k - w[i]));
  show(r);
  show(c);

  r := Rc(5, F(2));
  show(r);
  show(c);

  r := Rc(4, S(i, 1, 3, F(i) + i));
  show(r);
  show(c);

  m := 10;
  r := S(i, 1, 5, 3 * i + Inc(m, i) * 2);
  show(r);
  show(m);

  i := 3;
  Swap(i, w[i]);
  show(i);
  for j := 1 step 1 until 8 do show(w[j]);

  show(c)
end
```
````

</details>
