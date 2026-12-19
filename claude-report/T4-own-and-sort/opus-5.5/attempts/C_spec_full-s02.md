# T4 own + sort · Opus 5.5 · C_spec_full · sample 2

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_spec_full.txt) · [Reasoning summary](C_spec_full-s02.reasoning.md) · [Program files](C_spec_full-s02/)

**Result:** correct · time 15 s · 1,419 output tokens

Condition C: full Revised Report + notes. Batch `pilot`.

## Answer: correct

**Quick review.** *What it is:* 81 lines, 6 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* borrowed from other languages: `print`/`writeln` calls.

File: [answer.alg](C_spec_full-s02/answer.alg)

```algol
begin
  integer array v[1:20];
  integer i, dummy;

  integer procedure random(restart);
    value restart; Boolean restart;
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

  integer procedure mod100(x);
    value x; integer x;
    mod100 := x - (x % 100) * 100;

  Boolean procedure less(x, y);
    value x, y; integer x, y;
    less := x < y;

  Boolean procedure bylasttwo(x, y);
    value x, y; integer x, y;
  begin
    integer p, q;
    p := mod100(x);
    q := mod100(y);
    bylasttwo := (p < q) | ((p = q) & (x > y))
  end bylasttwo;

  procedure sort(a, n, before);
    value n;
    integer array a; integer n; Boolean procedure before;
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
  end sort;

  procedure print(a, n);
    value n;
    integer array a; integer n;
  begin
    integer k;
    for k := 1 step 1 until n do
    begin
      outinteger(1, a[k]);
      outstring(1, "\n")
    end
  end print;

  dummy := random(true);
  for i := 1 step 1 until 20 do
    v[i] := random(false);

  sort(v, 20, less);
  print(v, 20);
  sort(v, 20, bylasttwo);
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
This program has not been compiled or run. The largest intermediate value in `random`, 25173 × 65535 + 13849, is about 1.65 × 10⁹, so it fits in a 32-bit integer. `outinteger` writes a space after each number, so every output line ends with a trailing space.

```algol
begin
  integer array v[1:20];
  integer i, dummy;

  integer procedure random(restart);
    value restart; Boolean restart;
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

  integer procedure mod100(x);
    value x; integer x;
    mod100 := x - (x % 100) * 100;

  Boolean procedure less(x, y);
    value x, y; integer x, y;
    less := x < y;

  Boolean procedure bylasttwo(x, y);
    value x, y; integer x, y;
  begin
    integer p, q;
    p := mod100(x);
    q := mod100(y);
    bylasttwo := (p < q) | ((p = q) & (x > y))
  end bylasttwo;

  procedure sort(a, n, before);
    value n;
    integer array a; integer n; Boolean procedure before;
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
  end sort;

  procedure print(a, n);
    value n;
    integer array a; integer n;
  begin
    integer k;
    for k := 1 step 1 until n do
    begin
      outinteger(1, a[k]);
      outstring(1, "\n")
    end
  end print;

  dummy := random(true);
  for i := 1 step 1 until 20 do
    v[i] := random(false);

  sort(v, 20, less);
  print(v, 20);
  sort(v, 20, bylasttwo);
  print(v, 20)
end
```
````

</details>
