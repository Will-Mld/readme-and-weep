# T4 own + sort · Opus 5.5 · D_feedback · sample 2

[Back to the cell](../README.md) · [Exact prompt](../prompts/D_feedback.txt) · [Reasoning summary](D_feedback-s02.reasoning.md) · [Program files](D_feedback-s02/)

**Result:** correct · time 12 s · 1,238 output tokens

Condition D: as C, plus up to 3 repair rounds that show the compiler/runtime messages. Batch `pilot`.

## Answer: correct

**Quick review.** *What it is:* 85 lines, 6 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* borrowed from other languages: `print`/`writeln` calls.

File: [answer.alg](D_feedback-s02/answer.alg)

```algol
begin
  integer array v[1:20];
  integer i, dummy;

  integer procedure random(restart);
    value restart;
    Boolean restart;
  begin
    own integer state;
    integer t;
    if restart then
      state := 1
    else
    begin
      t := 25173 * state + 13849;
      state := t - (t % 65536) * 65536
    end;
    random := state
  end random;

  integer procedure mod(x, m);
    value x, m;
    integer x, m;
  begin
    mod := x - (x % m) * m
  end mod;

  Boolean procedure less(x, y);
    value x, y;
    integer x, y;
  begin
    less := x < y
  end less;

  Boolean procedure lastdigits(x, y);
    value x, y;
    integer x, y;
  begin
    integer p, q;
    p := mod(x, 100);
    q := mod(y, 100);
    lastdigits := (p < q) | ((p = q) & (x > y))
  end lastdigits;

  procedure sort(a, n, before);
    value n;
    integer array a;
    integer n;
    Boolean procedure before;
  begin
    integer i, j, t;
    for i := 1 step 1 until n - 1 do
      for j := i + 1 step 1 until n do
        if before(a[j], a[i]) then
        begin
          t := a[i];
          a[i] := a[j];
          a[j] := t
        end
  end sort;

  procedure print(a, n);
    value n;
    integer array a;
    integer n;
  begin
    integer i;
    for i := 1 step 1 until n do
    begin
      outinteger(1, a[i]);
      outstring(1, "\n")
    end
  end print;

  dummy := random(true);
  for i := 1 step 1 until 20 do
    v[i] := random(false);

  sort(v, 20, less);
  print(v, 20);

  sort(v, 20, lastdigits);
  print(v, 20)
end
```

Program output:

```
3882 
8573 
14513 
16421 
19417 
20196 
20919 
21259 
26076 
30502 
32824 
35284 
36303 
39022 
44130 
45005 
51934 
61087 
63139 
65216 
30502 
36303 
45005 
14513 
65216 
19417 
20919 
16421 
39022 
32824 
[... 40 lines in all, cut]
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
This program was not compiled or run here. The sort is a simple exchange sort, and the random state is an `own integer` declared inside `random`. The largest intermediate value, 25173 * 65535 + 13849, fits in a 32-bit integer.

```algol
begin
  integer array v[1:20];
  integer i, dummy;

  integer procedure random(restart);
    value restart;
    Boolean restart;
  begin
    own integer state;
    integer t;
    if restart then
      state := 1
    else
    begin
      t := 25173 * state + 13849;
      state := t - (t % 65536) * 65536
    end;
    random := state
  end random;

  integer procedure mod(x, m);
    value x, m;
    integer x, m;
  begin
    mod := x - (x % m) * m
  end mod;

  Boolean procedure less(x, y);
    value x, y;
    integer x, y;
  begin
    less := x < y
  end less;

  Boolean procedure lastdigits(x, y);
    value x, y;
    integer x, y;
  begin
    integer p, q;
    p := mod(x, 100);
    q := mod(y, 100);
    lastdigits := (p < q) | ((p = q) & (x > y))
  end lastdigits;

  procedure sort(a, n, before);
    value n;
    integer array a;
    integer n;
    Boolean procedure before;
  begin
    integer i, j, t;
    for i := 1 step 1 until n - 1 do
      for j := i + 1 step 1 until n do
        if before(a[j], a[i]) then
        begin
          t := a[i];
          a[i] := a[j];
          a[j] := t
        end
  end sort;

  procedure print(a, n);
    value n;
    integer array a;
    integer n;
  begin
    integer i;
    for i := 1 step 1 until n do
    begin
      outinteger(1, a[i]);
      outstring(1, "\n")
    end
  end print;

  dummy := random(true);
  for i := 1 step 1 until 20 do
    v[i] := random(false);

  sort(v, 20, less);
  print(v, 20);

  sort(v, 20, lastdigits);
  print(v, 20)
end
```
````

</details>
