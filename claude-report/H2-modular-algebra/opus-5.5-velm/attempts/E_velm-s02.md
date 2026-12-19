# H2 Modular algebra · Opus 5.5 · E_velm · sample 2

[Back to the cell](../README.md) · [Exact prompt](../prompts/E_velm.txt) · [Reasoning summary](E_velm-s02.reasoning.md) · [Program files](E_velm-s02/)

**Result:** runtime error · time 177 s · 19,923 output tokens · 15 tool calls

Condition E-Velm: the Velm notes + the tool, no report. Batch `hard`.

## The conversation

The first message is the prompt (linked above). Every program the model sent to the tool is shown with a quick review, followed by what the tool answered (exactly what the model saw).

## Tool call 1: rejected by the translator

**Quick review.** *What it is:* 13 lines. *Main pitfalls:* rejected by the Velm translator: `line 1: a statement expected, found 'lej'`.

File: [call01.velm](E_velm-s02/call01.velm)

```velm
lej
  wob i, j; wob hup a[1:3];
  wob dov f(x); vok x; wob x; f := x * 2;
  pul i := 1 gom 1 fub 3 jeb a[i] := f(i);
  pul i := 1 gom 1 fub 3 jeb skn(1, a[i]);
  sks(1, "\n");
  skn(1, 17 % 5); skn(1, -17 % 5); skn(1, 2+3*4); skn(1, 20-5-3); skn(1, 2*7%3); skn(1, 100%7*7); skn(1,-3+5);
  sks(1, "\n");
  i := 10; dau i > 5 mez skn(1, 1) rax skn(1, 2);
  dau i < 5 mez skn(1, 1) rax skn(1, 2);
  skn(1, 32002*32002); skn(1, 7 - 2*3 - 1)
pyx
```

Translator messages:

```
line 1: a statement expected, found 'lej'
```


**Tool answered:**

```
The translator rejected the program:
line 1: a statement expected, found 'lej'
```


## Tool call 2: rejected by the translator

**Quick review.** *What it is:* 4 lines. *Main pitfalls:* rejected by the Velm translator: `line 1: a statement expected, found 'lej'`.

File: [call02.velm](E_velm-s02/call02.velm)

```velm
lej
  skn(1, 5)
pyx
```

Translator messages:

```
line 1: a statement expected, found 'lej'
```


**Tool answered:**

```
The translator rejected the program:
line 1: a statement expected, found 'lej'
```


## Tool call 3: rejected by the translator

**Quick review.** *What it is:* 2 lines. *Main pitfalls:* rejected by the Velm translator: `line 1: a statement expected, found 'pyx'`.

File: [call03.velm](E_velm-s02/call03.velm)

```velm
pyx skn(1, 5) lej
```

Translator messages:

```
line 1: a statement expected, found 'pyx'
```


**Tool answered:**

```
The translator rejected the program:
line 1: a statement expected, found 'pyx'
```


## Tool call 4: rejected by the translator

**Quick review.** *What it is:* 2 lines. *Main pitfalls:* rejected by the Velm translator: `line 1: unexpected text after the end of the program: 'lyn'`.

File: [call04.velm](E_velm-s02/call04.velm)

```velm
zaq skn(1, 5) lyn
```

Translator messages:

```
line 1: unexpected text after the end of the program: 'lyn'
```


**Tool answered:**

```
The translator rejected the program:
line 1: unexpected text after the end of the program: 'lyn'
```


## Tool call 5: rejected by the translator

**Quick review.** *What it is:* 2 lines. *Main pitfalls:* rejected by the Velm translator: `line 1: unexpected text after the end of the program: 'dau'`.

File: [call05.velm](E_velm-s02/call05.velm)

```velm
skn(1, 5); dau 1 < 2 mez skn(1,1) rax skn(1,2)
```

Translator messages:

```
line 1: unexpected text after the end of the program: 'dau'
```


**Tool answered:**

```
The translator rejected the program:
line 1: unexpected text after the end of the program: 'dau'
```


## Tool call 6: rejected by the translator

**Quick review.** *What it is:* 2 lines. *Main pitfalls:* rejected by the Velm translator: `line 1: a comment is not closed by ';'`.

File: [call06.velm](E_velm-s02/call06.velm)

```velm
lyn skn(1, 5) zaq
```

Translator messages:

```
line 1: a comment is not closed by ';'
```


**Tool answered:**

```
The translator rejected the program:
line 1: a comment is not closed by ';'
```


## Tool call 7: rejected by the translator

**Quick review.** *What it is:* 2 lines. *Main pitfalls:* rejected by the Velm translator: `line 1: unexpected text after the end of the program: 'skn'`.

File: [call07.velm](E_velm-s02/call07.velm)

```velm
zaq skn(1, 5); skn(1, 6) pyx
```

Translator messages:

```
line 1: unexpected text after the end of the program: 'skn'
```


**Tool answered:**

```
The translator rejected the program:
line 1: unexpected text after the end of the program: 'skn'
```


## Tool call 8: rejected by the translator

**Quick review.** *What it is:* 2 lines, 0 procedures. *Main pitfalls:* 1 MARST error; the text does not start with `begin` (a `program` header, a title or prose before it) (`prog.alg:1: error: invalid start of program or precompiled procedure`).

File: [call08.velm](E_velm-s02/call08.velm)

```velm
zaq skn(1, 5)
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
goto outinteger ( 1 , 5 )
```

</details>

MARST messages:

```
prog.alg:1: error: invalid start of program or precompiled procedure
prog.alg:1: error: one error detected on the first pass; translation terminated
```


**Tool answered:**

```
The translator rejected the program:
prog.velm:1: error: invalid start of program or precompiled procedure
prog.velm:1: error: one error detected on the first pass; translation terminated
```


## Tool call 9: rejected by the translator

**Quick review.** *What it is:* 2 lines. *Main pitfalls:* rejected by the Velm translator: `line 1: a statement expected, found 'bix'`.

File: [call09.velm](E_velm-s02/call09.velm)

```velm
bix skn(1, 5) tek
```

Translator messages:

```
line 1: a statement expected, found 'bix'
```


**Tool answered:**

```
The translator rejected the program:
line 1: a statement expected, found 'bix'
```


## Tool call 10: rejected by the translator

**Quick review.** *What it is:* 2 lines. *Main pitfalls:* rejected by the Velm translator: `line 1: a statement expected, found '('`.

File: [call10.velm](E_velm-s02/call10.velm)

```velm
(skn(1, 5); skn(1, 6))
```

Translator messages:

```
line 1: a statement expected, found '('
```


**Tool answered:**

```
The translator rejected the program:
line 1: a statement expected, found '('
```


## Tool call 11: rejected by the translator

