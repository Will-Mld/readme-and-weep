# T3 N-queens · Sonnet 5.5 · C_velm · sample 3

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_velm.txt) · [Reasoning summary](C_velm-s03.reasoning.md) · [Program files](C_velm-s03/)

**Result:** correct · time 14 s · 1,898 output tokens

Condition C-Velm: the Velm report + Velm notes, one answer. Batch `sonnet`.

## Answer: correct

**Quick review.** *What it is:* 39 lines, 1 procedure; recursive place; Boolean arrays. *Main pitfalls:* none found by the automatic checks.

File: [answer.velm](C_velm-s03/answer.velm)

```velm
soru
    tek n, count, k;
    cay hup col[1:11];
    cay hup up[2:21];
    cay hup down[-9:10];

    dov place(r); tek r;
    soru
        tek c;
        kiv r = n+1 dau
            count := count+1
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

    rax k := 1 jeb 1 gom 11 pul col[k] := pyx;
    rax k := 2 jeb 1 gom 21 pul up[k] := pyx;
    rax k := -9 jeb 1 gom 10 pul down[k] := pyx;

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
integer n , count , k ;
Boolean array col [ 1 : 10 ] ;
Boolean array up [ 2 : 20 ] ;
Boolean array down [ - 9 : 9 ] ;

procedure place ( r ) ; value r ; integer r ;
begin
integer c ;
if r = ( n + 1 ) then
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

begin if 1 < 11 then for k := 1 , k + 1 while k < 11 do col [ k ] := false end ;
begin if 2 < 21 then for k := 2 , k + 1 while k < 21 do up [ k ] := false end ;
begin if - 9 < 10 then for k := - 9 , k + 1 while k < 10 do down [ k ] := false end ;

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
This program uses a recursive procedure that places one queen per row and tracks which columns and diagonals are occupied.

It relies on these Velm rules, several of which differ from similar languages:

- `lej` means true and `pyx` means false.
- The upper limit of a `jeb ... gom` loop and the upper bound of an array are both exclusive.
- Parameters are passed by value unless they are listed after `vok`.

```velm
soru
    tek n, count, k;
    cay hup col[1:11];
    cay hup up[2:21];
    cay hup down[-9:10];

    dov place(r); tek r;
    soru
        tek c;
        kiv r = n+1 dau
            count := count+1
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

    rax k := 1 jeb 1 gom 11 pul col[k] := pyx;
    rax k := 2 jeb 1 gom 21 pul up[k] := pyx;
    rax k := -9 jeb 1 gom 10 pul down[k] := pyx;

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
