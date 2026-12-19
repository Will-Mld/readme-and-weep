# H3 By-name side effects · Opus 5.5 · C_velm · sample 3

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_velm.txt) · [Reasoning summary](C_velm-s03.reasoning.md) · [Program files](C_velm-s03/)

**Result:** correct · time 27 s · 3,055 output tokens

Condition C-Velm: the Velm report + Velm notes, one answer. Batch `hard`.

## Answer: correct

**Quick review.** *What it is:* 116 lines, 9 procedures. *Main pitfalls:* none found by the automatic checks.

File: [answer.velm](C_velm-s03/answer.velm)

```velm
soru
  tek c, i, j, k, m, v, t;
  tek hup w[1:9];

  tek dov mod(a, b); tek a, b;
  soru
    tek r;
    r := a - ((a % b) * b);
    kiv r < 0 dau r := r + b;
    mod := r
  nelo;

  dov pr(n); tek n;
  soru
    skn(1, n);
    sks(1, "\n")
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
    LS: kiv d <= hi dau
    soru
      tot := tot + e;
      d := d + 1;
      zaq LS
    nelo;
    S := tot
  nelo;

  tek dov Mx(d, lo, hi, e); vok d, e; tek d, lo, hi, e;
  soru
    tek best, r;
    d := lo;
    best := e;
    d := d + 1;
    LM: kiv d <= hi dau
    soru
      r := e;
      kiv r > best dau best := r;
      d := d + 1;
      zaq LM
    nelo;
    Mx := best
  nelo;

  tek dov It(d, init, n, e); vok d, e; tek d, init, n, e;
  soru
    tek q;
    d := init;
    rax q := 1 jeb 1 gom n + 1 pul d := e;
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
    tek h;
    h := x;
    x := y;
    y := h
  nelo;

  c := 0; i := 0; j := 0; k := 0; m := 0; v := 0;
  rax t := 1 jeb 1 gom 9 pul
    w[t] := mod((5 * (t * t)) + ((3 * t) + 2), 11);

  pr(S(i, 1, 6, F(i) + (w[i] * i)));
  pr(c);

  pr(S(i, 1, 4, S(j, i, 5, (F(j - i) * 2) - j)));
  pr(c);

  pr(It(v, 3, 6, mod(((7 * v) - F(v)) + (3 * v), 10007)));
  pr(c);

  pr(Mx(k, 1, 7, S(i, 1, k, (F(i) * k) - w[i])));
  pr(c);

  pr(Rc(5, F(2)));
  pr(c);

  pr(Rc(4, S(i, 1, 3, F(i) + i)));
  pr(c);

  m := 10;
  pr(S(i, 1, 5, (3 * i) + (Inc(m, i) * 2)));
  pr(m);

  i := 3;
  Swap(i, w[i]);
  pr(i);
  rax t := 1 jeb 1 gom 9 pul pr(w[t]);

  pr(c)
nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer c , i , j , k , m , v , t ;
integer array w [ 1 : 8 ] ;

integer procedure mod ( a , b ) ; value a , b ; integer a , b ;
begin
integer r ;
r := a - ( ( a % b ) * b ) ;
if r < 0 then r := r + b ;
mod := r
end ;

procedure pr ( n ) ; value n ; integer n ;
begin
outinteger ( 1 , n ) ;
outstring ( 1 , "\n" )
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
LS : if d <= hi then
begin
tot := tot + e ;
d := d + 1 ;
goto LS
end ;
S := tot
end ;

integer procedure Mx ( d , lo , hi , e ) ; value lo , hi ; integer d , lo , hi , e ;
begin
integer best , r ;
d := lo ;
best := e ;
d := d + 1 ;
LM : if d <= hi then
begin
r := e ;
if r > best then best := r ;
d := d + 1 ;
goto LM
end ;
Mx := best
end ;

integer procedure It ( d , init , n , e ) ; value init , n ; integer d , init , n , e ;
begin
integer q ;
d := init ;
begin if 1 < ( n + 1 ) then for q := 1 , q + 1 while q < ( n + 1 ) do d := e end ;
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
integer h ;
h := x ;
x := y ;
y := h
end ;

c := 0 ; i := 0 ; j := 0 ; k := 0 ; m := 0 ; v := 0 ;
begin if 1 < 9 then for t := 1 , t + 1 while t < 9 do
w [ t ] := mod ( ( 5 * ( t * t ) ) + ( ( 3 * t ) + 2 ) , 11 ) end ;

pr ( S ( i , 1 , 6 , F ( i ) + ( w [ i ] * i ) ) ) ;
pr ( c ) ;

pr ( S ( i , 1 , 4 , S ( j , i , 5 , ( F ( j - i ) * 2 ) - j ) ) ) ;
pr ( c ) ;

pr ( It ( v , 3 , 6 , mod ( ( ( 7 * v ) - F ( v ) ) + ( 3 * v ) , 10007 ) ) ) ;
pr ( c ) ;

pr ( Mx ( k , 1 , 7 , S ( i , 1 , k , ( F ( i ) * k ) - w [ i ] ) ) ) ;
pr ( c ) ;

pr ( Rc ( 5 , F ( 2 ) ) ) ;
pr ( c ) ;

pr ( Rc ( 4 , S ( i , 1 , 3 , F ( i ) + i ) ) ) ;
pr ( c ) ;

m := 10 ;
pr ( S ( i , 1 , 5 , ( 3 * i ) + ( Inc ( m , i ) * 2 ) ) ) ;
pr ( m ) ;

i := 3 ;
Swap ( i , w [ i ] ) ;
pr ( i ) ;
begin if 1 < 9 then for t := 1 , t + 1 while t < 9 do pr ( w [ t ] ) end ;

pr ( c )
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
  tek c, i, j, k, m, v, t;
  tek hup w[1:9];

  tek dov mod(a, b); tek a, b;
  soru
    tek r;
    r := a - ((a % b) * b);
    kiv r < 0 dau r := r + b;
    mod := r
  nelo;

  dov pr(n); tek n;
  soru
    skn(1, n);
    sks(1, "\n")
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
    LS: kiv d <= hi dau
    soru
      tot := tot + e;
      d := d + 1;
      zaq LS
    nelo;
    S := tot
  nelo;

  tek dov Mx(d, lo, hi, e); vok d, e; tek d, lo, hi, e;
  soru
    tek best, r;
    d := lo;
    best := e;
    d := d + 1;
    LM: kiv d <= hi dau
    soru
      r := e;
      kiv r > best dau best := r;
      d := d + 1;
      zaq LM
    nelo;
    Mx := best
  nelo;

  tek dov It(d, init, n, e); vok d, e; tek d, init, n, e;
  soru
    tek q;
    d := init;
    rax q := 1 jeb 1 gom n + 1 pul d := e;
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
    tek h;
    h := x;
    x := y;
    y := h
  nelo;

  c := 0; i := 0; j := 0; k := 0; m := 0; v := 0;
  rax t := 1 jeb 1 gom 9 pul
    w[t] := mod((5 * (t * t)) + ((3 * t) + 2), 11);

  pr(S(i, 1, 6, F(i) + (w[i] * i)));
  pr(c);

  pr(S(i, 1, 4, S(j, i, 5, (F(j - i) * 2) - j)));
  pr(c);

  pr(It(v, 3, 6, mod(((7 * v) - F(v)) + (3 * v), 10007)));
  pr(c);

  pr(Mx(k, 1, 7, S(i, 1, k, (F(i) * k) - w[i])));
  pr(c);

  pr(Rc(5, F(2)));
  pr(c);

  pr(Rc(4, S(i, 1, 3, F(i) + i)));
  pr(c);

  m := 10;
  pr(S(i, 1, 5, (3 * i) + (Inc(m, i) * 2)));
  pr(m);

  i := 3;
  Swap(i, w[i]);
  pr(i);
  rax t := 1 jeb 1 gom 9 pul pr(w[t]);

  pr(c)
nelo
```
````

</details>
