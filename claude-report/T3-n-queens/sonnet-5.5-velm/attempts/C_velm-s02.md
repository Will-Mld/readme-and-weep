# T3 N-queens · Sonnet 5.5 · C_velm · sample 2

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_velm.txt) · [Reasoning summary](C_velm-s02.reasoning.md) · [Program files](C_velm-s02/)

**Result:** correct · time 13 s · 1,669 output tokens

Condition C-Velm: the Velm report + Velm notes, one answer. Batch `sonnet`.

## Answer: correct

**Quick review.** *What it is:* 42 lines, 1 procedure; recursive place; Boolean arrays. *Main pitfalls:* none found by the automatic checks.

File: [answer.velm](C_velm-s02/answer.velm)

```velm
soru
    tek n, i, count;
    cay hup col[1:11];
    cay hup up[2:21];
    cay hup down[-9:10];

    dov place(r);
    tek r;
    soru
        tek c;
        kiv r > n dau
            count := count + 1
        mez
            rax c := 1 jeb 1 gom n+1 pul
                kiv !col[c] & !up[r+c] & !down[r-c] dau
                soru
                    col[c] := lej;
                    up[r+c] := lej;
                    down[r-c] := lej;
                    place(r+1);
                    col[c] := pyx;
                    up[r+c] := pyx;
                    down[r-c] := pyx
                nelo
    nelo;

    rax n := 1 jeb 1 gom 11 pul
    soru
        rax i := 1 jeb 1 gom 11 pul
            col[i] := pyx;
        rax i := 2 jeb 1 gom 21 pul
            up[i] := pyx;
        rax i := -9 jeb 1 gom 10 pul
            down[i] := pyx;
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
Boolean array col [ 1 : 10 ] ;
Boolean array up [ 2 : 20 ] ;
Boolean array down [ - 9 : 9 ] ;

procedure place ( r ) ; value r ;
integer r ;
begin
integer c ;
if r > n then
count := count + 1
else
begin if 1 < ( n + 1 ) then for c := 1 , c + 1 while c < ( n + 1 ) do
if ! col [ c ] & ! up [ r + c ] & ! down [ r - c ] then
begin
col [ c ] := true ;
up [ r + c ] := true ;
down [ r - c ] := true ;
place ( r + 1 ) ;
col [ c ] := false ;
up [ r + c ] := false ;
down [ r - c ] := false
end end
end ;

begin if 1 < 11 then for n := 1 , n + 1 while n < 11 do
begin
begin if 1 < 11 then for i := 1 , i + 1 while i < 11 do
col [ i ] := false end ;
begin if 2 < 21 then for i := 2 , i + 1 while i < 21 do
up [ i ] := false end ;
begin if - 9 < 10 then for i := - 9 , i + 1 while i < 10 do
down [ i ] := false end ;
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
This program uses several Velm rules that differ from similar languages:

- `lej` means true and `pyx` means false.
- A `jeb ... gom` loop stops before reaching its end value.
- Array upper bounds are also exclusive.
- Parameters not listed in `vok` are passed by value, so each recursive call gets its own copy of the row number.

The program has not been compiled or run here.

```velm
soru
    tek n, i, count;
    cay hup col[1:11];
    cay hup up[2:21];
    cay hup down[-9:10];

    dov place(r);
    tek r;
    soru
        tek c;
        kiv r > n dau
            count := count + 1
        mez
            rax c := 1 jeb 1 gom n+1 pul
                kiv !col[c] & !up[r+c] & !down[r-c] dau
                soru
                    col[c] := lej;
                    up[r+c] := lej;
                    down[r-c] := lej;
                    place(r+1);
                    col[c] := pyx;
                    up[r+c] := pyx;
                    down[r-c] := pyx
                nelo
    nelo;

    rax n := 1 jeb 1 gom 11 pul
    soru
        rax i := 1 jeb 1 gom 11 pul
            col[i] := pyx;
        rax i := 2 jeb 1 gom 21 pul
            up[i] := pyx;
        rax i := -9 jeb 1 gom 10 pul
            down[i] := pyx;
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
