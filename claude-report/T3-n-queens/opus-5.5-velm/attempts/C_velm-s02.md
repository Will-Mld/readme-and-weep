# T3 N-queens · Opus 5.5 · C_velm · sample 2

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_velm.txt) · [Reasoning summary](C_velm-s02.reasoning.md) · [Program files](C_velm-s02/)

**Result:** correct · time 12 s · 1,000 output tokens

Condition C-Velm: the Velm report + Velm notes, one answer. Batch `velm`.

## Answer: correct

**Quick review.** *What it is:* 36 lines, 1 procedure; recursive place; Boolean arrays. *Main pitfalls:* none found by the automatic checks.

File: [answer.velm](C_velm-s02/answer.velm)

```velm
soru
  tek n, i, count;
  cay hup col[1:11], da[2:21], db[-9:10];

  dov place(r); tek r;
  soru
    tek c;
    kiv r > n dau count := count + 1
    mez
      rax c := 1 jeb 1 gom n+1 pul
        kiv !col[c] & !da[r+c] & !db[r-c] dau
        soru
          col[c] := lej;
          da[r+c] := lej;
          db[r-c] := lej;
          place(r+1);
          col[c] := pyx;
          da[r+c] := pyx;
          db[r-c] := pyx
        nelo
  nelo;

  rax i := 1 jeb 1 gom 11 pul col[i] := pyx;
  rax i := 2 jeb 1 gom 21 pul da[i] := pyx;
  rax i := -9 jeb 1 gom 10 pul db[i] := pyx;

  rax n := 1 jeb 1 gom 11 pul
  soru
    count := 0;
    place(1);
    skn(1, n);
    skn(1, count);
    sks(1, "\n")
  nelo
nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer n , i , count ;
Boolean array col [ 1 : 10 ] , da [ 2 : 20 ] , db [ - 9 : 9 ] ;

procedure place ( r ) ; value r ; integer r ;
begin
integer c ;
if r > n then count := count + 1
else
begin if 1 < ( n + 1 ) then for c := 1 , c + 1 while c < ( n + 1 ) do
if ! col [ c ] & ! da [ r + c ] & ! db [ r - c ] then
begin
col [ c ] := true ;
da [ r + c ] := true ;
db [ r - c ] := true ;
place ( r + 1 ) ;
col [ c ] := false ;
da [ r + c ] := false ;
db [ r - c ] := false
end end
end ;

begin if 1 < 11 then for i := 1 , i + 1 while i < 11 do col [ i ] := false end ;
begin if 2 < 21 then for i := 2 , i + 1 while i < 21 do da [ i ] := false end ;
begin if - 9 < 10 then for i := - 9 , i + 1 while i < 10 do db [ i ] := false end ;

begin if 1 < 11 then for n := 1 , n + 1 while n < 11 do
begin
count := 0 ;
place ( 1 ) ;
outinteger ( 1 , n ) ;
outinteger ( 1 , count ) ;
outstring ( 1 , "\n" )
end end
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
This program uses a recursive procedure `place(r)` that tries every column in row `r`, with Boolean arrays marking the occupied columns and diagonals. In Velm, the `gom` limit and array upper bounds are exclusive, so the loops run to `n+1` and the arrays are declared one past their last index. I haven't compiled or run it.

```velm
soru
  tek n, i, count;
  cay hup col[1:11], da[2:21], db[-9:10];

  dov place(r); tek r;
  soru
    tek c;
    kiv r > n dau count := count + 1
    mez
      rax c := 1 jeb 1 gom n+1 pul
        kiv !col[c] & !da[r+c] & !db[r-c] dau
        soru
          col[c] := lej;
          da[r+c] := lej;
          db[r-c] := lej;
          place(r+1);
          col[c] := pyx;
          da[r+c] := pyx;
          db[r-c] := pyx
        nelo
  nelo;

  rax i := 1 jeb 1 gom 11 pul col[i] := pyx;
  rax i := 2 jeb 1 gom 21 pul da[i] := pyx;
  rax i := -9 jeb 1 gom 10 pul db[i] := pyx;

  rax n := 1 jeb 1 gom 11 pul
  soru
    count := 0;
    place(1);
    skn(1, n);
    skn(1, count);
    sks(1, "\n")
  nelo
nelo
```
````

</details>
