# T4 own + sort · qwen4:35b-a3b · B_spec_noex · sample 1

[Back to the cell](../README.md) · [Exact prompt](../prompts/B_spec_noex.txt) · [Model's reasoning](B_spec_noex-s01.reasoning.md) · [Program files](B_spec_noex-s01/)

**Result:** correct · time 13.0 min · 18,488 output tokens · done_reason stop

Condition B: Revised Report without its examples + notes. Run `pilot1`, seed 1017.

## Answer: correct

**Quick review.** *What it is:* 67 lines, 4 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* none found by the automatic checks.

File: [answer.alg](B_spec_noex-s01/answer.alg)

```algol
begin
  integer array a[1:20];
  integer i;

  integer procedure random(restart); Boolean restart;
    begin
      own integer state;
      if restart then
        begin
          state := 1;
          random := 1
        end
      else
        begin
          state := 25173 * state + 13849;
          state := state - (state % 65536) * 65536;
          random := state
        end
    end;

  Boolean procedure less(x, y); integer x, y;
    less := x < y;

  Boolean procedure lessmod(x, y); integer x, y;
    lessmod := ((x - (x % 100) * 100) < (y - (y % 100) * 100))
             | (((x - (x % 100) * 100) = (y - (y % 100) * 100)) & (x > y));

  procedure sort(arr, n, before);
    value n;
    integer array arr; integer n; Boolean procedure before;
    begin
      integer p, q, k, t;
      for p := 1 step 1 until n do
        begin
          q := p;
          for k := p + 1 step 1 until n do
            begin
              if before(arr[k], arr[q]) then q := k
            end;
          t := arr[p]; arr[p] := arr[q]; arr[q] := t
        end
    end;

  random(true);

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
    end;

  stop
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
Looking at this task I need:

1. An integer procedure `random` whose state is an `own` variable declared inside the procedure body (the procedure body acts like a block, so this satisfies "declared inside the function itself").
2. A sorting procedure taking a **Boolean procedure** formal parameter (call by name — value calling of a procedure identifier is disallowed by 4.7.5.4), so the comparison functions must be named procedures passed as procedure identifiers.
3. A main block that fills the array, sorts twice with different comparators, printing one number per line.

Note: no ALGOL 60 `mod` operator exists, so `%` (integer ÷) is used to obtain remainders as `x - (x % m)*m`; all values are non‑negative so truncation is fine. Also 25173*65535+13849 < 2³¹ so no overflow occurs.

```algol
begin
  integer array a[1:20];
  integer i;

  integer procedure random(restart); Boolean restart;
    begin
      own integer state;
      if restart then
        begin
          state := 1;
          random := 1
        end
      else
        begin
          state := 25173 * state + 13849;
          state := state - (state % 65536) * 65536;
          random := state
        end
    end;

  Boolean procedure less(x, y); integer x, y;
    less := x < y;

  Boolean procedure lessmod(x, y); integer x, y;
    lessmod := ((x - (x % 100) * 100) < (y - (y % 100) * 100))
             | (((x - (x % 100) * 100) = (y - (y % 100) * 100)) & (x > y));

  procedure sort(arr, n, before);
    value n;
    integer array arr; integer n; Boolean procedure before;
    begin
      integer p, q, k, t;
      for p := 1 step 1 until n do
        begin
          q := p;
          for k := p + 1 step 1 until n do
            begin
              if before(arr[k], arr[q]) then q := k
            end;
          t := arr[p]; arr[p] := arr[q]; arr[q] := t
        end
    end;

  random(true);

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
    end;

  stop
end
```
````

</details>
