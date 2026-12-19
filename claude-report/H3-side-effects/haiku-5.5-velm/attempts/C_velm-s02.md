# H3 By-name side effects · Haiku 5.5 · C_velm · sample 2

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_velm.txt) · [Reasoning summary](C_velm-s02.reasoning.md) · [Program files](C_velm-s02/)

**Result:** wrong output · time 148 s · 34,112 output tokens · a reply reached the 32,768-token limit and was continued automatically

Condition C-Velm: the Velm report + Velm notes, one answer. Batch `hard-haiku`.

## Answer: wrong output

**Quick review.** *What it is:* 87 lines, 9 procedures. *Main pitfalls:* printed 24 numbers, 11 of 24 right; first wrong: #1 is 5.28483e+08, expected 220.

File: [answer.velm](C_velm-s02/answer.velm)

```velm
soru tek c, i, j, k, m, v;
tek hup w[1:9];

tek dov F (x); tek x;
soru c := (c + 1); F := ((x * c) + 3) nelo;

tek dov S (d, lo, hi, e); vok d, e; tek d, lo, hi, e;
soru tek acc; acc := 0; d := lo;
Lp: kiv d > hi dau zaq Dn;
acc := (acc + e);
d := (d + 1);
zaq Lp;
Dn: S := acc
nelo;

tek dov Mx (d, lo, hi, e); vok d, e; tek d, lo, hi, e;
soru tek best, cur; d := lo; cur := e; best := cur; d := (lo + 1);
Lp: kiv d > hi dau zaq Dn;
cur := e;
kiv cur > best dau best := cur;
d := (d + 1);
zaq Lp;
Dn: Mx := best
nelo;

tek dov It (d, init, n, e); vok d, e; tek d, init, n, e;
soru tek q; d := init; q := 0;
Lp: kiv q >= n dau zaq Dn;
d := e;
q := (q + 1);
zaq Lp;
Dn: It := d
nelo;

tek dov Md (a, mm); tek a, mm;
soru tek r; r := (a - (mm * (a % mm))); kiv r < 0 dau r := (r + mm); Md := r nelo;

tek dov Inc (x, s); vok x; tek x, s;
soru x := (x + s); Inc := x nelo;

tek dov Rc (n, x); vok x; tek n, x;
kiv n = 0 dau Rc := (x + x) mez Rc := Rc((n - 1), ((3 * x) - n));

dov Swap (x, y); vok x, y; tek x, y;
soru tek t; t := x; x := y; y := t nelo;

dov Pr (q); tek q;
soru skn(1, q); sks(1, "\n") nelo;

i := 1;
Ini: kiv i > 8 dau zaq Ini2;
w[i] := Md((((5 * (i * i)) + (3 * i)) + 2), 11);
i := (i + 1);
zaq Ini;
Ini2: i := 0;

Pr(S(i, 1, 6, (F(i) + (w[i] * i))));
Pr(c);

Pr(S(i, 1, 4, S(j, i, 5, ((F((j - i)) * 2) - j))));
Pr(c);

Pr(It(v, 3, 6, Md((((7 * v) - F(v)) + (3 * v)), 10007)));
Pr(c);

Pr(Mx(k, 1, 7, S(i, 1, k, ((F(i) * k) - w[i]))));
Pr(c);

Pr(Rc(5, F(2)));
Pr(c);

Pr(Rc(4, S(i, 1, 3, (F(i) + i))));
Pr(c);

m := 10;
Pr(S(i, 1, 5, ((3 * i) + (Inc(m, i) * 2))));
Pr(m);

i := 3;
Swap(i, w[i]);
Pr(i);
Pr(w[1]); Pr(w[2]); Pr(w[3]); Pr(w[4]);
Pr(w[5]); Pr(w[6]); Pr(w[7]); Pr(w[8]);

Pr(c)
nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin integer c , i , j , k , m , v ;
integer array w [ 1 : 8 ] ;

integer procedure F ( x ) ; value x ; integer x ;
begin c := ( c + 1 ) ; F := ( ( x * c ) + 3 ) end ;

integer procedure S ( d , lo , hi , e ) ; value lo , hi ; integer d , lo , hi , e ;
begin integer acc ; acc := 0 ; d := lo ;
Lp : if d > hi then goto Dn ;
acc := ( acc + e ) ;
d := ( d + 1 ) ;
goto Lp ;
Dn : S := acc
end ;

integer procedure Mx ( d , lo , hi , e ) ; value lo , hi ; integer d , lo , hi , e ;
begin integer best , cur ; d := lo ; cur := e ; best := cur ; d := ( lo + 1 ) ;
Lp : if d > hi then goto Dn ;
cur := e ;
if cur > best then best := cur ;
d := ( d + 1 ) ;
goto Lp ;
Dn : Mx := best
end ;

integer procedure It ( d , init , n , e ) ; value init , n ; integer d , init , n , e ;
begin integer q ; d := init ; q := 0 ;
Lp : if q >= n then goto Dn ;
d := e ;
q := ( q + 1 ) ;
goto Lp ;
Dn : It := d
end ;

integer procedure Md ( a , mm ) ; value a , mm ; integer a , mm ;
begin integer r ; r := ( a - ( mm * ( a % mm ) ) ) ; if r < 0 then r := ( r + mm ) ; Md := r end ;

integer procedure Inc ( x , s ) ; value s ; integer x , s ;
begin x := ( x + s ) ; Inc := x end ;

integer procedure Rc ( n , x ) ; value n ; integer n , x ;
if n = 0 then Rc := ( x + x ) else Rc := Rc ( ( n - 1 ) , ( ( 3 * x ) - n ) ) ;

procedure Swap ( x , y ) ; integer x , y ;
begin integer t ; t := x ; x := y ; y := t end ;

procedure Pr ( q ) ; value q ; integer q ;
begin outinteger ( 1 , q ) ; outstring ( 1 , "\n" ) end ;

i := 1 ;
Ini : if i > 8 then goto Ini2 ;
w [ i ] := Md ( ( ( ( 5 * ( i * i ) ) + ( 3 * i ) ) + 2 ) , 11 ) ;
i := ( i + 1 ) ;
goto Ini ;
Ini2 : i := 0 ;

Pr ( S ( i , 1 , 6 , ( F ( i ) + ( w [ i ] * i ) ) ) ) ;
Pr ( c ) ;

Pr ( S ( i , 1 , 4 , S ( j , i , 5 , ( ( F ( ( j - i ) ) * 2 ) - j ) ) ) ) ;
Pr ( c ) ;

Pr ( It ( v , 3 , 6 , Md ( ( ( ( 7 * v ) - F ( v ) ) + ( 3 * v ) ) , 10007 ) ) ) ;
Pr ( c ) ;

Pr ( Mx ( k , 1 , 7 , S ( i , 1 , k , ( ( F ( i ) * k ) - w [ i ] ) ) ) ) ;
Pr ( c ) ;

Pr ( Rc ( 5 , F ( 2 ) ) ) ;
Pr ( c ) ;

Pr ( Rc ( 4 , S ( i , 1 , 3 , ( F ( i ) + i ) ) ) ) ;
Pr ( c ) ;

m := 10 ;
Pr ( S ( i , 1 , 5 , ( ( 3 * i ) + ( Inc ( m , i ) * 2 ) ) ) ) ;
Pr ( m ) ;

i := 3 ;
Swap ( i , w [ i ] ) ;
Pr ( i ) ;
Pr ( w [ 1 ] ) ; Pr ( w [ 2 ] ) ; Pr ( w [ 3 ] ) ; Pr ( w [ 4 ] ) ;
Pr ( w [ 5 ] ) ; Pr ( w [ 6 ] ) ; Pr ( w [ 7 ] ) ; Pr ( w [ 8 ] ) ;

Pr ( c )
end
```

