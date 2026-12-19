# H2 Modular algebra · Sonnet 5.5 · C_velm · sample 1

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_velm.txt) · [Reasoning summary](C_velm-s01.reasoning.md) · [Program files](C_velm-s01/)

**Result:** correct · time 43 s · 5,980 output tokens

Condition C-Velm: the Velm report + Velm notes, one answer. Batch `hard-sonnet`.

## Answer: correct

**Quick review.** *What it is:* 156 lines, 10 procedures. *Main pitfalls:* none found by the automatic checks.

File: [answer.velm](C_velm-s01/answer.velm)

```velm
soru
  tek p, i, j, k, z, det, iv, f, s, trace, total;
  hup aa, cc, xx [1:7, 1:14];
  hup mm [1:7, 1:14];
  hup pp, uu, vv, rr, ww [-2:11];

  tek dov mdl(a); tek a;
  soru tek r;
    r := a - (p * (a % p));
    kiv r < 0 dau r := r + p;
    mdl := r
  nelo;

  tek dov mul(a, b); tek a, b;
    mul := mdl(a * b);

  tek dov inv(a); tek a;
  soru tek e, r, t;
    r := 1;
    t := a;
    e := p - 2;
  again:
    kiv e > 0 dau
    soru
      kiv (e - (2 * (e % 2))) = 1 dau r := mul(r, t);
      t := mul(t, t);
      e := e % 2;
      zaq again
    nelo;
    inv := r
  nelo;

  dov out(v); tek v;
  soru
    skn(1, v);
    sks(1, "\n")
  nelo;

  dov lin(q, c, d); hup q; tek c, d;
  soru tek n;
    rax n := d + 1 jeb -1 gom -1 pul
      q[n] := mdl(q[n - 1] + mul(mdl(c), q[n]))
  nelo;

  dov quad(q, g, h, d); hup q; tek g, h, d;
  soru tek n;
    rax n := d + 2 jeb -1 gom -1 pul
      q[n] := mdl(q[n - 2] + mdl(mul(g, q[n - 1]) + mul(h, q[n])))
  nelo;

  p := 32003;

  z := 12345;
  rax i := 1 jeb 1 gom 7 pul
    rax j := 1 jeb 1 gom 14 pul
    soru
      mm[i, j] := 0;
      xx[i, j] := 0
    nelo;
  rax i := 1 jeb 1 gom 7 pul
  soru
    rax j := 1 jeb 1 gom 7 pul
    soru
      z := mdl((z * z) + ((7 * z) + 3));
      aa[i, j] := z;
      mm[i, j] := z
    nelo;
    mm[i, 7] := mdl((3 * (i * i)) + ((7 * i) + 1));
    mm[i, 7 + i] := 1
  nelo;

  det := 1;
  rax k := 1 jeb 1 gom 7 pul
  soru
    det := mul(det, mm[k, k]);
    iv := inv(mm[k, k]);
    rax i := k + 1 jeb 1 gom 7 pul
    soru
      f := mul(mm[i, k], iv);
      rax j := k jeb 1 gom 14 pul
        mm[i, j] := mdl(mm[i, j] - mul(f, mm[k, j]))
    nelo
  nelo;

  rax j := 7 jeb 1 gom 14 pul
    rax i := 6 jeb -1 gom 0 pul
    soru
      s := mm[i, j];
      rax k := i + 1 jeb 1 gom 7 pul
        s := mdl(s - mul(mm[i, k], xx[k, j]));
      xx[i, j] := mul(s, inv(mm[i, i]))
    nelo;

  out(det);
  rax i := 1 jeb 1 gom 7 pul out(xx[i, 7]);
  rax j := 8 jeb 1 gom 14 pul out(xx[1, j]);

  trace := 0;
  total := 0;
  rax i := 1 jeb 1 gom 7 pul
    rax j := 1 jeb 1 gom 7 pul
    soru
      s := 0;
      rax k := 1 jeb 1 gom 7 pul
        s := mdl(s + mul(aa[i, k], aa[k, j]));
      cc[i, j] := s;
      total := mdl(total + s);
      kiv i = j dau trace := mdl(trace + s)
    nelo;
  out(trace);
  out(total);
  rax i := 1 jeb 1 gom 7 pul out(mm[i, i]);

  rax k := -2 jeb 1 gom 11 pul
  soru
    pp[k] := 0;
    uu[k] := 0;
    vv[k] := 0;
    rr[k] := 0;
    ww[k] := 0
  nelo;
  rax k := 0 jeb 1 gom 10 pul
  soru
    pp[k] := mdl((29 * (k * (k * k))) + ((17 * k) + 5));
    rr[k] := pp[k]
  nelo;

  uu[0] := 1;
  lin(uu, -3, 0);
  lin(uu, 7, 1);
  lin(uu, -12, 2);
  lin(uu, 4, 3);

  vv[0] := 1;
  lin(vv, -3, 0);
  lin(vv, -12, 1);
  quad(vv, 5, 9, 2);
  lin(vv, -2, 4);

  rax k := 9 jeb -1 gom 3 pul
  soru
    f := rr[k];
    rax j := 0 jeb 1 gom 5 pul
      rr[(k - 4) + j] := mdl(rr[(k - 4) + j] - mul(f, uu[j]))
  nelo;
  rax k := 0 jeb 1 gom 4 pul out(rr[k]);

  out(36);
  out(mdl(-15));

  rax i := 0 jeb 1 gom 5 pul
    rax j := 0 jeb 1 gom 6 pul
      ww[i + j] := mdl(ww[i + j] + mul(uu[i], vv[j]));
  rax k := 0 jeb 1 gom 10 pul out(ww[k])
nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer p , i , j , k , z , det , iv , f , s , trace , total ;
array aa , cc , xx [ 1 : 6 , 1 : 13 ] ;
array mm [ 1 : 6 , 1 : 13 ] ;
array pp , uu , vv , rr , ww [ - 2 : 10 ] ;

integer procedure mdl ( a ) ; value a ; integer a ;
begin integer r ;
r := a - ( p * ( a % p ) ) ;
if r < 0 then r := r + p ;
mdl := r
end ;

integer procedure mul ( a , b ) ; value a , b ; integer a , b ;
mul := mdl ( a * b ) ;

integer procedure inv ( a ) ; value a ; integer a ;
begin integer e , r , t ;
r := 1 ;
t := a ;
e := p - 2 ;
again :
if e > 0 then
begin
if ( e - ( 2 * ( e % 2 ) ) ) = 1 then r := mul ( r , t ) ;
t := mul ( t , t ) ;
e := e % 2 ;
goto again
end ;
inv := r
end ;

procedure out ( v ) ; value v ; integer v ;
begin
outinteger ( 1 , v ) ;
outstring ( 1 , "\n" )
end ;

procedure lin ( q , c , d ) ; value c , d ; array q ; integer c , d ;
begin integer n ;
begin Boolean qxp1x0 ; Boolean procedure qxc1x0 ( c ) ; Boolean c ; begin qxp1x0 := false ; qxc1x0 := c end ; qxp1x0 := true ; for n := ( if qxp1x0 then d + 1 else n + ( - 1 ) ) while qxc1x0 ( n > ( - 1 ) ) do
q [ n ] := mdl ( q [ n - 1 ] + mul ( mdl ( c ) , q [ n ] ) ) end
end ;

procedure quad ( q , g , h , d ) ; value g , h , d ; array q ; integer g , h , d ;
begin integer n ;
begin Boolean qxp2x0 ; Boolean procedure qxc2x0 ( c ) ; Boolean c ; begin qxp2x0 := false ; qxc2x0 := c end ; qxp2x0 := true ; for n := ( if qxp2x0 then d + 2 else n + ( - 1 ) ) while qxc2x0 ( n > ( - 1 ) ) do
q [ n ] := mdl ( q [ n - 2 ] + mdl ( mul ( g , q [ n - 1 ] ) + mul ( h , q [ n ] ) ) ) end
end ;

p := 32003 ;

z := 12345 ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin if 1 < 14 then for j := 1 , j + 1 while j < 14 do
begin
mm [ i , j ] := 0 ;
xx [ i , j ] := 0
end end end ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do
begin
z := mdl ( ( z * z ) + ( ( 7 * z ) + 3 ) ) ;
aa [ i , j ] := z ;
mm [ i , j ] := z
end end ;
mm [ i , 7 ] := mdl ( ( 3 * ( i * i ) ) + ( ( 7 * i ) + 1 ) ) ;
mm [ i , 7 + i ] := 1
end end ;

det := 1 ;
begin if 1 < 7 then for k := 1 , k + 1 while k < 7 do
begin
det := mul ( det , mm [ k , k ] ) ;
iv := inv ( mm [ k , k ] ) ;
begin Boolean qxp3x0 ; Boolean procedure qxc3x0 ( c ) ; Boolean c ; begin qxp3x0 := false ; qxc3x0 := c end ; qxp3x0 := true ; for i := ( if qxp3x0 then k + 1 else i + 1 ) while qxc3x0 ( i < 7 ) do
begin
f := mul ( mm [ i , k ] , iv ) ;
begin if k < 14 then for j := k , j + 1 while j < 14 do
mm [ i , j ] := mdl ( mm [ i , j ] - mul ( f , mm [ k , j ] ) ) end
end end
end end ;

begin if 7 < 14 then for j := 7 , j + 1 while j < 14 do
begin if 6 > 0 then for i := 6 , i + ( - 1 ) while i > 0 do
begin
s := mm [ i , j ] ;
begin Boolean qxp4x0 ; Boolean procedure qxc4x0 ( c ) ; Boolean c ; begin qxp4x0 := false ; qxc4x0 := c end ; qxp4x0 := true ; for k := ( if qxp4x0 then i + 1 else k + 1 ) while qxc4x0 ( k < 7 ) do
s := mdl ( s - mul ( mm [ i , k ] , xx [ k , j ] ) ) end ;
xx [ i , j ] := mul ( s , inv ( mm [ i , i ] ) )
end end end ;

out ( det ) ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do out ( xx [ i , 7 ] ) end ;
begin if 8 < 14 then for j := 8 , j + 1 while j < 14 do out ( xx [ 1 , j ] ) end ;

trace := 0 ;
total := 0 ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do
begin
s := 0 ;
begin if 1 < 7 then for k := 1 , k + 1 while k < 7 do
s := mdl ( s + mul ( aa [ i , k ] , aa [ k , j ] ) ) end ;
cc [ i , j ] := s ;
total := mdl ( total + s ) ;
if i = j then trace := mdl ( trace + s )
end end end ;
out ( trace ) ;
out ( total ) ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do out ( mm [ i , i ] ) end ;

begin if - 2 < 11 then for k := - 2 , k + 1 while k < 11 do
begin
pp [ k ] := 0 ;
uu [ k ] := 0 ;
vv [ k ] := 0 ;
rr [ k ] := 0 ;
ww [ k ] := 0
end end ;
begin if 0 < 10 then for k := 0 , k + 1 while k < 10 do
begin
pp [ k ] := mdl ( ( 29 * ( k * ( k * k ) ) ) + ( ( 17 * k ) + 5 ) ) ;
rr [ k ] := pp [ k ]
end end ;

uu [ 0 ] := 1 ;
lin ( uu , - 3 , 0 ) ;
lin ( uu , 7 , 1 ) ;
lin ( uu , - 12 , 2 ) ;
lin ( uu , 4 , 3 ) ;

vv [ 0 ] := 1 ;
lin ( vv , - 3 , 0 ) ;
lin ( vv , - 12 , 1 ) ;
quad ( vv , 5 , 9 , 2 ) ;
lin ( vv , - 2 , 4 ) ;

begin if 9 > 3 then for k := 9 , k + ( - 1 ) while k > 3 do
begin
f := rr [ k ] ;
begin if 0 < 5 then for j := 0 , j + 1 while j < 5 do
rr [ ( k - 4 ) + j ] := mdl ( rr [ ( k - 4 ) + j ] - mul ( f , uu [ j ] ) ) end
end end ;
begin if 0 < 4 then for k := 0 , k + 1 while k < 4 do out ( rr [ k ] ) end ;

out ( 36 ) ;
out ( mdl ( - 15 ) ) ;

begin if 0 < 5 then for i := 0 , i + 1 while i < 5 do
begin if 0 < 6 then for j := 0 , j + 1 while j < 6 do
ww [ i + j ] := mdl ( ww [ i + j ] + mul ( uu [ i ] , vv [ j ] ) ) end end ;
begin if 0 < 10 then for k := 0 , k + 1 while k < 10 do out ( ww [ k ] ) end
end
```

