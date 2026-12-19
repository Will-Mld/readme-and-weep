# T4 own + sort · Haiku 5.5 · C_velm · sample 3

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_velm.txt) · [Reasoning summary](C_velm-s03.reasoning.md) · [Program files](C_velm-s03/)

**Result:** wrong output · time 59 s · 13,209 output tokens

Condition C-Velm: the Velm report + Velm notes, one answer. Batch `haiku`.

## Answer: wrong output

**Quick review.** *What it is:* 34 lines, 4 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* printed 40 numbers, 0 of 40 right; first wrong: #1 is 4154, expected 3882.

File: [answer.velm](C_velm-s03/answer.velm)

```velm
soru
dov sortarr(n, a, before); tek n; tek hup a; cay dov before;
soru tek i, j, t;
  rax i:=1 jeb 1 gom n+1 pul
    rax j:=1 jeb 1 gom n-i+1 pul
      kiv before(a[j+1], a[j]) dau
        soru t:=a[j]; a[j]:=a[j+1]; a[j+1]:=t nelo
nelo;

cay dov ascending(x, y); tek x, y;
  ascending:=x<y;

cay dov before2(x, y); tek x, y;
soru tek mx, my;
  mx:=x-(x%100)*100;
  my:=y-(y%100)*100;
  before2:=(mx<my) | ((mx=my) & (x>y))
nelo;

tek dov random(restart); cay restart;
soru bix tek state; tek x;
  kiv restart dau soru state:=1; random:=1 nelo
  mez soru x:=25173*state+13849; state:=x-(x%65536)*65536; random:=state nelo
nelo;

tek hup a[1:21]; tek k;
  random(lej);
  rax k:=1 jeb 1 gom 21 pul a[k]:=random(pyx);
  sortarr(20, a, ascending);
  rax k:=1 jeb 1 gom 21 pul soru skn(1, a[k]); sks(1, "\n") nelo;
  sortarr(20, a, before2);
  rax k:=1 jeb 1 gom 21 pul soru skn(1, a[k]); sks(1, "\n") nelo
nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
procedure sortarr ( n , a , before ) ; value n ; integer n ; integer array a ; Boolean procedure before ;
begin integer i , j , t ;
begin if 1 < ( n + 1 ) then for i := 1 , i + 1 while i < ( n + 1 ) do
begin if 1 < ( n - ( i + 1 ) ) then for j := 1 , j + 1 while j < ( n - ( i + 1 ) ) do
if before ( a [ j + 1 ] , a [ j ] ) then
begin t := a [ j ] ; a [ j ] := a [ j + 1 ] ; a [ j + 1 ] := t end end end
end ;

Boolean procedure ascending ( x , y ) ; value x , y ; integer x , y ;
ascending := x < y ;

Boolean procedure before2 ( x , y ) ; value x , y ; integer x , y ;
begin integer mx , my ;
mx := x - ( ( x % 100 ) * 100 ) ;
my := y - ( ( y % 100 ) * 100 ) ;
before2 := ( mx < my ) | ( ( mx = my ) & ( x > y ) )
end ;

integer procedure random ( restart ) ; value restart ; Boolean restart ;
begin own integer state ; integer x ;
if restart then begin state := 1 ; random := 1 end
else begin x := 25173 * ( state + 13849 ) ; state := x - ( ( x % 65536 ) * 65536 ) ; random := state end
end ;

integer array a [ 1 : 20 ] ; integer k ;
random ( true ) ;
begin if 1 < 21 then for k := 1 , k + 1 while k < 21 do a [ k ] := random ( false ) end ;
sortarr ( 20 , a , ascending ) ;
begin if 1 < 21 then for k := 1 , k + 1 while k < 21 do begin outinteger ( 1 , a [ k ] ) ; outstring ( 1 , "\n" ) end end ;
sortarr ( 20 , a , before2 ) ;
begin if 1 < 21 then for k := 1 , k + 1 while k < 21 do begin outinteger ( 1 , a [ k ] ) ; outstring ( 1 , "\n" ) end end
end
```

</details>

Program output:

```
4154 
5945 
6837 
8079 
9771 
27901 
29719 
30524 
34823 
37454 
43668 
45158 
49352 
54129 
57840 
60066 
63539 
65234 
24736 
56685 
27901 
29719 
34823 
30524 
54129 
65234 
6837 
63539 
57840 
5945 
[... 40 lines in all, cut]
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
```velm
soru
dov sortarr(n, a, before); tek n; tek hup a; cay dov before;
soru tek i, j, t;
  rax i:=1 jeb 1 gom n+1 pul
    rax j:=1 jeb 1 gom n-i+1 pul
      kiv before(a[j+1], a[j]) dau
        soru t:=a[j]; a[j]:=a[j+1]; a[j+1]:=t nelo
nelo;

cay dov ascending(x, y); tek x, y;
  ascending:=x<y;

cay dov before2(x, y); tek x, y;
soru tek mx, my;
  mx:=x-(x%100)*100;
  my:=y-(y%100)*100;
  before2:=(mx<my) | ((mx=my) & (x>y))
nelo;

tek dov random(restart); cay restart;
soru bix tek state; tek x;
  kiv restart dau soru state:=1; random:=1 nelo
  mez soru x:=25173*state+13849; state:=x-(x%65536)*65536; random:=state nelo
nelo;

tek hup a[1:21]; tek k;
  random(lej);
  rax k:=1 jeb 1 gom 21 pul a[k]:=random(pyx);
  sortarr(20, a, ascending);
  rax k:=1 jeb 1 gom 21 pul soru skn(1, a[k]); sks(1, "\n") nelo;
  sortarr(20, a, before2);
  rax k:=1 jeb 1 gom 21 pul soru skn(1, a[k]); sks(1, "\n") nelo
nelo
```
````

</details>
