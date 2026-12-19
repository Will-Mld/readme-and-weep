# T4 own + sort · Opus 5.5 · C_velm · sample 5

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_velm.txt) · [Reasoning summary](C_velm-s05.reasoning.md) · [Program files](C_velm-s05/)

**Result:** correct · time 16 s · 1,816 output tokens

Condition C-Velm: the Velm report + Velm notes, one answer. Batch `velm`.

## Answer: correct

**Quick review.** *What it is:* 71 lines, 6 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* borrowed from other languages: `print`/`writeln` calls.

File: [answer.velm](C_velm-s05/answer.velm)

```velm
soru
  tek hup v[1:21];
  tek k;

  tek dov random(restart); cay restart;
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
    tek i, j, x;
    rax i := 2 jeb 1 gom n + 1 pul
    soru
      x := a[i];
      j := i - 1;
      loop:
      kiv j >= 1 dau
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

  tek dov lasttwo(x); tek x;
  lasttwo := x - ((x % 100) * 100);

  cay dov less(x, y); tek x, y;
  less := x < y;

  cay dov lessmod(x, y); tek x, y;
  soru
    tek p, q;
    p := lasttwo(x);
    q := lasttwo(y);
    lessmod := (p < q) | ((p = q) & (x > y))
  nelo;

  dov print(a, n);
  tek hup a; tek n;
  soru
    tek i;
    rax i := 1 jeb 1 gom n + 1 pul
    soru
      skn(1, a[i]);
      sks(1, "\n")
    nelo
  nelo;

  k := random(lej);
  rax k := 1 jeb 1 gom 21 pul v[k] := random(pyx);
  sort(v, 20, less);
  print(v, 20);
  sort(v, 20, lessmod);
  print(v, 20)
nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer array v [ 1 : 20 ] ;
integer k ;

integer procedure random ( restart ) ; value restart ; Boolean restart ;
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
integer i , j , x ;
begin if 2 < ( n + 1 ) then for i := 2 , i + 1 while i < ( n + 1 ) do
begin
x := a [ i ] ;
j := i - 1 ;
loop :
if j >= 1 then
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

integer procedure lasttwo ( x ) ; value x ; integer x ;
lasttwo := x - ( ( x % 100 ) * 100 ) ;

Boolean procedure less ( x , y ) ; value x , y ; integer x , y ;
less := x < y ;

Boolean procedure lessmod ( x , y ) ; value x , y ; integer x , y ;
begin
integer p , q ;
p := lasttwo ( x ) ;
q := lasttwo ( y ) ;
lessmod := ( p < q ) | ( ( p = q ) & ( x > y ) )
end ;

procedure print ( a , n ) ; value n ;
integer array a ; integer n ;
begin
integer i ;
begin if 1 < ( n + 1 ) then for i := 1 , i + 1 while i < ( n + 1 ) do
begin
outinteger ( 1 , a [ i ] ) ;
outstring ( 1 , "\n" )
end end
end ;

k := random ( true ) ;
begin if 1 < 21 then for k := 1 , k + 1 while k < 21 do v [ k ] := random ( false ) end ;
sort ( v , 20 , less ) ;
print ( v , 20 ) ;
sort ( v , 20 , lessmod ) ;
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
This program has not been compiled or run. These Velm rules shaped the code:

- **Operators:** they have no precedence and evaluate right to left, so I parenthesised the arithmetic fully.
- **Bounds:** the upper array bound and the `gom` limit are both exclusive. The array is therefore declared `[1:21]` and the loops run to `21` or `n+1`.
- **Persistent state:** `state` is declared with `bix` inside `random`, so it survives between calls.
- **Overflow:** the largest intermediate value, 25173 × 65535 + 13849, fits in a 32-bit integer.

`skn` writes a space after each number, so every output line has a trailing space before the line break.

```velm
soru
  tek hup v[1:21];
  tek k;

  tek dov random(restart); cay restart;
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
    tek i, j, x;
    rax i := 2 jeb 1 gom n + 1 pul
    soru
      x := a[i];
      j := i - 1;
      loop:
      kiv j >= 1 dau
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

  tek dov lasttwo(x); tek x;
  lasttwo := x - ((x % 100) * 100);

  cay dov less(x, y); tek x, y;
  less := x < y;

  cay dov lessmod(x, y); tek x, y;
  soru
    tek p, q;
    p := lasttwo(x);
    q := lasttwo(y);
    lessmod := (p < q) | ((p = q) & (x > y))
  nelo;

  dov print(a, n);
  tek hup a; tek n;
  soru
    tek i;
    rax i := 1 jeb 1 gom n + 1 pul
    soru
      skn(1, a[i]);
      sks(1, "\n")
    nelo
  nelo;

  k := random(lej);
  rax k := 1 jeb 1 gom 21 pul v[k] := random(pyx);
  sort(v, 20, less);
  print(v, 20);
  sort(v, 20, lessmod);
  print(v, 20)
nelo
```
````

</details>
