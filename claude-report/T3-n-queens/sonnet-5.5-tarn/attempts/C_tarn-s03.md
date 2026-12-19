# T3 N-queens · Sonnet 5.5 · C_tarn · sample 3

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_tarn.txt) · [Reasoning summary](C_tarn-s03.reasoning.md) · [Program files](C_tarn-s03/)

**Result:** correct · time 8 s · 895 output tokens

Condition C-Tarn: the Tarn report + Tarn notes (ALGOL 60 in disguise), one answer. Batch `sonnet`.

## Answer: correct

**Quick review.** *What it is:* 31 lines, 1 procedure; recursive place. *Main pitfalls:* none found by the automatic checks.

File: [answer.tarn](C_tarn-s03/answer.tarn)

```tarn
ova
    kam n, count, i;
    kam gos col[1:10], up[2:20], down[-9:9];

    mib place(r); yor r; kam r;
    ova
        kam c;
        tiv c := 1 nep 1 lum n ra
            zu col[c] = 0 & up[r+c] = 0 & down[r-c] = 0 ba
            ova
                col[c] := up[r+c] := down[r-c] := 1;
                zu r = n ba count := count + 1
                ko place(r+1);
                col[c] := up[r+c] := down[r-c] := 0
            eki
    eki;

    tiv i := 1 nep 1 lum 10 ra col[i] := 0;
    tiv i := 2 nep 1 lum 20 ra up[i] := 0;
    tiv i := -9 nep 1 lum 9 ra down[i] := 0;

    tiv n := 1 nep 1 lum 10 ra
    ova
        count := 0;
        place(1);
        emitn(1, n);
        emitn(1, count);
        emits(1, "\n")
    eki
eki
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
    integer n, count, i;
    integer array col[1:10], up[2:20], down[-9:9];

    procedure place(r); value r; integer r;
    begin
        integer c;
        for c := 1 step 1 until n do
            if col[c] = 0 & up[r+c] = 0 & down[r-c] = 0 then
            begin
                col[c] := up[r+c] := down[r-c] := 1;
                if r = n then count := count + 1
                else place(r+1);
                col[c] := up[r+c] := down[r-c] := 0
            end
    end;

    for i := 1 step 1 until 10 do col[i] := 0;
    for i := 2 step 1 until 20 do up[i] := 0;
    for i := -9 step 1 until 9 do down[i] := 0;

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

</details>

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
This program uses a recursive procedure `place` that puts one queen in each row. Three arrays mark which columns and diagonals are already occupied. I haven't compiled or run it, since I have no tools for that here.

```tarn
ova
    kam n, count, i;
    kam gos col[1:10], up[2:20], down[-9:9];

    mib place(r); yor r; kam r;
    ova
        kam c;
        tiv c := 1 nep 1 lum n ra
            zu col[c] = 0 & up[r+c] = 0 & down[r-c] = 0 ba
            ova
                col[c] := up[r+c] := down[r-c] := 1;
                zu r = n ba count := count + 1
                ko place(r+1);
                col[c] := up[r+c] := down[r-c] := 0
            eki
    eki;

    tiv i := 1 nep 1 lum 10 ra col[i] := 0;
    tiv i := 2 nep 1 lum 20 ra up[i] := 0;
    tiv i := -9 nep 1 lum 9 ra down[i] := 0;

    tiv n := 1 nep 1 lum 10 ra
    ova
        count := 0;
        place(1);
        emitn(1, n);
        emitn(1, count);
        emits(1, "\n")
    eki
eki
```
````

</details>