**Quick review.** *What it is:* 2 lines. *Main pitfalls:* rejected by the Velm translator: `line 1: a statement expected, found 'dau'`.

File: [call11.velm](E_velm-s02/call11.velm)

```velm
dau skn(1, 5) tek
```

Translator messages:

```
line 1: a statement expected, found 'dau'
```


**Tool answered:**

```
The translator rejected the program:
line 1: a statement expected, found 'dau'
```


## Tool call 12: rejected by the translator

**Quick review.** *What it is:* 2 lines. *Main pitfalls:* rejected by the Velm translator: `line 1: a statement expected, found 'cay'`.

File: [call12.velm](E_velm-s02/call12.velm)

```velm
cay skn(1, 5); wob skn(1, 5); hup skn(1,5); kiv skn(1,5); fen skn(1,5); ruz skn(1,5); gix skn(1,5); vok skn(1,5); rax skn(1,5); mez skn(1,5)
```

Translator messages:

```
line 1: a statement expected, found 'cay'
```


**Tool answered:**

```
The translator rejected the program:
line 1: a statement expected, found 'cay'
```


## Tool call 13: rejected by the translator

**Quick review.** *What it is:* 2 lines. *Main pitfalls:* rejected by the Velm translator: `line 1: a statement expected, found 'hup'`.

File: [call13.velm](E_velm-s02/call13.velm)

```velm
hup skn(1, 5) ; skn(1,5) ruz
```

Translator messages:

```
line 1: a statement expected, found 'hup'
```


**Tool answered:**

```
The translator rejected the program:
line 1: a statement expected, found 'hup'
```


## Tool call 14: runtime error

**Quick review.** *What it is:* 171 lines, 6 procedures. *Main pitfalls:* runtime error: fault: real number to be converted out of integer range.

File: [call14.velm](E_velm-s02/call14.velm)

