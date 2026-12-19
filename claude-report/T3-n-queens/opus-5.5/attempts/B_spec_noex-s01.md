# T3 N-queens · Opus 5.5 · B_spec_noex · sample 1

[Back to the cell](../README.md) · [Exact prompt](../prompts/B_spec_noex.txt) · [Reasoning summary](B_spec_noex-s01.reasoning.md) · [Program files](B_spec_noex-s01/)

**Result:** correct · time 7 s · 558 output tokens

Condition B: Revised Report without its examples + notes. Batch `pilot`.

## Answer: correct

**Quick review.** *What it is:* 44 lines, 1 procedure; recursive place; Boolean arrays. *Main pitfalls:* none found by the automatic checks.

File: [answer.alg](B_spec_noex-s01/answer.alg)

```algol
begin
  integer n, count, i;
  Boolean array col[1:10], d1[2:20], d2[-9:9];

  procedure place(r);
    value r;
    integer r;
  begin
    integer c;
    if r > n then
      count := count + 1
    else
      for c := 1 step 1 until n do
      begin
        if !col[c] & !d1[r + c] & !d2[r - c] then
        begin
          col[c] := true;
          d1[r + c] := true;
          d2[r - c] := true;
          place(r + 1);
          col[c] := false;
          d1[r + c] := false;
          d2[r - c] := false
        end
      end
  end place;

  for i := 1 step 1 until 10 do
    col[i] := false;
  for i := 2 step 1 until 20 do
    d1[i] := false;
  for i := -9 step 1 until 9 do
    d2[i] := false;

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
The program places one queen per row and recurses to the next row. Three Boolean arrays record which columns and diagonals are already occupied. I have not compiled or run it.

- **Columns:** `col[c]` is true when column c is taken.
- **Diagonals:** `d1[r + c]` ranges over 2 to 20, and `d2[r - c]` ranges over -9 to 9.
- **Recursion:** `place` takes its row parameter by value, and its loop variable `c` is local, so each recursion level keeps its own copy.

```algol
begin
  integer n, count, i;
  Boolean array col[1:10], d1[2:20], d2[-9:9];

  procedure place(r);
    value r;
    integer r;
  begin
    integer c;
    if r > n then
      count := count + 1
    else
      for c := 1 step 1 until n do
      begin
        if !col[c] & !d1[r + c] & !d2[r - c] then
        begin
          col[c] := true;
          d1[r + c] := true;
          d2[r - c] := true;
          place(r + 1);
          col[c] := false;
          d1[r + c] := false;
          d2[r - c] := false
        end
      end
  end place;

  for i := 1 step 1 until 10 do
    col[i] := false;
  for i := 2 step 1 until 20 do
    d1[i] := false;
  for i := -9 step 1 until 9 do
    d2[i] := false;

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
