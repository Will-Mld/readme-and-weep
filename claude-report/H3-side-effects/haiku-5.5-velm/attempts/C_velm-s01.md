# H3 By-name side effects · Haiku 5.5 · C_velm · sample 1

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_velm.txt) · [Reasoning summary](C_velm-s01.reasoning.md) · [Program files](C_velm-s01/)

**Result:** rejected by the translator · time 105 s · 23,658 output tokens

Condition C-Velm: the Velm report + Velm notes, one answer. Batch `hard-haiku`.

## Answer: rejected by the translator

**Quick review.** *What it is:* 98 lines, 9 procedures. *Main pitfalls:* 49 MARST errors; type or kind mismatch between actual and formal parameter, or in an assignment (`prog.alg:20: error: type of identifier 'x' in left part of assignment statement incompatible with type of assi`); syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:19: error: invalid use of identifier 'x' as expression operand`); invalid use of formal string 'x' in left part of assignment statement (`prog.alg:19: error: invalid use of formal string 'x' in left part of assignment statement`).

File: [answer.velm](C_velm-s01/answer.velm)

```velm
soru tek c, i, j, k, m, v;
tek hup w[1:9];

tek dov Md(a, b); tek a, b;
soru tek r;
  r := a - ((a % b) * b);
  kiv r < 0 dau r := r + b;
  Md := r
nelo;

tek dov F(x); tek x;
soru
  c := c + 1;
  F := ((x * c) + 3)
nelo;

tek dov Inc(x, s); fen x; tek s;
soru
  x := x + s;
  Inc := x
nelo;

tek dov S(d, lo, hi, e); fen d, e; tek lo, hi;
soru tek total;
  total := 0;
  rax d := lo jeb 1 gom hi pul total := total + e;
  S := total
nelo;

tek dov Mx(d, lo, hi, e); fen d, e; tek lo, hi;
soru tek best, t;
  best := -1000000000;
  rax d := lo jeb 1 gom hi pul
    soru
      t := e;
      kiv t > best dau best := t
    nelo;
  Mx := best
nelo;

tek dov It(d, init, n, e); fen d, e; tek init, n;
soru tek p;
  d := init;
  rax p := 1 jeb 1 gom n pul d := e;
  It := d
nelo;

tek dov Rc(n, x); tek n; fen x;
soru
  kiv n = 0 dau Rc := x + x mez Rc := Rc(n - 1, (3 * x) - n)
nelo;

dov Swap(x, y); fen x, y;
soru tek t;
  t := x;
  x := y;
  y := t
nelo;

dov Pr(n); tek n;
soru
  skn(1, n);
  sks(1, "\n")
nelo;

c := 0; i := 0; j := 0; k := 0; m := 0; v := 0;
rax i := 1 jeb 1 gom 8 pul w[i] := Md(((5 * i) * i) + ((3 * i) + 2), 11);
c := 0; i := 0; j := 0; k := 0; m := 0; v := 0;

Pr(S(i, 1, 6, F(i) + (w[i] * i)));
Pr(c);
Pr(S(i, 1, 4, S(j, i, 5, ((F(j - i)) * 2) - j)));
Pr(c);
Pr(It(v, 3, 6, Md(((7 * v) - F(v)) + (3 * v), 10007)));
Pr(c);
Pr(Mx(k, 1, 7, S(i, 1, k, ((F(i)) * k) - w[i])));
Pr(c);
Pr(Rc(5, F(2)));
Pr(c);
Pr(Rc(4, S(i, 1, 3, F(i) + i)));
Pr(c);
m := 10;
Pr(S(i, 1, 5, (3 * i) + ((Inc(m, i)) * 2)));
Pr(m);
i := 3;
Swap(i, w[i]);
Pr(i);
Pr(w[1]);
Pr(w[2]);
Pr(w[3]);
Pr(w[4]);
Pr(w[5]);
Pr(w[6]);
Pr(w[7]);
Pr(w[8]);
Pr(c);
nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin integer c , i , j , k , m , v ;
integer array w [ 1 : 8 ] ;

integer procedure Md ( a , b ) ; value a , b ; integer a , b ;
begin integer r ;
r := a - ( ( a % b ) * b ) ;
if r < 0 then r := r + b ;
Md := r
end ;

