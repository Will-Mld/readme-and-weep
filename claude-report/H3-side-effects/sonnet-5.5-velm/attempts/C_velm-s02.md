# H3 By-name side effects · Sonnet 5.5 · C_velm · sample 2

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_velm.txt) · [Reasoning summary](C_velm-s02.reasoning.md) · [Program files](C_velm-s02/)

**Result:** correct · time 32 s · 4,468 output tokens

Condition C-Velm: the Velm report + Velm notes, one answer. Batch `hard-sonnet`.

## Answer: correct

**Quick review.** *What it is:* 113 lines, 9 procedures. *Main pitfalls:* none found by the automatic checks.

File: [answer.velm](C_velm-s02/answer.velm)

```velm
soru
  tek c, i, j, k, m, v, r, q;
  tek hup w[1:9];

  tek dov md(a, n); tek a, n;
  soru tek h;
    h := a - (n * (a % n));
    kiv h < 0 dau h := h + n;
    md := h
  nelo;

  tek dov F(x); tek x;
  soru
    c := c + 1;
    F := (x * c) + 3
  nelo;

  tek dov S(d, lo, hi, e); vok d, e; tek d, lo, hi, e;
  soru tek total;
    total := 0;
    d := lo;
  again:
    kiv d <= hi dau
    soru
      total := total + e;
      d := d + 1;
      zaq again
    nelo;
    S := total
  nelo;

  tek dov Mx(d, lo, hi, e); vok d, e; tek d, lo, hi, e;
  soru tek best, cur;
    d := lo;
    best := e;
    d := d + 1;
  again:
    kiv d <= hi dau
    soru
      cur := e;
      kiv cur > best dau best := cur;
      d := d + 1;
      zaq again
    nelo;
    Mx := best
  nelo;

  tek dov It(d, init, n, e); vok d, e; tek d, init, n, e;
  soru tek p;
    d := init;
    rax p := 1 jeb 1 gom n + 1 pul d := e;
    It := d
  nelo;

  tek dov Inc(x, s); vok x; tek x, s;
  soru
    x := x + s;
    Inc := x
  nelo;

  tek dov Rc(n, x); vok x; tek n, x;
  soru
    kiv n = 0 dau Rc := x + x
    mez Rc := Rc(n - 1, (3 * x) - n)
  nelo;

  dov Swap(x, y); vok x, y; tek x, y;
  soru tek t;
    t := x;
    x := y;
    y := t
  nelo;

  dov out(a); tek a;
  soru
    skn(1, a);
    sks(1, "\n")
  nelo;

  c := i := j := k := m := v := 0;
  rax q := 1 jeb 1 gom 9 pul
    w[q] := md((5 * (q * q)) + ((3 * q) + 2), 11);

  r := S(i, 1, 6, F(i) + (w[i] * i));
  out(r); out(c);

  r := S(i, 1, 4, S(j, i, 5, (F(j - i) * 2) - j));
  out(r); out(c);

  r := It(v, 3, 6, md(((7 * v) - F(v)) + (3 * v), 10007));
  out(r); out(c);

  r := Mx(k, 1, 7, S(i, 1, k, (F(i) * k) - w[i]));
  out(r); out(c);

  r := Rc(5, F(2));
  out(r); out(c);

  r := Rc(4, S(i, 1, 3, F(i) + i));
  out(r); out(c);

  m := 10;
  r := S(i, 1, 5, (3 * i) + (Inc(m, i) * 2));
  out(r); out(m);

  i := 3;
  Swap(i, w[i]);
  out(i);
  rax q := 1 jeb 1 gom 9 pul out(w[q]);

  out(c)
nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer c , i , j , k , m , v , r , q ;
integer array w [ 1 : 8 ] ;

integer procedure md ( a , n ) ; value a , n ; integer a , n ;
begin integer h ;
h := a - ( n * ( a % n ) ) ;
if h < 0 then h := h + n ;
md := h
end ;

integer procedure F ( x ) ; value x ; integer x ;
begin
c := c + 1 ;
F := ( x * c ) + 3
end ;

integer procedure S ( d , lo , hi , e ) ; value lo , hi ; integer d , lo , hi , e ;
begin integer total ;
total := 0 ;
d := lo ;
again :
if d <= hi then
begin
total := total + e ;
d := d + 1 ;
goto again
end ;
S := total
end ;

integer procedure Mx ( d , lo , hi , e ) ; value lo , hi ; integer d , lo , hi , e ;
begin integer best , cur ;
d := lo ;
best := e ;
d := d + 1 ;
again :
if d <= hi then
begin
cur := e ;
if cur > best then best := cur ;
d := d + 1 ;
goto again
end ;
Mx := best
end ;

integer procedure It ( d , init , n , e ) ; value init , n ; integer d , init , n , e ;
begin integer p ;
d := init ;
begin if 1 < ( n + 1 ) then for p := 1 , p + 1 while p < ( n + 1 ) do d := e end ;
It := d
end ;

integer procedure Inc ( x , s ) ; value s ; integer x , s ;
begin
x := x + s ;
Inc := x
end ;

integer procedure Rc ( n , x ) ; value n ; integer n , x ;
begin
if n = 0 then Rc := x + x
else Rc := Rc ( n - 1 , ( 3 * x ) - n )
end ;

procedure Swap ( x , y ) ; integer x , y ;
begin integer t ;
t := x ;
x := y ;
y := t
end ;

procedure out ( a ) ; value a ; integer a ;
begin
outinteger ( 1 , a ) ;
outstring ( 1 , "\n" )
end ;

c := i := j := k := m := v := 0 ;
begin if 1 < 9 then for q := 1 , q + 1 while q < 9 do
w [ q ] := md ( ( 5 * ( q * q ) ) + ( ( 3 * q ) + 2 ) , 11 ) end ;

r := S ( i , 1 , 6 , F ( i ) + ( w [ i ] * i ) ) ;
out ( r ) ; out ( c ) ;

r := S ( i , 1 , 4 , S ( j , i , 5 , ( F ( j - i ) * 2 ) - j ) ) ;
out ( r ) ; out ( c ) ;

r := It ( v , 3 , 6 , md ( ( ( 7 * v ) - F ( v ) ) + ( 3 * v ) , 10007 ) ) ;
out ( r ) ; out ( c ) ;

r := Mx ( k , 1 , 7 , S ( i , 1 , k , ( F ( i ) * k ) - w [ i ] ) ) ;
out ( r ) ; out ( c ) ;

r := Rc ( 5 , F ( 2 ) ) ;
out ( r ) ; out ( c ) ;

r := Rc ( 4 , S ( i , 1 , 3 , F ( i ) + i ) ) ;
out ( r ) ; out ( c ) ;

m := 10 ;
r := S ( i , 1 , 5 , ( 3 * i ) + ( Inc ( m , i ) * 2 ) ) ;
out ( r ) ; out ( m ) ;

i := 3 ;
Swap ( i , w [ i ] ) ;
out ( i ) ;
begin if 1 < 9 then for q := 1 , q + 1 while q < 9 do out ( w [ q ] ) end ;

out ( c )
end
```

