# T3 N-queens · Sonnet 5.5 · A_notes · sample 2

[Back to the cell](../README.md) · [Exact prompt](../prompts/A_notes.txt) · [Reasoning summary](A_notes-s02.reasoning.md) · [Program files](A_notes-s02/)

**Result:** correct · time 5 s · 501 output tokens

Condition A: implementation notes only. Batch `sonnet`.

## Answer: correct

**Quick review.** *What it is:* 40 lines, 1 procedure; recursive place; Boolean arrays. *Main pitfalls:* none found by the automatic checks.

File: [answer.alg](A_notes-s02/answer.alg)

```algol
begin
    integer n, count;
    Boolean array col[1:10], up[2:20], down[-9:9];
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
    end;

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
This program uses a recursive procedure that places one queen per row. Boolean arrays record which columns and diagonals are already taken, so each square is checked in constant time. I haven't compiled or run it here.

```algol
begin
    integer n, count;
    Boolean array col[1:10], up[2:20], down[-9:9];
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
    end;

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