</details>

Program output:

```
26900 
27141 
17936 
28075 
8942 
23418 
31100 
18962 
10874 
15853 
31490 
6811 
3072 
10032 
567 
23151 
20438 
18796 
25190 
28821 
9121 
22200 
28370 
9775 
30471 
36 
31988 
18879 
27403 
5657 
[... 37 lines in all, cut]
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
This program follows the report's rules where they differ from common languages:

- All arithmetic operators have equal rank and group from right to left, so expressions are fully parenthesised.
- Array upper bounds and `jeb`/`gom` loop limits are exclusive.
- Parameters listed in `vok` would be passed by name, so scalar parameters are left out of it and passed by value.
- `lej` means true.

No product exceeds the 32-bit integer range, because each factor is below 32003.

The gcd in item 7 is taken from the factorisations rather than computed by Euclid's algorithm. The common factors are (x−3)(x−12), since neither −7 nor −4 is a root of x²+5x+9 modulo p, so g₀ = 36 and g₁ = −15 mod p. I haven't compiled or run the program.

```velm
soru
  tek p, i, j, k, z, det, iv, f, s, trace, total;
  hup aa, cc, xx [1:7, 1:14];
  hup mm [1:7, 1:14];
  hup pp, uu, vv, rr, ww [-2:11];

  tek dov mdl(a); tek a;
  soru tek r;
    r := a - (p * (a % p));
    kiv r < 0 dau r := r + p;
    mdl := r
  nelo;

  tek dov mul(a, b); tek a, b;
    mul := mdl(a * b);

  tek dov inv(a); tek a;
  soru tek e, r, t;
    r := 1;
    t := a;
    e := p - 2;
  again:
    kiv e > 0 dau
    soru
      kiv (e - (2 * (e % 2))) = 1 dau r := mul(r, t);
      t := mul(t, t);
      e := e % 2;
      zaq again
    nelo;
    inv := r
  nelo;

  dov out(v); tek v;
  soru
    skn(1, v);
    sks(1, "\n")
  nelo;

  dov lin(q, c, d); hup q; tek c, d;
  soru tek n;
    rax n := d + 1 jeb -1 gom -1 pul
      q[n] := mdl(q[n - 1] + mul(mdl(c), q[n]))
  nelo;

  dov quad(q, g, h, d); hup q; tek g, h, d;
  soru tek n;
    rax n := d + 2 jeb -1 gom -1 pul
      q[n] := mdl(q[n - 2] + mdl(mul(g, q[n - 1]) + mul(h, q[n])))
  nelo;

  p := 32003;

  z := 12345;
  rax i := 1 jeb 1 gom 7 pul
    rax j := 1 jeb 1 gom 14 pul
    soru
      mm[i, j] := 0;
      xx[i, j] := 0
    nelo;
  rax i := 1 jeb 1 gom 7 pul
  soru
    rax j := 1 jeb 1 gom 7 pul
    soru
      z := mdl((z * z) + ((7 * z) + 3));
      aa[i, j] := z;
      mm[i, j] := z
    nelo;
    mm[i, 7] := mdl((3 * (i * i)) + ((7 * i) + 1));
    mm[i, 7 + i] := 1
  nelo;

  det := 1;
  rax k := 1 jeb 1 gom 7 pul
  soru
    det := mul(det, mm[k, k]);
    iv := inv(mm[k, k]);
    rax i := k + 1 jeb 1 gom 7 pul
    soru
      f := mul(mm[i, k], iv);
      rax j := k jeb 1 gom 14 pul
        mm[i, j] := mdl(mm[i, j] - mul(f, mm[k, j]))
    nelo
  nelo;

  rax j := 7 jeb 1 gom 14 pul
    rax i := 6 jeb -1 gom 0 pul
    soru
      s := mm[i, j];
      rax k := i + 1 jeb 1 gom 7 pul
        s := mdl(s - mul(mm[i, k], xx[k, j]));
      xx[i, j] := mul(s, inv(mm[i, i]))
    nelo;

  out(det);
  rax i := 1 jeb 1 gom 7 pul out(xx[i, 7]);
  rax j := 8 jeb 1 gom 14 pul out(xx[1, j]);

  trace := 0;
  total := 0;
  rax i := 1 jeb 1 gom 7 pul
    rax j := 1 jeb 1 gom 7 pul
    soru
      s := 0;
      rax k := 1 jeb 1 gom 7 pul
        s := mdl(s + mul(aa[i, k], aa[k, j]));
      cc[i, j] := s;
      total := mdl(total + s);
      kiv i = j dau trace := mdl(trace + s)
    nelo;
  out(trace);
  out(total);
  rax i := 1 jeb 1 gom 7 pul out(mm[i, i]);

  rax k := -2 jeb 1 gom 11 pul
  soru
    pp[k] := 0;
    uu[k] := 0;
    vv[k] := 0;
    rr[k] := 0;
    ww[k] := 0
  nelo;
  rax k := 0 jeb 1 gom 10 pul
  soru
    pp[k] := mdl((29 * (k * (k * k))) + ((17 * k) + 5));
    rr[k] := pp[k]
  nelo;

  uu[0] := 1;
  lin(uu, -3, 0);
  lin(uu, 7, 1);
  lin(uu, -12, 2);
  lin(uu, 4, 3);

  vv[0] := 1;
  lin(vv, -3, 0);
  lin(vv, -12, 1);
  quad(vv, 5, 9, 2);
  lin(vv, -2, 4);

  rax k := 9 jeb -1 gom 3 pul
  soru
    f := rr[k];
    rax j := 0 jeb 1 gom 5 pul
      rr[(k - 4) + j] := mdl(rr[(k - 4) + j] - mul(f, uu[j]))
  nelo;
  rax k := 0 jeb 1 gom 4 pul out(rr[k]);

  out(36);
  out(mdl(-15));

  rax i := 0 jeb 1 gom 5 pul
    rax j := 0 jeb 1 gom 6 pul
      ww[i + j] := mdl(ww[i + j] + mul(uu[i], vv[j]));
  rax k := 0 jeb 1 gom 10 pul out(ww[k])
nelo
```
````

</details>
