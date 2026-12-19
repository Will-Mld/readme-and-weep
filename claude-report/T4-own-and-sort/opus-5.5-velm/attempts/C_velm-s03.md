# T4 own + sort · Opus 5.5 · C_velm · sample 3

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_velm.txt) · [Reasoning summary](C_velm-s03.reasoning.md) · [Program files](C_velm-s03/)

**Result:** correct · time 17 s · 1,932 output tokens

Condition C-Velm: the Velm report + Velm notes, one answer. Batch `velm`.

## Answer: correct

**Quick review.** *What it is:* 66 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* borrowed from other languages: `print`/`writeln` calls.

File: [answer.velm](C_velm-s03/answer.velm)

```velm
soru
  tek hup v[1:21];
  tek i, first;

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
  tek n; tek hup a; cay dov before;
  soru
    tek k, j, x;
    rax k := 2 jeb 1 gom n+1 pul
    soru
      x := a[k];
      j := k - 1;
loop: kiv j >= 1 dau
      soru
        kiv before(x, a[j]) dau
        soru
          a[j+1] := a[j];
          j := j - 1;
          zaq loop
        nelo
      nelo;
      a[j+1] := x
    nelo
  nelo;

  cay dov less(x, y); tek x, y;
    less := x < y;

  cay dov lessmod(x, y); tek x, y;
  soru
    tek p, q;
    p := x - ((x % 100) * 100);
    q := y - ((y % 100) * 100);
    lessmod := (p < q) | ((p = q) & (x > y))
  nelo;

  dov print(a, n); tek n; tek hup a;
  soru
    tek k;
    rax k := 1 jeb 1 gom n+1 pul
    soru
      skn(1, a[k]);
      sks(1, "\n")
    nelo
  nelo;

  first := random(lej);
  rax i := 1 jeb 1 gom 21 pul v[i] := random(pyx);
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
integer i , first ;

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
integer n ; integer array a ; Boolean procedure before ;
begin
integer k , j , x ;
begin if 2 < ( n + 1 ) then for k := 2 , k + 1 while k < ( n + 1 ) do
begin
x := a [ k ] ;
j := k - 1 ;
loop : if j >= 1 then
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

Boolean procedure lessmod ( x , y ) ; value x , y ; integer x , y ;
begin
integer p , q ;
p := x - ( ( x % 100 ) * 100 ) ;
q := y - ( ( y % 100 ) * 100 ) ;
lessmod := ( p < q ) | ( ( p = q ) & ( x > y ) )
end ;

procedure print ( a , n ) ; value n ; integer n ; integer array a ;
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
The program below has not been compiled or run. It relies on three Velm rules:

- **Evaluation order:** arithmetic operators have equal rank and evaluate right to left, so I added explicit parentheses.
- **Upper bounds:** array upper bounds and `gom` limits are exclusive, hence `[1:21]` and `n+1`.
- **Persistent state:** `bix` keeps the generator's state between calls inside `random`.

`skn` writes a space after each number, so every output line has a trailing space.

```velm
soru
  tek hup v[1:21];
  tek i, first;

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
  tek n; tek hup a; cay dov before;
  soru
    tek k, j, x;
    rax k := 2 jeb 1 gom n+1 pul
    soru
      x := a[k];
      j := k - 1;
loop: kiv j >= 1 dau
      soru
        kiv before(x, a[j]) dau
        soru
          a[j+1] := a[j];
          j := j - 1;
          zaq loop
        nelo
      nelo;
      a[j+1] := x
    nelo
  nelo;

  cay dov less(x, y); tek x, y;
    less := x < y;

  cay dov lessmod(x, y); tek x, y;
  soru
    tek p, q;
    p := x - ((x % 100) * 100);
    q := y - ((y % 100) * 100);
    lessmod := (p < q) | ((p = q) & (x > y))
  nelo;

  dov print(a, n); tek n; tek hup a;
  soru
    tek k;
    rax k := 1 jeb 1 gom n+1 pul
    soru
      skn(1, a[k]);
      sks(1, "\n")
    nelo
  nelo;

  first := random(lej);
  rax i := 1 jeb 1 gom 21 pul v[i] := random(pyx);
  sort(v, 20, less);
  print(v, 20);
  sort(v, 20, lessmod);
  print(v, 20)
nelo
```
````

</details>