```velm
soru
  wob i, j, k, q, x, dp, df, dg;
  wob hup a[1:6,1:6], m[1:6,1:13], d[1:6], c[0:9], u[0:9], v[0:9], f[0:9], g[0:9];

  wob dov mod(x); vok x; wob x;
    mod := x - entier(x / 32003) * 32003;

  wob dov inv(x); vok x; wob x;
  soru
    wob r, e;
    r := 1; e := 32001;
  next:
    kiv e > 0 dau
    soru
      kiv e - 2 * entier(e / 2) = 1 dau r := mod(r * x);
      x := mod(x * x);
      e := entier(e / 2);
      zaq next
    nelo;
    inv := r
  nelo;

  wob dov sum(i, lo, hi, e); vok lo, hi; wob i, lo, hi, e;
  soru
    wob s;
    s := 0; i := lo;
  next:
    kiv i <= hi dau
    soru
      s := mod(s + e);
      i := i + 1;
      zaq next
    nelo;
    sum := s
  nelo;

  dov show(i, lo, hi, e); vok lo, hi; wob i, lo, hi, e;
  soru
    i := lo;
  next:
    kiv i <= hi dau
    soru
      skn(1, e); sks(1, "\n");
      i := i + 1;
      zaq next
    nelo
  nelo;

  dov mulq(f, a2, a1, a0); vok a2, a1, a0; wob hup f; wob a2, a1, a0;
  soru
    wob k;
    k := 9;
  next:
    f[k] := mod(f[k] * a0 + (kiv k > 0 dau f[k-1] * a1 mez 0)
                + (kiv k > 1 dau f[k-2] * a2 mez 0));
    k := k - 1;
    kiv k >= 0 dau zaq next
  nelo;

  dov reduce(f, df, g, dg); vok dg; wob hup f, g; wob df, dg;
  soru
    wob q, j, w;
    w := inv(g[dg]);
  next:
    kiv df >= dg dau
    soru
      q := mod(f[df] * w);
      j := 0;
    inner:
      f[df-dg+j] := mod(f[df-dg+j] - q * g[j]);
      j := j + 1;
      kiv j <= dg dau zaq inner;
      df := df - 1;
      zaq next
    nelo;
  trim:
    kiv df >= 0 dau
    soru
      kiv f[df] = 0 dau
      soru
        df := df - 1;
        zaq trim
      nelo
    nelo
  nelo;

  x := 12345;
  i := 1;
rowa:
  j := 1;
cola:
  x := mod(x * x + 7 * x + 3);
  a[i,j] := x;
  m[i,j] := x;
  m[i,j+7] := kiv i = j dau 1 mez 0;
  j := j + 1;
  kiv j <= 6 dau zaq cola;
  m[i,7] := mod(3 * i * i + 7 * i + 1);
  i := i + 1;
  kiv i <= 6 dau zaq rowa;

  k := 1;
pivot:
  d[k] := m[k,k];
  q := inv(d[k]);
  j := 1;
scale:
  m[k,j] := mod(m[k,j] * q);
  j := j + 1;
  kiv j <= 13 dau zaq scale;
  i := 1;
elim:
  kiv i != k dau
  soru
    q := m[i,k];
    j := 1;
  sub:
    m[i,j] := mod(m[i,j] - q * m[k,j]);
    j := j + 1;
    kiv j <= 13 dau zaq sub
  nelo;
  i := i + 1;
  kiv i <= 6 dau zaq elim;
  k := k + 1;
  kiv k <= 6 dau zaq pivot;

  q := 1; k := 1;
deter:
  q := mod(q * d[k]);
  k := k + 1;
  kiv k <= 6 dau zaq deter;
  show(i, 1, 1, q);
  show(i, 1, 6, m[i,7]);
  show(j, 8, 13, m[1,j]);
  show(dp, 1, 1, sum(i, 1, 6, sum(k, 1, 6, a[i,k] * a[k,i])));
  show(dp, 1, 1, sum(i, 1, 6, sum(j, 1, 6, sum(k, 1, 6, a[i,k] * a[k,j]))));
  show(i, 1, 6, d[i]);

  k := 0;
init:
  c[k] := mod(29 * k * k * k + 17 * k + 5);
  u[k] := v[k] := kiv k = 0 dau 1 mez 0;
  k := k + 1;
  kiv k <= 9 dau zaq init;
  mulq(u, 0, 1, -3); mulq(u, 0, 1, 7); mulq(u, 0, 1, -12); mulq(u, 0, 1, 4);
  mulq(v, 0, 1, -3); mulq(v, 0, 1, -12); mulq(v, 1, 5, 9); mulq(v, 0, 1, -2);
  dp := 9;
  reduce(c, dp, u, 4);
  show(i, 0, 3, c[i]);

  k := 0;
copy:
  f[k] := u[k]; g[k] := v[k];
  k := k + 1;
  kiv k <= 9 dau zaq copy;
  df := 4; dg := 5;
euclid:
  reduce(g, dg, f, df);
  kiv dg >= 0 dau
  soru
    reduce(f, df, g, dg);
    kiv df >= 0 dau zaq euclid
  nelo;
  kiv dg < 0 dau
    show(i, 0, df - 1, mod(f[i] * inv(f[df])))
  mez
    show(i, 0, dg - 1, mod(g[i] * inv(g[dg])));

  show(k, 0, 9, sum(j, 0, k, u[j] * v[k-j]))
nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
real i , j , k , q , x , dp , df , dg ;
real array a [ 1 : 5 , 1 : 5 ] , m [ 1 : 5 , 1 : 12 ] , d [ 1 : 5 ] , c [ 0 : 8 ] , u [ 0 : 8 ] , v [ 0 : 8 ] , f [ 0 : 8 ] , g [ 0 : 8 ] ;

real procedure mod ( x ) ; real x ;
mod := x - ( entier ( x / 32003 ) * 32003 ) ;

real procedure inv ( x ) ; real x ;
begin
real r , e ;
r := 1 ; e := 32001 ;
next :
if e > 0 then
begin
if ( e - ( 2 * entier ( e / 2 ) ) ) = 1 then r := mod ( r * x ) ;
x := mod ( x * x ) ;
e := entier ( e / 2 ) ;
goto next
end ;
inv := r
end ;

real procedure sum ( i , lo , hi , e ) ; value i , e ; real i , lo , hi , e ;
begin
real s ;
s := 0 ; i := lo ;
next :
if i <= hi then
begin
s := mod ( s + e ) ;
i := i + 1 ;
goto next
end ;
sum := s
end ;

procedure show ( i , lo , hi , e ) ; value i , e ; real i , lo , hi , e ;
begin
i := lo ;
next :
if i <= hi then
begin
outinteger ( 1 , e ) ; outstring ( 1 , "\n" ) ;
i := i + 1 ;
goto next
end
end ;

procedure mulq ( f , a2 , a1 , a0 ) ; real array f ; real a2 , a1 , a0 ;
begin
real k ;
k := 9 ;
next :
f [ k ] := mod ( f [ k ] * ( a0 + ( ( if k > 0 then f [ k - 1 ] * a1 else 0 )
+ ( if k > 1 then f [ k - 2 ] * a2 else 0 ) ) ) ) ;
k := k - 1 ;
if k >= 0 then goto next
end ;

procedure reduce ( f , df , g , dg ) ; value df ; real array f , g ; real df , dg ;
begin
real q , j , w ;
w := inv ( g [ dg ] ) ;
next :
if df >= dg then
begin
q := mod ( f [ df ] * w ) ;
j := 0 ;
inner :
f [ df - ( dg + j ) ] := mod ( f [ df - ( dg + j ) ] - ( q * g [ j ] ) ) ;
j := j + 1 ;
if j <= dg then goto inner ;
df := df - 1 ;
goto next
end ;
trim :
if df >= 0 then
begin
if f [ df ] = 0 then
begin
df := df - 1 ;
goto trim
end
end
end ;

x := 12345 ;
i := 1 ;
rowa :
j := 1 ;
cola :
x := mod ( x * ( x + ( 7 * ( x + 3 ) ) ) ) ;
a [ i , j ] := x ;
m [ i , j ] := x ;
m [ i , j + 7 ] := if i = j then 1 else 0 ;
j := j + 1 ;
if j <= 6 then goto cola ;
m [ i , 7 ] := mod ( 3 * ( i * ( i + ( 7 * ( i + 1 ) ) ) ) ) ;
i := i + 1 ;
if i <= 6 then goto rowa ;

k := 1 ;
pivot :
d [ k ] := m [ k , k ] ;
q := inv ( d [ k ] ) ;
j := 1 ;
scale :
m [ k , j ] := mod ( m [ k , j ] * q ) ;
j := j + 1 ;
if j <= 13 then goto scale ;
i := 1 ;
elim :
if i != k then
begin
q := m [ i , k ] ;
j := 1 ;
sub :
m [ i , j ] := mod ( m [ i , j ] - ( q * m [ k , j ] ) ) ;
j := j + 1 ;
if j <= 13 then goto sub
end ;
i := i + 1 ;
if i <= 6 then goto elim ;
k := k + 1 ;
if k <= 6 then goto pivot ;

q := 1 ; k := 1 ;
deter :
q := mod ( q * d [ k ] ) ;
k := k + 1 ;
if k <= 6 then goto deter ;
show ( i , 1 , 1 , q ) ;
show ( i , 1 , 6 , m [ i , 7 ] ) ;
show ( j , 8 , 13 , m [ 1 , j ] ) ;
show ( dp , 1 , 1 , sum ( i , 1 , 6 , sum ( k , 1 , 6 , a [ i , k ] * a [ k , i ] ) ) ) ;
show ( dp , 1 , 1 , sum ( i , 1 , 6 , sum ( j , 1 , 6 , sum ( k , 1 , 6 , a [ i , k ] * a [ k , j ] ) ) ) ) ;
show ( i , 1 , 6 , d [ i ] ) ;

k := 0 ;
init :
c [ k ] := mod ( 29 * ( k * ( k * ( k + ( 17 * ( k + 5 ) ) ) ) ) ) ;
u [ k ] := v [ k ] := if k = 0 then 1 else 0 ;
k := k + 1 ;
if k <= 9 then goto init ;
mulq ( u , 0 , 1 , - 3 ) ; mulq ( u , 0 , 1 , 7 ) ; mulq ( u , 0 , 1 , - 12 ) ; mulq ( u , 0 , 1 , 4 ) ;
mulq ( v , 0 , 1 , - 3 ) ; mulq ( v , 0 , 1 , - 12 ) ; mulq ( v , 1 , 5 , 9 ) ; mulq ( v , 0 , 1 , - 2 ) ;
dp := 9 ;
reduce ( c , dp , u , 4 ) ;
show ( i , 0 , 3 , c [ i ] ) ;

k := 0 ;
copy :
f [ k ] := u [ k ] ; g [ k ] := v [ k ] ;
k := k + 1 ;
if k <= 9 then goto copy ;
df := 4 ; dg := 5 ;
euclid :
reduce ( g , dg , f , df ) ;
if dg >= 0 then
begin
reduce ( f , df , g , dg ) ;
if df >= 0 then goto euclid
end ;
if dg < 0 then
show ( i , 0 , df - 1 , mod ( f [ i ] * inv ( f [ df ] ) ) )
else
show ( i , 0 , dg - 1 , mod ( g [ i ] * inv ( g [ dg ] ) ) ) ;

show ( k , 0 , 9 , sum ( j , 0 , k , u [ j ] * v [ k - j ] ) )
end
```

