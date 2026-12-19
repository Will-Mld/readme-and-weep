# T3 N-queens · Haiku 5.5 · C_velm · sample 2

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_velm.txt) · [Reasoning summary](C_velm-s02.reasoning.md) · [Program files](C_velm-s02/)

**Result:** runtime error · time 36 s · 7,750 output tokens

Condition C-Velm: the Velm report + Velm notes, one answer. Batch `haiku`.

## Answer: runtime error

**Quick review.** *What it is:* 27 lines, 1 procedure; recursive place. *Main pitfalls:* runtime error: fault: value of subscript expression not within declared bounds of array.

File: [answer.velm](C_velm-s02/answer.velm)

```velm
soru
tek n, count, k;
hup col[0:10], d1[0:20], d2[0:20];
dov place (r); tek r;
soru
tek c;
kiv r=n dau count:=count+1 mez
soru
rax c:=0 jeb 1 gom n pul
kiv col[c]=0 & d1[r+c]=0 & d2[r-c+9]=0 dau
soru
col[c]:=1; d1[r+c]:=1; d2[r-c+9]:=1;
place(r+1);
col[c]:=0; d1[r+c]:=0; d2[r-c+9]:=0
nelo
nelo
nelo;
rax n:=1 jeb 1 gom 11 pul
soru
count:=0;
rax k:=0 jeb 1 gom 10 pul col[k]:=0;
rax k:=0 jeb 1 gom 19 pul soru d1[k]:=0; d2[k]:=0 nelo;
place(0);
skn(1,n); skn(1,count); sks(1,"\n")
nelo
nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer n , count , k ;
array col [ 0 : 9 ] , d1 [ 0 : 19 ] , d2 [ 0 : 19 ] ;
procedure place ( r ) ; value r ; integer r ;
begin
integer c ;
if r = n then count := count + 1 else
begin
begin if 0 < n then for c := 0 , c + 1 while c < n do
if col [ c ] = 0 & d1 [ r + c ] = 0 & d2 [ r - ( c + 9 ) ] = 0 then
begin
col [ c ] := 1 ; d1 [ r + c ] := 1 ; d2 [ r - ( c + 9 ) ] := 1 ;
place ( r + 1 ) ;
col [ c ] := 0 ; d1 [ r + c ] := 0 ; d2 [ r - ( c + 9 ) ] := 0
end end
end
end ;
begin if 1 < 11 then for n := 1 , n + 1 while n < 11 do
begin
count := 0 ;
begin if 0 < 10 then for k := 0 , k + 1 while k < 10 do col [ k ] := 0 end ;
begin if 0 < 19 then for k := 0 , k + 1 while k < 19 do begin d1 [ k ] := 0 ; d2 [ k ] := 0 end end ;
place ( 0 ) ;
outinteger ( 1 , n ) ; outinteger ( 1 , count ) ; outstring ( 1 , "\n" )
end end
end
```

</details>

Program output:

```
--- stderr ---

fault: value of subscript expression not within declared bounds of array
procedure place, file prog.alg, line 10
main program, file prog.alg, line 23
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
```velm
soru
tek n, count, k;
hup col[0:10], d1[0:20], d2[0:20];
dov place (r); tek r;
soru
tek c;
kiv r=n dau count:=count+1 mez
soru
rax c:=0 jeb 1 gom n pul
kiv col[c]=0 & d1[r+c]=0 & d2[r-c+9]=0 dau
soru
col[c]:=1; d1[r+c]:=1; d2[r-c+9]:=1;
place(r+1);
col[c]:=0; d1[r+c]:=0; d2[r-c+9]:=0
nelo
nelo
nelo;
rax n:=1 jeb 1 gom 11 pul
soru
count:=0;
rax k:=0 jeb 1 gom 10 pul col[k]:=0;
rax k:=0 jeb 1 gom 19 pul soru d1[k]:=0; d2[k]:=0 nelo;
place(0);
skn(1,n); skn(1,count); sks(1,"\n")
nelo
nelo
```
````

</details>
