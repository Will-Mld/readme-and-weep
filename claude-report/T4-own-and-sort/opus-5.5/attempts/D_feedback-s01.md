# T4 own + sort · Opus 5.5 · D_feedback · sample 1

[Back to the cell](../README.md) · [Exact prompt](../prompts/D_feedback.txt) · [Reasoning summary](D_feedback-s01.reasoning.md) · [Program files](D_feedback-s01/)

**Result:** correct · time 13 s · 1,338 output tokens

Condition D: as C, plus up to 3 repair rounds that show the compiler/runtime messages. Batch `pilot`.

## Answer: correct

**Quick review.** *What it is:* 81 lines, 6 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* borrowed from other languages: `print`/`writeln` calls.

File: [answer.alg](D_feedback-s01/answer.alg)

```algol
begin
  integer array a[1:20];
  integer i;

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
  end;

  procedure sort(a, n, before);
    value n; integer n; integer array a;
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
          a[j+1] := a[j];
          j := j - 1;
          goto shift
        end
      end;
      a[j+1] := key
    end
  end;

  integer procedure mod100(x);
    value x; integer x;
  mod100 := x - (x % 100) * 100;

  Boolean procedure less(x, y);
    value x, y; integer x, y;
  less := x < y;

  Boolean procedure lastdigits(x, y);
    value x, y; integer x, y;
  begin
    integer p, q;
    p := mod100(x);
    q := mod100(y);
    lastdigits := (p < q) | ((p = q) & (x > y))
  end;

  procedure print(a, n);
    value n; integer n; integer array a;
  begin
    integer i;
    for i := 1 step 1 until n do
    begin
      outinteger(1, a[i]);
      outstring(1, "\n")
    end
  end;

  i := random(true);
  for i := 1 step 1 until 20 do
    a[i] := random(false);

  sort(a, 20, less);
  print(a, 20);

  sort(a, 20, lastdigits);
  print(a, 20)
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
  integer i;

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
  end;

  procedure sort(a, n, before);
    value n; integer n; integer array a;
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
          a[j+1] := a[j];
          j := j - 1;
          goto shift
        end
      end;
      a[j+1] := key
    end
  end;

  integer procedure mod100(x);
    value x; integer x;
  mod100 := x - (x % 100) * 100;

  Boolean procedure less(x, y);
    value x, y; integer x, y;
  less := x < y;

  Boolean procedure lastdigits(x, y);
    value x, y; integer x, y;
  begin
    integer p, q;
    p := mod100(x);
    q := mod100(y);
    lastdigits := (p < q) | ((p = q) & (x > y))
  end;

  procedure print(a, n);
    value n; integer n; integer array a;
  begin
    integer i;
    for i := 1 step 1 until n do
    begin
      outinteger(1, a[i]);
      outstring(1, "\n")
    end
  end;

  i := random(true);
  for i := 1 step 1 until 20 do
    a[i] := random(false);

  sort(a, 20, less);
  print(a, 20);

  sort(a, 20, lastdigits);
  print(a, 20)
end
```
````

</details>