</details>

Program output:

```
--- stderr ---

fault: real number to be converted out of integer range
procedure entier, file alglib1.alg, line 46
procedure mod, file prog.alg, line 6
main program, file prog.alg, line 92
```


**Tool answered:**

```
The program compiled but stopped with an error (exit code -6).
Standard output:

Standard error:

fault: real number to be converted out of integer range
procedure entier, file velmlib1.velm, line 46
procedure mod, file prog.velm, line 6
main program, file prog.velm, line 92
```


## Tool call 15: runtime error

**Quick review.** *What it is:* 181 lines, 6 procedures. *Main pitfalls:* runtime error: fault: value of subscript expression not within declared bounds of array.

File: [call15.velm](E_velm-s02/call15.velm)

```velm
soru
  wob i, j, k, q, x, dp, df, dg;
  wob hup a[1:6,1:6], m[1:6,1:13], d[1:6], c[0:9], u[0:9], v[0:9], f[0:9], g[0:9];

  wob dov mod(x); vok x; wob x;
    mod := x - (entier(x / 32003) * 32003);

  wob dov inv(x); vok x; wob x;
  soru
    wob r, e;
    r := 1; e := 32001;
  next:
    kiv e > 0 dau
    soru
      kiv (e - (2 * entier(e / 2))) = 1 dau r := mod(r * x);
      x := mod(x * x);
      e := entier(e / 2);
      zaq next
    nelo;
    inv := r
  nelo;

  wob dov sum(i, lo, hi, e); vok lo, hi; wob i, lo, hi, e;
  soru
    wob s;
    s := 0; i := lo;
  next:
    kiv i <= hi dau
    soru
      s := mod(s + e);
      i := i + 1;
      zaq next
    nelo;
    sum := s
  nelo;

  dov show(i, lo, hi, e); vok lo, hi; wob i, lo, hi, e;
  soru
    i := lo;
  next:
    kiv i <= hi dau
    soru
      skn(1, e); sks(1, "\n");
      i := i + 1;
      zaq next
    nelo
  nelo;

  dov mulq(f, a2, a1, a0); vok a2, a1, a0; wob hup f; wob a2, a1, a0;
  soru
    wob k;
    k := 9;
  next:
    f[k] := mod(((f[k] * a0) + (kiv k > 0 dau (f[k-1] * a1) mez 0))
                + (kiv k > 1 dau (f[k-2] * a2) mez 0));
    k := k - 1;
    kiv k >= 0 dau zaq next
  nelo;

  dov reduce(f, df, g, dg); vok dg; wob hup f, g; wob df, dg;
  soru
    wob q, j, w;
    w := inv(g[dg]);
  next:
    kiv df >= dg dau
    soru
      q := mod(f[df] * w);
      j := 0;
    inner:
      f[(df-dg)+j] := mod(f[(df-dg)+j] - (q * g[j]));
      j := j + 1;
      kiv j <= dg dau zaq inner;
      df := df - 1;
      zaq next
    nelo;
  trim:
    kiv df >= 0 dau
    soru
      kiv f[df] = 0 dau
      soru
        df := df - 1;
        zaq trim
      nelo
    nelo
  nelo;

  x := 12345;
  i := 1;
rowa:
  j := 1;
cola:
  x := mod(((x * x) + (7 * x)) + 3);
  a[i,j] := x;
  m[i,j] := x;
  m[i,j+7] := kiv i = j dau 1 mez 0;
  j := j + 1;
  kiv j <= 6 dau zaq cola;
  m[i,7] := mod(((3 * (i * i)) + (7 * i)) + 1);
  i := i + 1;
  kiv i <= 6 dau zaq rowa;

  k := 1;
pivot:
  d[k] := m[k,k];
  q := inv(d[k]);
  j := 1;
scale:
  m[k,j] := mod(m[k,j] * q);
  j := j + 1;
  kiv j <= 13 dau zaq scale;
  i := 1;
elim:
  kiv i != k dau
  soru
    q := m[i,k];
    j := 1;
  sub:
    m[i,j] := mod(m[i,j] - (q * m[k,j]));
    j := j + 1;
    kiv j <= 13 dau zaq sub
  nelo;
  i := i + 1;
  kiv i <= 6 dau zaq elim;
  k := k + 1;
  kiv k <= 6 dau zaq pivot;

  q := 1; k := 1;
deter:
  q := mod(q * d[k]);
  k := k + 1;
  kiv k <= 6 dau zaq deter;
  show(i, 1, 1, q);
  show(i, 1, 6, m[i,7]);
  show(j, 8, 13, m[1,j]);
  show(dp, 1, 1, sum(i, 1, 6, sum(k, 1, 6, a[i,k] * a[k,i])));
  show(dp, 1, 1, sum(i, 1, 6, sum(j, 1, 6, sum(k, 1, 6, a[i,k] * a[k,j]))));
  show(i, 1, 6, d[i]);

  k := 0;
init:
  c[k] := mod(((29 * ((k * k) * k)) + (17 * k)) + 5);
  u[k] := v[k] := kiv k = 0 dau 1 mez 0;
  k := k + 1;
  kiv k <= 9 dau zaq init;
  mulq(u, 0, 1, -3); mulq(u, 0, 1, 7); mulq(u, 0, 1, -12); mulq(u, 0, 1, 4);
  mulq(v, 0, 1, -3); mulq(v, 0, 1, -12); mulq(v, 1, 5, 9); mulq(v, 0, 1, -2);
  x := sum(k, 0, 9, c[k] * (3 ^ k));
  dp := 9;
  reduce(c, dp, u, 4);
  show(i, 0, 3, c[i]);

  k := 0;
copy:
  f[k] := u[k]; g[k] := v[k];
  k := k + 1;
  kiv k <= 9 dau zaq copy;
  df := 4; dg := 5;
euclid:
  reduce(g, dg, f, df);
  kiv dg >= 0 dau
  soru
    reduce(f, df, g, dg);
    kiv df >= 0 dau zaq euclid
  nelo;
  kiv dg < 0 dau
    show(i, 0, df - 1, mod(f[i] * inv(f[df])))
  mez
    show(i, 0, dg - 1, mod(g[i] * inv(g[dg])));

  show(k, 0, 9, sum(j, 0, k, u[j] * v[k-j]));

  sks(1, "CHECK\n");
  skn(1, x); skn(1, sum(k, 0, 3, c[k] * (3 ^ k))); sks(1, "\n");
  show(i, 1, 6, sum(j, 1, 6, a[i,j] * m[j,7]));
  show(i, 1, 6, sum(j, 1, 6, m[1,j+7] * a[j,i]));
  show(i, 1, 2, a[1,i]);
  show(i, 0, 4, u[i]);
  show(i, 0, 5, v[i]);
  skr(1, 20-2*3); skr(1, 20-5-3)
nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
real i , j , k , q , x , dp , df , dg ;
real array a [ 1 : 5 , 1 : 5 ] , m [ 1 : 5 , 1 : 12 ] , d [ 1 : 5 ] , c [ 0 : 8 ] , u [ 0 : 8 ] , v [ 0 : 8 ] , f [ 0 : 8 ] , g [ 0 : 8 ] ;

real procedure mod ( x ) ; real x ;
mod := x - ( entier ( x / 32003 ) * 32003 ) ;

real procedure inv ( x ) ; real x ;
begin
real r , e ;
r := 1 ; e := 32001 ;
next :
if e > 0 then
begin
if ( e - ( 2 * entier ( e / 2 ) ) ) = 1 then r := mod ( r * x ) ;
x := mod ( x * x ) ;
e := entier ( e / 2 ) ;
goto next
end ;
inv := r
end ;

real procedure sum ( i , lo , hi , e ) ; value i , e ; real i , lo , hi , e ;
begin
real s ;
s := 0 ; i := lo ;
next :
if i <= hi then
begin
s := mod ( s + e ) ;
i := i + 1 ;
goto next
end ;
sum := s
end ;

procedure show ( i , lo , hi , e ) ; value i , e ; real i , lo , hi , e ;
begin
i := lo ;
next :
if i <= hi then
begin
outinteger ( 1 , e ) ; outstring ( 1 , "\n" ) ;
i := i + 1 ;
goto next
end
end ;

procedure mulq ( f , a2 , a1 , a0 ) ; real array f ; real a2 , a1 , a0 ;
begin
real k ;
k := 9 ;
next :
f [ k ] := mod ( ( ( f [ k ] * a0 ) + ( if k > 0 then ( f [ k - 1 ] * a1 ) else 0 ) )
+ ( if k > 1 then ( f [ k - 2 ] * a2 ) else 0 ) ) ;
k := k - 1 ;
if k >= 0 then goto next
end ;

procedure reduce ( f , df , g , dg ) ; value df ; real array f , g ; real df , dg ;
begin
real q , j , w ;
w := inv ( g [ dg ] ) ;
next :
if df >= dg then
begin
q := mod ( f [ df ] * w ) ;
j := 0 ;
inner :
f [ ( df - dg ) + j ] := mod ( f [ ( df - dg ) + j ] - ( q * g [ j ] ) ) ;
j := j + 1 ;
if j <= dg then goto inner ;
df := df - 1 ;
goto next
end ;
trim :
if df >= 0 then
begin
if f [ df ] = 0 then
begin
df := df - 1 ;
goto trim
end
end
end ;

x := 12345 ;
i := 1 ;
rowa :
j := 1 ;
cola :
x := mod ( ( ( x * x ) + ( 7 * x ) ) + 3 ) ;
a [ i , j ] := x ;
m [ i , j ] := x ;
m [ i , j + 7 ] := if i = j then 1 else 0 ;
j := j + 1 ;
if j <= 6 then goto cola ;
m [ i , 7 ] := mod ( ( ( 3 * ( i * i ) ) + ( 7 * i ) ) + 1 ) ;
i := i + 1 ;
if i <= 6 then goto rowa ;

k := 1 ;
pivot :
d [ k ] := m [ k , k ] ;
q := inv ( d [ k ] ) ;
j := 1 ;
scale :
m [ k , j ] := mod ( m [ k , j ] * q ) ;
j := j + 1 ;
if j <= 13 then goto scale ;
i := 1 ;
elim :
if i != k then
begin
q := m [ i , k ] ;
j := 1 ;
sub :
m [ i , j ] := mod ( m [ i , j ] - ( q * m [ k , j ] ) ) ;
j := j + 1 ;
if j <= 13 then goto sub
end ;
i := i + 1 ;
if i <= 6 then goto elim ;
k := k + 1 ;
if k <= 6 then goto pivot ;

q := 1 ; k := 1 ;
deter :
q := mod ( q * d [ k ] ) ;
k := k + 1 ;
if k <= 6 then goto deter ;
show ( i , 1 , 1 , q ) ;
show ( i , 1 , 6 , m [ i , 7 ] ) ;
show ( j , 8 , 13 , m [ 1 , j ] ) ;
show ( dp , 1 , 1 , sum ( i , 1 , 6 , sum ( k , 1 , 6 , a [ i , k ] * a [ k , i ] ) ) ) ;
show ( dp , 1 , 1 , sum ( i , 1 , 6 , sum ( j , 1 , 6 , sum ( k , 1 , 6 , a [ i , k ] * a [ k , j ] ) ) ) ) ;
show ( i , 1 , 6 , d [ i ] ) ;

k := 0 ;
init :
c [ k ] := mod ( ( ( 29 * ( ( k * k ) * k ) ) + ( 17 * k ) ) + 5 ) ;
u [ k ] := v [ k ] := if k = 0 then 1 else 0 ;
k := k + 1 ;
if k <= 9 then goto init ;
mulq ( u , 0 , 1 , - 3 ) ; mulq ( u , 0 , 1 , 7 ) ; mulq ( u , 0 , 1 , - 12 ) ; mulq ( u , 0 , 1 , 4 ) ;
mulq ( v , 0 , 1 , - 3 ) ; mulq ( v , 0 , 1 , - 12 ) ; mulq ( v , 1 , 5 , 9 ) ; mulq ( v , 0 , 1 , - 2 ) ;
x := sum ( k , 0 , 9 , c [ k ] * ( 3 ^ k ) ) ;
dp := 9 ;
reduce ( c , dp , u , 4 ) ;
show ( i , 0 , 3 , c [ i ] ) ;

k := 0 ;
copy :
f [ k ] := u [ k ] ; g [ k ] := v [ k ] ;
k := k + 1 ;
if k <= 9 then goto copy ;
df := 4 ; dg := 5 ;
euclid :
reduce ( g , dg , f , df ) ;
if dg >= 0 then
begin
reduce ( f , df , g , dg ) ;
if df >= 0 then goto euclid
end ;
if dg < 0 then
show ( i , 0 , df - 1 , mod ( f [ i ] * inv ( f [ df ] ) ) )
else
show ( i , 0 , dg - 1 , mod ( g [ i ] * inv ( g [ dg ] ) ) ) ;

show ( k , 0 , 9 , sum ( j , 0 , k , u [ j ] * v [ k - j ] ) ) ;

outstring ( 1 , "CHECK\n" ) ;
outinteger ( 1 , x ) ; outinteger ( 1 , sum ( k , 0 , 3 , c [ k ] * ( 3 ^ k ) ) ) ; outstring ( 1 , "\n" ) ;
show ( i , 1 , 6 , sum ( j , 1 , 6 , a [ i , j ] * m [ j , 7 ] ) ) ;
show ( i , 1 , 6 , sum ( j , 1 , 6 , m [ 1 , j + 7 ] * a [ j , i ] ) ) ;
show ( i , 1 , 2 , a [ 1 , i ] ) ;
show ( i , 0 , 4 , u [ i ] ) ;
show ( i , 0 , 5 , v [ i ] ) ;
outreal ( 1 , 20 - ( 2 * 3 ) ) ; outreal ( 1 , 20 - ( 5 - 3 ) )
end
```

