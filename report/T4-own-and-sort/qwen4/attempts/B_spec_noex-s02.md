# T4 own + sort · qwen4:35b-a3b · B_spec_noex · sample 2

[Back to the cell](../README.md) · [Exact prompt](../prompts/B_spec_noex.txt) · [Model's reasoning](B_spec_noex-s02.reasoning.md) · [Program files](B_spec_noex-s02/)

**Result:** wrong output · time 11.3 min · 16,077 output tokens · done_reason stop

Condition B: Revised Report without its examples + notes. Run `pilot1`, seed 2017.

## Answer: wrong output

**Quick review.** *What it is:* 52 lines, 4 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* printed 40 numbers, 0 of 40 right; first wrong: #1 is 0, expected 3882.

File: [answer.alg](B_spec_noex-s02/answer.alg)

```algol
begin
  integer procedure random(restart);
    Boolean restart;
  begin
    own integer s;
    if restart then
      begin
        s := 1;
        random := 1
      end
    else
      begin
        s := (25173 * s + 13849) % 65536;
        random := s
      end
  end;
  Boolean procedure less(x, y); integer x, y;
    less := x < y;
  Boolean procedure modless(x, y); integer x, y;
    modless := (x % 100 < y % 100) | ((x % 100 = y % 100) & (x > y));
  procedure sort(ar, n, before);
    integer array ar; integer n; Boolean procedure before;
  begin
    integer i, j, t;
    for i := 1 step 1 until n - 1 do
      for j := i + 1 step 1 until n do
        if before(ar[j], ar[i]) then
          begin
            t := ar[i];
            ar[i] := ar[j];
            ar[j] := t
          end
  end;
  integer array a[1:20];
  integer i;
  random(true);
  for i := 1 step 1 until 20 do
    a[i] := random(false);
  sort(a, 20, less);
  for i := 1 step 1 until 20 do
    begin
      outinteger(1, a[i]);
      outstring(1, "\n")
    end;
  sort(a, 20, modless);
  for i := 1 step 1 until 20 do
    begin
      outinteger(1, a[i]);
      outstring(1, "\n")
    end
end
```

Program output:

```
0 
0 
0 
0 
0 
0 
0 
0 
0 
0 
0 
0 
0 
0 
0 
0 
0 
0 
0 
0 
0 
0 
0 
0 
0 
0 
0 
0 
0 
0 
[... 40 lines in all, cut]
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
```algol
begin
  integer procedure random(restart);
    Boolean restart;
  begin
    own integer s;
    if restart then
      begin
        s := 1;
        random := 1
      end
    else
      begin
        s := (25173 * s + 13849) % 65536;
        random := s
      end
  end;
  Boolean procedure less(x, y); integer x, y;
    less := x < y;
  Boolean procedure modless(x, y); integer x, y;
    modless := (x % 100 < y % 100) | ((x % 100 = y % 100) & (x > y));
  procedure sort(ar, n, before);
    integer array ar; integer n; Boolean procedure before;
  begin
    integer i, j, t;
    for i := 1 step 1 until n - 1 do
      for j := i + 1 step 1 until n do
        if before(ar[j], ar[i]) then
          begin
            t := ar[i];
            ar[i] := ar[j];
            ar[j] := t
          end
  end;
  integer array a[1:20];
  integer i;
  random(true);
  for i := 1 step 1 until 20 do
    a[i] := random(false);
  sort(a, 20, less);
  for i := 1 step 1 until 20 do
    begin
      outinteger(1, a[i]);
      outstring(1, "\n")
    end;
  sort(a, 20, modless);
  for i := 1 step 1 until 20 do
    begin
      outinteger(1, a[i]);
      outstring(1, "\n")
    end
end
```
````

</details>
