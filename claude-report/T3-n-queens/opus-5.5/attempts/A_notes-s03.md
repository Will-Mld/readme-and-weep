# T3 N-queens · Opus 5.5 · A_notes · sample 3

[Back to the cell](../README.md) · [Exact prompt](../prompts/A_notes.txt) · [Reasoning summary](A_notes-s03.reasoning.md) · [Program files](A_notes-s03/)

**Result:** correct · time 5 s · 451 output tokens

Condition A: implementation notes only. Batch `pilot`.

## Answer: correct

**Quick review.** *What it is:* 46 lines, 1 procedure; recursive place; Boolean arrays; array bounds computed at run time. *Main pitfalls:* none found by the automatic checks.

File: [answer.alg](A_notes-s03/answer.alg)

```algol
begin
  integer n, count;

  for n := 1 step 1 until 10 do
  begin
    Boolean array col[1:n], up[2:2*n], down[1-n:n-1];
    integer i;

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
          if !(col[c] | up[row+c] | down[row-c]) then
          begin
            col[c] := true;
            up[row+c] := true;
            down[row-c] := true;
            place(row + 1);
            col[c] := false;
            up[row+c] := false;
            down[row-c] := false
          end
        end
    end place;

    for i := 1 step 1 until n do
      col[i] := false;
    for i := 2 step 1 until 2*n do
      up[i] := false;
    for i := 1-n step 1 until n-1 do
      down[i] := false;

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
The program places one queen per row. Three Boolean arrays record which columns and diagonals are already occupied, and the recursive procedure `place` undoes each placement after exploring it. I have not compiled or run it.

```algol
begin
  integer n, count;

  for n := 1 step 1 until 10 do
  begin
    Boolean array col[1:n], up[2:2*n], down[1-n:n-1];
    integer i;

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
          if !(col[c] | up[row+c] | down[row-c]) then
          begin
            col[c] := true;
            up[row+c] := true;
            down[row-c] := true;
            place(row + 1);
            col[c] := false;
            up[row+c] := false;
            down[row-c] := false
          end
        end
    end place;

    for i := 1 step 1 until n do
      col[i] := false;
    for i := 2 step 1 until 2*n do
      up[i] := false;
    for i := 1-n step 1 until n-1 do
      down[i] := false;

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
