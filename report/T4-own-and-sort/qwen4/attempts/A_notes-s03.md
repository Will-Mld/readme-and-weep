# T4 own + sort · qwen4:35b-a3b · A_notes · sample 3

[Back to the cell](../README.md) · [Exact prompt](../prompts/A_notes.txt) · [Model's reasoning](A_notes-s03.reasoning.md) · [Program files](A_notes-s03/)

**Result:** correct · time 15.3 min · 22,529 output tokens · done_reason stop

Condition A: implementation notes only. Run `pilot1`, seed 3017.

## Answer: correct

**Quick review.** *What it is:* 85 lines, 5 procedures; state in an `own` variable; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* none found by the automatic checks.

File: [answer.alg](A_notes-s03/answer.alg)

```algol
begin
  integer array b[1:20];
  integer i, d;

  comment helper reducing an integer modulo 100 ;
  integer procedure rem100(v);
    value v;
    integer v;
    begin
      rem100 := v - 100 * entier(v / 100.0)
    end rem100;

  comment linear congruential generator, its state is an own variable of this function ;
  integer procedure random(restart);
    value restart;
    Boolean restart;
    begin
      own integer st;
      if restart then
        begin
          st := 1;
          random := 1
        end
      else
        begin
          st := 25173 * st + 13849;
          st := st - 65536 * entier(st / 65536.0);
          random := st
        end
    end random;

  Boolean procedure less(x, y);
    value x, y;
    integer x, y;
    begin
      less := x < y
    end less;

  Boolean procedure modless(x, y);
    value x, y;
    integer x, y;
    begin
      modless := (rem100(x) < rem100(y)) | ((rem100(x) = rem100(y)) & (x > y))
    end modless;

  comment in place bubble sort, the order is the Boolean function before ;
  procedure sort(a, n, before);
    value n;
    integer array a;
    integer n;
    Boolean procedure before;
    begin
      integer t, p, q;
      for p := 1 step 1 until n - 1 do
        for q := 1 step 1 until n - p do
          if before(a[q + 1], a[q]) then
            begin
              t := a[q];
              a[q] := a[q + 1];
              a[q + 1] := t
            end
    end sort;

  d := random(true);

  for i := 1 step 1 until 20 do
    b[i] := random(false);

  sort(b, 20, less);

  for i := 1 step 1 until 20 do
    begin
      outinteger(1, b[i]);
      outstring(1, "\n")
    end;

  sort(b, 20, modless);

  for i := 1 step 1 until 20 do
    begin
      outinteger(1, b[i]);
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
## Analysis

Key points:

* **`random`** keeps its state in an `own integer` declared *inside* the function body, so it survives calls and is invisible outside. The modular reduction is done with `entier(v / 65536.0)` (the divisor is written as a real constant so that the division is a real division whatever integer‑division convention the implementation uses). Note `25173 * 65535 + 13849 = 1 649 726 404 < 2³¹`, so no overflow occurs.
* **`sort`** is a genuine procedure with the order supplied as a *procedure parameter* `Boolean procedure before`, specified in the heading's specification part (MARST requires this even for name parameters). It is a bubble sort over `a[1..n]`, using only indices `1..n`, so no out‑of‑bounds access and no negative `step`.
* Both orders used in the main program are proper strict orders, so the sort produces the required sequences.

```algol
begin
  integer array b[1:20];
  integer i, d;

  comment helper reducing an integer modulo 100 ;
  integer procedure rem100(v);
    value v;
    integer v;
    begin
      rem100 := v - 100 * entier(v / 100.0)
    end rem100;

  comment linear congruential generator, its state is an own variable of this function ;
  integer procedure random(restart);
    value restart;
    Boolean restart;
    begin
      own integer st;
      if restart then
        begin
          st := 1;
          random := 1
        end
      else
        begin
          st := 25173 * st + 13849;
          st := st - 65536 * entier(st / 65536.0);
          random := st
        end
    end random;

  Boolean procedure less(x, y);
    value x, y;
    integer x, y;
    begin
      less := x < y
    end less;

  Boolean procedure modless(x, y);
    value x, y;
    integer x, y;
    begin
      modless := (rem100(x) < rem100(y)) | ((rem100(x) = rem100(y)) & (x > y))
    end modless;

  comment in place bubble sort, the order is the Boolean function before ;
  procedure sort(a, n, before);
    value n;
    integer array a;
    integer n;
    Boolean procedure before;
    begin
      integer t, p, q;
      for p := 1 step 1 until n - 1 do
        for q := 1 step 1 until n - p do
          if before(a[q + 1], a[q]) then
            begin
              t := a[q];
              a[q] := a[q + 1];
              a[q + 1] := t
            end
    end sort;

  d := random(true);

  for i := 1 step 1 until 20 do
    b[i] := random(false);

  sort(b, 20, less);

  for i := 1 step 1 until 20 do
    begin
      outinteger(1, b[i]);
      outstring(1, "\n")
    end;

  sort(b, 20, modless);

  for i := 1 step 1 until 20 do
    begin
      outinteger(1, b[i]);
      outstring(1, "\n")
    end
end
```
````

</details>