</details>

Program output:

```
528482524 
25165830 
1006633512 
25165844 
283 
25165850 
1887439817 
25165878 
-1308568538 
25165880 
-1308562544 
25165886 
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
25165886
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
```velm
soru tek c, i, j, k, m, v;
tek hup w[1:9];

tek dov F (x); tek x;
soru c := (c + 1); F := ((x * c) + 3) nelo;

tek dov S (d, lo, hi, e); vok d, e; tek d, lo, hi, e;
soru tek acc; acc := 0; d := lo;
Lp: kiv d > hi dau zaq Dn;
acc := (acc + e);
d := (d + 1);
zaq Lp;
Dn: S := acc
nelo;

tek dov Mx (d, lo, hi, e); vok d, e; tek d, lo, hi, e;
soru tek best, cur; d := lo; cur := e; best := cur; d := (lo + 1);
Lp: kiv d > hi dau zaq Dn;
cur := e;
kiv cur > best dau best := cur;
d := (d + 1);
zaq Lp;
Dn: Mx := best
nelo;

tek dov It (d, init, n, e); vok d, e; tek d, init, n, e;
soru tek q; d := init; q := 0;
Lp: kiv q >= n dau zaq Dn;
d := e;
q := (q + 1);
zaq Lp;
Dn: It := d
nelo;

tek dov Md (a, mm); tek a, mm;
soru tek r; r := (a - (mm * (a % mm))); kiv r < 0 dau r := (r + mm); Md := r nelo;

tek dov Inc (x, s); vok x; tek x, s;
soru x := (x + s); Inc := x nelo;

tek dov Rc (n, x); vok x; tek n, x;
kiv n = 0 dau Rc := (x + x) mez Rc := Rc((n - 1), ((3 * x) - n));

dov Swap (x, y); vok x, y; tek x, y;
soru tek t; t := x; x := y; y := t nelo;

dov Pr (q); tek q;
soru skn(1, q); sks(1, "\n") nelo;

i := 1;
Ini: kiv i > 8 dau zaq Ini2;
w[i] := Md((((5 * (i * i)) + (3 * i)) + 2), 11);
i := (i + 1);
zaq Ini;
Ini2: i := 0;

Pr(S(i, 1, 6, (F(i) + (w[i] * i))));
Pr(c);

Pr(S(i, 1, 4, S(j, i, 5, ((F((j - i)) * 2) - j))));
Pr(c);

Pr(It(v, 3, 6, Md((((7 * v) - F(v)) + (3 * v)), 10007)));
Pr(c);

Pr(Mx(k, 1, 7, S(i, 1, k, ((F(i) * k) - w[i]))));
Pr(c);

Pr(Rc(5, F(2)));
Pr(c);

Pr(Rc(4, S(i, 1, 3, (F(i) + i))));
Pr(c);

m := 10;
Pr(S(i, 1, 5, ((3 * i) + (Inc(m, i) * 2))));
Pr(m);

i := 3;
Swap(i, w[i]);
Pr(i);
Pr(w[1]); Pr(w[2]); Pr(w[3]); Pr(w[4]);
Pr(w[5]); Pr(w[6]); Pr(w[7]); Pr(w[8]);

Pr(c)
nelo
```
````

</details>
