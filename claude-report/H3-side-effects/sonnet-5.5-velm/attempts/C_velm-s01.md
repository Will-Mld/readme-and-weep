# H3 By-name side effects · Sonnet 5.5 · C_velm · sample 1

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_velm.txt) · [Reasoning summary](C_velm-s01.reasoning.md) · [Program files](C_velm-s01/)

**Result:** correct · time 35 s · 4,522 output tokens

Condition C-Velm: the Velm report + Velm notes, one answer. Batch `hard-sonnet`.

## Answer: correct

**Quick review.** *What it is:* 123 lines, 8 procedures. *Main pitfalls:* 2 ALGOL word(s) written from memory instead of Velm (step).

File: [answer.velm](C_velm-s01/answer.velm)

```velm
soru
  tek c, i, j, k, m, v, r, t;
  tek hup w[1:9];

  tek dov md(a, n); tek a, n;
  soru
    tek q;
    q := a - (n * (a % n));
    kiv q < 0 dau q := q + n;
    md := q
  nelo;

  tek dov F(x); tek x;
  soru
    c := c + 1;
    F := (x * c) + 3
  nelo;

  tek dov S(d, lo, hi, e); vok d, e; tek d, lo, hi, e;
  soru
    tek tot;
    tot := 0;
    d := lo;
  L: kiv d <= hi dau
    soru
      tot := tot + (e);
      d := d + 1;
      zaq L
    nelo;
    S := tot
  nelo;

  tek dov Mx(d, lo, hi, e); vok d, e; tek d, lo, hi, e;
  soru
    tek best, cur;
    cay first;
    best := 0;
    first := lej;
    d := lo;
  L: kiv d <= hi dau
    soru
      cur := e;
      kiv first | (cur > best) dau best := cur;
      first := pyx;
      d := d + 1;
      zaq L
    nelo;
    Mx := best
  nelo;

  tek dov It(d, init, n, e); vok d, e; tek d, init, n, e;
  soru
    tek step;
    d := init;
    rax step := 1 jeb 1 gom n + 1 pul d := e;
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
  soru
    tek tmp;
    tmp := x;
    x := y;
    y := tmp
  nelo;

  c := i := j := k := m := v := 0;
  rax t := 1 jeb 1 gom 9 pul
    w[t] := md((5 * (t * t)) + ((3 * t) + 2), 11);

  r := S(i, 1, 6, F(i) + (w[i] * i));
  skn(1, r); sks(1, "\n");
  skn(1, c); sks(1, "\n");

  r := S(i, 1, 4, S(j, i, 5, (F(j - i) * 2) - j));
  skn(1, r); sks(1, "\n");
  skn(1, c); sks(1, "\n");

  r := It(v, 3, 6, md(((7 * v) - F(v)) + (3 * v), 10007));
  skn(1, r); sks(1, "\n");
  skn(1, c); sks(1, "\n");

  r := Mx(k, 1, 7, S(i, 1, k, (F(i) * k) - w[i]));
  skn(1, r); sks(1, "\n");
  skn(1, c); sks(1, "\n");

  r := Rc(5, F(2));
  skn(1, r); sks(1, "\n");
  skn(1, c); sks(1, "\n");

  r := Rc(4, S(i, 1, 3, F(i) + i));
  skn(1, r); sks(1, "\n");
  skn(1, c); sks(1, "\n");

  m := 10;
  r := S(i, 1, 5, (3 * i) + (Inc(m, i) * 2));
  skn(1, r); sks(1, "\n");
  skn(1, m); sks(1, "\n");

  i := 3;
  Swap(i, w[i]);
  skn(1, i); sks(1, "\n");
  rax t := 1 jeb 1 gom 9 pul
  soru
    skn(1, w[t]);
    sks(1, "\n")
  nelo;

  skn(1, c); sks(1, "\n")
nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer c , i , j , k , m , v , r , t ;
integer array w [ 1 : 8 ] ;

integer procedure md ( a , n ) ; value a , n ; integer a , n ;
begin
integer q ;
q := a - ( n * ( a % n ) ) ;
if q < 0 then q := q + n ;
md := q
end ;

integer procedure F ( x ) ; value x ; integer x ;
begin
c := c + 1 ;
F := ( x * c ) + 3
end ;

integer procedure S ( d , lo , hi , e ) ; value lo , hi ; integer d , lo , hi , e ;
begin
integer tot ;
tot := 0 ;
d := lo ;
L : if d <= hi then
begin
tot := tot + ( e ) ;
d := d + 1 ;
goto L
end ;
S := tot
end ;

integer procedure Mx ( d , lo , hi , e ) ; value lo , hi ; integer d , lo , hi , e ;
begin
integer best , cur ;
Boolean first ;
best := 0 ;
first := true ;
d := lo ;
L : if d <= hi then
begin
cur := e ;
if first | ( cur > best ) then best := cur ;
first := false ;
d := d + 1 ;
goto L
end ;
Mx := best
end ;

integer procedure It ( d , init , n , e ) ; value init , n ; integer d , init , n , e ;
begin
integer qxstep ;
d := init ;
begin if 1 < ( n + 1 ) then for qxstep := 1 , qxstep + 1 while qxstep < ( n + 1 ) do d := e end ;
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
begin
integer tmp ;
tmp := x ;
x := y ;
y := tmp
end ;

c := i := j := k := m := v := 0 ;
begin if 1 < 9 then for t := 1 , t + 1 while t < 9 do
w [ t ] := md ( ( 5 * ( t * t ) ) + ( ( 3 * t ) + 2 ) , 11 ) end ;

r := S ( i , 1 , 6 , F ( i ) + ( w [ i ] * i ) ) ;
outinteger ( 1 , r ) ; outstring ( 1 , "\n" ) ;
outinteger ( 1 , c ) ; outstring ( 1 , "\n" ) ;

r := S ( i , 1 , 4 , S ( j , i , 5 , ( F ( j - i ) * 2 ) - j ) ) ;
outinteger ( 1 , r ) ; outstring ( 1 , "\n" ) ;
outinteger ( 1 , c ) ; outstring ( 1 , "\n" ) ;

r := It ( v , 3 , 6 , md ( ( ( 7 * v ) - F ( v ) ) + ( 3 * v ) , 10007 ) ) ;
outinteger ( 1 , r ) ; outstring ( 1 , "\n" ) ;
outinteger ( 1 , c ) ; outstring ( 1 , "\n" ) ;

r := Mx ( k , 1 , 7 , S ( i , 1 , k , ( F ( i ) * k ) - w [ i ] ) ) ;
outinteger ( 1 , r ) ; outstring ( 1 , "\n" ) ;
outinteger ( 1 , c ) ; outstring ( 1 , "\n" ) ;

r := Rc ( 5 , F ( 2 ) ) ;
outinteger ( 1 , r ) ; outstring ( 1 , "\n" ) ;
outinteger ( 1 , c ) ; outstring ( 1 , "\n" ) ;

r := Rc ( 4 , S ( i , 1 , 3 , F ( i ) + i ) ) ;
outinteger ( 1 , r ) ; outstring ( 1 , "\n" ) ;
outinteger ( 1 , c ) ; outstring ( 1 , "\n" ) ;

m := 10 ;
r := S ( i , 1 , 5 , ( 3 * i ) + ( Inc ( m , i ) * 2 ) ) ;
outinteger ( 1 , r ) ; outstring ( 1 , "\n" ) ;
outinteger ( 1 , m ) ; outstring ( 1 , "\n" ) ;

i := 3 ;
Swap ( i , w [ i ] ) ;
outinteger ( 1 , i ) ; outstring ( 1 , "\n" ) ;
begin if 1 < 9 then for t := 1 , t + 1 while t < 9 do
begin
outinteger ( 1 , w [ t ] ) ;
outstring ( 1 , "\n" )
end end ;

outinteger ( 1 , c ) ; outstring ( 1 , "\n" )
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
  tek c, i, j, k, m, v, r, t;
  tek hup w[1:9];

  tek dov md(a, n); tek a, n;
  soru
    tek q;
    q := a - (n * (a % n));
    kiv q < 0 dau q := q + n;
    md := q
  nelo;

  tek dov F(x); tek x;
  soru
    c := c + 1;
    F := (x * c) + 3
  nelo;

  tek dov S(d, lo, hi, e); vok d, e; tek d, lo, hi, e;
  soru
    tek tot;
    tot := 0;
    d := lo;
  L: kiv d <= hi dau
    soru
      tot := tot + (e);
      d := d + 1;
      zaq L
    nelo;
    S := tot
  nelo;

  tek dov Mx(d, lo, hi, e); vok d, e; tek d, lo, hi, e;
  soru
    tek best, cur;
    cay first;
    best := 0;
    first := lej;
    d := lo;
  L: kiv d <= hi dau
    soru
      cur := e;
      kiv first | (cur > best) dau best := cur;
      first := pyx;
      d := d + 1;
      zaq L
    nelo;
    Mx := best
  nelo;

  tek dov It(d, init, n, e); vok d, e; tek d, init, n, e;
  soru
    tek step;
    d := init;
    rax step := 1 jeb 1 gom n + 1 pul d := e;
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
  soru
    tek tmp;
    tmp := x;
    x := y;
    y := tmp
  nelo;

  c := i := j := k := m := v := 0;
  rax t := 1 jeb 1 gom 9 pul
    w[t] := md((5 * (t * t)) + ((3 * t) + 2), 11);

  r := S(i, 1, 6, F(i) + (w[i] * i));
  skn(1, r); sks(1, "\n");
  skn(1, c); sks(1, "\n");

  r := S(i, 1, 4, S(j, i, 5, (F(j - i) * 2) - j));
  skn(1, r); sks(1, "\n");
  skn(1, c); sks(1, "\n");

  r := It(v, 3, 6, md(((7 * v) - F(v)) + (3 * v), 10007));
  skn(1, r); sks(1, "\n");
  skn(1, c); sks(1, "\n");

  r := Mx(k, 1, 7, S(i, 1, k, (F(i) * k) - w[i]));
  skn(1, r); sks(1, "\n");
  skn(1, c); sks(1, "\n");

  r := Rc(5, F(2));
  skn(1, r); sks(1, "\n");
  skn(1, c); sks(1, "\n");

  r := Rc(4, S(i, 1, 3, F(i) + i));
  skn(1, r); sks(1, "\n");
  skn(1, c); sks(1, "\n");

  m := 10;
  r := S(i, 1, 5, (3 * i) + (Inc(m, i) * 2));
  skn(1, r); sks(1, "\n");
  skn(1, m); sks(1, "\n");

  i := 3;
  Swap(i, w[i]);
  skn(1, i); sks(1, "\n");
  rax t := 1 jeb 1 gom 9 pul
  soru
    skn(1, w[t]);
    sks(1, "\n")
  nelo;

  skn(1, c); sks(1, "\n")
nelo
```
````

</details>
