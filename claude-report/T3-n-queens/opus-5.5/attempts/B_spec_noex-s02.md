# T3 N-queens · Opus 5.5 · B_spec_noex · sample 2

[Back to the cell](../README.md) · [Exact prompt](../prompts/B_spec_noex.txt) · [Reasoning summary](B_spec_noex-s02.reasoning.md) · [Program files](B_spec_noex-s02/)

**Result:** correct · time 6 s · 459 output tokens

Condition B: Revised Report without its examples + notes. Batch `pilot`.

## Answer: correct

**Quick review.** *What it is:* 44 lines, 1 procedure; recursive place; Boolean arrays. *Main pitfalls:* none found by the automatic checks.

File: [answer.alg](B_spec_noex-s02/answer.alg)

```algol
begin
  integer n, count, i;
  Boolean array col[1:10], diag[2:20], anti[-9:9];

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
        if !col[c] & !diag[row + c] & !anti[row - c] then
        begin
          col[c] := true;
          diag[row + c] := true;
          anti[row - c] := true;
          place(row + 1);
          col[c] := false;
          diag[row + c] := false;
          anti[row - c] := false
        end
      end
  end place;

  for i := 1 step 1 until 10 do
    col[i] := false;
  for i := 2 step 1 until 20 do
    diag[i] := false;
  for i := -9 step 1 until 9 do
    anti[i] := false;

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
The program places queens row by row. Three Boolean arrays record which columns and diagonals are occupied, and a recursive procedure `place` tries each free column in the current row, undoing the placement afterwards. I have not compiled or run it.

```algol
begin
  integer n, count, i;
  Boolean array col[1:10], diag[2:20], anti[-9:9];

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
        if !col[c] & !diag[row + c] & !anti[row - c] then
        begin
          col[c] := true;
          diag[row + c] := true;
          anti[row - c] := true;
          place(row + 1);
          col[c] := false;
          diag[row + c] := false;
          anti[row - c] := false
        end
      end
  end place;

  for i := 1 step 1 until 10 do
    col[i] := false;
  for i := 2 step 1 until 20 do
    diag[i] := false;
  for i := -9 step 1 until 9 do
    anti[i] := false;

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
