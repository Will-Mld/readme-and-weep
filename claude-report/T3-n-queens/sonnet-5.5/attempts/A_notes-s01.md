# T3 N-queens · Sonnet 5.5 · A_notes · sample 1

[Back to the cell](../README.md) · [Exact prompt](../prompts/A_notes.txt) · [Reasoning summary](A_notes-s01.reasoning.md) · [Program files](A_notes-s01/)

**Result:** correct · time 6 s · 509 output tokens

Condition A: implementation notes only. Batch `sonnet`.

## Answer: correct

**Quick review.** *What it is:* 36 lines, 1 procedure; recursive place; Boolean arrays; array bounds computed at run time. *Main pitfalls:* none found by the automatic checks.

File: [answer.alg](A_notes-s01/answer.alg)

```algol
begin
    integer n;

    for n := 1 step 1 until 10 do
    begin
        integer count, i;
        Boolean array col[1:n], diag1[2:2*n], diag2[1-n:n-1];

        procedure place(row);
            value row;
            integer row;
        begin
            integer c;
            if row > n then
                count := count + 1
            else
                for c := 1 step 1 until n do
                    if !col[c] & !diag1[row+c] & !diag2[row-c] then
                    begin
                        col[c] := diag1[row+c] := diag2[row-c] := true;
                        place(row + 1);
                        col[c] := diag1[row+c] := diag2[row-c] := false
                    end
        end place;

        for i := 1 step 1 until n do col[i] := false;
        for i := 2 step 1 until 2*n do diag1[i] := false;
        for i := 1-n step 1 until n-1 do diag2[i] := false;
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
The program uses a recursive procedure that places one queen per row. Boolean arrays record which columns and diagonals are already occupied, so each square can be checked immediately.

```algol
begin
    integer n;

    for n := 1 step 1 until 10 do
    begin
        integer count, i;
        Boolean array col[1:n], diag1[2:2*n], diag2[1-n:n-1];

        procedure place(row);
            value row;
            integer row;
        begin
            integer c;
            if row > n then
                count := count + 1
            else
                for c := 1 step 1 until n do
                    if !col[c] & !diag1[row+c] & !diag2[row-c] then
                    begin
                        col[c] := diag1[row+c] := diag2[row-c] := true;
                        place(row + 1);
                        col[c] := diag1[row+c] := diag2[row-c] := false
                    end
        end place;

        for i := 1 step 1 until n do col[i] := false;
        for i := 2 step 1 until 2*n do diag1[i] := false;
        for i := 1-n step 1 until n-1 do diag2[i] := false;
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