integer procedure F ( x ) ; value x ; integer x ;
begin
c := c + 1 ;
F := ( ( x * c ) + 3 )
end ;

integer procedure Inc ( x , s ) ; value s ; string x ; integer s ;
begin
x := x + s ;
Inc := x
end ;

integer procedure S ( d , lo , hi , e ) ; value lo , hi ; string d , e ; integer lo , hi ;
begin integer total ;
total := 0 ;
begin if lo < hi then for d := lo , d + 1 while d < hi do total := total + e end ;
S := total
end ;

integer procedure Mx ( d , lo , hi , e ) ; value lo , hi ; string d , e ; integer lo , hi ;
begin integer best , t ;
best := - 1000000000 ;
begin if lo < hi then for d := lo , d + 1 while d < hi do
begin
t := e ;
if t > best then best := t
end end ;
Mx := best
end ;

integer procedure It ( d , init , n , e ) ; value init , n ; string d , e ; integer init , n ;
begin integer p ;
d := init ;
begin if 1 < n then for p := 1 , p + 1 while p < n do d := e end ;
It := d
end ;

integer procedure Rc ( n , x ) ; value n ; integer n ; string x ;
begin
if n = 0 then Rc := x + x else Rc := Rc ( n - 1 , ( 3 * x ) - n )
end ;

procedure Swap ( x , y ) ; string x , y ;
begin integer t ;
t := x ;
x := y ;
y := t
end ;

procedure Pr ( n ) ; value n ; integer n ;
begin
outinteger ( 1 , n ) ;
outstring ( 1 , "\n" )
end ;

c := 0 ; i := 0 ; j := 0 ; k := 0 ; m := 0 ; v := 0 ;
begin if 1 < 8 then for i := 1 , i + 1 while i < 8 do w [ i ] := Md ( ( ( 5 * i ) * i ) + ( ( 3 * i ) + 2 ) , 11 ) end ;
c := 0 ; i := 0 ; j := 0 ; k := 0 ; m := 0 ; v := 0 ;

