# T4 own + sort · Opus 5.5 · C_spec_full · sample 1

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_spec_full.txt) · [Reasoning summary](C_spec_full-s01.reasoning.md) · [Program files](C_spec_full-s01/)

**Result:** correct · time 14 s · 1,275 output tokens

Condition C: full Revised Report + notes. Batch `pilot`.

## Answer: correct

**Quick review.** *What it is:* 89 lines, 6 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* borrowed from other languages: `print`/`writeln` calls.

File: [answer.alg](C_spec_full-s01/answer.alg)

```algol
begin
  integer array v[1:20];
  integer i, first;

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
  end;

  integer procedure mod(x, m);
    value x, m;
    integer x, m;
    mod := x - (x % m) * m;

  Boolean procedure less(x, y);
    value x, y;
    integer x, y;
    less := x < y;

  Boolean procedure lastdigits(x, y);
    value x, y;
    integer x, y;
  begin
    integer p, q;
    p := mod(x, 100);
    q := mod(y, 100);
    lastdigits := (p < q) | ((p = q) & (x > y))
  end;

  procedure sort(a, n, before);
    value n;
    integer array a;
    integer n;
    Boolean procedure before;
  begin
    integer k, j, key;
    for k := 2 step 1 until n do
    begin
      key := a[k];
      j := k - 1;
      shift:
      if j >= 1 then
      begin
        if before(key, a[j]) then
        begin
          a[j + 1] := a[j];
          j := j - 1;
          goto shift
        end
      end;
      a[j + 1] := key
    end
  end;

  procedure print(a, n);
    value n;
    integer array a;
    integer n;
  begin
    integer k;
    for k := 1 step 1 until n do
    begin
      outinteger(1, a[k]);
      outstring(1, "\n")
    end
  end;

  first := random(true);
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
```algol
begin
  integer array v[1:20];
  integer i, first;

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
  end;

  integer procedure mod(x, m);
    value x, m;
    integer x, m;
    mod := x - (x % m) * m;

  Boolean procedure less(x, y);
    value x, y;
    integer x, y;
    less := x < y;

  Boolean procedure lastdigits(x, y);
    value x, y;
    integer x, y;
  begin
    integer p, q;
    p := mod(x, 100);
    q := mod(y, 100);
    lastdigits := (p < q) | ((p = q) & (x > y))
  end;

  procedure sort(a, n, before);
    value n;
    integer array a;
    integer n;
    Boolean procedure before;
  begin
    integer k, j, key;
    for k := 2 step 1 until n do
    begin
      key := a[k];
      j := k - 1;
      shift:
      if j >= 1 then
      begin
        if before(key, a[j]) then
        begin
          a[j + 1] := a[j];
          j := j - 1;
          goto shift
        end
      end;
      a[j + 1] := key
    end
  end;

  procedure print(a, n);
    value n;
    integer array a;
    integer n;
  begin
    integer k;
    for k := 1 step 1 until n do
    begin
      outinteger(1, a[k]);
      outstring(1, "\n")
    end
  end;

  first := random(true);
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
