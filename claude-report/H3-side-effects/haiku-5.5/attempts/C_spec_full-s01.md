# H3 By-name side effects · Haiku 5.5 · C_spec_full · sample 1

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_spec_full.txt) · [Reasoning summary](C_spec_full-s01.reasoning.md) · [Program files](C_spec_full-s01/)

**Result:** rejected by the translator · time 64 s · 13,642 output tokens

Condition C: full Revised Report + notes. Batch `hard-haiku`.

## Answer: rejected by the translator

**Quick review.** *What it is:* 125 lines, 8 procedures. *Main pitfalls:* 48 MARST errors; the text does not start with `begin` (a `program` header, a title or prose before it) (`prog.alg:52: error: invalid start of program or precompiled procedure`); syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:30: error: invalid use of delimiter 'while'`); identifiers used without a declaration in scope (`prog.alg:124: error: identifier 'total' not declared (see line 35)`); borrowed from other languages: a `while` statement (ALGOL 60 only has `for … while …`).

File: [answer.alg](C_spec_full-s01/answer.alg)

```algol
begin
  integer c, i, j, k, m, v, p;
  integer array w[1:8];

  integer procedure md(x, modu);
    value x, modu;
    integer x, modu;
  begin
    integer r;
    r := x - (x % modu) * modu;
    if r < 0 then r := r + modu;
    md := r
  end;

  integer procedure F(x);
    value x;
    integer x;
  begin
    c := c + 1;
    F := x * c + 3
  end;

  integer procedure S(d, lo, hi, e);
    value lo, hi;
    integer d, lo, hi, e;
  begin
    integer total;
    total := 0;
    d := lo;
    while d <= hi do
    begin
      total := total + e;
      d := d + 1
    end;
    S := total
  end;

  integer procedure Mx(d, lo, hi, e);
    value lo, hi;
    integer d, lo, hi, e;
  begin
    integer best, t;
    d := lo;
    best := e;
    d := lo + 1;
    while d <= hi do
    begin
      t := e;
      if t > best then best := t;
      d := d + 1
    end;
    Mx := best
  end;

  integer procedure It(d, init, n, e);
    value init, n;
    integer d, init, n, e;
  begin
    integer q;
    d := init;
    for q := 1 step 1 until n do d := e;
    It := d
  end;

  integer procedure Inc(x, s);
    value s;
    integer x, s;
  begin
    x := x + s;
    Inc := x
  end;

  integer procedure Rc(n, x);
    value n;
    integer n, x;
  begin
    if n = 0 then Rc := x + x
    else Rc := Rc(n - 1, 3 * x - n)
  end;

  procedure Swap(x, y);
    integer x, y;
  begin
    integer tmp;
    tmp := x;
    x := y;
    y := tmp
  end;

  c := 0; i := 0; j := 0; k := 0; m := 0; v := 0;
  for p := 1 step 1 until 8 do w[p] := md(5 * p * p + 3 * p + 2, 11);

  outinteger(1, S(i, 1, 6, F(i) + w[i] * i)); outstring(1, "\n");
  outinteger(1, c); outstring(1, "\n");

  outinteger(1, S(i, 1, 4, S(j, i, 5, F(j - i) * 2 - j))); outstring(1, "\n");
  outinteger(1, c); outstring(1, "\n");

  outinteger(1, It(v, 3, 6, md(7 * v - F(v) + 3 * v, 10007))); outstring(1, "\n");
  outinteger(1, c); outstring(1, "\n");

  outinteger(1, Mx(k, 1, 7, S(i, 1, k, F(i) * k - w[i]))); outstring(1, "\n");
  outinteger(1, c); outstring(1, "\n");

  outinteger(1, Rc(5, F(2))); outstring(1, "\n");
  outinteger(1, c); outstring(1, "\n");

  outinteger(1, Rc(4, S(i, 1, 3, F(i) + i))); outstring(1, "\n");
  outinteger(1, c); outstring(1, "\n");

  m := 10;
  outinteger(1, S(i, 1, 5, 3 * i + Inc(m, i) * 2)); outstring(1, "\n");
  outinteger(1, m); outstring(1, "\n");

  i := 3;
  Swap(i, w[i]);
  outinteger(1, i); outstring(1, "\n");
  for p := 1 step 1 until 8 do
  begin
    outinteger(1, w[p]); outstring(1, "\n")
  end;

  outinteger(1, c); outstring(1, "\n")
