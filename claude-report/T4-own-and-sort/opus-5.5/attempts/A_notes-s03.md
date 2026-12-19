# T4 own + sort · Opus 5.5 · A_notes · sample 3

[Back to the cell](../README.md) · [Exact prompt](../prompts/A_notes.txt) · [Reasoning summary](A_notes-s03.reasoning.md) · [Program files](A_notes-s03/)

**Result:** correct · time 12 s · 1,301 output tokens

Condition A: implementation notes only. Batch `pilot`.

## Answer: correct

**Quick review.** *What it is:* 85 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* borrowed from other languages: `print`/`writeln` calls.

File: [answer.alg](A_notes-s03/answer.alg)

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
  end random;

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
  end sort;

  Boolean procedure less(x, y);
    value x, y;
    integer x, y;
    less := x < y;

  Boolean procedure lessmod(x, y);
    value x, y;
    integer x, y;
  begin
    integer p, q;
    p := x - (x % 100) * 100;
    q := y - (y % 100) * 100;
    lessmod := p < q | (p = q & x > y)
  end lessmod;

  procedure print(a, n);
    value n;
    integer n;
    integer array a;
  begin
    integer i;
    for i := 1 step 1 until n do
    begin
      outinteger(1, a[i]);
      outstring(1, "\n")
    end
  end print;

  integer array v[1:20];
  integer k, first;

  first := random(true);
  for k := 1 step 1 until 20 do
    v[k] := random(false);

  sort(v, 20, less);
  print(v, 20);

  sort(v, 20, lessmod);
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
The state is an `own integer` inside `random`, so it survives between calls. The largest intermediate value, 25173 * 65535 + 13849, fits in a 32-bit integer. I have not compiled or run this program.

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
  end random;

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
  end sort;

  Boolean procedure less(x, y);
    value x, y;
    integer x, y;
    less := x < y;

  Boolean procedure lessmod(x, y);
    value x, y;
    integer x, y;
  begin
    integer p, q;
    p := x - (x % 100) * 100;
    q := y - (y % 100) * 100;
    lessmod := p < q | (p = q & x > y)
  end lessmod;

  procedure print(a, n);
    value n;
    integer n;
    integer array a;
  begin
    integer i;
    for i := 1 step 1 until n do
    begin
      outinteger(1, a[i]);
      outstring(1, "\n")
    end
  end print;

  integer array v[1:20];
  integer k, first;

  first := random(true);
  for k := 1 step 1 until 20 do
    v[k] := random(false);

  sort(v, 20, less);
  print(v, 20);

  sort(v, 20, lessmod);
  print(v, 20)

end
```
````

</details>
