# T4 own + sort · qwen4:35b-a3b · A_notes · sample 2

[Back to the cell](../README.md) · [Exact prompt](../prompts/A_notes.txt) · [Model's reasoning](A_notes-s02.reasoning.md) · [Program files](A_notes-s02/)

**Result:** correct · time 12.9 min · 18,933 output tokens · done_reason stop

Condition A: implementation notes only. Run `pilot1`, seed 2017.

## Answer: correct

**Quick review.** *What it is:* 81 lines, 5 procedures; state in an `own` variable; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* none found by the automatic checks.

File: [answer.alg](A_notes-s02/answer.alg)

```algol
begin
  integer array a[1:20];
  integer i;

  integer procedure imod(x, m);
    value x, m;
    integer x, m;
    begin
      real rx;
      real rm;
      rx := x;
      rm := m;
      imod := x - m * entier(rx / rm)
    end;

  integer procedure random(restart);
    value restart;
    Boolean restart;
    begin
      own integer s;
      if restart then
        s := 1
      else
        s := imod(25173 * s + 13849, 65536);
      random := s
    end;

  Boolean procedure less(x, y);
    value x, y;
    integer x, y;
    begin
      less := x < y
    end;

  Boolean procedure modless(x, y);
    value x, y;
    integer x, y;
    begin
      integer rx;
      integer ry;
      rx := imod(x, 100);
      ry := imod(y, 100);
      modless := (rx < ry) | ((rx = ry) & (x > y))
    end;

  procedure sortit(n, arr, before);
    value n;
    integer n;
    integer array arr;
    Boolean procedure before;
    begin
      integer p;
      integer q;
      integer t;
      for p := 1 step 1 until n - 1 do
        for q := n step -1 until p + 1 do
          if before(arr[q], arr[q-1]) then
            begin
              t := arr[q];
              arr[q] := arr[q-1];
              arr[q-1] := t
            end
    end;

  random(true);
  for i := 1 step 1 until 20 do
    a[i] := random(false);
  sortit(20, a, less);
  for i := 1 step 1 until 20 do
    begin
      outinteger(1, a[i]);
      outstring(1, "\n")
    end;
  sortit(20, a, modless);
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
## Reasoning notes

- **State of `random`**: declared as `own integer s` inside the function body, so it survives between calls and is not visible outside. `25173*s+13849` never exceeds `2^31-1` for `s ≤ 65535`, so no overflow.
- **Modulo**: ALGOL 60 has no `mod` operator, so I compute it as `x - m*entier(rx/rm)`, doing the division with *real* operands (real division is always defined), which is exact here because all values fit well inside the double precision range.
- **Sorting**: a procedure whose third parameter is a Boolean function `before`; the function procedures `less` and `modless` are passed by name. A bubble sort with a descending inner index is correct for any strict order.

```algol
begin
  integer array a[1:20];
  integer i;

  integer procedure imod(x, m);
    value x, m;
    integer x, m;
    begin
      real rx;
      real rm;
      rx := x;
      rm := m;
      imod := x - m * entier(rx / rm)
    end;

  integer procedure random(restart);
    value restart;
    Boolean restart;
    begin
      own integer s;
      if restart then
        s := 1
      else
        s := imod(25173 * s + 13849, 65536);
      random := s
    end;

  Boolean procedure less(x, y);
    value x, y;
    integer x, y;
    begin
      less := x < y
    end;

  Boolean procedure modless(x, y);
    value x, y;
    integer x, y;
    begin
      integer rx;
      integer ry;
      rx := imod(x, 100);
      ry := imod(y, 100);
      modless := (rx < ry) | ((rx = ry) & (x > y))
    end;

  procedure sortit(n, arr, before);
    value n;
    integer n;
    integer array arr;
    Boolean procedure before;
    begin
      integer p;
      integer q;
      integer t;
      for p := 1 step 1 until n - 1 do
        for q := n step -1 until p + 1 do
          if before(arr[q], arr[q-1]) then
            begin
              t := arr[q];
              arr[q] := arr[q-1];
              arr[q-1] := t
            end
    end;

  random(true);
  for i := 1 step 1 until 20 do
    a[i] := random(false);
  sortit(20, a, less);
  for i := 1 step 1 until 20 do
    begin
      outinteger(1, a[i]);
      outstring(1, "\n")
    end;
  sortit(20, a, modless);
  for i := 1 step 1 until 20 do
    begin
      outinteger(1, a[i]);
      outstring(1, "\n")
    end
end
```
````

</details>
