# T3 N-queens · Opus 5.5 · C_tarn · sample 1

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_tarn.txt) · [Reasoning summary](C_tarn-s01.reasoning.md) · [Program files](C_tarn-s01/)

**Result:** correct · time 7 s · 661 output tokens

Condition C-Tarn: the Tarn report + Tarn notes (ALGOL 60 in disguise), one answer. Batch `pilot`.

## Answer: correct

**Quick review.** *What it is:* 36 lines, 1 procedure; recursive place; Boolean arrays. *Main pitfalls:* none found by the automatic checks.

File: [answer.tarn](C_tarn-s01/answer.tarn)

```tarn
ova
  kam n, count, i;
  hep gos col[1:10], d1[2:20], d2[-9:9];

  mib place(r); yor r; kam r;
  ova
    kam c;
    zu r > n ba count := count + 1
    ko
      tiv c := 1 nep 1 lum n ra
        zu !col[c] & !d1[r+c] & !d2[r-c] ba
        ova
          col[c] := jiv;
          d1[r+c] := jiv;
          d2[r-c] := jiv;
          place(r+1);
          col[c] := kuz;
          d1[r+c] := kuz;
          d2[r-c] := kuz
        eki
  eki;

  tiv i := 1 nep 1 lum 10 ra col[i] := kuz;
  tiv i := 2 nep 1 lum 20 ra d1[i] := kuz;
  tiv i := -9 nep 1 lum 9 ra d2[i] := kuz;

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
  Boolean array col[1:10], d1[2:20], d2[-9:9];

  procedure place(r); value r; integer r;
  begin
    integer c;
    if r > n then count := count + 1
    else
      for c := 1 step 1 until n do
        if !col[c] & !d1[r+c] & !d2[r-c] then
        begin
          col[c] := true;
          d1[r+c] := true;
          d2[r-c] := true;
          place(r+1);
          col[c] := false;
          d1[r+c] := false;
          d2[r-c] := false
        end
  end;

  for i := 1 step 1 until 10 do col[i] := false;
  for i := 2 step 1 until 20 do d1[i] := false;
  for i := -9 step 1 until 9 do d2[i] := false;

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
The program places queens row by row. Three Boolean arrays mark the occupied columns and both sets of diagonals, so each square can be checked directly. The recursive procedure `place` tries every free column in a row, marks it, recurses to the next row, and then unmarks it. When the row number exceeds n, a full placement has been found and the count goes up by one.

- **Array bounds:** columns run 1 to 10, the sum diagonals (row + column) run 2 to 20, and the difference diagonals (row − column) run −9 to 9. These constants cover every board size up to 10.
- **Recursion:** the row parameter is called by value, and the loop variable `c` is local to the procedure body, so each level of recursion keeps its own copy.

I have not compiled or run it.

```tarn
ova
  kam n, count, i;
  hep gos col[1:10], d1[2:20], d2[-9:9];

  mib place(r); yor r; kam r;
  ova
    kam c;
    zu r > n ba count := count + 1
    ko
      tiv c := 1 nep 1 lum n ra
        zu !col[c] & !d1[r+c] & !d2[r-c] ba
        ova
          col[c] := jiv;
          d1[r+c] := jiv;
          d2[r-c] := jiv;
          place(r+1);
          col[c] := kuz;
          d1[r+c] := kuz;
          d2[r-c] := kuz
        eki
  eki;

  tiv i := 1 nep 1 lum 10 ra col[i] := kuz;
  tiv i := 2 nep 1 lum 20 ra d1[i] := kuz;
  tiv i := -9 nep 1 lum 9 ra d2[i] := kuz;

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
