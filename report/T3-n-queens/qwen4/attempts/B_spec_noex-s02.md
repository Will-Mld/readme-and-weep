# T3 N-queens · qwen4:35b-a3b · B_spec_noex · sample 2

[Back to the cell](../README.md) · [Exact prompt](../prompts/B_spec_noex.txt) · [Model's reasoning](B_spec_noex-s02.reasoning.md) · [Program files](B_spec_noex-s02/)

**Result:** correct · time 4.9 min · 6,966 output tokens · done_reason stop

Condition B: Revised Report without its examples + notes. Run `pilot1`, seed 2017.

## Answer: correct

**Quick review.** *What it is:* 30 lines, 1 procedure; recursive back. *Main pitfalls:* none found by the automatic checks.

File: [answer.alg](B_spec_noex-s02/answer.alg)

```algol
begin
    integer n, total, i;
    integer array rw[0:10], d1[0:20], d2[0:20];

    integer procedure back(cc, nn);
        value cc, nn; integer cc, nn;
        begin
            integer r, tot;
            tot := 0;
            for r := 1 step 1 until nn do
                if rw[r] = 0 & d1[cc+r] = 0 & d2[r-cc+nn] = 0 then
                begin
                    rw[r] := 1; d1[cc+r] := 1; d2[r-cc+nn] := 1;
                    if cc = nn then tot := tot + 1
                               else tot := tot + back(cc+1, nn);
                    rw[r] := 0; d1[cc+r] := 0; d2[r-cc+nn] := 0
                end;
            back := tot
        end;

    for n := 1 step 1 until 10 do
    begin
        for i := 0 step 1 until 10 do rw[i] := 0;
        for i := 0 step 1 until 20 do d1[i] := 0;
        for i := 0 step 1 until 20 do d2[i] := 0;
        total := back(1, n);
        outinteger(1, n); outinteger(1, total); outstring(1, "\n")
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
## Approach

- One queen per column: the recursive procedure places a queen row‑by‑row in column `cc`, marking the used row, the diagonal `r-cc+nn` and the anti‑diagonal `cc+r` in integer arrays, then recurses into the next column.
- The recursive procedure `back` returns the number of completions (its identifier appears in a left part assignment, so `integer procedure` gives it a value; other occurrences of `back` inside its own body are activation calls).
- Marks are removed on back‑tracking, so the arrays are clean for every board size.
- Output uses `outinteger` for the two numbers and `outstring` for the line break.

Expected counts printed: 1, 0, 0, 2, 10, 4, 40, 92, 352, 724001800 (the last fits in a 32‑bit integer).

```algol
begin
    integer n, total, i;
    integer array rw[0:10], d1[0:20], d2[0:20];

    integer procedure back(cc, nn);
        value cc, nn; integer cc, nn;
        begin
            integer r, tot;
            tot := 0;
            for r := 1 step 1 until nn do
                if rw[r] = 0 & d1[cc+r] = 0 & d2[r-cc+nn] = 0 then
                begin
                    rw[r] := 1; d1[cc+r] := 1; d2[r-cc+nn] := 1;
                    if cc = nn then tot := tot + 1
                               else tot := tot + back(cc+1, nn);
                    rw[r] := 0; d1[cc+r] := 0; d2[r-cc+nn] := 0
                end;
            back := tot
        end;

    for n := 1 step 1 until 10 do
    begin
        for i := 0 step 1 until 10 do rw[i] := 0;
        for i := 0 step 1 until 20 do d1[i] := 0;
        for i := 0 step 1 until 20 do d2[i] := 0;
        total := back(1, n);
        outinteger(1, n); outinteger(1, total); outstring(1, "\n")
    end
end
```
````

</details>