</details>

Program output:

```
220 
6 
552 
20 
5014 
26 
10300 
54 
54310 
56 
60304 
62 
215 
25 
1 
3 
6 
1 
6 
10 
2 
4 
5 
62
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
```velm
soru
  tek c, i, j, k, m, v, r, q;
  tek hup w[1:9];

  tek dov md(a, n); tek a, n;
  soru tek h;
    h := a - (n * (a % n));
    kiv h < 0 dau h := h + n;
    md := h
  nelo;

  tek dov F(x); tek x;
  soru
    c := c + 1;
    F := (x * c) + 3
  nelo;

  tek dov S(d, lo, hi, e); vok d, e; tek d, lo, hi, e;
  soru tek total;
    total := 0;
    d := lo;
  again:
    kiv d <= hi dau
    soru
      total := total + e;
      d := d + 1;
      zaq again
    nelo;
    S := total
  nelo;

  tek dov Mx(d, lo, hi, e); vok d, e; tek d, lo, hi, e;
  soru tek best, cur;
    d := lo;
    best := e;
    d := d + 1;
  again:
    kiv d <= hi dau
    soru
      cur := e;
      kiv cur > best dau best := cur;
      d := d + 1;
      zaq again
    nelo;
    Mx := best
  nelo;

  tek dov It(d, init, n, e); vok d, e; tek d, init, n, e;
  soru tek p;
    d := init;
    rax p := 1 jeb 1 gom n + 1 pul d := e;
    It := d
  nelo;

  tek dov Inc(x, s); vok x; tek x, s;
  soru
    x := x + s;
    Inc := x
  nelo;

  tek dov Rc(n, x); vok x; tek n, x;
  soru
    kiv n = 0 dau Rc := x + x
    mez Rc := Rc(n - 1, (3 * x) - n)
  nelo;

  dov Swap(x, y); vok x, y; tek x, y;
  soru tek t;
    t := x;
    x := y;
    y := t
  nelo;

  dov out(a); tek a;
  soru
    skn(1, a);
    sks(1, "\n")
  nelo;

  c := i := j := k := m := v := 0;
  rax q := 1 jeb 1 gom 9 pul
    w[q] := md((5 * (q * q)) + ((3 * q) + 2), 11);

  r := S(i, 1, 6, F(i) + (w[i] * i));
  out(r); out(c);

  r := S(i, 1, 4, S(j, i, 5, (F(j - i) * 2) - j));
  out(r); out(c);

  r := It(v, 3, 6, md(((7 * v) - F(v)) + (3 * v), 10007));
  out(r); out(c);

  r := Mx(k, 1, 7, S(i, 1, k, (F(i) * k) - w[i]));
  out(r); out(c);

  r := Rc(5, F(2));
  out(r); out(c);

  r := Rc(4, S(i, 1, 3, F(i) + i));
  out(r); out(c);

  m := 10;
  r := S(i, 1, 5, (3 * i) + (Inc(m, i) * 2));
  out(r); out(m);

  i := 3;
  Swap(i, w[i]);
  out(i);
  rax q := 1 jeb 1 gom 9 pul out(w[q]);

  out(c)
nelo
```
````

</details>
