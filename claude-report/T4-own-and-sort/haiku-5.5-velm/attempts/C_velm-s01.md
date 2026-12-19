# T4 own + sort · Haiku 5.5 · C_velm · sample 1

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_velm.txt) · [Reasoning summary](C_velm-s01.reasoning.md) · [Program files](C_velm-s01/)

**Result:** rejected by the translator · time 66 s · 15,039 output tokens

Condition C-Velm: the Velm report + Velm notes, one answer. Batch `haiku`.

## Answer: rejected by the translator

**Quick review.** *What it is:* 34 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* 2 MARST errors; type or kind mismatch between actual and formal parameter, or in an assignment (`prog.alg:29: error: type of array 'arr' passed as actual parameter conflicts with type of formal array 'a' as `).

File: [answer.velm](C_velm-s01/answer.velm)

```velm
soru
  tek dov random (restart); cay restart;
    soru bix tek state;
      kiv restart dau state:=1 mez state:=(25173*state+13849)%65536;
      random:=state
    nelo;
  cay dov less (x, y); tek x, y;
    less:=x<y;
  cay dov bymod (x, y); tek x, y;
    soru tek mx, my;
      mx:=x-(x%100)*100;
      my:=y-(y%100)*100;
      bymod:=(mx<my) | ((mx=my) & (x>y))
    nelo;
  dov sort (a, n, before); hup a; tek n; cay dov before;
    soru tek i, j, m, t;
      rax i:=1 jeb 1 gom n pul
      soru
        m:=i;
        rax j:=i+1 jeb 1 gom n+1 pul
          kiv before(a[j], a[m]) dau m:=j;
        t:=a[i]; a[i]:=a[m]; a[m]:=t
      nelo
    nelo;
  tek hup arr[1:21];
  tek k, v;
  v:=random(lej);
  rax k:=1 jeb 1 gom 21 pul arr[k]:=random(pyx);
  sort(arr, 20, less);
  rax k:=1 jeb 1 gom 21 pul soru skn(1, arr[k]); sks(1, "\n") nelo;
  sort(arr, 20, bymod);
  rax k:=1 jeb 1 gom 21 pul soru skn(1, arr[k]); sks(1, "\n") nelo
nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer procedure random ( restart ) ; value restart ; Boolean restart ;
begin own integer state ;
if restart then state := 1 else state := ( 25173 * ( state + 13849 ) ) % 65536 ;
random := state
end ;
Boolean procedure less ( x , y ) ; value x , y ; integer x , y ;
less := x < y ;
Boolean procedure bymod ( x , y ) ; value x , y ; integer x , y ;
begin integer mx , my ;
mx := x - ( ( x % 100 ) * 100 ) ;
my := y - ( ( y % 100 ) * 100 ) ;
bymod := ( mx < my ) | ( ( mx = my ) & ( x > y ) )
end ;
procedure sort ( a , n , before ) ; value n ; array a ; integer n ; Boolean procedure before ;
begin integer i , j , m , t ;
begin if 1 < n then for i := 1 , i + 1 while i < n do
begin
m := i ;
begin Boolean qxp1x0 ; Boolean procedure qxc1x0 ( c ) ; Boolean c ; begin qxp1x0 := false ; qxc1x0 := c end ; qxp1x0 := true ; for j := ( if qxp1x0 then i + 1 else j + 1 ) while qxc1x0 ( j < ( n + 1 ) ) do
if before ( a [ j ] , a [ m ] ) then m := j end ;
t := a [ i ] ; a [ i ] := a [ m ] ; a [ m ] := t
end end
end ;
integer array arr [ 1 : 20 ] ;
integer k , v ;
v := random ( true ) ;
begin if 1 < 21 then for k := 1 , k + 1 while k < 21 do arr [ k ] := random ( false ) end ;
sort ( arr , 20 , less ) ;
begin if 1 < 21 then for k := 1 , k + 1 while k < 21 do begin outinteger ( 1 , arr [ k ] ) ; outstring ( 1 , "\n" ) end end ;
sort ( arr , 20 , bymod ) ;
begin if 1 < 21 then for k := 1 , k + 1 while k < 21 do begin outinteger ( 1 , arr [ k ] ) ; outstring ( 1 , "\n" ) end end
end
```

</details>

MARST messages:

```
prog.alg:29: error: type of array 'arr' passed as actual parameter conflicts with type of formal array 'a' as specified in declaration of procedure 'sort' beginning at line 15
prog.alg:31: error: type of array 'arr' passed as actual parameter conflicts with type of formal array 'a' as specified in declaration of procedure 'sort' beginning at line 15
prog.alg:33: error: 2 errors detected on the second pass; translation terminated
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
```velm
soru
  tek dov random (restart); cay restart;
    soru bix tek state;
      kiv restart dau state:=1 mez state:=(25173*state+13849)%65536;
      random:=state
    nelo;
  cay dov less (x, y); tek x, y;
    less:=x<y;
  cay dov bymod (x, y); tek x, y;
    soru tek mx, my;
      mx:=x-(x%100)*100;
      my:=y-(y%100)*100;
      bymod:=(mx<my) | ((mx=my) & (x>y))
    nelo;
  dov sort (a, n, before); hup a; tek n; cay dov before;
    soru tek i, j, m, t;
      rax i:=1 jeb 1 gom n pul
      soru
        m:=i;
        rax j:=i+1 jeb 1 gom n+1 pul
          kiv before(a[j], a[m]) dau m:=j;
        t:=a[i]; a[i]:=a[m]; a[m]:=t
      nelo
    nelo;
  tek hup arr[1:21];
  tek k, v;
  v:=random(lej);
  rax k:=1 jeb 1 gom 21 pul arr[k]:=random(pyx);
  sort(arr, 20, less);
  rax k:=1 jeb 1 gom 21 pul soru skn(1, arr[k]); sks(1, "\n") nelo;
  sort(arr, 20, bymod);
  rax k:=1 jeb 1 gom 21 pul soru skn(1, arr[k]); sks(1, "\n") nelo
nelo
```
````

</details>