Pr ( S ( i , 1 , 6 , F ( i ) + ( w [ i ] * i ) ) ) ;
Pr ( c ) ;
Pr ( S ( i , 1 , 4 , S ( j , i , 5 , ( ( F ( j - i ) ) * 2 ) - j ) ) ) ;
Pr ( c ) ;
Pr ( It ( v , 3 , 6 , Md ( ( ( 7 * v ) - F ( v ) ) + ( 3 * v ) , 10007 ) ) ) ;
Pr ( c ) ;
Pr ( Mx ( k , 1 , 7 , S ( i , 1 , k , ( ( F ( i ) ) * k ) - w [ i ] ) ) ) ;
Pr ( c ) ;
Pr ( Rc ( 5 , F ( 2 ) ) ) ;
Pr ( c ) ;
Pr ( Rc ( 4 , S ( i , 1 , 3 , F ( i ) + i ) ) ) ;
Pr ( c ) ;
m := 10 ;
Pr ( S ( i , 1 , 5 , ( 3 * i ) + ( ( Inc ( m , i ) ) * 2 ) ) ) ;
Pr ( m ) ;
i := 3 ;
Swap ( i , w [ i ] ) ;
Pr ( i ) ;
Pr ( w [ 1 ] ) ;
Pr ( w [ 2 ] ) ;
Pr ( w [ 3 ] ) ;
Pr ( w [ 4 ] ) ;
Pr ( w [ 5 ] ) ;
Pr ( w [ 6 ] ) ;
Pr ( w [ 7 ] ) ;
Pr ( w [ 8 ] ) ;
Pr ( c ) ;
end
```

</details>

MARST messages:

```
prog.alg:97: warning: unlabelled dummy statement
prog.alg:19: error: invalid use of formal string 'x' in left part of assignment statement
prog.alg:19: error: invalid use of identifier 'x' as expression operand
prog.alg:20: error: type of identifier 'x' in left part of assignment statement incompatible with type of assigned expression
prog.alg:21: error: invalid use of identifier 'x' as expression operand
prog.alg:26: error: invalid use of identifier 'd' as controlled variable
prog.alg:26: error: invalid use of identifier 'd' as expression operand
prog.alg:26: error: invalid use of identifier 'd' as expression operand
prog.alg:26: error: invalid use of identifier 'e' as expression operand
prog.alg:33: error: invalid use of identifier 'd' as controlled variable
prog.alg:33: error: invalid use of identifier 'd' as expression operand
prog.alg:33: error: invalid use of identifier 'd' as expression operand
prog.alg:36: error: invalid use of identifier 'e' as expression operand
prog.alg:43: error: invalid use of formal string 'd' in left part of assignment statement
prog.alg:44: error: type of identifier 'd' in left part of assignment statement incompatible with type of assigned expression
prog.alg:44: error: invalid use of formal string 'd' in left part of assignment statement
prog.alg:44: error: invalid use of identifier 'e' as expression operand
prog.alg:44: error: type of identifier 'd' in left part of assignment statement incompatible with type of assigned expression
prog.alg:46: error: invalid use of identifier 'd' as expression operand
prog.alg:50: error: invalid use of identifier 'x' as expression operand
prog.alg:50: error: invalid use of identifier 'x' as expression operand
prog.alg:50: error: invalid use of identifier 'x' as expression operand
prog.alg:51: error: expression passed as actual parameter conflicts with kind of formal parameter 'x' as specified in declaration of procedure 'Rc' beginning at line 48
prog.alg:56: error: invalid use of identifier 'x' as expression operand
prog.alg:56: error: invalid use of formal string 'x' in left part of assignment statement
[... 51 lines in all, cut]
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
```velm
soru tek c, i, j, k, m, v;
tek hup w[1:9];

tek dov Md(a, b); tek a, b;
soru tek r;
  r := a - ((a % b) * b);
  kiv r < 0 dau r := r + b;
  Md := r
nelo;

tek dov F(x); tek x;
soru
  c := c + 1;
  F := ((x * c) + 3)
nelo;

tek dov Inc(x, s); fen x; tek s;
soru
  x := x + s;
  Inc := x
nelo;

tek dov S(d, lo, hi, e); fen d, e; tek lo, hi;
soru tek total;
  total := 0;
  rax d := lo jeb 1 gom hi pul total := total + e;
  S := total
nelo;

tek dov Mx(d, lo, hi, e); fen d, e; tek lo, hi;
soru tek best, t;
  best := -1000000000;
  rax d := lo jeb 1 gom hi pul
    soru
      t := e;
      kiv t > best dau best := t
    nelo;
  Mx := best
nelo;

tek dov It(d, init, n, e); fen d, e; tek init, n;
soru tek p;
  d := init;
  rax p := 1 jeb 1 gom n pul d := e;
  It := d
nelo;

tek dov Rc(n, x); tek n; fen x;
soru
  kiv n = 0 dau Rc := x + x mez Rc := Rc(n - 1, (3 * x) - n)
nelo;

dov Swap(x, y); fen x, y;
soru tek t;
  t := x;
  x := y;
  y := t
nelo;

dov Pr(n); tek n;
soru
  skn(1, n);
  sks(1, "\n")
nelo;

c := 0; i := 0; j := 0; k := 0; m := 0; v := 0;
rax i := 1 jeb 1 gom 8 pul w[i] := Md(((5 * i) * i) + ((3 * i) + 2), 11);
c := 0; i := 0; j := 0; k := 0; m := 0; v := 0;

Pr(S(i, 1, 6, F(i) + (w[i] * i)));
Pr(c);
Pr(S(i, 1, 4, S(j, i, 5, ((F(j - i)) * 2) - j)));
Pr(c);
Pr(It(v, 3, 6, Md(((7 * v) - F(v)) + (3 * v), 10007)));
Pr(c);
Pr(Mx(k, 1, 7, S(i, 1, k, ((F(i)) * k) - w[i])));
Pr(c);
Pr(Rc(5, F(2)));
Pr(c);
Pr(Rc(4, S(i, 1, 3, F(i) + i)));
Pr(c);
m := 10;
Pr(S(i, 1, 5, (3 * i) + ((Inc(m, i)) * 2)));
Pr(m);
i := 3;
Swap(i, w[i]);
Pr(i);
Pr(w[1]);
Pr(w[2]);
Pr(w[3]);
Pr(w[4]);
Pr(w[5]);
Pr(w[6]);
Pr(w[7]);
Pr(w[8]);
Pr(c);
nelo
```
````

</details>