</details>

Program output:

```
--- stderr ---

fault: value of subscript expression not within declared bounds of array
main program, file prog.alg, line 93
```


**Tool answered:**

```
The program compiled but stopped with an error (exit code -6).
Standard output:

Standard error:

fault: value of subscript expression not within declared bounds of array
main program, file prog.velm, line 93

You have used all your tool calls. Reply now with your final program.
```


## Final answer: runtime error

**Quick review.** *What it is:* 178 lines, 6 procedures. *Main pitfalls:* runtime error: fault: value of subscript expression not within declared bounds of array.

File: [final.velm](E_velm-s02/final.velm)

```velm
soru
  wob i, j, k, q, x, dp, df, dg;
  wob hup a[0:8,0:8], m[0:8,0:16], d[0:8], c[0:12], u[0:12], v[0:12], f[0:12], g[0:12];

  wob dov mod(x); vok x; wob x;
  soru
    wob r;
    r := x - (entier(x / 32003) * 32003);
    kiv r < 0 dau r := r + 32003;
    mod := r
  nelo;

  wob dov inv(x); vok x; wob x;
  soru
    wob r, e, y;
    y := x;
    r := 1; e := 32001;
  next:
    kiv e > 0 dau
    soru
      kiv (e - (2 * entier(e / 2))) = 1 dau r := mod(r * y);
      y := mod(y * y);
      e := entier(e / 2);
      zaq next
    nelo;
    inv := r
  nelo;

  wob dov sum(i, lo, hi, e); vok lo, hi; wob i, lo, hi, e;
  soru
    wob s;
    s := 0; i := lo;
  next:
    kiv i <= hi dau
    soru
      s := mod(s + e);
      i := i + 1;
      zaq next
    nelo;
    sum := s
  nelo;

  dov show(i, lo, hi, e); vok lo, hi; wob i, lo, hi, e;
  soru
    i := lo;
  next:
    kiv i <= hi dau
    soru
      skn(1, e); sks(1, "\n");
      i := i + 1;
      zaq next
    nelo
  nelo;

  dov mulq(f, a2, a1, a0); vok a2, a1, a0; wob hup f; wob a2, a1, a0;
  soru
    wob k;
    k := 9;
  next:
    f[k] := mod(((f[k] * a0) + (kiv k > 0 dau (f[k-1] * a1) mez 0))
                + (kiv k > 1 dau (f[k-2] * a2) mez 0));
    k := k - 1;
    kiv k >= 0 dau zaq next
  nelo;

  dov reduce(f, df, g, dg); vok dg; wob hup f, g; wob df, dg;
  soru
    wob q, j, w;
    w := inv(g[dg]);
  next:
    kiv df >= dg dau
    soru
      q := mod(f[df] * w);
      j := 0;
    inner:
      f[(df-dg)+j] := mod(f[(df-dg)+j] - (q * g[j]));
      j := j + 1;
      kiv j <= dg dau zaq inner;
      df := df - 1;
      zaq next
    nelo;
  trim:
    kiv df >= 0 dau
    soru
      kiv f[df] = 0 dau
      soru
        df := df - 1;
        zaq trim
      nelo
    nelo
  nelo;

  x := 12345;
  i := 1;
rowa:
  j := 1;
cola:
  x := mod(((x * x) + (7 * x)) + 3);
  a[i,j] := x;
  m[i,j] := x;
  m[i,j+7] := kiv i = j dau 1 mez 0;
  j := j + 1;
  kiv j <= 6 dau zaq cola;
  m[i,7] := mod(((3 * (i * i)) + (7 * i)) + 1);
  i := i + 1;
  kiv i <= 6 dau zaq rowa;

  k := 1;
pivot:
  d[k] := m[k,k];
  q := inv(d[k]);
  j := 1;
scale:
  m[k,j] := mod(m[k,j] * q);
  j := j + 1;
  kiv j <= 13 dau zaq scale;
  i := 1;
elim:
  kiv i != k dau
  soru
    q := m[i,k];
    j := 1;
  sub:
    m[i,j] := mod(m[i,j] - (q * m[k,j]));
    j := j + 1;
    kiv j <= 13 dau zaq sub
  nelo;
  i := i + 1;
  kiv i <= 6 dau zaq elim;
  k := k + 1;
  kiv k <= 6 dau zaq pivot;

  q := 1; k := 1;
deter:
  q := mod(q * d[k]);
  k := k + 1;
  kiv k <= 6 dau zaq deter;
  show(i, 1, 1, q);
  show(i, 1, 6, m[i,7]);
  show(j, 8, 13, m[1,j]);
  show(dp, 1, 1, sum(i, 1, 6, sum(k, 1, 6, a[i,k] * a[k,i])));
  show(dp, 1, 1, sum(i, 1, 6, sum(j, 1, 6, sum(k, 1, 6, a[i,k] * a[k,j]))));
  show(i, 1, 6, d[i]);

  k := 0;
init:
  c[k] := mod(((29 * ((k * k) * k)) + (17 * k)) + 5);
  u[k] := kiv k = 0 dau 1 mez 0;
  v[k] := kiv k = 0 dau 1 mez 0;
  k := k + 1;
  kiv k <= 9 dau zaq init;
  mulq(u, 0, 1, -3); mulq(u, 0, 1, 7); mulq(u, 0, 1, -12); mulq(u, 0, 1, 4);
  mulq(v, 0, 1, -3); mulq(v, 0, 1, -12); mulq(v, 1, 5, 9); mulq(v, 0, 1, -2);
  dp := 9;
  reduce(c, dp, u, 4);
  show(i, 0, 3, c[i]);

  k := 0;
copy:
  f[k] := u[k]; g[k] := v[k];
  k := k + 1;
  kiv k <= 9 dau zaq copy;
  df := 4; dg := 5;
euclid:
  reduce(g, dg, f, df);
  kiv dg >= 0 dau
  soru
    reduce(f, df, g, dg);
    kiv df >= 0 dau zaq euclid
  nelo;
  kiv dg < 0 dau
    show(i, 0, df - 1, mod(f[i] * inv(f[df])))
  mez
    show(i, 0, dg - 1, mod(g[i] * inv(g[dg])));

  show(k, 0, 9, sum(j, 0, k, u[j] * v[k-j]))
nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
real i , j , k , q , x , dp , df , dg ;
real array a [ 0 : 7 , 0 : 7 ] , m [ 0 : 7 , 0 : 15 ] , d [ 0 : 7 ] , c [ 0 : 11 ] , u [ 0 : 11 ] , v [ 0 : 11 ] , f [ 0 : 11 ] , g [ 0 : 11 ] ;

real procedure mod ( x ) ; real x ;
begin
real r ;
r := x - ( entier ( x / 32003 ) * 32003 ) ;
if r < 0 then r := r + 32003 ;
mod := r
end ;

real procedure inv ( x ) ; real x ;
begin
real r , e , y ;
y := x ;
r := 1 ; e := 32001 ;
next :
if e > 0 then
begin
if ( e - ( 2 * entier ( e / 2 ) ) ) = 1 then r := mod ( r * y ) ;
y := mod ( y * y ) ;
e := entier ( e / 2 ) ;
goto next
end ;
inv := r
end ;

real procedure sum ( i , lo , hi , e ) ; value i , e ; real i , lo , hi , e ;
begin
real s ;
s := 0 ; i := lo ;
next :
if i <= hi then
begin
s := mod ( s + e ) ;
i := i + 1 ;
goto next
end ;
sum := s
end ;

procedure show ( i , lo , hi , e ) ; value i , e ; real i , lo , hi , e ;
begin
i := lo ;
next :
if i <= hi then
begin
outinteger ( 1 , e ) ; outstring ( 1 , "\n" ) ;
i := i + 1 ;
goto next
end
end ;

procedure mulq ( f , a2 , a1 , a0 ) ; real array f ; real a2 , a1 , a0 ;
begin
real k ;
k := 9 ;
next :
f [ k ] := mod ( ( ( f [ k ] * a0 ) + ( if k > 0 then ( f [ k - 1 ] * a1 ) else 0 ) )
+ ( if k > 1 then ( f [ k - 2 ] * a2 ) else 0 ) ) ;
k := k - 1 ;
if k >= 0 then goto next
end ;

procedure reduce ( f , df , g , dg ) ; value df ; real array f , g ; real df , dg ;
begin
real q , j , w ;
w := inv ( g [ dg ] ) ;
next :
if df >= dg then
begin
q := mod ( f [ df ] * w ) ;
j := 0 ;
inner :
f [ ( df - dg ) + j ] := mod ( f [ ( df - dg ) + j ] - ( q * g [ j ] ) ) ;
j := j + 1 ;
if j <= dg then goto inner ;
df := df - 1 ;
goto next
end ;
trim :
if df >= 0 then
begin
if f [ df ] = 0 then
begin
df := df - 1 ;
goto trim
end
end
end ;

x := 12345 ;
i := 1 ;
rowa :
j := 1 ;
cola :
x := mod ( ( ( x * x ) + ( 7 * x ) ) + 3 ) ;
a [ i , j ] := x ;
m [ i , j ] := x ;
m [ i , j + 7 ] := if i = j then 1 else 0 ;
j := j + 1 ;
if j <= 6 then goto cola ;
m [ i , 7 ] := mod ( ( ( 3 * ( i * i ) ) + ( 7 * i ) ) + 1 ) ;
i := i + 1 ;
if i <= 6 then goto rowa ;

k := 1 ;
pivot :
d [ k ] := m [ k , k ] ;
q := inv ( d [ k ] ) ;
j := 1 ;
scale :
m [ k , j ] := mod ( m [ k , j ] * q ) ;
j := j + 1 ;
if j <= 13 then goto scale ;
i := 1 ;
elim :
if i != k then
begin
q := m [ i , k ] ;
j := 1 ;
sub :
m [ i , j ] := mod ( m [ i , j ] - ( q * m [ k , j ] ) ) ;
j := j + 1 ;
if j <= 13 then goto sub
end ;
i := i + 1 ;
if i <= 6 then goto elim ;
k := k + 1 ;
if k <= 6 then goto pivot ;

q := 1 ; k := 1 ;
deter :
q := mod ( q * d [ k ] ) ;
k := k + 1 ;
if k <= 6 then goto deter ;
show ( i , 1 , 1 , q ) ;
show ( i , 1 , 6 , m [ i , 7 ] ) ;
show ( j , 8 , 13 , m [ 1 , j ] ) ;
show ( dp , 1 , 1 , sum ( i , 1 , 6 , sum ( k , 1 , 6 , a [ i , k ] * a [ k , i ] ) ) ) ;
show ( dp , 1 , 1 , sum ( i , 1 , 6 , sum ( j , 1 , 6 , sum ( k , 1 , 6 , a [ i , k ] * a [ k , j ] ) ) ) ) ;
show ( i , 1 , 6 , d [ i ] ) ;

k := 0 ;
init :
c [ k ] := mod ( ( ( 29 * ( ( k * k ) * k ) ) + ( 17 * k ) ) + 5 ) ;
u [ k ] := if k = 0 then 1 else 0 ;
v [ k ] := if k = 0 then 1 else 0 ;
k := k + 1 ;
if k <= 9 then goto init ;
mulq ( u , 0 , 1 , - 3 ) ; mulq ( u , 0 , 1 , 7 ) ; mulq ( u , 0 , 1 , - 12 ) ; mulq ( u , 0 , 1 , 4 ) ;
mulq ( v , 0 , 1 , - 3 ) ; mulq ( v , 0 , 1 , - 12 ) ; mulq ( v , 1 , 5 , 9 ) ; mulq ( v , 0 , 1 , - 2 ) ;
dp := 9 ;
reduce ( c , dp , u , 4 ) ;
show ( i , 0 , 3 , c [ i ] ) ;

k := 0 ;
copy :
f [ k ] := u [ k ] ; g [ k ] := v [ k ] ;
k := k + 1 ;
if k <= 9 then goto copy ;
df := 4 ; dg := 5 ;
euclid :
reduce ( g , dg , f , df ) ;
if dg >= 0 then
begin
reduce ( f , df , g , dg ) ;
if df >= 0 then goto euclid
end ;
if dg < 0 then
show ( i , 0 , df - 1 , mod ( f [ i ] * inv ( f [ df ] ) ) )
else
show ( i , 0 , dg - 1 , mod ( g [ i ] * inv ( g [ dg ] ) ) ) ;

show ( k , 0 , 9 , sum ( j , 0 , k , u [ j ] * v [ k - j ] ) )
end
```

