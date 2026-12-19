# T3 N-queens · Sonnet 5.5 · C_spec_full · sample 2

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_spec_full.txt) · [Reasoning summary](C_spec_full-s02.reasoning.md) · [Program files](C_spec_full-s02/)

**Result:** correct · time 6 s · 635 output tokens

Condition C: full Revised Report + notes. Batch `sonnet`.

## Answer: correct

**Quick review.** *What it is:* 39 lines, 1 procedure; recursive place; Boolean arrays. *Main pitfalls:* none found by the automatic checks.

File: [answer.alg](C_spec_full-s02/answer.alg)

```algol
begin
    integer n, k, count;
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
    end place;

    for k := 1 step 1 until 10 do col[k] := false;
    for k := 2 step 1 until 20 do up[k] := false;
    for k := -9 step 1 until 9 do down[k] := false;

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
The program uses a recursive procedure, `place`, which puts one queen in each row. Three Boolean arrays record which columns and diagonals are already occupied, so each square can be tested in constant time.

```algol
begin
    integer n, k, count;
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
    end place;

    for k := 1 step 1 until 10 do col[k] := false;
    for k := 2 step 1 until 20 do up[k] := false;
    for k := -9 step 1 until 9 do down[k] := false;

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
