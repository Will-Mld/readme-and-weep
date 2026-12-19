# T4 own + sort · Opus 5.5 · C_velm · sample 2

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_velm.txt) · [Reasoning summary](C_velm-s02.reasoning.md) · [Program files](C_velm-s02/)

**Result:** correct · time 17 s · 1,673 output tokens

Condition C-Velm: the Velm report + Velm notes, one answer. Batch `velm`.

## Answer: correct

**Quick review.** *What it is:* 68 lines, 6 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* none found by the automatic checks.

File: [answer.velm](C_velm-s02/answer.velm)

```velm
soru
  tek hup v[1:21];
  tek i, first;

  tek dov mod(a, m); tek a, m;
    mod := a - ((a % m) * m);

  tek dov random(restart); cay restart;
  soru
    bix tek state;
    kiv restart dau state := 1
    mez state := mod((25173 * state) + 13849, 65536);
    random := state
  nelo;

  dov sort(a, n, before);
    tek hup a; tek n; cay dov before;
  soru
    tek i, j, x;
    rax i := 2 jeb 1 gom n + 1 pul
    soru
      x := a[i];
      j := i - 1;
      loop:
      kiv j > 0 dau
      soru
        kiv before(x, a[j]) dau
        soru
          a[j + 1] := a[j];
          j := j - 1;
          zaq loop
        nelo
      nelo;
      a[j + 1] := x
    nelo
  nelo;

  cay dov less(x, y); tek x, y;
    less := x < y;

  cay dov lastdigits(x, y); tek x, y;
  soru
    tek mx, my;
    mx := mod(x, 100);
    my := mod(y, 100);
    lastdigits := (mx < my) | ((mx = my) & (x > y))
  nelo;

  dov printall(a, n); tek hup a; tek n;
  soru
    tek i;
    rax i := 1 jeb 1 gom n + 1 pul
    soru
      skn(1, a[i]);
      sks(1, "\n")
    nelo
  nelo;

  first := random(lej);
  rax i := 1 jeb 1 gom 21 pul
    v[i] := random(pyx);

  sort(v, 20, less);
  printall(v, 20);
  sort(v, 20, lastdigits);
  printall(v, 20)
nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer array v [ 1 : 20 ] ;
integer i , first ;

integer procedure mod ( a , m ) ; value a , m ; integer a , m ;
mod := a - ( ( a % m ) * m ) ;

integer procedure random ( restart ) ; value restart ; Boolean restart ;
begin
own integer state ;
if restart then state := 1
else state := mod ( ( 25173 * state ) + 13849 , 65536 ) ;
random := state
end ;

procedure sort ( a , n , before ) ; value n ;
integer array a ; integer n ; Boolean procedure before ;
begin
integer i , j , x ;
begin if 2 < ( n + 1 ) then for i := 2 , i + 1 while i < ( n + 1 ) do
begin
x := a [ i ] ;
j := i - 1 ;
loop :
if j > 0 then
begin
if before ( x , a [ j ] ) then
begin
a [ j + 1 ] := a [ j ] ;
j := j - 1 ;
goto loop
end
end ;
a [ j + 1 ] := x
end end
end ;

Boolean procedure less ( x , y ) ; value x , y ; integer x , y ;
less := x < y ;

Boolean procedure lastdigits ( x , y ) ; value x , y ; integer x , y ;
begin
integer mx , my ;
mx := mod ( x , 100 ) ;
my := mod ( y , 100 ) ;
lastdigits := ( mx < my ) | ( ( mx = my ) & ( x > y ) )
end ;

procedure printall ( a , n ) ; value n ; integer array a ; integer n ;
begin
integer i ;
begin if 1 < ( n + 1 ) then for i := 1 , i + 1 while i < ( n + 1 ) do
begin
outinteger ( 1 , a [ i ] ) ;
outstring ( 1 , "\n" )
end end
end ;

first := random ( true ) ;
begin if 1 < 21 then for i := 1 , i + 1 while i < 21 do
v [ i ] := random ( false ) end ;

sort ( v , 20 , less ) ;
printall ( v , 20 ) ;
sort ( v , 20 , lastdigits ) ;
printall ( v , 20 )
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
  tek hup v[1:21];
  tek i, first;

  tek dov mod(a, m); tek a, m;
    mod := a - ((a % m) * m);

  tek dov random(restart); cay restart;
  soru
    bix tek state;
    kiv restart dau state := 1
    mez state := mod((25173 * state) + 13849, 65536);
    random := state
  nelo;

  dov sort(a, n, before);
    tek hup a; tek n; cay dov before;
  soru
    tek i, j, x;
    rax i := 2 jeb 1 gom n + 1 pul
    soru
      x := a[i];
      j := i - 1;
      loop:
      kiv j > 0 dau
      soru
        kiv before(x, a[j]) dau
        soru
          a[j + 1] := a[j];
          j := j - 1;
          zaq loop
        nelo
      nelo;
      a[j + 1] := x
    nelo
  nelo;

  cay dov less(x, y); tek x, y;
    less := x < y;

  cay dov lastdigits(x, y); tek x, y;
  soru
    tek mx, my;
    mx := mod(x, 100);
    my := mod(y, 100);
    lastdigits := (mx < my) | ((mx = my) & (x > y))
  nelo;

  dov printall(a, n); tek hup a; tek n;
  soru
    tek i;
    rax i := 1 jeb 1 gom n + 1 pul
    soru
      skn(1, a[i]);
      sks(1, "\n")
    nelo
  nelo;

  first := random(lej);
  rax i := 1 jeb 1 gom 21 pul
    v[i] := random(pyx);

  sort(v, 20, less);
  printall(v, 20);
  sort(v, 20, lastdigits);
  printall(v, 20)
nelo
```
````

</details>
