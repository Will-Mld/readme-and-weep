# H3 By-name side effects · Opus 5.5 · C_velm · sample 2

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_velm.txt) · [Reasoning summary](C_velm-s02.reasoning.md) · [Program files](C_velm-s02/)

**Result:** correct · time 30 s · 3,393 output tokens

Condition C-Velm: the Velm report + Velm notes, one answer. Batch `hard`.

## Answer: correct

**Quick review.** *What it is:* 118 lines, 9 procedures. *Main pitfalls:* borrowed from other languages: `print`/`writeln` calls.

File: [answer.velm](C_velm-s02/answer.velm)

```velm
soru
  tek c, i, j, k, m, v, p;
  tek hup w[1:9];

  dov print(x); tek x;
  soru
    skn(1, x);
    sks(1, "\n")
  nelo;

  tek dov modu(a, b); tek a, b;
  soru
    tek r;
    r := a - (b * (a % b));
    kiv r < 0 dau r := r + b;
    modu := r
  nelo;

  tek dov F(x); tek x;
  soru
    c := c + 1;
    F := (x * c) + 3
  nelo;

  tek dov S(d, lo, hi, e); vok d, e; tek d, lo, hi, e;
  soru
    tek total;
    total := 0;
    d := lo;
  next:
    kiv d <= hi dau
    soru
      total := total + e;
      d := d + 1;
      zaq next
    nelo;
    S := total
  nelo;

  tek dov Mx(d, lo, hi, e); vok d, e; tek d, lo, hi, e;
  soru
    tek best, t;
    d := lo;
    best := e;
    d := d + 1;
  next:
    kiv d <= hi dau
    soru
      t := e;
      kiv t > best dau best := t;
      d := d + 1;
      zaq next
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
    tek t;
    t := x;
    x := y;
    y := t
  nelo;

  c := 0; i := 0; j := 0; k := 0; m := 0; v := 0;
  rax p := 1 jeb 1 gom 9 pul
    w[p] := modu((5 * (p * p)) + ((3 * p) + 2), 11);

  print(S(i, 1, 6, F(i) + (w[i] * i)));
  print(c);

  print(S(i, 1, 4, S(j, i, 5, (F(j - i) * 2) - j)));
  print(c);

  print(It(v, 3, 6, modu(((7 * v) - F(v)) + (3 * v), 10007)));
  print(c);

  print(Mx(k, 1, 7, S(i, 1, k, (F(i) * k) - w[i])));
  print(c);

  print(Rc(5, F(2)));
  print(c);

  print(Rc(4, S(i, 1, 3, F(i) + i)));
  print(c);

  m := 10;
  print(S(i, 1, 5, (3 * i) + (Inc(m, i) * 2)));
  print(m);

  i := 3;
  Swap(i, w[i]);
  print(i);
  rax p := 1 jeb 1 gom 9 pul print(w[p]);

  print(c)
nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer c , i , j , k , m , v , p ;
integer array w [ 1 : 8 ] ;

procedure print ( x ) ; value x ; integer x ;
begin
outinteger ( 1 , x ) ;
outstring ( 1 , "\n" )
end ;

integer procedure modu ( a , b ) ; value a , b ; integer a , b ;
begin
integer r ;
r := a - ( b * ( a % b ) ) ;
if r < 0 then r := r + b ;
modu := r
end ;

integer procedure F ( x ) ; value x ; integer x ;
begin
c := c + 1 ;
F := ( x * c ) + 3
end ;

integer procedure S ( d , lo , hi , e ) ; value lo , hi ; integer d , lo , hi , e ;
begin
integer total ;
total := 0 ;
d := lo ;
next :
if d <= hi then
begin
total := total + e ;
d := d + 1 ;
goto next
end ;
S := total
end ;

integer procedure Mx ( d , lo , hi , e ) ; value lo , hi ; integer d , lo , hi , e ;
begin
integer best , t ;
d := lo ;
best := e ;
d := d + 1 ;
next :
if d <= hi then
begin
t := e ;
if t > best then best := t ;
d := d + 1 ;
goto next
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
integer t ;
t := x ;
x := y ;
y := t
end ;

c := 0 ; i := 0 ; j := 0 ; k := 0 ; m := 0 ; v := 0 ;
begin if 1 < 9 then for p := 1 , p + 1 while p < 9 do
w [ p ] := modu ( ( 5 * ( p * p ) ) + ( ( 3 * p ) + 2 ) , 11 ) end ;

print ( S ( i , 1 , 6 , F ( i ) + ( w [ i ] * i ) ) ) ;
print ( c ) ;

print ( S ( i , 1 , 4 , S ( j , i , 5 , ( F ( j - i ) * 2 ) - j ) ) ) ;
print ( c ) ;

print ( It ( v , 3 , 6 , modu ( ( ( 7 * v ) - F ( v ) ) + ( 3 * v ) , 10007 ) ) ) ;
print ( c ) ;

print ( Mx ( k , 1 , 7 , S ( i , 1 , k , ( F ( i ) * k ) - w [ i ] ) ) ) ;
print ( c ) ;

print ( Rc ( 5 , F ( 2 ) ) ) ;
print ( c ) ;

print ( Rc ( 4 , S ( i , 1 , 3 , F ( i ) + i ) ) ) ;
print ( c ) ;

m := 10 ;
print ( S ( i , 1 , 5 , ( 3 * i ) + ( Inc ( m , i ) * 2 ) ) ) ;
print ( m ) ;

i := 3 ;
Swap ( i , w [ i ] ) ;
print ( i ) ;
begin if 1 < 9 then for p := 1 , p + 1 while p < 9 do print ( w [ p ] ) end ;

print ( c )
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
The points where Velm differs from what you might expect are handled this way:

- **Operator order:** operators have no precedence and group from right to left, so every mixed formula is fully parenthesised.
- **Loop limits:** `gom` limits are exclusive, so loops run to `n+1` or similar.
- **Array bounds:** upper bounds are also exclusive, so `w` is declared `[1:9]`.
- **Parameters:** they are passed by value unless listed in `vok`, so the "by expression" ones are listed there.

I have not compiled or run the program. `skn` writes a space after each number, so each output line ends with a trailing space.

```velm
soru
  tek c, i, j, k, m, v, p;
  tek hup w[1:9];

  dov print(x); tek x;
  soru
    skn(1, x);
    sks(1, "\n")
  nelo;

  tek dov modu(a, b); tek a, b;
  soru
    tek r;
    r := a - (b * (a % b));
    kiv r < 0 dau r := r + b;
    modu := r
  nelo;

  tek dov F(x); tek x;
  soru
    c := c + 1;
    F := (x * c) + 3
  nelo;

  tek dov S(d, lo, hi, e); vok d, e; tek d, lo, hi, e;
  soru
    tek total;
    total := 0;
    d := lo;
  next:
    kiv d <= hi dau
    soru
      total := total + e;
      d := d + 1;
      zaq next
    nelo;
    S := total
  nelo;

  tek dov Mx(d, lo, hi, e); vok d, e; tek d, lo, hi, e;
  soru
    tek best, t;
    d := lo;
    best := e;
    d := d + 1;
  next:
    kiv d <= hi dau
    soru
      t := e;
      kiv t > best dau best := t;
      d := d + 1;
      zaq next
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
    tek t;
    t := x;
    x := y;
    y := t
  nelo;

  c := 0; i := 0; j := 0; k := 0; m := 0; v := 0;
  rax p := 1 jeb 1 gom 9 pul
    w[p] := modu((5 * (p * p)) + ((3 * p) + 2), 11);

  print(S(i, 1, 6, F(i) + (w[i] * i)));
  print(c);

  print(S(i, 1, 4, S(j, i, 5, (F(j - i) * 2) - j)));
  print(c);

  print(It(v, 3, 6, modu(((7 * v) - F(v)) + (3 * v), 10007)));
  print(c);

  print(Mx(k, 1, 7, S(i, 1, k, (F(i) * k) - w[i])));
  print(c);

  print(Rc(5, F(2)));
  print(c);

  print(Rc(4, S(i, 1, 3, F(i) + i)));
  print(c);

  m := 10;
  print(S(i, 1, 5, (3 * i) + (Inc(m, i) * 2)));
  print(m);

  i := 3;
  Swap(i, w[i]);
  print(i);
  rax p := 1 jeb 1 gom 9 pul print(w[p]);

  print(c)
nelo
```
````

</details>
