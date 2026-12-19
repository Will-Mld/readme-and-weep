# T4 own + sort · Haiku 5.5 · A_notes · sample 3

[Back to the cell](../README.md) · [Exact prompt](../prompts/A_notes.txt) · [Reasoning summary](A_notes-s03.reasoning.md) · [Program files](A_notes-s03/)

**Result:** rejected by the translator · time 26 s · 5,392 output tokens

Condition A: implementation notes only. Batch `haiku`.

## Answer: rejected by the translator

**Quick review.** *What it is:* 66 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* 2 MARST errors; syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:42: error: invalid use of delimiter 'while'`); borrowed from other languages: a `while` statement (ALGOL 60 only has `for … while …`).

File: [answer.alg](A_notes-s03/answer.alg)

```algol
begin
  integer procedure random(restart);
    value restart; Boolean restart;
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

  integer procedure m100(x);
    value x; integer x;
    m100 := x - (x % 100) * 100;

  Boolean procedure lessp(x, y);
    value x, y; integer x, y;
    lessp := x < y;

  Boolean procedure order2(x, y);
    value x, y; integer x, y;
    order2 := (m100(x) < m100(y)) | ((m100(x) = m100(y)) & (x > y));

  procedure sort(a, n, before);
    value n;
    integer array a;
    integer n;
    Boolean procedure before;
  begin
    integer i, j, v;
    Boolean moving;
    for i := 2 step 1 until n do
    begin
      v := a[i];
      j := i - 1;
      moving := true;
      while moving do
        if j < 1 then moving := false
        else if before(v, a[j]) then
          begin a[j + 1] := a[j]; j := j - 1 end
        else moving := false;
      a[j + 1] := v
    end
  end;

  integer i;
  integer array a[1:20];

  random(true);
  for i := 1 step 1 until 20 do
    a[i] := random(false);

  sort(a, 20, lessp);
  for i := 1 step 1 until 20 do
    begin outinteger(1, a[i]); outstring(1, "\n") end;

  sort(a, 20, order2);
  for i := 1 step 1 until 20 do
    begin outinteger(1, a[i]); outstring(1, "\n") end
end
```

MARST messages:

```
prog.alg:42: error: invalid use of delimiter 'while'
prog.alg:44: error: invalid use of delimiter 'else' outside if statement
prog.alg:65: error: 2 errors detected on the first pass; translation terminated
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
```algol
begin
  integer procedure random(restart);
    value restart; Boolean restart;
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

  integer procedure m100(x);
    value x; integer x;
    m100 := x - (x % 100) * 100;

  Boolean procedure lessp(x, y);
    value x, y; integer x, y;
    lessp := x < y;

  Boolean procedure order2(x, y);
    value x, y; integer x, y;
    order2 := (m100(x) < m100(y)) | ((m100(x) = m100(y)) & (x > y));

  procedure sort(a, n, before);
    value n;
    integer array a;
    integer n;
    Boolean procedure before;
  begin
    integer i, j, v;
    Boolean moving;
    for i := 2 step 1 until n do
    begin
      v := a[i];
      j := i - 1;
      moving := true;
      while moving do
        if j < 1 then moving := false
        else if before(v, a[j]) then
          begin a[j + 1] := a[j]; j := j - 1 end
        else moving := false;
      a[j + 1] := v
    end
  end;

  integer i;
  integer array a[1:20];

  random(true);
  for i := 1 step 1 until 20 do
    a[i] := random(false);

  sort(a, 20, lessp);
  for i := 1 step 1 until 20 do
    begin outinteger(1, a[i]); outstring(1, "\n") end;

  sort(a, 20, order2);
  for i := 1 step 1 until 20 do
    begin outinteger(1, a[i]); outstring(1, "\n") end
end
```
````

</details>
