# T4 own + sort · Haiku 5.5 · C_spec_full · sample 1

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_spec_full.txt) · [Reasoning summary](C_spec_full-s01.reasoning.md) · [Program files](C_spec_full-s01/)

**Result:** correct · time 34 s · 6,601 output tokens

Condition C: full Revised Report + notes. Batch `haiku`.

## Answer: correct

**Quick review.** *What it is:* 68 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* none found by the automatic checks.

File: [answer.alg](C_spec_full-s01/answer.alg)

```algol
begin
  integer array a[1:20];
  integer i, r;

  integer procedure random(restart); value restart; Boolean restart;
  begin
    own integer state;
    integer v;
    if restart then
    begin
      state := 1;
      random := 1
    end
    else
    begin
      v := 25173 * state + 13849;
      state := v - 65536 * (v % 65536);
      random := state
    end
  end;

  integer procedure md(x); value x; integer x;
    md := x - 100 * (x % 100);

  Boolean procedure lessp(x, y); value x, y; integer x, y;
    lessp := x < y;

  Boolean procedure cmp2(x, y); value x, y; integer x, y;
    cmp2 := md(x) < md(y) | md(x) = md(y) & x > y;

  procedure sort(a, n, before); value n; integer array a; integer n; Boolean procedure before;
  begin
    integer i, j, t;
    for i := 2 step 1 until n do
    begin
      t := a[i];
      j := i;
    shift:
      if j > 1 then
        if before(t, a[j-1]) then
        begin
          a[j] := a[j-1];
          j := j - 1;
          goto shift
        end;
      a[j] := t
    end
  end;

  r := random(true);
  for i := 1 step 1 until 20 do
    a[i] := random(false);

  sort(a, 20, lessp);
  for i := 1 step 1 until 20 do
  begin
    outinteger(1, a[i]);
    outstring(1, "\n")
  end;

  sort(a, 20, cmp2);
  for i := 1 step 1 until 20 do
  begin
    outinteger(1, a[i]);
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
```algol
begin
  integer array a[1:20];
  integer i, r;

  integer procedure random(restart); value restart; Boolean restart;
  begin
    own integer state;
    integer v;
    if restart then
    begin
      state := 1;
      random := 1
    end
    else
    begin
      v := 25173 * state + 13849;
      state := v - 65536 * (v % 65536);
      random := state
    end
  end;

  integer procedure md(x); value x; integer x;
    md := x - 100 * (x % 100);

  Boolean procedure lessp(x, y); value x, y; integer x, y;
    lessp := x < y;

  Boolean procedure cmp2(x, y); value x, y; integer x, y;
    cmp2 := md(x) < md(y) | md(x) = md(y) & x > y;

  procedure sort(a, n, before); value n; integer array a; integer n; Boolean procedure before;
  begin
    integer i, j, t;
    for i := 2 step 1 until n do
    begin
      t := a[i];
      j := i;
    shift:
      if j > 1 then
        if before(t, a[j-1]) then
        begin
          a[j] := a[j-1];
          j := j - 1;
          goto shift
        end;
      a[j] := t
    end
  end;

  r := random(true);
  for i := 1 step 1 until 20 do
    a[i] := random(false);

  sort(a, 20, lessp);
  for i := 1 step 1 until 20 do
  begin
    outinteger(1, a[i]);
    outstring(1, "\n")
  end;

  sort(a, 20, cmp2);
  for i := 1 step 1 until 20 do
  begin
    outinteger(1, a[i]);
    outstring(1, "\n")
  end
end
```
````

</details>
