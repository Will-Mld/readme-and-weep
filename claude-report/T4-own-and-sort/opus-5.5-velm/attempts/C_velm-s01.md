# T4 own + sort · Opus 5.5 · C_velm · sample 1

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_velm.txt) · [Reasoning summary](C_velm-s01.reasoning.md) · [Program files](C_velm-s01/)

**Result:** correct · time 14 s · 1,536 output tokens

Condition C-Velm: the Velm report + Velm notes, one answer. Batch `velm`.

## Answer: correct

**Quick review.** *What it is:* 65 lines, 6 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* borrowed from other languages: `print`/`writeln` calls.

File: [answer.velm](C_velm-s01/answer.velm)

```velm
soru
  tek i, first;
  tek hup v[1:21];

  tek dov random(restart);
    cay restart;
  soru
    bix tek state;
    tek t;
    kiv restart dau state := 1
    mez soru
      t := (25173 * state) + 13849;
      state := t - ((t % 65536) * 65536)
    nelo;
    random := state
  nelo;

  dov sort(a, n, before);
    tek hup a; tek n; cay dov before;
  soru
    tek p, q, w;
    rax p := 1 jeb 1 gom n pul
      rax q := p + 1 jeb 1 gom n + 1 pul
        kiv before(a[q], a[p]) dau
        soru
          w := a[p];
          a[p] := a[q];
          a[q] := w
        nelo
  nelo;

  cay dov less(x, y);
    tek x, y;
  soru
    less := x < y
  nelo;

  cay dov modless(x, y);
    tek x, y;
  soru
    tek xm, ym;
    xm := x - ((x % 100) * 100);
    ym := y - ((y % 100) * 100);
    modless := (xm < ym) | ((xm = ym) & (x > y))
  nelo;

  dov print(a, n);
    tek hup a; tek n;
  soru
    tek k;
    rax k := 1 jeb 1 gom n + 1 pul
    soru
      skn(1, a[k]);
      sks(1, "\n")
    nelo
  nelo;

  first := random(lej);
  rax i := 1 jeb 1 gom 21 pul v[i] := random(pyx);
  sort(v, 20, less);
  print(v, 20);
  sort(v, 20, modless);
  print(v, 20)
nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer i , first ;
integer array v [ 1 : 20 ] ;

integer procedure random ( restart ) ; value restart ;
Boolean restart ;
begin
own integer state ;
integer t ;
if restart then state := 1
else begin
t := ( 25173 * state ) + 13849 ;
state := t - ( ( t % 65536 ) * 65536 )
end ;
random := state
end ;

procedure sort ( a , n , before ) ; value n ;
integer array a ; integer n ; Boolean procedure before ;
begin
integer p , q , w ;
begin if 1 < n then for p := 1 , p + 1 while p < n do
begin Boolean qxp1x0 ; Boolean procedure qxc1x0 ( c ) ; Boolean c ; begin qxp1x0 := false ; qxc1x0 := c end ; qxp1x0 := true ; for q := ( if qxp1x0 then p + 1 else q + 1 ) while qxc1x0 ( q < ( n + 1 ) ) do
if before ( a [ q ] , a [ p ] ) then
begin
w := a [ p ] ;
a [ p ] := a [ q ] ;
a [ q ] := w
end end end
end ;

Boolean procedure less ( x , y ) ; value x , y ;
integer x , y ;
begin
less := x < y
end ;

Boolean procedure modless ( x , y ) ; value x , y ;
integer x , y ;
begin
integer xm , ym ;
xm := x - ( ( x % 100 ) * 100 ) ;
ym := y - ( ( y % 100 ) * 100 ) ;
modless := ( xm < ym ) | ( ( xm = ym ) & ( x > y ) )
end ;

procedure print ( a , n ) ; value n ;
integer array a ; integer n ;
begin
integer k ;
begin if 1 < ( n + 1 ) then for k := 1 , k + 1 while k < ( n + 1 ) do
begin
outinteger ( 1 , a [ k ] ) ;
outstring ( 1 , "\n" )
end end
end ;

first := random ( true ) ;
begin if 1 < 21 then for i := 1 , i + 1 while i < 21 do v [ i ] := random ( false ) end ;
sort ( v , 20 , less ) ;
print ( v , 20 ) ;
sort ( v , 20 , modless ) ;
print ( v , 20 )
end
```

</details>

Program output:

```
3882 
8573 
14513 
16421 
19417 
20196 
20919 
21259 
26076 
30502 
32824 
35284 
36303 
39022 
44130 
45005 
51934 
61087 
63139 
65216 
30502 
36303 
45005 
14513 
65216 
19417 
20919 
16421 
39022 
32824 
[... 40 lines in all, cut]
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
```velm
soru
  tek i, first;
  tek hup v[1:21];

  tek dov random(restart);
    cay restart;
  soru
    bix tek state;
    tek t;
    kiv restart dau state := 1
    mez soru
      t := (25173 * state) + 13849;
      state := t - ((t % 65536) * 65536)
    nelo;
    random := state
  nelo;

  dov sort(a, n, before);
    tek hup a; tek n; cay dov before;
  soru
    tek p, q, w;
    rax p := 1 jeb 1 gom n pul
      rax q := p + 1 jeb 1 gom n + 1 pul
        kiv before(a[q], a[p]) dau
        soru
          w := a[p];
          a[p] := a[q];
          a[q] := w
        nelo
  nelo;

  cay dov less(x, y);
    tek x, y;
  soru
    less := x < y
  nelo;

  cay dov modless(x, y);
    tek x, y;
  soru
    tek xm, ym;
    xm := x - ((x % 100) * 100);
    ym := y - ((y % 100) * 100);
    modless := (xm < ym) | ((xm = ym) & (x > y))
  nelo;

  dov print(a, n);
    tek hup a; tek n;
  soru
    tek k;
    rax k := 1 jeb 1 gom n + 1 pul
    soru
      skn(1, a[k]);
      sks(1, "\n")
    nelo
  nelo;

  first := random(lej);
  rax i := 1 jeb 1 gom 21 pul v[i] := random(pyx);
  sort(v, 20, less);
  print(v, 20);
  sort(v, 20, modless);
  print(v, 20)
nelo
```
````

</details>
