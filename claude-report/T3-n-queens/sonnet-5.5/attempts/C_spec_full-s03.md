# T3 N-queens · Sonnet 5.5 · C_spec_full · sample 3

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_spec_full.txt) · [Reasoning summary](C_spec_full-s03.reasoning.md) · [Program files](C_spec_full-s03/)

**Result:** correct · time 6 s · 586 output tokens

Condition C: full Revised Report + notes. Batch `sonnet`.

## Answer: correct

**Quick review.** *What it is:* 43 lines, 1 procedure; recursive place; Boolean arrays. *Main pitfalls:* none found by the automatic checks.

File: [answer.alg](C_spec_full-s03/answer.alg)

```algol
begin
    integer n, i, count;
    Boolean array column[1:10], rising[2:20], falling[-9:9];

    procedure place(row);
        value row;
        integer row;
    begin
        integer col;
        if row > n then
            count := count + 1
        else
        begin
            for col := 1 step 1 until n do
            begin
                if !column[col] & !rising[row + col] & !falling[row - col] then
                begin
                    column[col] := true;
                    rising[row + col] := true;
                    falling[row - col] := true;
                    place(row + 1);
                    column[col] := false;
                    rising[row + col] := false;
                    falling[row - col] := false
                end
            end
        end
    end place;

    for i := 1 step 1 until 10 do column[i] := false;
    for i := 2 step 1 until 20 do rising[i] := false;
    for i := -9 step 1 until 9 do falling[i] := false;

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
This program uses a recursive backtracking procedure that places one queen per row. Boolean arrays record which columns and diagonals are already occupied. I haven't compiled or run it here.

```algol
begin
    integer n, i, count;
    Boolean array column[1:10], rising[2:20], falling[-9:9];

    procedure place(row);
        value row;
        integer row;
    begin
        integer col;
        if row > n then
            count := count + 1
        else
        begin
            for col := 1 step 1 until n do
            begin
                if !column[col] & !rising[row + col] & !falling[row - col] then
                begin
                    column[col] := true;
                    rising[row + col] := true;
                    falling[row - col] := true;
                    place(row + 1);
                    column[col] := false;
                    rising[row + col] := false;
                    falling[row - col] := false
                end
            end
        end
    end place;

    for i := 1 step 1 until 10 do column[i] := false;
    for i := 2 step 1 until 20 do rising[i] := false;
    for i := -9 step 1 until 9 do falling[i] := false;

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
