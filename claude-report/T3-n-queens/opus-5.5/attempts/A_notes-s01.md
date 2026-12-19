# T3 N-queens · Opus 5.5 · A_notes · sample 1

[Back to the cell](../README.md) · [Exact prompt](../prompts/A_notes.txt) · [Reasoning summary](A_notes-s01.reasoning.md) · [Program files](A_notes-s01/)

**Result:** correct · time 8 s · 484 output tokens

Condition A: implementation notes only. Batch `pilot`.

## Answer: correct

**Quick review.** *What it is:* 50 lines, 2 procedures; recursive place; Boolean arrays. *Main pitfalls:* none found by the automatic checks.

File: [answer.alg](A_notes-s01/answer.alg)

```algol
begin
  integer n, count;
  Boolean array row[1:10], up[2:20], down[-9:9];

  procedure place(c);
    value c;
    integer c;
  begin
    integer r;
    if c > n then
      count := count + 1
    else
      for r := 1 step 1 until n do
        if !row[r] & !up[r + c] & !down[r - c] then
        begin
          row[r] := true;
          up[r + c] := true;
          down[r - c] := true;
          place(c + 1);
          row[r] := false;
          up[r + c] := false;
          down[r - c] := false
        end
  end place;

  integer procedure queens(size);
    value size;
    integer size;
  begin
    integer i;
    n := size;
    count := 0;
    for i := 1 step 1 until 10 do row[i] := false;
    for i := 2 step 1 until 20 do up[i] := false;
    for i := -9 step 1 until 9 do down[i] := false;
    place(1);
    queens := count
  end queens;

  integer k, result;

  for k := 1 step 1 until 10 do
  begin
    result := queens(k);
    outinteger(1, k);
    outinteger(1, result);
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
The program places queens column by column. Boolean arrays mark the occupied rows and both sets of diagonals, so each safety check takes constant time. I haven't compiled or run it.

```algol
begin
  integer n, count;
  Boolean array row[1:10], up[2:20], down[-9:9];

  procedure place(c);
    value c;
    integer c;
  begin
    integer r;
    if c > n then
      count := count + 1
    else
      for r := 1 step 1 until n do
        if !row[r] & !up[r + c] & !down[r - c] then
        begin
          row[r] := true;
          up[r + c] := true;
          down[r - c] := true;
          place(c + 1);
          row[r] := false;
          up[r + c] := false;
          down[r - c] := false
        end
  end place;

  integer procedure queens(size);
    value size;
    integer size;
  begin
    integer i;
    n := size;
    count := 0;
    for i := 1 step 1 until 10 do row[i] := false;
    for i := 2 step 1 until 20 do up[i] := false;
    for i := -9 step 1 until 9 do down[i] := false;
    place(1);
    queens := count
  end queens;

  integer k, result;

  for k := 1 step 1 until 10 do
  begin
    result := queens(k);
    outinteger(1, k);
    outinteger(1, result);
    outstring(1, "\n")
  end
end
```
````

</details>
