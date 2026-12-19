# T4 own + sort · Opus 5.5 · C_velm · sample 4

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_velm.txt) · [Reasoning summary](C_velm-s04.reasoning.md) · [Program files](C_velm-s04/)

**Result:** correct · time 16 s · 1,768 output tokens

Condition C-Velm: the Velm report + Velm notes, one answer. Batch `velm`.

## Answer: correct

**Quick review.** *What it is:* 62 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* none found by the automatic checks.

File: [answer.velm](C_velm-s04/answer.velm)

```velm
soru
  tek hup b[1:21];
  tek i, dummy;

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
  tek n; tek hup a; cay dov before;
  soru
    tek i, j, w;
    rax i := 1 jeb 1 gom n pul
      rax j := i + 1 jeb 1 gom n + 1 pul
        kiv before(a[j], a[i]) dau
        soru
          w := a[i];
          a[i] := a[j];
          a[j] := w
        nelo
  nelo;

  cay dov less(x, y);
  tek x, y;
  less := x < y;

  cay dov modless(x, y);
  tek x, y;
  soru
    tek mx, my;
    mx := x - ((x % 100) * 100);
    my := y - ((y % 100) * 100);
    modless := (mx < my) | ((mx = my) & (x > y))
  nelo;

  dummy := random(lej);
  rax i := 1 jeb 1 gom 21 pul b[i] := random(pyx);

  sort(b, 20, less);
  rax i := 1 jeb 1 gom 21 pul
  soru
    skn(1, b[i]);
    sks(1, "\n")
  nelo;

  sort(b, 20, modless);
  rax i := 1 jeb 1 gom 21 pul
  soru
    skn(1, b[i]);
    sks(1, "\n")
  nelo
nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer array b [ 1 : 20 ] ;
integer i , dummy ;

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
integer n ; integer array a ; Boolean procedure before ;
begin
integer i , j , w ;
begin if 1 < n then for i := 1 , i + 1 while i < n do
begin Boolean qxp1x0 ; Boolean procedure qxc1x0 ( c ) ; Boolean c ; begin qxp1x0 := false ; qxc1x0 := c end ; qxp1x0 := true ; for j := ( if qxp1x0 then i + 1 else j + 1 ) while qxc1x0 ( j < ( n + 1 ) ) do
if before ( a [ j ] , a [ i ] ) then
begin
w := a [ i ] ;
a [ i ] := a [ j ] ;
a [ j ] := w
end end end
end ;

Boolean procedure less ( x , y ) ; value x , y ;
integer x , y ;
less := x < y ;

Boolean procedure modless ( x , y ) ; value x , y ;
integer x , y ;
begin
integer mx , my ;
mx := x - ( ( x % 100 ) * 100 ) ;
my := y - ( ( y % 100 ) * 100 ) ;
modless := ( mx < my ) | ( ( mx = my ) & ( x > y ) )
end ;

dummy := random ( true ) ;
begin if 1 < 21 then for i := 1 , i + 1 while i < 21 do b [ i ] := random ( false ) end ;

sort ( b , 20 , less ) ;
begin if 1 < 21 then for i := 1 , i + 1 while i < 21 do
begin
outinteger ( 1 , b [ i ] ) ;
outstring ( 1 , "\n" )
end end ;

sort ( b , 20 , modless ) ;
begin if 1 < 21 then for i := 1 , i + 1 while i < 21 do
begin
outinteger ( 1 , b [ i ] ) ;
outstring ( 1 , "\n" )
end end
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
This program uses the following rules from the report:

- **Operators:** they have equal rank and are applied right to left, so every mixed expression is parenthesised.
- **Bounds:** array upper bounds and `gom` limits are exclusive, hence `[1:21]` and `gom n+1`.
- **Own state:** the state in `random` is declared with `bix`, so it survives between calls.

I haven't compiled or run it. `skn` writes a space after each number, so each output line ends with a trailing space.

```velm
soru
  tek hup b[1:21];
  tek i, dummy;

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
  tek n; tek hup a; cay dov before;
  soru
    tek i, j, w;
    rax i := 1 jeb 1 gom n pul
      rax j := i + 1 jeb 1 gom n + 1 pul
        kiv before(a[j], a[i]) dau
        soru
          w := a[i];
          a[i] := a[j];
          a[j] := w
        nelo
  nelo;

  cay dov less(x, y);
  tek x, y;
  less := x < y;

  cay dov modless(x, y);
  tek x, y;
  soru
    tek mx, my;
    mx := x - ((x % 100) * 100);
    my := y - ((y % 100) * 100);
    modless := (mx < my) | ((mx = my) & (x > y))
  nelo;

  dummy := random(lej);
  rax i := 1 jeb 1 gom 21 pul b[i] := random(pyx);

  sort(b, 20, less);
  rax i := 1 jeb 1 gom 21 pul
  soru
    skn(1, b[i]);
    sks(1, "\n")
  nelo;

  sort(b, 20, modless);
  rax i := 1 jeb 1 gom 21 pul
  soru
    skn(1, b[i]);
    sks(1, "\n")
  nelo
nelo
```
````

</details>