</details>

Program output:

```
26900 
0 
0 
0 
0 
0 
0 
0 
0 
0 
0 
0 
0 
0 

--- stderr ---

fault: value of subscript expression not within declared bounds of array
procedure sum, file prog.alg, line 29
procedure sum, file prog.alg, line 29
procedure sum, file prog.alg, line 29
procedure show, file prog.alg, line 43
main program, file prog.alg, line 142
```


<details><summary>The model's whole final reply</summary>

````markdown
I haven't confirmed that this program produces correct output. Both of my full-length test runs compiled but stopped with a runtime fault before printing anything, and I have no test runs left. The final version below has never been run.

- **First fault:** the pattern suggests this implementation doesn't give `*` the usual precedence over `+` and `-`. I put brackets around all mixed arithmetic, and the next run got past that point.
- **Second fault:** an array subscript was reported out of bounds while filling the matrix. My best guess is that an array's declared upper bound isn't itself usable. I enlarged every array so this shouldn't matter, but I couldn't check it.

I also made small defensive changes: `mod` now corrects negative results, and `inv` works on a local copy of its argument. The keyword meanings were worked out by probing, because the language report wasn't included in your message.

```velm
soru
  wob i, j, k, q, x, dp, df, dg;
  wob hup a[0:8,0:8], m[0:8,0:16], d[0:8], c[0:12], u[0:12], v[0:12], f[0:12], g[0:12];

  wob dov mod(x); vok x; wob x;
  soru
    wob r;
    r := x - (entier(x / 32003) * 32003);
    kiv r < 0 dau r := r + 32003;
    mod := r
  nelo;

  wob dov inv(x); vok x; wob x;
  soru
    wob r, e, y;
    y := x;
    r := 1; e := 32001;
  next:
    kiv e > 0 dau
    soru
      kiv (e - (2 * entier(e / 2))) = 1 dau r := mod(r * y);
      y := mod(y * y);
      e := entier(e / 2);
      zaq next
    nelo;
    inv := r
  nelo;

  wob dov sum(i, lo, hi, e); vok lo, hi; wob i, lo, hi, e;
  soru
    wob s;
    s := 0; i := lo;
  next:
    kiv i <= hi dau
    soru
      s := mod(s + e);
      i := i + 1;
      zaq next
    nelo;
    sum := s
  nelo;

  dov show(i, lo, hi, e); vok lo, hi; wob i, lo, hi, e;
  soru
    i := lo;
  next:
    kiv i <= hi dau
    soru
      skn(1, e); sks(1, "\n");
      i := i + 1;
      zaq next
    nelo
  nelo;

  dov mulq(f, a2, a1, a0); vok a2, a1, a0; wob hup f; wob a2, a1, a0;
  soru
    wob k;
    k := 9;
  next:
    f[k] := mod(((f[k] * a0) + (kiv k > 0 dau (f[k-1] * a1) mez 0))
                + (kiv k > 1 dau (f[k-2] * a2) mez 0));
    k := k - 1;
    kiv k >= 0 dau zaq next
  nelo;

  dov reduce(f, df, g, dg); vok dg; wob hup f, g; wob df, dg;
  soru
    wob q, j, w;
    w := inv(g[dg]);
  next:
    kiv df >= dg dau
    soru
      q := mod(f[df] * w);
      j := 0;
    inner:
      f[(df-dg)+j] := mod(f[(df-dg)+j] - (q * g[j]));
      j := j + 1;
      kiv j <= dg dau zaq inner;
      df := df - 1;
      zaq next
    nelo;
  trim:
    kiv df >= 0 dau
    soru
      kiv f[df] = 0 dau
      soru
        df := df - 1;
        zaq trim
      nelo
    nelo
  nelo;

  x := 12345;
  i := 1;
rowa:
  j := 1;
cola:
  x := mod(((x * x) + (7 * x)) + 3);
  a[i,j] := x;
  m[i,j] := x;
  m[i,j+7] := kiv i = j dau 1 mez 0;
  j := j + 1;
  kiv j <= 6 dau zaq cola;
  m[i,7] := mod(((3 * (i * i)) + (7 * i)) + 1);
  i := i + 1;
  kiv i <= 6 dau zaq rowa;

  k := 1;
pivot:
  d[k] := m[k,k];
  q := inv(d[k]);
  j := 1;
scale:
  m[k,j] := mod(m[k,j] * q);
  j := j + 1;
  kiv j <= 13 dau zaq scale;
  i := 1;
elim:
  kiv i != k dau
  soru
    q := m[i,k];
    j := 1;
  sub:
    m[i,j] := mod(m[i,j] - (q * m[k,j]));
    j := j + 1;
    kiv j <= 13 dau zaq sub
  nelo;
  i := i + 1;
  kiv i <= 6 dau zaq elim;
  k := k + 1;
  kiv k <= 6 dau zaq pivot;

  q := 1; k := 1;
deter:
  q := mod(q * d[k]);
  k := k + 1;
  kiv k <= 6 dau zaq deter;
  show(i, 1, 1, q);
  show(i, 1, 6, m[i,7]);
  show(j, 8, 13, m[1,j]);
  show(dp, 1, 1, sum(i, 1, 6, sum(k, 1, 6, a[i,k] * a[k,i])));
  show(dp, 1, 1, sum(i, 1, 6, sum(j, 1, 6, sum(k, 1, 6, a[i,k] * a[k,j]))));
  show(i, 1, 6, d[i]);

  k := 0;
init:
  c[k] := mod(((29 * ((k * k) * k)) + (17 * k)) + 5);
  u[k] := kiv k = 0 dau 1 mez 0;
  v[k] := kiv k = 0 dau 1 mez 0;
  k := k + 1;
  kiv k <= 9 dau zaq init;
  mulq(u, 0, 1, -3); mulq(u, 0, 1, 7); mulq(u, 0, 1, -12); mulq(u, 0, 1, 4);
  mulq(v, 0, 1, -3); mulq(v, 0, 1, -12); mulq(v, 1, 5, 9); mulq(v, 0, 1, -2);
  dp := 9;
  reduce(c, dp, u, 4);
  show(i, 0, 3, c[i]);

  k := 0;
copy:
  f[k] := u[k]; g[k] := v[k];
  k := k + 1;
  kiv k <= 9 dau zaq copy;
  df := 4; dg := 5;
euclid:
  reduce(g, dg, f, df);
  kiv dg >= 0 dau
  soru
    reduce(f, df, g, dg);
    kiv df >= 0 dau zaq euclid
  nelo;
  kiv dg < 0 dau
    show(i, 0, df - 1, mod(f[i] * inv(f[df])))
  mez
    show(i, 0, dg - 1, mod(g[i] * inv(g[dg])));

  show(k, 0, 9, sum(j, 0, k, u[j] * v[k-j]))
nelo
```
````

</details>
