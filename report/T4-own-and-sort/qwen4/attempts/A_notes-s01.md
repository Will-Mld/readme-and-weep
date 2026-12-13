# T4 own + sort · qwen4:35b-a3b · A_notes · sample 1

[Back to the cell](../README.md) · [Exact prompt](../prompts/A_notes.txt) · [Model's reasoning](A_notes-s01.reasoning.md) · [Program files](A_notes-s01/)

**Result:** rejected by MARST · time 13.2 min · 19,086 output tokens · done_reason stop

Condition A: implementation notes only. Run `pilot1`, seed 1017.

## Answer: rejected by MARST

**Quick review.** *What it is:* 74 lines, 4 procedures; state in an `own` variable; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* 2 MARST errors; procedure heading: formal parameters, `value` part and specifications do not agree (`prog.alg:34: error: identifier 'px' missing from formal parameter list`); text after an `end` is silently a comment up to the next `;`, `end` or `else` (the classic ALGOL 60 trap); borrowed from other languages: Pascal `end.`.

File: [answer.alg](A_notes-s01/answer.alg)

```algol
begin
  integer array a[1:20];
  integer i;

  integer procedure random(restart);
    value restart;
    Boolean restart;
  begin
    own integer state;
    integer prod;
    if restart then
      begin
        state := 1;
        random := 1
      end
    else
      begin
        prod := state * 25173 + 13849;
        state := prod - (prod / 65536) * 65536;
        random := state
      end
  end random;

  Boolean procedure less(x, y);
    value x, y;
    integer x, y;
  begin
    less := x < y
  end less;

  Boolean procedure lessmod(x, y);
    value x, y;
    integer x, y;
    integer px, py;
  begin
    px := x - (x / 100) * 100;
    py := y - (y / 100) * 100;
    lessmod := (px < py) | ((px = py) & (x > y))
  end lessmod;

  procedure sort(arr, n, before);
    value n;
    integer array arr;
    integer n;
    Boolean procedure before;
  begin
    integer i, j, t;
    for i := 1 step 1 until n - 1 do
      for j := 1 step 1 until n - i do
        if before(arr[j + 1], arr[j]) then
          begin
            t := arr[j];
            arr[j] := arr[j + 1];
            arr[j + 1] := t
          end
  end sort;

  i := random(true);
  for i := 1 step 1 until 20 do
    a[i] := random(false);
  sort(a, 20, less);
  for i := 1 step 1 until 20 do
    begin
      outinteger(1, a[i]);
      outstring(1, "\n")
    end;
  sort(a, 20, lessmod);
  for i := 1 step 1 until 20 do
    begin
      outinteger(1, a[i]);
      outstring(1, "\n")
    end
end.
```

MARST messages:

```
prog.alg:34: error: identifier 'px' missing from formal parameter list
prog.alg:34: error: identifier 'py' missing from formal parameter list
prog.alg:73: warning: comment sequence following 'end' contains delimiter(s)
prog.alg:73: warning: comment sequence following 'end' terminated by eof
prog.alg:73: error: 2 errors detected on the first pass; translation terminated
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
```algol
begin
  integer array a[1:20];
  integer i;

  integer procedure random(restart);
    value restart;
    Boolean restart;
  begin
    own integer state;
    integer prod;
    if restart then
      begin
        state := 1;
        random := 1
      end
    else
      begin
        prod := state * 25173 + 13849;
        state := prod - (prod / 65536) * 65536;
        random := state
      end
  end random;

  Boolean procedure less(x, y);
    value x, y;
    integer x, y;
  begin
    less := x < y
  end less;

  Boolean procedure lessmod(x, y);
    value x, y;
    integer x, y;
    integer px, py;
  begin
    px := x - (x / 100) * 100;
    py := y - (y / 100) * 100;
    lessmod := (px < py) | ((px = py) & (x > y))
  end lessmod;

  procedure sort(arr, n, before);
    value n;
    integer array arr;
    integer n;
    Boolean procedure before;
  begin
    integer i, j, t;
    for i := 1 step 1 until n - 1 do
      for j := 1 step 1 until n - i do
        if before(arr[j + 1], arr[j]) then
          begin
            t := arr[j];
            arr[j] := arr[j + 1];
            arr[j + 1] := t
          end
  end sort;

  i := random(true);
  for i := 1 step 1 until 20 do
    a[i] := random(false);
  sort(a, 20, less);
  for i := 1 step 1 until 20 do
    begin
      outinteger(1, a[i]);
      outstring(1, "\n")
    end;
  sort(a, 20, lessmod);
  for i := 1 step 1 until 20 do
    begin
      outinteger(1, a[i]);
      outstring(1, "\n")
    end
end.
```
````

</details>
