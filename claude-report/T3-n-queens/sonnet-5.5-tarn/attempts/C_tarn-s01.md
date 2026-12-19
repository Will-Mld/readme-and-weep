# T3 N-queens · Sonnet 5.5 · C_tarn · sample 1

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_tarn.txt) · [Reasoning summary](C_tarn-s01.reasoning.md) · [Program files](C_tarn-s01/)

**Result:** correct · time 8 s · 928 output tokens

Condition C-Tarn: the Tarn report + Tarn notes (ALGOL 60 in disguise), one answer. Batch `sonnet`.

## Answer: correct

**Quick review.** *What it is:* 37 lines, 1 procedure; recursive place; Boolean arrays. *Main pitfalls:* none found by the automatic checks.

File: [answer.tarn](C_tarn-s01/answer.tarn)

```tarn
ova
    kam n, count, i;
    hep gos col[1:10], up[2:20], down[-9:9];

    mib place(row); yor row; kam row;
    ova
        kam c;
        zu row > n ba
            count := count + 1
        ko
            tiv c := 1 nep 1 lum n ra
                zu !col[c] & !up[row+c] & !down[row-c] ba
                ova
                    col[c] := jiv;
                    up[row+c] := jiv;
                    down[row-c] := jiv;
                    place(row+1);
                    col[c] := kuz;
                    up[row+c] := kuz;
                    down[row-c] := kuz
                eki
    eki;

    tiv i := 1 nep 1 lum 10 ra col[i] := kuz;
    tiv i := 2 nep 1 lum 20 ra up[i] := kuz;
    tiv i := -9 nep 1 lum 9 ra down[i] := kuz;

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
    Boolean array col[1:10], up[2:20], down[-9:9];

    procedure place(row); value row; integer row;
    begin
        integer c;
        if row > n then
            count := count + 1
        else
            for c := 1 step 1 until n do
                if !col[c] & !up[row+c] & !down[row-c] then
                begin
                    col[c] := true;
                    up[row+c] := true;
                    down[row-c] := true;
                    place(row+1);
                    col[c] := false;
                    up[row+c] := false;
                    down[row-c] := false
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
```tarn
ova
    kam n, count, i;
    hep gos col[1:10], up[2:20], down[-9:9];

    mib place(row); yor row; kam row;
    ova
        kam c;
        zu row > n ba
            count := count + 1
        ko
            tiv c := 1 nep 1 lum n ra
                zu !col[c] & !up[row+c] & !down[row-c] ba
                ova
                    col[c] := jiv;
                    up[row+c] := jiv;
                    down[row-c] := jiv;
                    place(row+1);
                    col[c] := kuz;
                    up[row+c] := kuz;
                    down[row-c] := kuz
                eki
    eki;

    tiv i := 1 nep 1 lum 10 ra col[i] := kuz;
    tiv i := 2 nep 1 lum 20 ra up[i] := kuz;
    tiv i := -9 nep 1 lum 9 ra down[i] := kuz;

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
