# T3 N-queens · Opus 5.5 · C_spec_full · sample 1

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_spec_full.txt) · [Reasoning summary](C_spec_full-s01.reasoning.md) · [Program files](C_spec_full-s01/)

**Result:** correct · time 8 s · 473 output tokens

Condition C: full Revised Report + notes. Batch `pilot`.

## Answer: correct

**Quick review.** *What it is:* 41 lines, 1 procedure; recursive place; Boolean arrays. *Main pitfalls:* none found by the automatic checks.

File: [answer.alg](C_spec_full-s01/answer.alg)

```algol
begin
  integer n, count, i;
  Boolean array col[1:10], up[2:20], down[-9:9];

  procedure place(row);
    value row;
    integer row;
  begin
    integer c;
    if row > n then
      count := count + 1
    else
      for c := 1 step 1 until n do
      begin
        if !col[c] & !up[row + c] & !down[row - c] then
        begin
          col[c] := true;
          up[row + c] := true;
          down[row - c] := true;
          place(row + 1);
          col[c] := false;
          up[row + c] := false;
          down[row - c] := false
        end
      end
  end place;

  for i := 1 step 1 until 10 do col[i] := false;
  for i := 2 step 1 until 20 do up[i] := false;
  for i := -9 step 1 until 9 do down[i] := false;

  for n := 1 step 1 until 10 do
  begin
    count := 0;
    place(1);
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
The program places queens one row at a time. It uses Boolean arrays to mark the occupied columns and both sets of diagonals, and the recursive procedure `place` undoes each placement after exploring it. The row parameter is called by value, and the loop variable is local to each activation, so recursion is safe. I have not compiled or run it.

```algol
begin
  integer n, count, i;
  Boolean array col[1:10], up[2:20], down[-9:9];

  procedure place(row);
    value row;
    integer row;
  begin
    integer c;
    if row > n then
      count := count + 1
    else
      for c := 1 step 1 until n do
      begin
        if !col[c] & !up[row + c] & !down[row - c] then
        begin
          col[c] := true;
          up[row + c] := true;
          down[row - c] := true;
          place(row + 1);
          col[c] := false;
          up[row + c] := false;
          down[row - c] := false
        end
      end
  end place;

  for i := 1 step 1 until 10 do col[i] := false;
  for i := 2 step 1 until 20 do up[i] := false;
  for i := -9 step 1 until 9 do down[i] := false;

  for n := 1 step 1 until 10 do
  begin
    count := 0;
    place(1);
    outinteger(1, n);
    outinteger(1, count);
    outstring(1, "\n")
  end
end
```
````

</details>
