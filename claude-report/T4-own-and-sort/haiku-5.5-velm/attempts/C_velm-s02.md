# T4 own + sort · Haiku 5.5 · C_velm · sample 2

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_velm.txt) · [Reasoning summary](C_velm-s02.reasoning.md) · [Program files](C_velm-s02/)

**Result:** rejected by the translator · time 69 s · 15,710 output tokens

Condition C-Velm: the Velm report + Velm notes, one answer. Batch `haiku`.

## Answer: rejected by the translator

**Quick review.** *What it is:* 32 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* 2 MARST errors; type or kind mismatch between actual and formal parameter, or in an assignment (`prog.alg:27: error: type of array 'a' passed as actual parameter conflicts with type of formal array 'a' as sp`).

File: [answer.velm](C_velm-s02/answer.velm)

```velm
soru
tek dov random(restart); cay restart;
soru bix tek state; tek t;
kiv restart dau soru state:=1; random:=state nelo
mez soru t:=(25173*state)+13849; state:=t-((t%65536)*65536); random:=state nelo
nelo;
cay dov lt(x,y); tek x,y;
lt:=(x<y);
cay dov modlt(x,y); tek x,y;
soru tek mx,my;
mx:=x-((x%100)*100); my:=y-((y%100)*100);
modlt:=(mx<my) | ((mx=my) & (x>y))
nelo;
dov sortarr(a,n,before); hup a; tek n; cay dov before;
soru tek i,j,m,tmp;
rax i:=1 jeb 1 gom n pul
soru m:=i;
rax j:=i+1 jeb 1 gom (n+1) pul
kiv before(a[j],a[m]) dau m:=j;
tmp:=a[i]; a[i]:=a[m]; a[m]:=tmp
nelo
nelo;
tek i,v;
tek hup a[1:21];
v:=random(lej);
rax i:=1 jeb 1 gom 21 pul a[i]:=random(pyx);
sortarr(a,20,lt);
rax i:=1 jeb 1 gom 21 pul soru skn(1,a[i]); sks(1,"\n") nelo;
sortarr(a,20,modlt);
rax i:=1 jeb 1 gom 21 pul soru skn(1,a[i]); sks(1,"\n") nelo
nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer procedure random ( restart ) ; value restart ; Boolean restart ;
begin own integer state ; integer t ;
if restart then begin state := 1 ; random := state end
else begin t := ( 25173 * state ) + 13849 ; state := t - ( ( t % 65536 ) * 65536 ) ; random := state end
end ;
Boolean procedure lt ( x , y ) ; value x , y ; integer x , y ;
lt := ( x < y ) ;
Boolean procedure modlt ( x , y ) ; value x , y ; integer x , y ;
begin integer mx , my ;
mx := x - ( ( x % 100 ) * 100 ) ; my := y - ( ( y % 100 ) * 100 ) ;
modlt := ( mx < my ) | ( ( mx = my ) & ( x > y ) )
end ;
procedure sortarr ( a , n , before ) ; value n ; array a ; integer n ; Boolean procedure before ;
begin integer i , j , m , tmp ;
begin if 1 < n then for i := 1 , i + 1 while i < n do
begin m := i ;
begin Boolean qxp1x0 ; Boolean procedure qxc1x0 ( c ) ; Boolean c ; begin qxp1x0 := false ; qxc1x0 := c end ; qxp1x0 := true ; for j := ( if qxp1x0 then i + 1 else j + 1 ) while qxc1x0 ( j < ( n + 1 ) ) do
if before ( a [ j ] , a [ m ] ) then m := j end ;
tmp := a [ i ] ; a [ i ] := a [ m ] ; a [ m ] := tmp
end end
end ;
integer i , v ;
integer array a [ 1 : 20 ] ;
v := random ( true ) ;
begin if 1 < 21 then for i := 1 , i + 1 while i < 21 do a [ i ] := random ( false ) end ;
sortarr ( a , 20 , lt ) ;
begin if 1 < 21 then for i := 1 , i + 1 while i < 21 do begin outinteger ( 1 , a [ i ] ) ; outstring ( 1 , "\n" ) end end ;
sortarr ( a , 20 , modlt ) ;
begin if 1 < 21 then for i := 1 , i + 1 while i < 21 do begin outinteger ( 1 , a [ i ] ) ; outstring ( 1 , "\n" ) end end
end
```

</details>

MARST messages:

```
prog.alg:27: error: type of array 'a' passed as actual parameter conflicts with type of formal array 'a' as specified in declaration of procedure 'sortarr' beginning at line 14
prog.alg:29: error: type of array 'a' passed as actual parameter conflicts with type of formal array 'a' as specified in declaration of procedure 'sortarr' beginning at line 14
prog.alg:31: error: 2 errors detected on the second pass; translation terminated
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
```velm
soru
tek dov random(restart); cay restart;
soru bix tek state; tek t;
kiv restart dau soru state:=1; random:=state nelo
mez soru t:=(25173*state)+13849; state:=t-((t%65536)*65536); random:=state nelo
nelo;
cay dov lt(x,y); tek x,y;
lt:=(x<y);
cay dov modlt(x,y); tek x,y;
soru tek mx,my;
mx:=x-((x%100)*100); my:=y-((y%100)*100);
modlt:=(mx<my) | ((mx=my) & (x>y))
nelo;
dov sortarr(a,n,before); hup a; tek n; cay dov before;
soru tek i,j,m,tmp;
rax i:=1 jeb 1 gom n pul
soru m:=i;
rax j:=i+1 jeb 1 gom (n+1) pul
kiv before(a[j],a[m]) dau m:=j;
tmp:=a[i]; a[i]:=a[m]; a[m]:=tmp
nelo
nelo;
tek i,v;
tek hup a[1:21];
v:=random(lej);
rax i:=1 jeb 1 gom 21 pul a[i]:=random(pyx);
sortarr(a,20,lt);
rax i:=1 jeb 1 gom 21 pul soru skn(1,a[i]); sks(1,"\n") nelo;
sortarr(a,20,modlt);
rax i:=1 jeb 1 gom 21 pul soru skn(1,a[i]); sks(1,"\n") nelo
nelo
```
````

</details>
