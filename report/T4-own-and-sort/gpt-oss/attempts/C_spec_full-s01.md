# T4 own + sort · gpt-oss:latest · C_spec_full · sample 1

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_spec_full.txt) · [Model's reasoning](C_spec_full-s01.reasoning.md) · [Program files](C_spec_full-s01/)

**Result:** rejected by MARST · time 18.0 min · 27,184 output tokens · done_reason stop

Condition C: full Revised Report + notes. Run `pilot1`, seed 1017.

## Answer: rejected by MARST

**Quick review.** *What it is:* 66 lines, 4 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* 6 MARST errors; procedure heading: formal parameters, `value` part and specifications do not agree (`prog.alg:4: error: identifier 'random' missing from formal parameter list`).

File: [answer.alg](C_spec_full-s01/answer.alg)

```algol
begin
  integer array a[1:20];

  procedure random (restart); value random; integer random; Boolean restart;
  begin
    own integer state;
    if restart then
      state := 1
    else
      state := (25173 * state + 13849) - 65536 * ((25173 * state + 13849) % 65536);
    random := state
  end;

  procedure before1 (x, y); value before1; Boolean before1; integer x, y;
  begin
    before1 := x < y
  end;

  procedure before2 (x, y); value before2; Boolean before2; integer x, y;
  begin
    integer xm, ym;
    xm := x - 100 * (x % 100);
    ym := y - 100 * (y % 100);
    if xm < ym then
      before2 := true
    else
      if xm > ym then
        before2 := false
      else
        before2 := x > y
  end;

  procedure sort (a, n, before); value sort; integer array a; integer n; Boolean procedure before;
  begin
    integer i, j, temp;
    for i := 1 step 1 until n-1 do
      for j := 1 step 1 until n-i do
        if before(a[j+1], a[j]) then
          begin
            temp := a[j];
            a[j] := a[j+1];
            a[j+1] := temp
          end
  end;

  integer i;

  random(true);
  for i := 1 step 1 until 20 do
    a[i] := random(false);

  sort(a, 20, before1);
  for i := 1 step 1 until 20 do
    begin
      outinteger(1, a[i]);
      outstring(1, "\n")
    end;

  sort(a, 20, before2);
  for i := 1 step 1 until 20 do
    begin
      outinteger(1, a[i]);
      outstring(1, "\n")
    end;
end
```

MARST messages:

```
prog.alg:4: error: identifier 'random' missing from formal parameter list
prog.alg:14: error: identifier 'before1' missing from formal parameter list
prog.alg:19: error: identifier 'before2' missing from formal parameter list
prog.alg:33: error: identifier 'sort' missing from formal parameter list
prog.alg:35: error: formal parameter 'sort' not specified
prog.alg:35: error: specification part of procedure 'sort' incomplete
prog.alg:65: warning: unlabelled dummy statement
prog.alg:65: error: 6 errors detected on the first pass; translation terminated
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
```algol
begin
  integer array a[1:20];

  procedure random (restart); value random; integer random; Boolean restart;
  begin
    own integer state;
    if restart then
      state := 1
    else
      state := (25173 * state + 13849) - 65536 * ((25173 * state + 13849) % 65536);
    random := state
  end;

  procedure before1 (x, y); value before1; Boolean before1; integer x, y;
  begin
    before1 := x < y
  end;

  procedure before2 (x, y); value before2; Boolean before2; integer x, y;
  begin
    integer xm, ym;
    xm := x - 100 * (x % 100);
    ym := y - 100 * (y % 100);
    if xm < ym then
      before2 := true
    else
      if xm > ym then
        before2 := false
      else
        before2 := x > y
  end;

  procedure sort (a, n, before); value sort; integer array a; integer n; Boolean procedure before;
  begin
    integer i, j, temp;
    for i := 1 step 1 until n-1 do
      for j := 1 step 1 until n-i do
        if before(a[j+1], a[j]) then
          begin
            temp := a[j];
            a[j] := a[j+1];
            a[j+1] := temp
          end
  end;

  integer i;

  random(true);
  for i := 1 step 1 until 20 do
    a[i] := random(false);

  sort(a, 20, before1);
  for i := 1 step 1 until 20 do
    begin
      outinteger(1, a[i]);
      outstring(1, "\n")
    end;

  sort(a, 20, before2);
  for i := 1 step 1 until 20 do
    begin
      outinteger(1, a[i]);
      outstring(1, "\n")
    end;
end
```
````

</details>
