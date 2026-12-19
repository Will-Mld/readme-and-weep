# T3 N-queens · Opus 5.5 · D_feedback · sample 2

[Back to the cell](../README.md) · [Exact prompt](../prompts/D_feedback.txt) · [Reasoning summary](D_feedback-s02.reasoning.md) · [Program files](D_feedback-s02/)

**Result:** correct · time 6 s · 539 output tokens

Condition D: as C, plus up to 3 repair rounds that show the compiler/runtime messages. Batch `pilot`.

## Answer: correct

**Quick review.** *What it is:* 41 lines, 1 procedure; recursive place; Boolean arrays. *Main pitfalls:* none found by the automatic checks.

File: [answer.alg](D_feedback-s02/answer.alg)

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
The program places queens one row at a time. Three Boolean arrays record which columns and which diagonals in each direction are already occupied. The recursive procedure `place(row)` tries every free column in the given row and adds one to the count when all n rows are filled.

The loop variable `c` is declared inside the procedure body, so each recursive call has its own copy. The parameter `row` is passed by value. The diagonals are indexed by `row + c` (2 to 20) and `row - c` (-9 to 9).

I have not compiled or run it.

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
