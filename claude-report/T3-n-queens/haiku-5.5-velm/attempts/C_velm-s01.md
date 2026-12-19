# T3 N-queens · Haiku 5.5 · C_velm · sample 1

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_velm.txt) · [Reasoning summary](C_velm-s01.reasoning.md) · [Program files](C_velm-s01/)

**Result:** correct · time 42 s · 9,395 output tokens

Condition C-Velm: the Velm report + Velm notes, one answer. Batch `haiku`.

## Answer: correct

**Quick review.** *What it is:* 27 lines, 1 procedure; recursive place. *Main pitfalls:* none found by the automatic checks.

File: [answer.velm](C_velm-s01/answer.velm)

```velm
soru
tek n, cnt, i;
tek hup col[0:25], d1[0:25], d2[0:25];
dov place (r); tek r;
soru tek c;
kiv r=n dau cnt:=cnt+1 mez
soru
rax c:=0 jeb 1 gom n pul
kiv col[c]=0 & d1[r+c]=0 & d2[(r+n-1)-c]=0 dau
soru
col[c]:=1; d1[r+c]:=1; d2[(r+n-1)-c]:=1;
place(r+1);
col[c]:=0; d1[r+c]:=0; d2[(r+n-1)-c]:=0
nelo
nelo
nelo;
rax n:=1 jeb 1 gom 11 pul
soru
cnt:=0;
rax i:=0 jeb 1 gom 25 pul soru col[i]:=0; d1[i]:=0; d2[i]:=0 nelo;
place(0);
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
integer array col [ 0 : 24 ] , d1 [ 0 : 24 ] , d2 [ 0 : 24 ] ;
procedure place ( r ) ; value r ; integer r ;
begin integer c ;
if r = n then cnt := cnt + 1 else
begin
begin if 0 < n then for c := 0 , c + 1 while c < n do
if col [ c ] = 0 & d1 [ r + c ] = 0 & d2 [ ( r + ( n - 1 ) ) - c ] = 0 then
begin
col [ c ] := 1 ; d1 [ r + c ] := 1 ; d2 [ ( r + ( n - 1 ) ) - c ] := 1 ;
place ( r + 1 ) ;
col [ c ] := 0 ; d1 [ r + c ] := 0 ; d2 [ ( r + ( n - 1 ) ) - c ] := 0
end end
end
end ;
begin if 1 < 11 then for n := 1 , n + 1 while n < 11 do
begin
cnt := 0 ;
begin if 0 < 25 then for i := 0 , i + 1 while i < 25 do begin col [ i ] := 0 ; d1 [ i ] := 0 ; d2 [ i ] := 0 end end ;
place ( 0 ) ;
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
```velm
soru
tek n, cnt, i;
tek hup col[0:25], d1[0:25], d2[0:25];
dov place (r); tek r;
soru tek c;
kiv r=n dau cnt:=cnt+1 mez
soru
rax c:=0 jeb 1 gom n pul
kiv col[c]=0 & d1[r+c]=0 & d2[(r+n-1)-c]=0 dau
soru
col[c]:=1; d1[r+c]:=1; d2[(r+n-1)-c]:=1;
place(r+1);
col[c]:=0; d1[r+c]:=0; d2[(r+n-1)-c]:=0
nelo
nelo
nelo;
rax n:=1 jeb 1 gom 11 pul
soru
cnt:=0;
rax i:=0 jeb 1 gom 25 pul soru col[i]:=0; d1[i]:=0; d2[i]:=0 nelo;
place(0);
skn(1, n);
skn(1, cnt);
sks(1, "\n")
nelo
nelo
```
````

</details>
