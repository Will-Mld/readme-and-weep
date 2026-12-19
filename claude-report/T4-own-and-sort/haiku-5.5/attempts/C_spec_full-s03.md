# T4 own + sort · Haiku 5.5 · C_spec_full · sample 3

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_spec_full.txt) · [Reasoning summary](C_spec_full-s03.reasoning.md) · [Program files](C_spec_full-s03/)

**Result:** wrong output · time 40 s · 8,828 output tokens

Condition C: full Revised Report + notes. Batch `haiku`.

## Answer: wrong output

**Quick review.** *What it is:* 55 lines, 4 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* printed 40 numbers, 21 of 40 right; first wrong: #21 is 3882, expected 30502.

File: [answer.alg](C_spec_full-s03/answer.alg)

```algol
begin
integer procedure random(restart); value restart; Boolean restart;
begin
  own integer state;
  integer t;
  if restart then
  begin state := 1; random := 1 end
  else
  begin
    t := 25173 * state + 13849;
    state := t - 65536 * (t % 65536);
    random := state
  end
end;

Boolean procedure byvalue(x, y); value x, y; integer x, y;
  byvalue := x < y;

Boolean procedure bymod(x, y); value x, y; integer x, y;
  bymod := (x % 100 < y % 100) | ((x % 100 = y % 100) & (x > y));

procedure sort(a, n, before); value n;
  integer array a; integer n; Boolean procedure before;
begin
  integer i, j, t;
  for i := 2 step 1 until n do
  begin
    t := a[i];
    j := i;
  Shift:
    if (if j > 1 then before(t, a[j - 1]) else false) then
    begin
      a[j] := a[j - 1];
      j := j - 1;
      goto Shift
    end;
    a[j] := t
  end
end;

integer array a[1:20];
integer i, k;

k := random(true);
for i := 1 step 1 until 20 do a[i] := random(false);

sort(a, 20, byvalue);
for i := 1 step 1 until 20 do
begin outinteger(1, a[i]); outstring(1, "\n") end;

sort(a, 20, bymod);
for i := 1 step 1 until 20 do
begin outinteger(1, a[i]); outstring(1, "\n") end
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
[... 40 lines in all, cut]
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
```algol
begin
integer procedure random(restart); value restart; Boolean restart;
begin
  own integer state;
  integer t;
  if restart then
  begin state := 1; random := 1 end
  else
  begin
    t := 25173 * state + 13849;
    state := t - 65536 * (t % 65536);
    random := state
  end
end;

Boolean procedure byvalue(x, y); value x, y; integer x, y;
  byvalue := x < y;

Boolean procedure bymod(x, y); value x, y; integer x, y;
  bymod := (x % 100 < y % 100) | ((x % 100 = y % 100) & (x > y));

procedure sort(a, n, before); value n;
  integer array a; integer n; Boolean procedure before;
begin
  integer i, j, t;
  for i := 2 step 1 until n do
  begin
    t := a[i];
    j := i;
  Shift:
    if (if j > 1 then before(t, a[j - 1]) else false) then
    begin
      a[j] := a[j - 1];
      j := j - 1;
      goto Shift
    end;
    a[j] := t
  end
end;

integer array a[1:20];
integer i, k;

k := random(true);
for i := 1 step 1 until 20 do a[i] := random(false);

sort(a, 20, byvalue);
for i := 1 step 1 until 20 do
begin outinteger(1, a[i]); outstring(1, "\n") end;

sort(a, 20, bymod);
for i := 1 step 1 until 20 do
begin outinteger(1, a[i]); outstring(1, "\n") end
end
```
````

</details>
