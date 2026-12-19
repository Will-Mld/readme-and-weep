# T4 own + sort · Opus 5.5 · B_spec_noex · sample 2

[Back to the cell](../README.md) · [Exact prompt](../prompts/B_spec_noex.txt) · [Reasoning summary](B_spec_noex-s02.reasoning.md) · [Program files](B_spec_noex-s02/)

**Result:** correct · time 14 s · 1,481 output tokens

Condition B: Revised Report without its examples + notes. Batch `pilot`.

## Answer: correct

**Quick review.** *What it is:* 85 lines, 6 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* borrowed from other languages: `print`/`writeln` calls.

File: [answer.alg](B_spec_noex-s02/answer.alg)

```algol
begin
  integer procedure mod(x, m);
    value x, m;
    integer x, m;
    mod := x - (x % m) * m;

  integer procedure random(restart);
    value restart;
    Boolean restart;
  begin
    own integer state;
    if restart then
      state := 1
    else
      state := mod(25173 * state + 13849, 65536);
    random := state
  end random;

  Boolean procedure less(x, y);
    value x, y;
    integer x, y;
    less := x < y;

  Boolean procedure lastdigits(x, y);
    value x, y;
    integer x, y;
  begin
    integer p, q;
    p := mod(x, 100);
    q := mod(y, 100);
    lastdigits := (p < q) | ((p = q) & (x > y))
  end lastdigits;

  procedure sort(a, n, before);
    value n;
    integer array a;
    integer n;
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
          goto shift
        end
      end;
      a[j + 1] := key
    end
  end sort;

  procedure print(a, n);
    value n;
    integer array a;
    integer n;
  begin
    integer i;
    for i := 1 step 1 until n do
    begin
      outinteger(1, a[i]);
      outstring(1, "\n")
    end
  end print;

  integer array numbers[1:20];
  integer k;

  k := random(true);
  for k := 1 step 1 until 20 do
    numbers[k] := random(false);

  sort(numbers, 20, less);
  print(numbers, 20);

  sort(numbers, 20, lastdigits);
  print(numbers, 20)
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
The program below follows the task's three parts. I have not compiled or run it.

- **State:** `random` keeps its state in an `own integer` declared inside its own body. The largest intermediate value, 25173 * 65535 + 13849 = 1649726404, fits in a 32-bit integer.
- **Sorting:** `sort` is an insertion sort that takes the order as a `Boolean procedure` parameter.
- **Output:** `outinteger` writes a space after each number, so every line ends with a trailing space before the line break.

```algol
begin
  integer procedure mod(x, m);
    value x, m;
    integer x, m;
    mod := x - (x % m) * m;

  integer procedure random(restart);
    value restart;
    Boolean restart;
  begin
    own integer state;
    if restart then
      state := 1
    else
      state := mod(25173 * state + 13849, 65536);
    random := state
  end random;

  Boolean procedure less(x, y);
    value x, y;
    integer x, y;
    less := x < y;

  Boolean procedure lastdigits(x, y);
    value x, y;
    integer x, y;
  begin
    integer p, q;
    p := mod(x, 100);
    q := mod(y, 100);
    lastdigits := (p < q) | ((p = q) & (x > y))
  end lastdigits;

  procedure sort(a, n, before);
    value n;
    integer array a;
    integer n;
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
          goto shift
        end
      end;
      a[j + 1] := key
    end
  end sort;

  procedure print(a, n);
    value n;
    integer array a;
    integer n;
  begin
    integer i;
    for i := 1 step 1 until n do
    begin
      outinteger(1, a[i]);
      outstring(1, "\n")
    end
  end print;

  integer array numbers[1:20];
  integer k;

  k := random(true);
  for k := 1 step 1 until 20 do
    numbers[k] := random(false);

  sort(numbers, 20, less);
  print(numbers, 20);

  sort(numbers, 20, lastdigits);
  print(numbers, 20)
end
```
````

</details>
