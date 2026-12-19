# T3 N-queens · Opus 5.5 · C_tarn · sample 3

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_tarn.txt) · [Reasoning summary](C_tarn-s03.reasoning.md) · [Program files](C_tarn-s03/)

**Result:** correct · time 6 s · 571 output tokens

Condition C-Tarn: the Tarn report + Tarn notes (ALGOL 60 in disguise), one answer. Batch `pilot`.

## Answer: correct

**Quick review.** *What it is:* 40 lines, 1 procedure; recursive place; Boolean arrays. *Main pitfalls:* none found by the automatic checks.

File: [answer.tarn](C_tarn-s03/answer.tarn)

```tarn
ova
  kam n, count, i;
  hep gos col[1:10], d1[2:20], d2[-9:9];

  mib place(row); yor row; kam row;
  ova
    kam c;
    zu row > n ba count := count + 1
    ko
    ova
      tiv c := 1 nep 1 lum n ra
      ova
        zu !col[c] & !d1[row + c] & !d2[row - c] ba
        ova
          col[c] := jiv;
          d1[row + c] := jiv;
          d2[row - c] := jiv;
          place(row + 1);
          col[c] := kuz;
          d1[row + c] := kuz;
          d2[row - c] := kuz
        eki
      eki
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

  procedure place(row); value row; integer row;
  begin
    integer c;
    if row > n then count := count + 1
    else
    begin
      for c := 1 step 1 until n do
      begin
        if !col[c] & !d1[row + c] & !d2[row - c] then
        begin
          col[c] := true;
          d1[row + c] := true;
          d2[row - c] := true;
          place(row + 1);
          col[c] := false;
          d1[row + c] := false;
          d2[row - c] := false
        end
      end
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
The program places one queen per row and recurses on the next row. Three Boolean arrays mark the occupied columns and the two sets of diagonals. For an n x n board, `row + c` ranges from 2 to 20 and `row - c` from -9 to 9, so the array bounds are fixed at the sizes needed for n = 10. Each recursive call has its own local column variable `c`, and the row is passed by value. I have not compiled or run it.

```tarn
ova
  kam n, count, i;
  hep gos col[1:10], d1[2:20], d2[-9:9];

  mib place(row); yor row; kam row;
  ova
    kam c;
    zu row > n ba count := count + 1
    ko
    ova
      tiv c := 1 nep 1 lum n ra
      ova
        zu !col[c] & !d1[row + c] & !d2[row - c] ba
        ova
          col[c] := jiv;
          d1[row + c] := jiv;
          d2[row - c] := jiv;
          place(row + 1);
          col[c] := kuz;
          d1[row + c] := kuz;
          d2[row - c] := kuz
        eki
      eki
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
