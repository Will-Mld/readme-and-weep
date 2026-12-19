# T3 N-queens · Opus 5.5 · B_spec_noex · sample 3

[Back to the cell](../README.md) · [Exact prompt](../prompts/B_spec_noex.txt) · [Reasoning summary](B_spec_noex-s03.reasoning.md) · [Program files](B_spec_noex-s03/)

**Result:** correct · time 6 s · 483 output tokens

Condition B: Revised Report without its examples + notes. Batch `pilot`.

## Answer: correct

**Quick review.** *What it is:* 52 lines, 2 procedures; recursive place; Boolean arrays; array bounds computed at run time. *Main pitfalls:* none found by the automatic checks.

File: [answer.alg](B_spec_noex-s03/answer.alg)

```algol
begin
  integer n, count;

  procedure solve(size);
    value size;
    integer size;
  begin
    Boolean array col[1:size], up[2:2*size], down[1-size:size-1];
    integer i;

    procedure place(row);
      value row;
      integer row;
    begin
      integer c;
      if row > size then
        count := count + 1
      else
        for c := 1 step 1 until size do
        begin
          if !(col[c] | up[row+c] | down[row-c]) then
          begin
            col[c] := true;
            up[row+c] := true;
            down[row-c] := true;
            place(row+1);
            col[c] := false;
            up[row+c] := false;
            down[row-c] := false
          end
        end
    end place;

    for i := 1 step 1 until size do
      col[i] := false;
    for i := 2 step 1 until 2*size do
      up[i] := false;
    for i := 1-size step 1 until size-1 do
      down[i] := false;
    count := 0;
    place(1)
  end solve;

  for n := 1 step 1 until 10 do
  begin
    solve(n);
    outinteger(1, n);
    outinteger(1, count);
    outstring(1, "\n")
  end
end
```

Program output:

```
1 1 
2 0 
3 0 
4 2 
5 10 
6 4 
7 40 
8 92 
9 352 
10 724
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
The program places one queen per row. It tracks occupied columns and both diagonal directions in Boolean arrays, and undoes each placement after the recursive call returns. I have not compiled or run it.

```algol
begin
  integer n, count;

  procedure solve(size);
    value size;
    integer size;
  begin
    Boolean array col[1:size], up[2:2*size], down[1-size:size-1];
    integer i;

    procedure place(row);
      value row;
      integer row;
    begin
      integer c;
      if row > size then
        count := count + 1
      else
        for c := 1 step 1 until size do
        begin
          if !(col[c] | up[row+c] | down[row-c]) then
          begin
            col[c] := true;
            up[row+c] := true;
            down[row-c] := true;
            place(row+1);
            col[c] := false;
            up[row+c] := false;
            down[row-c] := false
          end
        end
    end place;

    for i := 1 step 1 until size do
      col[i] := false;
    for i := 2 step 1 until 2*size do
      up[i] := false;
    for i := 1-size step 1 until size-1 do
      down[i] := false;
    count := 0;
    place(1)
  end solve;

  for n := 1 step 1 until 10 do
  begin
    solve(n);
    outinteger(1, n);
    outinteger(1, count);
    outstring(1, "\n")
  end
end
```
````

</details>
