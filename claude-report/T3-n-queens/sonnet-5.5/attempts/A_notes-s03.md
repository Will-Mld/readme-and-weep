# T3 N-queens · Sonnet 5.5 · A_notes · sample 3

[Back to the cell](../README.md) · [Exact prompt](../prompts/A_notes.txt) · [Reasoning summary](A_notes-s03.reasoning.md) · [Program files](A_notes-s03/)

**Result:** correct · time 5 s · 494 output tokens

Condition A: implementation notes only. Batch `sonnet`.

## Answer: correct

**Quick review.** *What it is:* 42 lines, 1 procedure; recursive place; Boolean arrays; array bounds computed at run time. *Main pitfalls:* none found by the automatic checks.

File: [answer.alg](A_notes-s03/answer.alg)

```algol
begin
    integer n;

    for n := 1 step 1 until 10 do
    begin
        Boolean array column[1:n], up[2:2*n], down[1-n:n-1];
        integer i, count;

        procedure place(row);
            value row;
            integer row;
        begin
            integer col;
            if row > n then
                count := count + 1
            else
                for col := 1 step 1 until n do
                begin
                    if !column[col] & !up[row+col] & !down[row-col] then
                    begin
                        column[col] := true;
                        up[row+col] := true;
                        down[row-col] := true;
                        place(row+1);
                        column[col] := false;
                        up[row+col] := false;
                        down[row-col] := false
                    end
                end
        end place;

        for i := 1 step 1 until n do column[i] := false;
        for i := 2 step 1 until 2*n do up[i] := false;
        for i := 1-n step 1 until n-1 do down[i] := false;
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
This program counts the solutions by placing one queen per row with a recursive procedure. Boolean arrays record which columns and diagonals are already occupied. I haven't compiled or run it here.

```algol
begin
    integer n;

    for n := 1 step 1 until 10 do
    begin
        Boolean array column[1:n], up[2:2*n], down[1-n:n-1];
        integer i, count;

        procedure place(row);
            value row;
            integer row;
        begin
            integer col;
            if row > n then
                count := count + 1
            else
                for col := 1 step 1 until n do
                begin
                    if !column[col] & !up[row+col] & !down[row-col] then
                    begin
                        column[col] := true;
                        up[row+col] := true;
                        down[row-col] := true;
                        place(row+1);
                        column[col] := false;
                        up[row+col] := false;
                        down[row-col] := false
                    end
                end
        end place;

        for i := 1 step 1 until n do column[i] := false;
        for i := 2 step 1 until 2*n do up[i] := false;
        for i := 1-n step 1 until n-1 do down[i] := false;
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
