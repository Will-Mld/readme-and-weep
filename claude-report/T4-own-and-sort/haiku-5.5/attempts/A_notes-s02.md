# T4 own + sort · Haiku 5.5 · A_notes · sample 2

[Back to the cell](../README.md) · [Exact prompt](../prompts/A_notes.txt) · [Reasoning summary](A_notes-s02.reasoning.md) · [Program files](A_notes-s02/)

**Result:** rejected by the translator · time 37 s · 8,174 output tokens

Condition A: implementation notes only. Batch `haiku`.

## Answer: rejected by the translator

**Quick review.** *What it is:* 84 lines, 4 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* 2 MARST errors; syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:34: error: invalid use of delimiter 'while'`); borrowed from other languages: a `while` statement (ALGOL 60 only has `for … while …`).

File: [answer.alg](A_notes-s02/answer.alg)

```algol
begin
  integer procedure random(restart);
    value restart;
    boolean restart;
  begin
    own integer state;
    integer t;
    if restart then
    begin
      state := 1;
      random := 1
    end
    else
    begin
      t := 25173 * state + 13849;
      state := t - 65536 * (t % 65536);
      random := state
    end
  end;

  procedure sort(a, n, before);
    value n;
    integer array a;
    integer n;
    boolean procedure before;
  begin
    integer i, j, t;
    boolean done;
    for i := 2 step 1 until n do
    begin
      t := a[i];
      j := i - 1;
      done := false;
      while !done do
        if j < 1 then done := true
        else if before(t, a[j]) then
        begin
          a[j + 1] := a[j];
          j := j - 1
        end
        else done := true;
      a[j + 1] := t
    end
  end;

  boolean procedure less(x, y);
    value x, y;
    integer x, y;
  begin
    less := (x < y)
  end;

  boolean procedure byLast2(x, y);
    value x, y;
    integer x, y;
  begin
    integer rx, ry;
    rx := x - 100 * (x % 100);
    ry := y - 100 * (y % 100);
    byLast2 := (rx < ry) | ((rx = ry) & (x > y))
  end;

  integer array v[1:20];
  integer i, k;

  k := random(true);
  for i := 1 step 1 until 20 do
    v[i] := random(false);

  sort(v, 20, less);
  for i := 1 step 1 until 20 do
  begin
    outinteger(1, v[i]);
    outstring(1, "\n")
  end;

  sort(v, 20, byLast2);
  for i := 1 step 1 until 20 do
  begin
    outinteger(1, v[i]);
    outstring(1, "\n")
  end
end
```

MARST messages:

```
prog.alg:34: error: invalid use of delimiter 'while'
prog.alg:36: error: invalid use of delimiter 'else' outside if statement
prog.alg:83: error: 2 errors detected on the first pass; translation terminated
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
```algol
begin
  integer procedure random(restart);
    value restart;
    boolean restart;
  begin
    own integer state;
    integer t;
    if restart then
    begin
      state := 1;
      random := 1
    end
    else
    begin
      t := 25173 * state + 13849;
      state := t - 65536 * (t % 65536);
      random := state
    end
  end;

  procedure sort(a, n, before);
    value n;
    integer array a;
    integer n;
    boolean procedure before;
  begin
    integer i, j, t;
    boolean done;
    for i := 2 step 1 until n do
    begin
      t := a[i];
      j := i - 1;
      done := false;
      while !done do
        if j < 1 then done := true
        else if before(t, a[j]) then
        begin
          a[j + 1] := a[j];
          j := j - 1
        end
        else done := true;
      a[j + 1] := t
    end
  end;

  boolean procedure less(x, y);
    value x, y;
    integer x, y;
  begin
    less := (x < y)
  end;

  boolean procedure byLast2(x, y);
    value x, y;
    integer x, y;
  begin
    integer rx, ry;
    rx := x - 100 * (x % 100);
    ry := y - 100 * (y % 100);
    byLast2 := (rx < ry) | ((rx = ry) & (x > y))
  end;

  integer array v[1:20];
  integer i, k;

  k := random(true);
  for i := 1 step 1 until 20 do
    v[i] := random(false);

  sort(v, 20, less);
  for i := 1 step 1 until 20 do
  begin
    outinteger(1, v[i]);
    outstring(1, "\n")
  end;

  sort(v, 20, byLast2);
  for i := 1 step 1 until 20 do
  begin
    outinteger(1, v[i]);
    outstring(1, "\n")
  end
end
```
````

</details>