end
```

MARST messages:

```
prog.alg:30: error: invalid use of delimiter 'while'
prog.alg:38: warning: semicolon found after program
prog.alg:46: error: invalid use of delimiter 'while'
prog.alg:52: error: invalid start of program or precompiled procedure
prog.alg:90: error: invalid start of program or precompiled procedure
prog.alg:90: error: invalid start of program or precompiled procedure
prog.alg:90: error: invalid start of program or precompiled procedure
prog.alg:90: error: invalid start of program or precompiled procedure
prog.alg:90: error: invalid start of program or precompiled procedure
prog.alg:90: error: invalid start of program or precompiled procedure
prog.alg:91: error: invalid start of program or precompiled procedure
prog.alg:93: error: invalid start of program or precompiled procedure
prog.alg:93: error: invalid start of program or precompiled procedure
prog.alg:94: error: invalid start of program or precompiled procedure
prog.alg:94: error: invalid start of program or precompiled procedure
prog.alg:96: error: invalid start of program or precompiled procedure
prog.alg:96: error: invalid start of program or precompiled procedure
prog.alg:97: error: invalid start of program or precompiled procedure
prog.alg:97: error: invalid start of program or precompiled procedure
prog.alg:99: error: invalid start of program or precompiled procedure
prog.alg:99: error: invalid start of program or precompiled procedure
prog.alg:100: error: invalid start of program or precompiled procedure
prog.alg:100: error: invalid start of program or precompiled procedure
prog.alg:102: error: invalid start of program or precompiled procedure
prog.alg:102: error: invalid start of program or precompiled procedure
[... 50 lines in all, cut]
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
```algol
begin
  integer c, i, j, k, m, v, p;
  integer array w[1:8];

  integer procedure md(x, modu);
    value x, modu;
    integer x, modu;
  begin
    integer r;
    r := x - (x % modu) * modu;
    if r < 0 then r := r + modu;
    md := r
  end;

  integer procedure F(x);
    value x;
    integer x;
  begin
    c := c + 1;
    F := x * c + 3
  end;

  integer procedure S(d, lo, hi, e);
    value lo, hi;
    integer d, lo, hi, e;
  begin
    integer total;
    total := 0;
    d := lo;
    while d <= hi do
    begin
      total := total + e;
      d := d + 1
    end;
    S := total
  end;

  integer procedure Mx(d, lo, hi, e);
    value lo, hi;
    integer d, lo, hi, e;
  begin
    integer best, t;
    d := lo;
    best := e;
    d := lo + 1;
    while d <= hi do
    begin
      t := e;
      if t > best then best := t;
      d := d + 1
    end;
    Mx := best
  end;

  integer procedure It(d, init, n, e);
    value init, n;
    integer d, init, n, e;
  begin
    integer q;
    d := init;
    for q := 1 step 1 until n do d := e;
    It := d
  end;

  integer procedure Inc(x, s);
    value s;
    integer x, s;
  begin
    x := x + s;
    Inc := x
  end;

  integer procedure Rc(n, x);
    value n;
    integer n, x;
  begin
    if n = 0 then Rc := x + x
    else Rc := Rc(n - 1, 3 * x - n)
  end;

  procedure Swap(x, y);
    integer x, y;
  begin
    integer tmp;
    tmp := x;
    x := y;
    y := tmp
  end;

  c := 0; i := 0; j := 0; k := 0; m := 0; v := 0;
  for p := 1 step 1 until 8 do w[p] := md(5 * p * p + 3 * p + 2, 11);

  outinteger(1, S(i, 1, 6, F(i) + w[i] * i)); outstring(1, "\n");
  outinteger(1, c); outstring(1, "\n");

  outinteger(1, S(i, 1, 4, S(j, i, 5, F(j - i) * 2 - j))); outstring(1, "\n");
  outinteger(1, c); outstring(1, "\n");

  outinteger(1, It(v, 3, 6, md(7 * v - F(v) + 3 * v, 10007))); outstring(1, "\n");
  outinteger(1, c); outstring(1, "\n");

  outinteger(1, Mx(k, 1, 7, S(i, 1, k, F(i) * k - w[i]))); outstring(1, "\n");
  outinteger(1, c); outstring(1, "\n");

  outinteger(1, Rc(5, F(2))); outstring(1, "\n");
  outinteger(1, c); outstring(1, "\n");

  outinteger(1, Rc(4, S(i, 1, 3, F(i) + i))); outstring(1, "\n");
  outinteger(1, c); outstring(1, "\n");

  m := 10;
  outinteger(1, S(i, 1, 5, 3 * i + Inc(m, i) * 2)); outstring(1, "\n");
  outinteger(1, m); outstring(1, "\n");

  i := 3;
  Swap(i, w[i]);
  outinteger(1, i); outstring(1, "\n");
  for p := 1 step 1 until 8 do
  begin
    outinteger(1, w[p]); outstring(1, "\n")
  end;

  outinteger(1, c); outstring(1, "\n")
end
```
````

</details>
