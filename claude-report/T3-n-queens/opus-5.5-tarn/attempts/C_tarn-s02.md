# T3 N-queens · Opus 5.5 · C_tarn · sample 2

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_tarn.txt) · [Reasoning summary](C_tarn-s02.reasoning.md) · [Program files](C_tarn-s02/)

**Result:** correct · time 6 s · 574 output tokens

Condition C-Tarn: the Tarn report + Tarn notes (ALGOL 60 in disguise), one answer. Batch `pilot`.

## Answer: correct

**Quick review.** *What it is:* 36 lines, 1 procedure; recursive place; Boolean arrays. *Main pitfalls:* none found by the automatic checks.

File: [answer.tarn](C_tarn-s02/answer.tarn)

```tarn
ova
  kam n, count, i;
  hep gos c[1:10], d[2:20], e[-9:9];

  mib place(r); yor r; kam r;
  ova
    kam j;
    zu r > n ba count := count + 1
    ko
      tiv j := 1 nep 1 lum n ra
        zu !c[j] & !d[r+j] & !e[r-j] ba
        ova
          c[j] := jiv;
          d[r+j] := jiv;
          e[r-j] := jiv;
          place(r+1);
          c[j] := kuz;
          d[r+j] := kuz;
          e[r-j] := kuz
        eki
  eki;

  tiv i := 1 nep 1 lum 10 ra c[i] := kuz;
  tiv i := 2 nep 1 lum 20 ra d[i] := kuz;
  tiv i := -9 nep 1 lum 9 ra e[i] := kuz;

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
  Boolean array c[1:10], d[2:20], e[-9:9];

  procedure place(r); value r; integer r;
  begin
    integer j;
    if r > n then count := count + 1
    else
      for j := 1 step 1 until n do
        if !c[j] & !d[r+j] & !e[r-j] then
        begin
          c[j] := true;
          d[r+j] := true;
          e[r-j] := true;
          place(r+1);
          c[j] := false;
          d[r+j] := false;
          e[r-j] := false
        end
  end;

  for i := 1 step 1 until 10 do c[i] := false;
  for i := 2 step 1 until 20 do d[i] := false;
  for i := -9 step 1 until 9 do e[i] := false;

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
The program tries each column in the current row and recurses to the next row. Boolean arrays record which columns and diagonals are already occupied.

- **Columns:** `c[j]` is true when column j is taken.
- **Diagonals:** `d[r+j]` ranges over 2 to 20, and `e[r-j]` ranges over -9 to 9.
- **Loop variable:** `j` is declared local to the procedure body, so each recursive call has its own copy. The row `r` is passed by value.

I have not compiled or run this.

```tarn
ova
  kam n, count, i;
  hep gos c[1:10], d[2:20], e[-9:9];

  mib place(r); yor r; kam r;
  ova
    kam j;
    zu r > n ba count := count + 1
    ko
      tiv j := 1 nep 1 lum n ra
        zu !c[j] & !d[r+j] & !e[r-j] ba
        ova
          c[j] := jiv;
          d[r+j] := jiv;
          e[r-j] := jiv;
          place(r+1);
          c[j] := kuz;
          d[r+j] := kuz;
          e[r-j] := kuz
        eki
  eki;

  tiv i := 1 nep 1 lum 10 ra c[i] := kuz;
  tiv i := 2 nep 1 lum 20 ra d[i] := kuz;
  tiv i := -9 nep 1 lum 9 ra e[i] := kuz;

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
