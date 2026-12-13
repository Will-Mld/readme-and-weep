# T4 own + sort · qwen4:35b-a3b · B_spec_noex · sample 3

[Back to the cell](../README.md) · [Exact prompt](../prompts/B_spec_noex.txt) · [Model's reasoning](B_spec_noex-s03.reasoning.md) · [Program files](B_spec_noex-s03/)

**Result:** wrong output · time 9.9 min · 14,079 output tokens · done_reason stop

Condition B: Revised Report without its examples + notes. Run `pilot1`, seed 3017.

## Answer: wrong output

**Quick review.** *What it is:* 67 lines, 4 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* printed 40 numbers, 0 of 40 right; first wrong: #1 is 0, expected 3882.

File: [answer.alg](B_spec_noex-s03/answer.alg)

```algol
begin
  integer array a[1:20];
  integer i;

  Boolean procedure less(x, y);
    integer x, y;
    less := x < y;

  Boolean procedure lessmod(x, y);
    integer x, y;
    lessmod := ((x % 100) < (y % 100)) |
               (((x % 100) = (y % 100)) & (x > y));

  integer procedure random(restart);
    Boolean restart;
  begin
    own integer state;
    if restart then
      begin
        state := 1;
        random := 1
      end
    else
      begin
        state := (25173 * state + 13849) % 65536;
        random := state
      end
  end;

  procedure sort(arr, n, order);
    integer array arr;
    integer n;
    Boolean procedure order;
  begin
    integer p, q, t;
    for p := 1 step 1 until n do
      for q := p + 1 step 1 until n do
        if order(arr[q], arr[p]) then
          begin
            t := arr[p];
            arr[p] := arr[q];
            arr[q] := t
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
## Analysis

**Key design points:**

1. **The random generator** keeps its state as an `own integer` declared *inside* the procedure body. Since a procedure body acts like a block, that variable is local to `random` yet retains its value between activations (and across re-entry). The product `25173*state + 13849` never exceeds 2³¹−1 because `state < 65536`.

2. **The sorting procedure** takes the array (by name), its length, and a `Boolean procedure` formal parameter `order`. Since MARST requires every formal parameter to be specified, the heading carries `integer array arr; integer n; Boolean procedure order;`. It performs an in-place selection sort: for each `p`, everything in `p+1..n` that must come before `arr[p]` is swapped into position `p`.

3. **Main program** is one block: it calls `random(true)`, fills `a[1:20]` with 20 calls to `random(false)`, sorts and prints, then sorts again with the modular comparison and prints.

```algol
begin
  integer array a[1:20];
  integer i;

  Boolean procedure less(x, y);
    integer x, y;
    less := x < y;

  Boolean procedure lessmod(x, y);
    integer x, y;
    lessmod := ((x % 100) < (y % 100)) |
               (((x % 100) = (y % 100)) & (x > y));

  integer procedure random(restart);
    Boolean restart;
  begin
    own integer state;
    if restart then
      begin
        state := 1;
        random := 1
      end
    else
      begin
        state := (25173 * state + 13849) % 65536;
        random := state
      end
  end;

  procedure sort(arr, n, order);
    integer array arr;
    integer n;
    Boolean procedure order;
  begin
    integer p, q, t;
    for p := 1 step 1 until n do
      for q := p + 1 step 1 until n do
        if order(arr[q], arr[p]) then
          begin
            t := arr[p];
            arr[p] := arr[q];
            arr[q] := t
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
    end
end
```
````

</details>
