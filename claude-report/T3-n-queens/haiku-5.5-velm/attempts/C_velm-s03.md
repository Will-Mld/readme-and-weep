# T3 N-queens · Haiku 5.5 · C_velm · sample 3

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_velm.txt) · [Reasoning summary](C_velm-s03.reasoning.md) · [Program files](C_velm-s03/)

**Result:** wrong output · time 36 s · 7,899 output tokens

Condition C-Velm: the Velm report + Velm notes, one answer. Batch `haiku`.

## Answer: wrong output

**Quick review.** *What it is:* 31 lines, 1 procedure; recursive place. *Main pitfalls:* printed 20 numbers, 11 of 20 right; first wrong: #4 is 2, expected 0.

File: [answer.velm](C_velm-s03/answer.velm)

```velm
soru
tek n, cnt, i;
tek hup col[0:20], d1[0:20], d2[0:20];
dov place (r); tek r;
soru
  tek c;
  kiv r=n dau cnt:=cnt+1
  mez
  soru
    rax c:=0 jeb 1 gom n pul
    soru
      kiv (col[c]=0) & (d1[r+c]=0) & (d2[(r-c)+(n-1)]=0) dau
      soru
        col[c]:=1; d1[r+c]:=1; d2[(r-c)+(n-1)]:=1;
        place(r+1);
        col[c]:=0; d1[r+c]:=0; d2[(r-c)+(n-1)]:=0
      nelo
    nelo
  nelo
nelo;
rax n:=1 jeb 1 gom 11 pul
soru
  rax i:=0 jeb 1 gom 20 pul soru col[i]:=0; d1[i]:=0; d2[i]:=0 nelo;
  cnt:=0;
  place(1);
  skn(1, n);
  skn(1, cnt);
  sks(1, "\n")
nelo
nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer n , cnt , i ;
integer array col [ 0 : 19 ] , d1 [ 0 : 19 ] , d2 [ 0 : 19 ] ;
procedure place ( r ) ; value r ; integer r ;
begin
integer c ;
if r = n then cnt := cnt + 1
else
begin
begin if 0 < n then for c := 0 , c + 1 while c < n do
begin
if ( col [ c ] = 0 ) & ( d1 [ r + c ] = 0 ) & ( d2 [ ( r - c ) + ( n - 1 ) ] = 0 ) then
begin
col [ c ] := 1 ; d1 [ r + c ] := 1 ; d2 [ ( r - c ) + ( n - 1 ) ] := 1 ;
place ( r + 1 ) ;
col [ c ] := 0 ; d1 [ r + c ] := 0 ; d2 [ ( r - c ) + ( n - 1 ) ] := 0
end
end end
end
end ;
begin if 1 < 11 then for n := 1 , n + 1 while n < 11 do
begin
begin if 0 < 20 then for i := 0 , i + 1 while i < 20 do begin col [ i ] := 0 ; d1 [ i ] := 0 ; d2 [ i ] := 0 end end ;
cnt := 0 ;
place ( 1 ) ;
outinteger ( 1 , n ) ;
outinteger ( 1 , cnt ) ;
outstring ( 1 , "\n" )
end end
end
```

</details>

Program output:

```
1 1 
2 2 
3 2 
4 4 
5 12 
6 40 
7 94 
8 312 
9 1066 
10 4040
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
```velm
soru
tek n, cnt, i;
tek hup col[0:20], d1[0:20], d2[0:20];
dov place (r); tek r;
soru
  tek c;
  kiv r=n dau cnt:=cnt+1
  mez
  soru
    rax c:=0 jeb 1 gom n pul
    soru
      kiv (col[c]=0) & (d1[r+c]=0) & (d2[(r-c)+(n-1)]=0) dau
      soru
        col[c]:=1; d1[r+c]:=1; d2[(r-c)+(n-1)]:=1;
        place(r+1);
        col[c]:=0; d1[r+c]:=0; d2[(r-c)+(n-1)]:=0
      nelo
    nelo
  nelo
nelo;
rax n:=1 jeb 1 gom 11 pul
soru
  rax i:=0 jeb 1 gom 20 pul soru col[i]:=0; d1[i]:=0; d2[i]:=0 nelo;
  cnt:=0;
  place(1);
  skn(1, n);
  skn(1, cnt);
  sks(1, "\n")
nelo
nelo
```
````

</details>
