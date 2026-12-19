# T4 own + sort · Opus 5.5 · B_spec_noex · sample 1

[Back to the cell](../README.md) · [Exact prompt](../prompts/B_spec_noex.txt) · [Reasoning summary](B_spec_noex-s01.reasoning.md) · [Program files](B_spec_noex-s01/)

**Result:** correct · time 14 s · 1,347 output tokens

Condition B: Revised Report without its examples + notes. Batch `pilot`.

## Answer: correct

**Quick review.** *What it is:* 82 lines, 4 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* none found by the automatic checks.

File: [answer.alg](B_spec_noex-s01/answer.alg)

```algol
begin

  integer procedure random(restart);
    value restart;
    Boolean restart;
  begin
    own integer state;
    if restart then
      state := 1
    else
    begin
      state := 25173 * state + 13849;
      state := state - (state % 65536) * 65536
    end;
    random := state
  end;

  procedure sort(a, n, before);
    value n;
    integer n;
    integer array a;
    Boolean procedure before;
  begin
    integer i, j, key;
    for i := 2 step 1 until n do
    begin
      key := a[i];
      j := i - 1;
shift:
      if j >= 1 then
      begin
        if before(key, a[j]) then
        begin
          a[j + 1] := a[j];
          j := j - 1;
          go to shift
        end
      end;
      a[j + 1] := key
    end
  end;

  Boolean procedure less(x, y);
    value x, y;
    integer x, y;
  begin
    less := x < y
  end;

  Boolean procedure lessmod(x, y);
    value x, y;
    integer x, y;
  begin
    integer p, q;
    p := x - (x % 100) * 100;
    q := y - (y % 100) * 100;
    lessmod := p < q | (p = q & x > y)
  end;

  integer array v[1 : 20];
  integer k, first;

  first := random(true);
  for k := 1 step 1 until 20 do
    v[k] := random(false);

  sort(v, 20, less);
  for k := 1 step 1 until 20 do
  begin
    outinteger(1, v[k]);
    outstring(1, "\n")
  end;

  sort(v, 20, lessmod);
  for k := 1 step 1 until 20 do
  begin
    outinteger(1, v[k]);
    outstring(1, "\n")
  end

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
The program below has not been compiled or run. The largest intermediate value in `random` is 25173 × 65535 + 13849 = 1649726404, which fits in a 32-bit integer. The state is an `own` variable inside `random`, so it survives between calls.

```algol
begin

  integer procedure random(restart);
    value restart;
    Boolean restart;
  begin
    own integer state;
    if restart then
      state := 1
    else
    begin
      state := 25173 * state + 13849;
      state := state - (state % 65536) * 65536
    end;
    random := state
  end;

  procedure sort(a, n, before);
    value n;
    integer n;
    integer array a;
    Boolean procedure before;
  begin
    integer i, j, key;
    for i := 2 step 1 until n do
    begin
      key := a[i];
      j := i - 1;
shift:
      if j >= 1 then
      begin
        if before(key, a[j]) then
        begin
          a[j + 1] := a[j];
          j := j - 1;
          go to shift
        end
      end;
      a[j + 1] := key
    end
  end;

  Boolean procedure less(x, y);
    value x, y;
    integer x, y;
  begin
    less := x < y
  end;

  Boolean procedure lessmod(x, y);
    value x, y;
    integer x, y;
  begin
    integer p, q;
    p := x - (x % 100) * 100;
    q := y - (y % 100) * 100;
    lessmod := p < q | (p = q & x > y)
  end;

  integer array v[1 : 20];
  integer k, first;

  first := random(true);
  for k := 1 step 1 until 20 do
    v[k] := random(false);

  sort(v, 20, less);
  for k := 1 step 1 until 20 do
  begin
    outinteger(1, v[k]);
    outstring(1, "\n")
  end;

  sort(v, 20, lessmod);
  for k := 1 step 1 until 20 do
  begin
    outinteger(1, v[k]);
    outstring(1, "\n")
  end

end
```
````

</details>
