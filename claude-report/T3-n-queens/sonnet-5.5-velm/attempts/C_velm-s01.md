# T3 N-queens · Sonnet 5.5 · C_velm · sample 1

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_velm.txt) · [Reasoning summary](C_velm-s01.reasoning.md) · [Program files](C_velm-s01/)

**Result:** correct · time 14 s · 1,846 output tokens

Condition C-Velm: the Velm report + Velm notes, one answer. Batch `sonnet`.

## Answer: correct

**Quick review.** *What it is:* 40 lines, 2 procedures; recursive place; array bounds computed at run time. *Main pitfalls:* none found by the automatic checks.

File: [answer.velm](C_velm-s01/answer.velm)

```velm
soru
    tek n, count;
    rax n := 1 jeb 1 gom 11 pul
    soru
        hup col[1 : n+1], diagsum[2 : (2*n)+1], diagdif[1-n : n];
        tek i;
        dov place(r);
            tek r;
        soru
            tek c;
            kiv r > n dau
                count := count+1
            mez
                rax c := 1 jeb 1 gom n+1 pul
                    kiv (col[c] = 0) & (diagsum[r+c] = 0) & (diagdif[r-c] = 0) dau
                    soru
                        col[c] := 1;
                        diagsum[r+c] := 1;
                        diagdif[r-c] := 1;
                        place(r+1);
                        col[c] := 0;
                        diagsum[r+c] := 0;
                        diagdif[r-c] := 0
                    nelo
        nelo;

        rax i := 1 jeb 1 gom n+1 pul
            col[i] := 0;
        rax i := 2 jeb 1 gom (2*n)+1 pul
            diagsum[i] := 0;
        rax i := 1-n jeb 1 gom n pul
            diagdif[i] := 0;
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
integer n , count ;
begin if 1 < 11 then for n := 1 , n + 1 while n < 11 do
begin
array col [ 1 : ( n + 1 ) - 1 ] , diagsum [ 2 : ( ( 2 * n ) + 1 ) - 1 ] , diagdif [ 1 - n : n - 1 ] ;
integer i ;
procedure place ( r ) ; value r ;
integer r ;
begin
integer c ;
if r > n then
count := count + 1
else
begin if 1 < ( n + 1 ) then for c := 1 , c + 1 while c < ( n + 1 ) do
if ( col [ c ] = 0 ) & ( diagsum [ r + c ] = 0 ) & ( diagdif [ r - c ] = 0 ) then
begin
col [ c ] := 1 ;
diagsum [ r + c ] := 1 ;
diagdif [ r - c ] := 1 ;
place ( r + 1 ) ;
col [ c ] := 0 ;
diagsum [ r + c ] := 0 ;
diagdif [ r - c ] := 0
end end
end ;

begin if 1 < ( n + 1 ) then for i := 1 , i + 1 while i < ( n + 1 ) do
col [ i ] := 0 end ;
begin if 2 < ( ( 2 * n ) + 1 ) then for i := 2 , i + 1 while i < ( ( 2 * n ) + 1 ) do
diagsum [ i ] := 0 end ;
begin Boolean qxp1x0 ; Boolean procedure qxc1x0 ( c ) ; Boolean c ; begin qxp1x0 := false ; qxc1x0 := c end ; qxp1x0 := true ; for i := ( if qxp1x0 then 1 - n else i + 1 ) while qxc1x0 ( i < n ) do
diagdif [ i ] := 0 end ;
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
The program uses backtracking row by row. It marks occupied columns and both diagonal directions in three arrays.

Several Velm rules differ from common languages, and the program accounts for them:

- **Upper bounds are excluded.** This applies to `jeb … gom` loops and to array bounds.
- **No operator precedence.** Arithmetic is evaluated right to left, so `(2*n)+1` needs its parentheses.
- **`lej` means true** and `pyx` means false.

```velm
soru
    tek n, count;
    rax n := 1 jeb 1 gom 11 pul
    soru
        hup col[1 : n+1], diagsum[2 : (2*n)+1], diagdif[1-n : n];
        tek i;
        dov place(r);
            tek r;
        soru
            tek c;
            kiv r > n dau
                count := count+1
            mez
                rax c := 1 jeb 1 gom n+1 pul
                    kiv (col[c] = 0) & (diagsum[r+c] = 0) & (diagdif[r-c] = 0) dau
                    soru
                        col[c] := 1;
                        diagsum[r+c] := 1;
                        diagdif[r-c] := 1;
                        place(r+1);
                        col[c] := 0;
                        diagsum[r+c] := 0;
                        diagdif[r-c] := 0
                    nelo
        nelo;

        rax i := 1 jeb 1 gom n+1 pul
            col[i] := 0;
        rax i := 2 jeb 1 gom (2*n)+1 pul
            diagsum[i] := 0;
        rax i := 1-n jeb 1 gom n pul
            diagdif[i] := 0;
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
