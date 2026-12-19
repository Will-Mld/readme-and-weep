# T4 own + sort · Haiku 5.5 · A_notes · sample 1

[Back to the cell](../README.md) · [Exact prompt](../prompts/A_notes.txt) · [Reasoning summary](A_notes-s01.reasoning.md) · [Program files](A_notes-s01/)

**Result:** correct · time 27 s · 5,051 output tokens

Condition A: implementation notes only. Batch `haiku`.

## Answer: correct

**Quick review.** *What it is:* 78 lines, 4 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* none found by the automatic checks.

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
    integer t;
    if restart then
      begin state := 1; random := 1 end
    else
      begin
        t := 25173 * state + 13849;
        state := t - (t % 65536) * 65536;
        random := state
      end
  end;

  procedure sort(arr, n, before);
    value n;
    integer array arr;
    integer n;
    Boolean procedure before;
  begin
    integer i, j, t;
    for i := 1 step 1 until n - 1 do
      for j := 1 step 1 until n - i do
        if before(arr[j+1], arr[j]) then
          begin
            t := arr[j];
            arr[j] := arr[j+1];
            arr[j+1] := t
          end
  end;

  Boolean procedure before1(x, y);
    value x, y;
    integer x, y;
  begin
    before1 := x < y
  end;

  Boolean procedure before2(x, y);
    value x, y;
    integer x, y;
  begin
    integer mx, my;
    mx := x - (x % 100) * 100;
    my := y - (y % 100) * 100;
    if mx < my then
      before2 := true
    else if mx = my then
      before2 := x > y
    else
      before2 := false
  end;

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
  integer i;

  integer procedure random(restart);
    value restart;
    Boolean restart;
  begin
    own integer state;
    integer t;
    if restart then
      begin state := 1; random := 1 end
    else
      begin
        t := 25173 * state + 13849;
        state := t - (t % 65536) * 65536;
        random := state
      end
  end;

  procedure sort(arr, n, before);
    value n;
    integer array arr;
    integer n;
    Boolean procedure before;
  begin
    integer i, j, t;
    for i := 1 step 1 until n - 1 do
      for j := 1 step 1 until n - i do
        if before(arr[j+1], arr[j]) then
          begin
            t := arr[j];
            arr[j] := arr[j+1];
            arr[j+1] := t
          end
  end;

  Boolean procedure before1(x, y);
    value x, y;
    integer x, y;
  begin
    before1 := x < y
  end;

  Boolean procedure before2(x, y);
    value x, y;
    integer x, y;
  begin
    integer mx, my;
    mx := x - (x % 100) * 100;
    my := y - (y % 100) * 100;
    if mx < my then
      before2 := true
    else if mx = my then
      before2 := x > y
    else
      before2 := false
  end;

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
    end
end
```
````

</details>
