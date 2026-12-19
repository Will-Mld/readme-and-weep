# T3 N-queens · Sonnet 5.5 · C_spec_full · sample 1

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_spec_full.txt) · [Reasoning summary](C_spec_full-s01.reasoning.md) · [Program files](C_spec_full-s01/)

**Result:** correct · time 6 s · 669 output tokens

Condition C: full Revised Report + notes. Batch `sonnet`.

## Answer: correct

**Quick review.** *What it is:* 47 lines, 1 procedure; recursive place; Boolean arrays. *Main pitfalls:* none found by the automatic checks.

File: [answer.alg](C_spec_full-s01/answer.alg)

```algol
begin
    integer n, count;

    begin
        Boolean array column[1:10];
        Boolean array diagup[2:20];
        Boolean array diagdown[-9:9];
        integer i;

        procedure place(row, size);
            value row, size;
            integer row, size;
        begin
            integer c;
            if row > size then
                count := count + 1
            else
                for c := 1 step 1 until size do
                begin
                    if !column[c] & !diagup[row + c] & !diagdown[row - c] then
                    begin
                        column[c] := true;
                        diagup[row + c] := true;
                        diagdown[row - c] := true;
                        place(row + 1, size);
                        column[c] := false;
                        diagup[row + c] := false;
                        diagdown[row - c] := false
                    end
                end
        end place;

        for i := 1 step 1 until 10 do column[i] := false;
        for i := 2 step 1 until 20 do diagup[i] := false;
        for i := -9 step 1 until 9 do diagdown[i] := false;

        for n := 1 step 1 until 10 do
        begin
            count := 0;
            place(1, n);
            outinteger(1, n);
            outinteger(1, count);
            outstring(1, "\n")
        end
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
This program uses a recursive procedure, `place`, which puts one queen in each row. Three Boolean arrays record which columns and diagonals are already occupied, so each square can be tested immediately. I haven't compiled or run it.

```algol
begin
    integer n, count;

    begin
        Boolean array column[1:10];
        Boolean array diagup[2:20];
        Boolean array diagdown[-9:9];
        integer i;

        procedure place(row, size);
            value row, size;
            integer row, size;
        begin
            integer c;
            if row > size then
                count := count + 1
            else
                for c := 1 step 1 until size do
                begin
                    if !column[c] & !diagup[row + c] & !diagdown[row - c] then
                    begin
                        column[c] := true;
                        diagup[row + c] := true;
                        diagdown[row - c] := true;
                        place(row + 1, size);
                        column[c] := false;
                        diagup[row + c] := false;
                        diagdown[row - c] := false
                    end
                end
        end place;

        for i := 1 step 1 until 10 do column[i] := false;
        for i := 2 step 1 until 20 do diagup[i] := false;
        for i := -9 step 1 until 9 do diagdown[i] := false;

        for n := 1 step 1 until 10 do
        begin
            count := 0;
            place(1, n);
            outinteger(1, n);
            outinteger(1, count);
            outstring(1, "\n")
        end
    end
end
```
````

</details>
