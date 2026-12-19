# H4 Shortest paths · Opus 5.5 · E_velm · sample 2

[Back to the cell](../README.md) · [Exact prompt](../prompts/E_velm.txt) · [Reasoning summary](E_velm-s02.reasoning.md) · [Program files](E_velm-s02/)

**Result:** correct · time 117 s · 14,974 output tokens · 14 tool calls

Condition E-Velm: the Velm notes + the tool, no report. Batch `hard`.

## The conversation

The first message is the prompt (linked above). Every program the model sent to the tool is shown with a quick review, followed by what the tool answered (exactly what the model saw).

## Tool call 1: rejected by the translator

**Quick review.** *What it is:* 6 lines. *Main pitfalls:* rejected by the Velm translator: `line 2: an operand expected, found 'wob'`.

File: [call01.velm](E_velm-s02/call01.velm)

```velm
zaq
  wob i;
  i := 7;
  skn(1, i)
lyn
```

Translator messages:

```
line 2: an operand expected, found 'wob'
```


**Tool answered:**

```
The translator rejected the program:
line 2: an operand expected, found 'wob'
```


## Tool call 2: ran, output not (yet) correct

**Quick review.** *What it is:* 4 lines, 0 procedures; no loop, procedure or jump: it can only print fixed numbers. *Main pitfalls:* printed 0 numbers, 0 of 31 right.

File: [call02.velm](E_velm-s02/call02.velm)

```velm
soru
  sks(1, "hi")
nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
outstring ( 1 , "hi" )
end
```

</details>

Program output:

```
hi
```


**Tool answered:**

```
The program compiled and ran.
Standard output:
hi
```


## Tool call 3: ran, output not (yet) correct

**Quick review.** *What it is:* 6 lines, 0 procedures; no loop, procedure or jump: it can only print fixed numbers. *Main pitfalls:* printed 7 numbers, 0 of 31 right; first wrong: #1 is 7, expected 0.

File: [call03.velm](E_velm-s02/call03.velm)

```velm
soru
  wob i;
  i := 7;
  skn(1, i); skn(1, 7%2); skn(1, -7%2); skn(1, 10-3-2); skn(1, 2+3*4); skr(1, 7/2); skn(1,2^3)
nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
real i ;
i := 7 ;
outinteger ( 1 , i ) ; outinteger ( 1 , 7 % 2 ) ; outinteger ( 1 , ( - 7 ) % 2 ) ; outinteger ( 1 , 10 - ( 3 - 2 ) ) ; outinteger ( 1 , 2 + ( 3 * 4 ) ) ; outreal ( 1 , 7 / 2 ) ; outinteger ( 1 , 2 ^ 3 )
end
```

</details>

Program output:

```
7 3 -3 9 14 3.5 8
```


**Tool answered:**

```
The program compiled and ran.
Standard output:
7 3 -3 9 14 3.5 8
```


## Tool call 4: rejected by the translator

**Quick review.** *What it is:* 15 lines. *Main pitfalls:* rejected by the Velm translator: `line 5: a statement expected, found 'dau'`.

File: [call04.velm](E_velm-s02/call04.velm)

```velm
soru
  wob i, k; wob hup a[1:5]; tek b;
  lyn this is a remark;
  b := lej;
  dau b mez sks(1, "T\n") rax sks(1, "F\n");
  pul i := 1 gom 1 fub 5 jeb a[i] := i*i;
  pul i := 1 gom 1 fub 5 jeb skn(1, a[i]);
  k := 0;
  pul k := k+1 zaq k < 4 jeb skn(1, k);
  dau 3 < 2 | 1 = 1 & 2 != 2 mez sks(1, "T\n") rax sks(1, "F\n");
  kiv L;
  sks(1, "skipped\n");
L: sks(1, "end\n")
nelo
```

Translator messages:

```
line 5: a statement expected, found 'dau'
```


**Tool answered:**

```
The translator rejected the program:
line 5: a statement expected, found 'dau'
```


## Tool call 5: runtime error

**Quick review.** *What it is:* 12 lines, 2 procedures. *Main pitfalls:* runtime error: fault: assignment to a real formal parameter called by name not possible because final actual parameter is not a variable.

File: [call05.velm](E_velm-s02/call05.velm)

```velm
soru
  wob r;
  wob dov f(w, u); vok w, u; wob w, u;
    soru f := w*w + 3*u; w := 0 nelo;
  dov p(g, n, a); vok n; wob n; wob dov g; wob hup a;
    soru a[1] := g(n, 2); skn(1, n) nelo;
  wob hup c[1:3];
  r := 5;
  skn(1, f(r, 1)); skn(1, r);
  p(f, 4, c); skn(1, c[1])
nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
real r ;
real procedure f ( w , u ) ; real w , u ;
begin f := w * ( w + ( 3 * u ) ) ; w := 0 end ;
procedure p ( g , n , a ) ; real n ; real procedure g ; real array a ;
begin a [ 1 ] := g ( n , 2 ) ; outinteger ( 1 , n ) end ;
real array c [ 1 : 2 ] ;
r := 5 ;
outinteger ( 1 , f ( r , 1 ) ) ; outinteger ( 1 , r ) ;
p ( f , 4 , c ) ; outinteger ( 1 , c [ 1 ] )
end
```

</details>

Program output:

```
40 0 
--- stderr ---

fault: assignment to a real formal parameter called by name not possible because final actual parameter is not a variable
procedure f, file prog.alg, line 4
procedure p, file prog.alg, line 6
main program, file prog.alg, line 10
```


**Tool answered:**

```
The program compiled but stopped with an error (exit code -6).
Standard output:
40 0 
Standard error:

fault: assignment to a real formal parameter called by name not possible because final actual parameter is not a variable
procedure f, file prog.velm, line 4
procedure p, file prog.velm, line 6
main program, file prog.velm, line 10
```


## Tool call 6: rejected by the translator

**Quick review.** *What it is:* 18 lines, 0 procedures. *Main pitfalls:* 4 MARST errors; type or kind mismatch between actual and formal parameter, or in an assignment (`prog.alg:5: error: type of identifier 'b' in left part of assignment statement incompatible with type of assig`).

File: [call06.velm](E_velm-s02/call06.velm)

```velm
soru
  wob i, k; wob hup a[1:5]; tek b;
  lyn this is a remark;
  b := lej;
  kiv b dau sks(1, "T\n") mez sks(1, "F\n");
  b := pyx;
  kiv b dau sks(1, "T\n") mez sks(1, "F\n");
  rax i := 1 jeb 1 gom 5 pul a[i] := i*i;
  rax i := 1 jeb 1 gom 5 pul skn(1, a[i]);
  k := 0;
  rax k := k+1 fub k < 4 pul skn(1, k);
  kiv 3 < 2 | 1 = 1 & 2 != 2 dau sks(1, "T\n") mez sks(1, "F\n");
  i := 3.7; skr(1, i); i := 2.5; skr(1, i);
  zaq L;
  sks(1, "skipped\n");
L: sks(1, "end\n")
nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
real i , k ; real array a [ 1 : 4 ] ; integer b ;

b := true ;
if b then outstring ( 1 , "T\n" ) else outstring ( 1 , "F\n" ) ;
b := false ;
if b then outstring ( 1 , "T\n" ) else outstring ( 1 , "F\n" ) ;
begin if 1 < 5 then for i := 1 , i + 1 while i < 5 do a [ i ] := i * i end ;
begin if 1 < 5 then for i := 1 , i + 1 while i < 5 do outinteger ( 1 , a [ i ] ) end ;
k := 0 ;
for k := k + 1 while k < 4 do outinteger ( 1 , k ) ;
if 3 < 2 | 1 = 1 & 2 != 2 then outstring ( 1 , "T\n" ) else outstring ( 1 , "F\n" ) ;
i := 3.7 ; outreal ( 1 , i ) ; i := 2.5 ; outreal ( 1 , i ) ;
goto L ;
outstring ( 1 , "skipped\n" ) ;
L : outstring ( 1 , "end\n" )
end
```

</details>

MARST messages:

```
prog.alg:5: error: type of identifier 'b' in left part of assignment statement incompatible with type of assigned expression
prog.alg:5: error: expression following 'if' is not of Boolean type
prog.alg:7: error: type of identifier 'b' in left part of assignment statement incompatible with type of assigned expression
prog.alg:7: error: expression following 'if' is not of Boolean type
prog.alg:17: error: 4 errors detected on the second pass; translation terminated
```


**Tool answered:**

```
The translator rejected the program:
prog.velm:5: error: type of identifier 'b' in left part of assignment statement incompatible with type of assigned expression
prog.velm:5: error: expression following 'kiv' is not of Boolean type
prog.velm:7: error: type of identifier 'b' in left part of assignment statement incompatible with type of assigned expression
prog.velm:7: error: expression following 'kiv' is not of Boolean type
prog.velm:17: error: 4 errors detected on the second pass; translation terminated
```


## Tool call 7: ran, output not (yet) correct

**Quick review.** *What it is:* 14 lines, 2 procedures. *Main pitfalls:* printed 10 numbers, 0 of 31 right; first wrong: #1 is 40, expected 0.

File: [call07.velm](E_velm-s02/call07.velm)

```velm
soru
  wob r;
  wob dov f(w, u); wob w, u;
    soru f := w*w + 3*u; w := 0 nelo;
  dov p(g, n, a); wob n; wob dov g; wob hup a;
    soru a[1] := g(n, 2); skn(1, n) nelo;
  wob hup c[1:3];
  r := 5;
  skn(1, f(r, 1)); skn(1, r);
  c[1] := 99;
  p(f, 4, c); skn(1, c[1]);
  skn(1, 20-3*2-4+1); skn(1, 100%10%5); skn(1, 2*3+4); skn(1, 10-2+3); skn(1, 17-17%5*5); skn(1, 2^3^2)
nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
real r ;
real procedure f ( w , u ) ; value w , u ; real w , u ;
begin f := w * ( w + ( 3 * u ) ) ; w := 0 end ;
procedure p ( g , n , a ) ; value n ; real n ; real procedure g ; real array a ;
begin a [ 1 ] := g ( n , 2 ) ; outinteger ( 1 , n ) end ;
real array c [ 1 : 2 ] ;
r := 5 ;
outinteger ( 1 , f ( r , 1 ) ) ; outinteger ( 1 , r ) ;
c [ 1 ] := 99 ;
p ( f , 4 , c ) ; outinteger ( 1 , c [ 1 ] ) ;
outinteger ( 1 , 20 - ( 3 * ( 2 - ( 4 + 1 ) ) ) ) ; outinteger ( 1 , 100 % ( 10 % 5 ) ) ; outinteger ( 1 , 2 * ( 3 + 4 ) ) ; outinteger ( 1 , 10 - ( 2 + 3 ) ) ; outinteger ( 1 , 17 - ( 17 % ( 5 * 5 ) ) ) ; outinteger ( 1 , 2 ^ ( 3 ^ 2 ) )
end
```

</details>

Program output:

```
40 5 4 40 29 50 14 5 17 512
```


**Tool answered:**

```
The program compiled and ran.
Standard output:
40 5 4 40 29 50 14 5 17 512
```


## Tool call 8: ran, output not (yet) correct

**Quick review.** *What it is:* 15 lines, 0 procedures. *Main pitfalls:* printed 11 numbers, 0 of 31 right; first wrong: #1 is 1, expected 0.

File: [call08.velm](E_velm-s02/call08.velm)

```velm
soru
  wob i, k; wob hup a[1:5];
  rax i := 1 jeb 1 gom 5 pul a[i] := i*i;
  rax i := 1 jeb 1 gom 5 pul skn(1, a[i]);
  rax i := 5 jeb -2 gom 1 pul skn(1, i);
  k := 0;
  rax k := k+1 fub k < 4 pul skn(1, k);
  kiv 3 < 2 dau sks(1, "T\n") mez sks(1, "F\n");
  kiv 3 >= 2 dau sks(1, "T\n") mez sks(1, "F\n");
  i := 3.7; skn(1, i); i := 2.5; skn(1, i);
  zaq L;
  sks(1, "skipped\n");
L: sks(1, "end\n")
nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
real i , k ; real array a [ 1 : 4 ] ;
begin if 1 < 5 then for i := 1 , i + 1 while i < 5 do a [ i ] := i * i end ;
begin if 1 < 5 then for i := 1 , i + 1 while i < 5 do outinteger ( 1 , a [ i ] ) end ;
begin if 5 > 1 then for i := 5 , i + ( - 2 ) while i > 1 do outinteger ( 1 , i ) end ;
k := 0 ;
for k := k + 1 while k < 4 do outinteger ( 1 , k ) ;
if 3 < 2 then outstring ( 1 , "T\n" ) else outstring ( 1 , "F\n" ) ;
if 3 >= 2 then outstring ( 1 , "T\n" ) else outstring ( 1 , "F\n" ) ;
i := 3.7 ; outinteger ( 1 , i ) ; i := 2.5 ; outinteger ( 1 , i ) ;
goto L ;
outstring ( 1 , "skipped\n" ) ;
L : outstring ( 1 , "end\n" )
end
```

</details>

Program output:

```
1 4 9 16 5 3 1 2 3 F
T
4 3 end
```


**Tool answered:**

```
The program compiled and ran.
Standard output:
1 4 9 16 5 3 1 2 3 F
T
4 3 end
```


## Tool call 9: rejected by the translator

**Quick review.** *What it is:* 145 lines, 7 procedures. *Main pitfalls:* 3 MARST errors; operand preceding '%' is not of integer type (`prog.alg:7: error: operand preceding '%' is not of integer type`); operand following '%' is not of integer type (`prog.alg:7: error: operand following '%' is not of integer type`).

File: [call09.velm](E_velm-s02/call09.velm)

```velm
soru
  wob n, inf, r, u, v, k, s, cnt;
  wob hup w, d[1:10, 1:10];
  wob hup dist[1:10];

  wob dov mod(a, m); wob a, m;
    mod := a - ((a % m) * m);

  wob dov rulea(w, u, v); wob w, u, v;
    rulea := w;

  wob dov ruleb(w, u, v); wob w, u, v;
    ruleb := (w*w) + ((3*u) + v);

  dov line(x); wob x;
  soru
    skn(1, x); sks(1, "\n")
  nelo;

  dov dijkstra(rule, src); wob dov rule; wob src;
  soru
    wob size, x, key, nd, y;
    wob hup hk, hn[1:200];

    dov push(key, node); wob key, node;
    soru
      wob i, p;
      size := size + 1;
      i := size;
    up:
      kiv i > 1 dau
      soru
        p := i % 2;
        kiv hk[p] > key dau
        soru
          hk[i] := hk[p]; hn[i] := hn[p];
          i := p;
          zaq up
        nelo
      nelo;
      hk[i] := key; hn[i] := node
    nelo;

    dov pop;
    soru
      wob i, c, lk, ln;
      key := hk[1]; x := hn[1];
      lk := hk[size]; ln := hn[size];
      size := size - 1;
      i := 1;
    down:
      c := 2 * i;
      kiv c <= size dau
      soru
        kiv c < size dau
        soru
          kiv hk[c+1] < hk[c] dau c := c + 1
        nelo;
        kiv hk[c] < lk dau
        soru
          hk[i] := hk[c]; hn[i] := hn[c];
          i := c;
          zaq down
        nelo
      nelo;
      hk[i] := lk; hn[i] := ln
    nelo;

    rax y := 1 jeb 1 gom n pul dist[y] := inf;
    dist[src] := 0;
    size := 0;
    push(0, src);
  next:
    kiv size > 0 dau
    soru
      pop;
      kiv key = dist[x] dau
      soru
        rax y := 1 jeb 1 gom n pul
        soru
          kiv w[x, y] > 0 dau
          soru
            nd := key + rule(w[x, y], x, y);
            kiv nd < dist[y] dau
            soru
              dist[y] := nd;
              push(nd, y)
            nelo
          nelo
        nelo
      nelo;
      zaq next
    nelo;
    rax y := 1 jeb 1 gom n pul
    soru
      kiv dist[y] >= inf dau line(-1) mez line(dist[y])
    nelo
  nelo;

  n := 10; inf := 1000000;
  r := 2024;
  rax u := 1 jeb 1 gom n pul
  rax v := 1 jeb 1 gom n pul
  soru
    w[u, v] := 0;
    d[u, v] := inf;
    kiv u = v dau d[u, v] := 0 mez
    soru
      r := mod((75 * r) + 74, 65537);
      kiv mod(r, 5) <= 1 dau
      soru
        w[u, v] := mod(r, 17) + 1;
        d[u, v] := ruleb(w[u, v], u, v)
      nelo
    nelo
  nelo;

  dijkstra(rulea, 1);
  dijkstra(ruleb, 1);

  rax k := 1 jeb 1 gom n pul
  rax u := 1 jeb 1 gom n pul
  rax v := 1 jeb 1 gom n pul
  soru
    kiv (d[u, k] + d[k, v]) < d[u, v] dau
      d[u, v] := d[u, k] + d[k, v]
  nelo;

  cnt := 0;
  rax u := 1 jeb 1 gom n pul
  soru
    s := 0;
    rax v := 1 jeb 1 gom n pul
    soru
      kiv d[u, v] < inf dau
      soru
        s := s + d[u, v];
        kiv u != v dau cnt := cnt + 1
      nelo
    nelo;
    line(s)
  nelo;
  line(cnt)
nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
real n , inf , r , u , v , k , s , cnt ;
real array w , d [ 1 : 9 , 1 : 9 ] ;
real array dist [ 1 : 9 ] ;

real procedure mod ( a , m ) ; value a , m ; real a , m ;
mod := a - ( ( a % m ) * m ) ;

real procedure rulea ( w , u , v ) ; value w , u , v ; real w , u , v ;
rulea := w ;

real procedure ruleb ( w , u , v ) ; value w , u , v ; real w , u , v ;
ruleb := ( w * w ) + ( ( 3 * u ) + v ) ;

procedure line ( x ) ; value x ; real x ;
begin
outinteger ( 1 , x ) ; outstring ( 1 , "\n" )
end ;

procedure dijkstra ( rule , src ) ; value src ; real procedure rule ; real src ;
begin
real size , x , key , nd , y ;
real array hk , hn [ 1 : 199 ] ;

procedure push ( key , node ) ; value key , node ; real key , node ;
begin
real i , p ;
size := size + 1 ;
i := size ;
up :
if i > 1 then
begin
p := i % 2 ;
if hk [ p ] > key then
begin
hk [ i ] := hk [ p ] ; hn [ i ] := hn [ p ] ;
i := p ;
goto up
end
end ;
hk [ i ] := key ; hn [ i ] := node
end ;

procedure pop ;
begin
real i , c , lk , ln ;
key := hk [ 1 ] ; x := hn [ 1 ] ;
lk := hk [ size ] ; ln := hn [ size ] ;
size := size - 1 ;
i := 1 ;
down :
c := 2 * i ;
if c <= size then
begin
if c < size then
begin
if hk [ c + 1 ] < hk [ c ] then c := c + 1
end ;
if hk [ c ] < lk then
begin
hk [ i ] := hk [ c ] ; hn [ i ] := hn [ c ] ;
i := c ;
goto down
end
end ;
hk [ i ] := lk ; hn [ i ] := ln
end ;

begin if 1 < n then for y := 1 , y + 1 while y < n do dist [ y ] := inf end ;
dist [ src ] := 0 ;
size := 0 ;
push ( 0 , src ) ;
next :
if size > 0 then
begin
pop ;
if key = dist [ x ] then
begin
begin if 1 < n then for y := 1 , y + 1 while y < n do
begin
if w [ x , y ] > 0 then
begin
nd := key + rule ( w [ x , y ] , x , y ) ;
if nd < dist [ y ] then
begin
dist [ y ] := nd ;
push ( nd , y )
end
end
end end
end ;
goto next
end ;
begin if 1 < n then for y := 1 , y + 1 while y < n do
begin
if dist [ y ] >= inf then line ( - 1 ) else line ( dist [ y ] )
end end
end ;

n := 10 ; inf := 1000000 ;
r := 2024 ;
begin if 1 < n then for u := 1 , u + 1 while u < n do
begin if 1 < n then for v := 1 , v + 1 while v < n do
begin
w [ u , v ] := 0 ;
d [ u , v ] := inf ;
if u = v then d [ u , v ] := 0 else
begin
r := mod ( ( 75 * r ) + 74 , 65537 ) ;
if mod ( r , 5 ) <= 1 then
begin
w [ u , v ] := mod ( r , 17 ) + 1 ;
d [ u , v ] := ruleb ( w [ u , v ] , u , v )
end
end
end end end ;

dijkstra ( rulea , 1 ) ;
dijkstra ( ruleb , 1 ) ;

begin if 1 < n then for k := 1 , k + 1 while k < n do
begin if 1 < n then for u := 1 , u + 1 while u < n do
begin if 1 < n then for v := 1 , v + 1 while v < n do
begin
if ( d [ u , k ] + d [ k , v ] ) < d [ u , v ] then
d [ u , v ] := d [ u , k ] + d [ k , v ]
end end end end ;

cnt := 0 ;
begin if 1 < n then for u := 1 , u + 1 while u < n do
begin
s := 0 ;
begin if 1 < n then for v := 1 , v + 1 while v < n do
begin
if d [ u , v ] < inf then
begin
s := s + d [ u , v ] ;
if u != v then cnt := cnt + 1
end
end end ;
line ( s )
end end ;
line ( cnt )
end
```

</details>

MARST messages:

```
prog.alg:7: error: operand preceding '%' is not of integer type
prog.alg:7: error: operand following '%' is not of integer type
prog.alg:33: error: operand preceding '%' is not of integer type
prog.alg:144: error: 3 errors detected on the second pass; translation terminated
```


**Tool answered:**

```
The translator rejected the program:
prog.velm:7: error: operand preceding '%' is not of integer type
prog.velm:7: error: operand following '%' is not of integer type
prog.velm:33: error: operand preceding '%' is not of integer type
prog.velm:144: error: 3 errors detected on the second pass; translation terminated
```


## Tool call 10: ran, output not (yet) correct

**Quick review.** *What it is:* 145 lines, 7 procedures. *Main pitfalls:* printed 28 numbers, 2 of 31 right; first wrong: #3 is 20, expected 14.

File: [call10.velm](E_velm-s02/call10.velm)

```velm
soru
  tek n, inf, r, u, v, k, s, cnt;
  tek hup w, d[1:10, 1:10];
  tek hup dist[1:10];

  tek dov mod(a, m); tek a, m;
    mod := a - ((a % m) * m);

  tek dov rulea(w, u, v); tek w, u, v;
    rulea := w;

  tek dov ruleb(w, u, v); tek w, u, v;
    ruleb := (w*w) + ((3*u) + v);

  dov line(x); tek x;
  soru
    skn(1, x); sks(1, "\n")
  nelo;

  dov dijkstra(rule, src); tek dov rule; tek src;
  soru
    tek size, x, key, nd, y;
    tek hup hk, hn[1:200];

    dov push(key, node); tek key, node;
    soru
      tek i, p;
      size := size + 1;
      i := size;
    up:
      kiv i > 1 dau
      soru
        p := i % 2;
        kiv hk[p] > key dau
        soru
          hk[i] := hk[p]; hn[i] := hn[p];
          i := p;
          zaq up
        nelo
      nelo;
      hk[i] := key; hn[i] := node
    nelo;

    dov pop;
    soru
      tek i, c, lk, ln;
      key := hk[1]; x := hn[1];
      lk := hk[size]; ln := hn[size];
      size := size - 1;
      i := 1;
    down:
      c := 2 * i;
      kiv c <= size dau
      soru
        kiv c < size dau
        soru
          kiv hk[c+1] < hk[c] dau c := c + 1
        nelo;
        kiv hk[c] < lk dau
        soru
          hk[i] := hk[c]; hn[i] := hn[c];
          i := c;
          zaq down
        nelo
      nelo;
      hk[i] := lk; hn[i] := ln
    nelo;

    rax y := 1 jeb 1 gom n pul dist[y] := inf;
    dist[src] := 0;
    size := 0;
    push(0, src);
  next:
    kiv size > 0 dau
    soru
      pop;
      kiv key = dist[x] dau
      soru
        rax y := 1 jeb 1 gom n pul
        soru
          kiv w[x, y] > 0 dau
          soru
            nd := key + rule(w[x, y], x, y);
            kiv nd < dist[y] dau
            soru
              dist[y] := nd;
              push(nd, y)
            nelo
          nelo
        nelo
      nelo;
      zaq next
    nelo;
    rax y := 1 jeb 1 gom n pul
    soru
      kiv dist[y] >= inf dau line(-1) mez line(dist[y])
    nelo
  nelo;

  n := 10; inf := 1000000;
  r := 2024;
  rax u := 1 jeb 1 gom n pul
  rax v := 1 jeb 1 gom n pul
  soru
    w[u, v] := 0;
    d[u, v] := inf;
    kiv u = v dau d[u, v] := 0 mez
    soru
      r := mod((75 * r) + 74, 65537);
      kiv mod(r, 5) <= 1 dau
      soru
        w[u, v] := mod(r, 17) + 1;
        d[u, v] := ruleb(w[u, v], u, v)
      nelo
    nelo
  nelo;

  dijkstra(rulea, 1);
  dijkstra(ruleb, 1);

  rax k := 1 jeb 1 gom n pul
  rax u := 1 jeb 1 gom n pul
  rax v := 1 jeb 1 gom n pul
  soru
    kiv (d[u, k] + d[k, v]) < d[u, v] dau
      d[u, v] := d[u, k] + d[k, v]
  nelo;

  cnt := 0;
  rax u := 1 jeb 1 gom n pul
  soru
    s := 0;
    rax v := 1 jeb 1 gom n pul
    soru
      kiv d[u, v] < inf dau
      soru
        s := s + d[u, v];
        kiv u != v dau cnt := cnt + 1
      nelo
    nelo;
    line(s)
  nelo;
  line(cnt)
nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer n , inf , r , u , v , k , s , cnt ;
integer array w , d [ 1 : 9 , 1 : 9 ] ;
integer array dist [ 1 : 9 ] ;

integer procedure mod ( a , m ) ; value a , m ; integer a , m ;
mod := a - ( ( a % m ) * m ) ;

integer procedure rulea ( w , u , v ) ; value w , u , v ; integer w , u , v ;
rulea := w ;

integer procedure ruleb ( w , u , v ) ; value w , u , v ; integer w , u , v ;
ruleb := ( w * w ) + ( ( 3 * u ) + v ) ;

procedure line ( x ) ; value x ; integer x ;
begin
outinteger ( 1 , x ) ; outstring ( 1 , "\n" )
end ;

procedure dijkstra ( rule , src ) ; value src ; integer procedure rule ; integer src ;
begin
integer size , x , key , nd , y ;
integer array hk , hn [ 1 : 199 ] ;

procedure push ( key , node ) ; value key , node ; integer key , node ;
begin
integer i , p ;
size := size + 1 ;
i := size ;
up :
if i > 1 then
begin
p := i % 2 ;
if hk [ p ] > key then
begin
hk [ i ] := hk [ p ] ; hn [ i ] := hn [ p ] ;
i := p ;
goto up
end
end ;
hk [ i ] := key ; hn [ i ] := node
end ;

procedure pop ;
begin
integer i , c , lk , ln ;
key := hk [ 1 ] ; x := hn [ 1 ] ;
lk := hk [ size ] ; ln := hn [ size ] ;
size := size - 1 ;
i := 1 ;
down :
c := 2 * i ;
if c <= size then
begin
if c < size then
begin
if hk [ c + 1 ] < hk [ c ] then c := c + 1
end ;
if hk [ c ] < lk then
begin
hk [ i ] := hk [ c ] ; hn [ i ] := hn [ c ] ;
i := c ;
goto down
end
end ;
hk [ i ] := lk ; hn [ i ] := ln
end ;

begin if 1 < n then for y := 1 , y + 1 while y < n do dist [ y ] := inf end ;
dist [ src ] := 0 ;
size := 0 ;
push ( 0 , src ) ;
next :
if size > 0 then
begin
pop ;
if key = dist [ x ] then
begin
begin if 1 < n then for y := 1 , y + 1 while y < n do
begin
if w [ x , y ] > 0 then
begin
nd := key + rule ( w [ x , y ] , x , y ) ;
if nd < dist [ y ] then
begin
dist [ y ] := nd ;
push ( nd , y )
end
end
end end
end ;
goto next
end ;
begin if 1 < n then for y := 1 , y + 1 while y < n do
begin
if dist [ y ] >= inf then line ( - 1 ) else line ( dist [ y ] )
end end
end ;

n := 10 ; inf := 1000000 ;
r := 2024 ;
begin if 1 < n then for u := 1 , u + 1 while u < n do
begin if 1 < n then for v := 1 , v + 1 while v < n do
begin
w [ u , v ] := 0 ;
d [ u , v ] := inf ;
if u = v then d [ u , v ] := 0 else
begin
r := mod ( ( 75 * r ) + 74 , 65537 ) ;
if mod ( r , 5 ) <= 1 then
begin
w [ u , v ] := mod ( r , 17 ) + 1 ;
d [ u , v ] := ruleb ( w [ u , v ] , u , v )
end
end
end end end ;

dijkstra ( rulea , 1 ) ;
dijkstra ( ruleb , 1 ) ;

begin if 1 < n then for k := 1 , k + 1 while k < n do
begin if 1 < n then for u := 1 , u + 1 while u < n do
begin if 1 < n then for v := 1 , v + 1 while v < n do
begin
if ( d [ u , k ] + d [ k , v ] ) < d [ u , v ] then
d [ u , v ] := d [ u , k ] + d [ k , v ]
end end end end ;

cnt := 0 ;
begin if 1 < n then for u := 1 , u + 1 while u < n do
begin
s := 0 ;
begin if 1 < n then for v := 1 , v + 1 while v < n do
begin
if d [ u , v ] < inf then
begin
s := s + d [ u , v ] ;
if u != v then cnt := cnt + 1
end
end end ;
line ( s )
end end ;
line ( cnt )
end
```

</details>

Program output:

```
0 
10 
20 
23 
20 
21 
13 
12 
23 
0 
105 
214 
252 
216 
230 
127 
123 
257 
1524 
731 
462 
347 
1036 
721 
1228 
984 
1435 
72
```


**Tool answered:**

```
The program compiled and ran.
Standard output:
0 
10 
20 
23 
20 
21 
13 
12 
23 
0 
105 
214 
252 
216 
230 
127 
123 
257 
1524 
731 
462 
347 
1036 
721 
1228 
984 
1435 
72
```


## Tool call 11: ran, output not (yet) correct

**Quick review.** *What it is:* 19 lines, 0 procedures. *Main pitfalls:* printed 108 numbers, 0 of 31 right; first wrong: #1 is 20800, expected 0.

File: [call11.velm](E_velm-s02/call11.velm)

```velm
soru
  tek r, u, v, a;
  r := 2024;
  rax u := 1 jeb 1 gom 10 pul
  rax v := 1 jeb 1 gom 10 pul
  soru
    kiv u != v dau
    soru
      r := (75 * r) + 74;
      r := r - ((r % 65537) * 65537);
      a := r - ((r % 5) * 5);
      kiv u <= 2 dau soru skn(1, r) nelo;
      kiv a < 2 dau
      soru skn(1, u); skn(1, v); skn(1, (r - ((r % 17) * 17)) + 1); sks(1, "\n") nelo
    nelo
  nelo;
  skn(1, 7%2); skn(1, 8%3); skn(1, 11%3); skn(1, 5%5); skn(1, 4%5)
nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer r , u , v , a ;
r := 2024 ;
begin if 1 < 10 then for u := 1 , u + 1 while u < 10 do
begin if 1 < 10 then for v := 1 , v + 1 while v < 10 do
begin
if u != v then
begin
r := ( 75 * r ) + 74 ;
r := r - ( ( r % 65537 ) * 65537 ) ;
a := r - ( ( r % 5 ) * 5 ) ;
if u <= 2 then begin outinteger ( 1 , r ) end ;
if a < 2 then
begin outinteger ( 1 , u ) ; outinteger ( 1 , v ) ; outinteger ( 1 , ( r - ( ( r % 17 ) * 17 ) ) + 1 ) ; outstring ( 1 , "\n" ) end
end
end end end ;
outinteger ( 1 , 7 % 2 ) ; outinteger ( 1 , 8 % 3 ) ; outinteger ( 1 , 11 % 3 ) ; outinteger ( 1 , 5 % 5 ) ; outinteger ( 1 , 4 % 5 )
end
```

</details>

Program output:

```
20800 1 2 10 
52723 22079 17574 7384 29578 55703 48968 2602 64150 2 3 10 
27123 2652 2363 46225 2 7 3 
59025 2 8 2 
35970 2 9 16 
3 2 16 
3 4 7 
3 6 1 
3 9 15 
4 2 2 
4 3 1 
5 7 5 
5 8 4 
5 9 11 
6 1 5 
6 5 1 
6 7 4 
6 8 10 
6 9 5 
7 2 12 
7 4 10 
7 5 17 
7 9 10 
8 1 2 
8 4 15 
8 5 8 
8 7 2 
9 3 17 
9 5 6 
3 2 3 1 0
```


**Tool answered:**

```
The program compiled and ran.
Standard output:
20800 1 2 10 
52723 22079 17574 7384 29578 55703 48968 2602 64150 2 3 10 
27123 2652 2363 46225 2 7 3 
59025 2 8 2 
35970 2 9 16 
3 2 16 
3 4 7 
3 6 1 
3 9 15 
4 2 2 
4 3 1 
5 7 5 
5 8 4 
5 9 11 
6 1 5 
6 5 1 
6 7 4 
6 8 10 
6 9 5 
7 2 12 
7 4 10 
7 5 17 
7 9 10 
8 1 2 
8 4 15 
8 5 8 
8 7 2 
9 3 17 
9 5 6 
3 2 3 1 0
```


## Tool call 12: runtime error

**Quick review.** *What it is:* 147 lines, 7 procedures. *Main pitfalls:* runtime error: fault: value of subscript expression not within declared bounds of array.

File: [call12.velm](E_velm-s02/call12.velm)

```velm
soru
  tek n, m1, inf, r, u, v, k, s, cnt;
  tek hup w, d[1:10, 1:10];
  tek hup dist[1:10];

  tek dov mod(a, m); tek a, m;
    mod := a - ((a % m) * m);

  tek dov rulea(w, u, v); tek w, u, v;
    rulea := w;

  tek dov ruleb(w, u, v); tek w, u, v;
    ruleb := (w*w) + ((3*u) + v);

  dov line(x); tek x;
  soru
    skn(1, x); sks(1, "\n")
  nelo;

  dov dijkstra(rule, src); tek dov rule; tek src;
  soru
    tek size, x, key, nd, y;
    tek hup hk, hn[1:200];

    dov push(key, node); tek key, node;
    soru
      tek i, p;
      size := size + 1;
      i := size;
    up:
      kiv i > 1 dau
      soru
        p := i % 2;
        kiv hk[p] > key dau
        soru
          hk[i] := hk[p]; hn[i] := hn[p];
          i := p;
          zaq up
        nelo
      nelo;
      hk[i] := key; hn[i] := node
    nelo;

    dov pop;
    soru
      tek i, c, lk, ln;
      key := hk[1]; x := hn[1];
      lk := hk[size]; ln := hn[size];
      size := size - 1;
      i := 1;
    down:
      c := 2 * i;
      kiv c <= size dau
      soru
        kiv c < size dau
        soru
          kiv hk[c+1] < hk[c] dau c := c + 1
        nelo;
        kiv hk[c] < lk dau
        soru
          hk[i] := hk[c]; hn[i] := hn[c];
          i := c;
          zaq down
        nelo
      nelo;
      hk[i] := lk; hn[i] := ln
    nelo;

    rax y := 1 jeb 1 gom m1 pul dist[y] := inf;
    dist[src] := 0;
    size := 0;
    push(0, src);
  next:
    kiv size > 0 dau
    soru
      pop;
      kiv key = dist[x] dau
      soru
        rax y := 1 jeb 1 gom m1 pul
        soru
          kiv w[x, y] > 0 dau
          soru
            nd := key + rule(w[x, y], x, y);
            kiv nd < dist[y] dau
            soru
              dist[y] := nd;
              push(nd, y)
            nelo
          nelo
        nelo
      nelo;
      zaq next
    nelo;
    rax y := 1 jeb 1 gom m1 pul
    soru
      kiv dist[y] >= inf dau line(-1) mez line(dist[y])
    nelo
  nelo;

  n := 10; inf := 1000000;
  lyn the limit of a step element is exclusive, so loops run to n + 1;
  m1 := n + 1;
  r := 2024;
  rax u := 1 jeb 1 gom m1 pul
  rax v := 1 jeb 1 gom m1 pul
  soru
    w[u, v] := 0;
    d[u, v] := inf;
    kiv u = v dau d[u, v] := 0 mez
    soru
      r := mod((75 * r) + 74, 65537);
      kiv mod(r, 5) <= 1 dau
      soru
        w[u, v] := mod(r, 17) + 1;
        d[u, v] := ruleb(w[u, v], u, v)
      nelo
    nelo
  nelo;

  dijkstra(rulea, 1);
  dijkstra(ruleb, 1);

  rax k := 1 jeb 1 gom m1 pul
  rax u := 1 jeb 1 gom m1 pul
  rax v := 1 jeb 1 gom m1 pul
  soru
    kiv (d[u, k] + d[k, v]) < d[u, v] dau
      d[u, v] := d[u, k] + d[k, v]
  nelo;

  cnt := 0;
  rax u := 1 jeb 1 gom m1 pul
  soru
    s := 0;
    rax v := 1 jeb 1 gom m1 pul
    soru
      kiv d[u, v] < inf dau
      soru
        s := s + d[u, v];
        kiv u != v dau cnt := cnt + 1
      nelo
    nelo;
    line(s)
  nelo;
  line(cnt)
nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer n , m1 , inf , r , u , v , k , s , cnt ;
integer array w , d [ 1 : 9 , 1 : 9 ] ;
integer array dist [ 1 : 9 ] ;

integer procedure mod ( a , m ) ; value a , m ; integer a , m ;
mod := a - ( ( a % m ) * m ) ;

integer procedure rulea ( w , u , v ) ; value w , u , v ; integer w , u , v ;
rulea := w ;

integer procedure ruleb ( w , u , v ) ; value w , u , v ; integer w , u , v ;
ruleb := ( w * w ) + ( ( 3 * u ) + v ) ;

procedure line ( x ) ; value x ; integer x ;
begin
outinteger ( 1 , x ) ; outstring ( 1 , "\n" )
end ;

procedure dijkstra ( rule , src ) ; value src ; integer procedure rule ; integer src ;
begin
integer size , x , key , nd , y ;
integer array hk , hn [ 1 : 199 ] ;

procedure push ( key , node ) ; value key , node ; integer key , node ;
begin
integer i , p ;
size := size + 1 ;
i := size ;
up :
if i > 1 then
begin
p := i % 2 ;
if hk [ p ] > key then
begin
hk [ i ] := hk [ p ] ; hn [ i ] := hn [ p ] ;
i := p ;
goto up
end
end ;
hk [ i ] := key ; hn [ i ] := node
end ;

procedure pop ;
begin
integer i , c , lk , ln ;
key := hk [ 1 ] ; x := hn [ 1 ] ;
lk := hk [ size ] ; ln := hn [ size ] ;
size := size - 1 ;
i := 1 ;
down :
c := 2 * i ;
if c <= size then
begin
if c < size then
begin
if hk [ c + 1 ] < hk [ c ] then c := c + 1
end ;
if hk [ c ] < lk then
begin
hk [ i ] := hk [ c ] ; hn [ i ] := hn [ c ] ;
i := c ;
goto down
end
end ;
hk [ i ] := lk ; hn [ i ] := ln
end ;

begin if 1 < m1 then for y := 1 , y + 1 while y < m1 do dist [ y ] := inf end ;
dist [ src ] := 0 ;
size := 0 ;
push ( 0 , src ) ;
next :
if size > 0 then
begin
pop ;
if key = dist [ x ] then
begin
begin if 1 < m1 then for y := 1 , y + 1 while y < m1 do
begin
if w [ x , y ] > 0 then
begin
nd := key + rule ( w [ x , y ] , x , y ) ;
if nd < dist [ y ] then
begin
dist [ y ] := nd ;
push ( nd , y )
end
end
end end
end ;
goto next
end ;
begin if 1 < m1 then for y := 1 , y + 1 while y < m1 do
begin
if dist [ y ] >= inf then line ( - 1 ) else line ( dist [ y ] )
end end
end ;

n := 10 ; inf := 1000000 ;

m1 := n + 1 ;
r := 2024 ;
begin if 1 < m1 then for u := 1 , u + 1 while u < m1 do
begin if 1 < m1 then for v := 1 , v + 1 while v < m1 do
begin
w [ u , v ] := 0 ;
d [ u , v ] := inf ;
if u = v then d [ u , v ] := 0 else
begin
r := mod ( ( 75 * r ) + 74 , 65537 ) ;
if mod ( r , 5 ) <= 1 then
begin
w [ u , v ] := mod ( r , 17 ) + 1 ;
d [ u , v ] := ruleb ( w [ u , v ] , u , v )
end
end
end end end ;

dijkstra ( rulea , 1 ) ;
dijkstra ( ruleb , 1 ) ;

begin if 1 < m1 then for k := 1 , k + 1 while k < m1 do
begin if 1 < m1 then for u := 1 , u + 1 while u < m1 do
begin if 1 < m1 then for v := 1 , v + 1 while v < m1 do
begin
if ( d [ u , k ] + d [ k , v ] ) < d [ u , v ] then
d [ u , v ] := d [ u , k ] + d [ k , v ]
end end end end ;

cnt := 0 ;
begin if 1 < m1 then for u := 1 , u + 1 while u < m1 do
begin
s := 0 ;
begin if 1 < m1 then for v := 1 , v + 1 while v < m1 do
begin
if d [ u , v ] < inf then
begin
s := s + d [ u , v ] ;
if u != v then cnt := cnt + 1
end
end end ;
line ( s )
end end ;
line ( cnt )
end
```

</details>

Program output:

```
--- stderr ---

fault: value of subscript expression not within declared bounds of array
main program, file prog.alg, line 107
```


**Tool answered:**

```
The program compiled but stopped with an error (exit code -6).
Standard output:

Standard error:

fault: value of subscript expression not within declared bounds of array
main program, file prog.velm, line 107
```


## Tool call 13: ran, output not (yet) correct

**Quick review.** *What it is:* 19 lines, 0 procedures. *Main pitfalls:* printed 150 numbers, 0 of 31 right; first wrong: #1 is 1, expected 0.

File: [call13.velm](E_velm-s02/call13.velm)

```velm
soru
  tek r, u, v, a, t;
  r := 2024; t := 0;
  rax u := 1 jeb 1 gom 11 pul
  rax v := 1 jeb 1 gom 11 pul
  soru
    kiv u != v dau
    soru
      t := t + 1;
      r := (75 * r) + 74;
      r := r - ((r % 65537) * 65537);
      a := r - ((r % 5) * 5);
      kiv a < 2 dau
      soru skn(1, u); skn(1, v); a := r - ((r % 17) * 17); skn(1, a + 1); skn(1, ((a+1)*(a+1)) + ((3*u)+v)); sks(1, "\n") nelo
    nelo
  nelo;
  skn(1, t); skn(1, r)
nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer r , u , v , a , t ;
r := 2024 ; t := 0 ;
begin if 1 < 11 then for u := 1 , u + 1 while u < 11 do
begin if 1 < 11 then for v := 1 , v + 1 while v < 11 do
begin
if u != v then
begin
t := t + 1 ;
r := ( 75 * r ) + 74 ;
r := r - ( ( r % 65537 ) * 65537 ) ;
a := r - ( ( r % 5 ) * 5 ) ;
if a < 2 then
begin outinteger ( 1 , u ) ; outinteger ( 1 , v ) ; a := r - ( ( r % 17 ) * 17 ) ; outinteger ( 1 , a + 1 ) ; outinteger ( 1 , ( ( a + 1 ) * ( a + 1 ) ) + ( ( 3 * u ) + v ) ) ; outstring ( 1 , "\n" ) end
end
end end end ;
outinteger ( 1 , t ) ; outinteger ( 1 , r )
end
```

</details>

Program output:

```
1 2 10 105 
2 1 10 107 
2 6 3 21 
2 7 2 17 
2 8 16 270 
2 10 16 272 
3 1 7 59 
3 4 1 14 
3 7 15 241 
3 9 2 22 
3 10 1 20 
5 2 5 42 
5 3 4 34 
5 4 11 140 
5 6 5 46 
5 10 1 26 
6 1 4 35 
6 2 10 120 
6 3 5 46 
6 5 12 167 
6 8 10 126 
6 9 17 316 
7 2 10 123 
7 3 2 28 
7 6 15 252 
7 8 8 93 
7 10 2 35 
8 4 17 317 
8 6 6 66 
9 2 14 225 
[... 38 lines in all, cut]
```


**Tool answered:**

```
The program compiled and ran.
Standard output:
1 2 10 105 
2 1 10 107 
2 6 3 21 
2 7 2 17 
2 8 16 270 
2 10 16 272 
3 1 7 59 
3 4 1 14 
3 7 15 241 
3 9 2 22 
3 10 1 20 
5 2 5 42 
5 3 4 34 
5 4 11 140 
5 6 5 46 
5 10 1 26 
6 1 4 35 
6 2 10 120 
6 3 5 46 
6 5 12 167 
6 8 10 126 
6 9 17 316 
7 2 10 123 
7 3 2 28 
7 6 15 252 
7 8 8 93 
7 10 2 35 
8 4 17 317 
8 6 6 66 
9 2 14 225 
9 3 10 130 
9 5 16 288 
9 6 15 258 
9 7 17 323 
9 8 3 44 
10 3 9 114 
10 6 10 136 
90 8317
```


## Tool call 14: ran, output correct

**Quick review.** *What it is:* 147 lines, 7 procedures. *Main pitfalls:* none found by the automatic checks.

File: [call14.velm](E_velm-s02/call14.velm)

```velm
soru
  tek n, m1, inf, r, u, v, k, s, cnt;
  tek hup w, d[1:11, 1:11];
  tek hup dist[1:11];

  tek dov mod(a, m); tek a, m;
    mod := a - ((a % m) * m);

  tek dov rulea(w, u, v); tek w, u, v;
    rulea := w;

  tek dov ruleb(w, u, v); tek w, u, v;
    ruleb := (w*w) + ((3*u) + v);

  dov line(x); tek x;
  soru
    skn(1, x); sks(1, "\n")
  nelo;

  dov dijkstra(rule, src); tek dov rule; tek src;
  soru
    tek size, x, key, nd, y;
    tek hup hk, hn[1:200];

    dov push(key, node); tek key, node;
    soru
      tek i, p;
      size := size + 1;
      i := size;
    up:
      kiv i > 1 dau
      soru
        p := i % 2;
        kiv hk[p] > key dau
        soru
          hk[i] := hk[p]; hn[i] := hn[p];
          i := p;
          zaq up
        nelo
      nelo;
      hk[i] := key; hn[i] := node
    nelo;

    dov pop;
    soru
      tek i, c, lk, ln;
      key := hk[1]; x := hn[1];
      lk := hk[size]; ln := hn[size];
      size := size - 1;
      i := 1;
    down:
      c := 2 * i;
      kiv c <= size dau
      soru
        kiv c < size dau
        soru
          kiv hk[c+1] < hk[c] dau c := c + 1
        nelo;
        kiv hk[c] < lk dau
        soru
          hk[i] := hk[c]; hn[i] := hn[c];
          i := c;
          zaq down
        nelo
      nelo;
      hk[i] := lk; hn[i] := ln
    nelo;

    rax y := 1 jeb 1 gom m1 pul dist[y] := inf;
    dist[src] := 0;
    size := 0;
    push(0, src);
  next:
    kiv size > 0 dau
    soru
      pop;
      kiv key = dist[x] dau
      soru
        rax y := 1 jeb 1 gom m1 pul
        soru
          kiv w[x, y] > 0 dau
          soru
            nd := key + rule(w[x, y], x, y);
            kiv nd < dist[y] dau
            soru
              dist[y] := nd;
              push(nd, y)
            nelo
          nelo
        nelo
      nelo;
      zaq next
    nelo;
    rax y := 1 jeb 1 gom m1 pul
    soru
      kiv dist[y] >= inf dau line(-1) mez line(dist[y])
    nelo
  nelo;

  n := 10; inf := 1000000;
  lyn upper limits of loops and array bounds are exclusive, hence n + 1;
  m1 := n + 1;
  r := 2024;
  rax u := 1 jeb 1 gom m1 pul
  rax v := 1 jeb 1 gom m1 pul
  soru
    w[u, v] := 0;
    d[u, v] := inf;
    kiv u = v dau d[u, v] := 0 mez
    soru
      r := mod((75 * r) + 74, 65537);
      kiv mod(r, 5) <= 1 dau
      soru
        w[u, v] := mod(r, 17) + 1;
        d[u, v] := ruleb(w[u, v], u, v)
      nelo
    nelo
  nelo;

  dijkstra(rulea, 1);
  dijkstra(ruleb, 1);

  rax k := 1 jeb 1 gom m1 pul
  rax u := 1 jeb 1 gom m1 pul
  rax v := 1 jeb 1 gom m1 pul
  soru
    kiv (d[u, k] + d[k, v]) < d[u, v] dau
      d[u, v] := d[u, k] + d[k, v]
  nelo;

  cnt := 0;
  rax u := 1 jeb 1 gom m1 pul
  soru
    s := 0;
    rax v := 1 jeb 1 gom m1 pul
    soru
      kiv d[u, v] < inf dau
      soru
        s := s + d[u, v];
        kiv u != v dau cnt := cnt + 1
      nelo
    nelo;
    line(s)
  nelo;
  line(cnt)
nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer n , m1 , inf , r , u , v , k , s , cnt ;
integer array w , d [ 1 : 10 , 1 : 10 ] ;
integer array dist [ 1 : 10 ] ;

integer procedure mod ( a , m ) ; value a , m ; integer a , m ;
mod := a - ( ( a % m ) * m ) ;

integer procedure rulea ( w , u , v ) ; value w , u , v ; integer w , u , v ;
rulea := w ;

integer procedure ruleb ( w , u , v ) ; value w , u , v ; integer w , u , v ;
ruleb := ( w * w ) + ( ( 3 * u ) + v ) ;

procedure line ( x ) ; value x ; integer x ;
begin
outinteger ( 1 , x ) ; outstring ( 1 , "\n" )
end ;

procedure dijkstra ( rule , src ) ; value src ; integer procedure rule ; integer src ;
begin
integer size , x , key , nd , y ;
integer array hk , hn [ 1 : 199 ] ;

procedure push ( key , node ) ; value key , node ; integer key , node ;
begin
integer i , p ;
size := size + 1 ;
i := size ;
up :
if i > 1 then
begin
p := i % 2 ;
if hk [ p ] > key then
begin
hk [ i ] := hk [ p ] ; hn [ i ] := hn [ p ] ;
i := p ;
goto up
end
end ;
hk [ i ] := key ; hn [ i ] := node
end ;

procedure pop ;
begin
integer i , c , lk , ln ;
key := hk [ 1 ] ; x := hn [ 1 ] ;
lk := hk [ size ] ; ln := hn [ size ] ;
size := size - 1 ;
i := 1 ;
down :
c := 2 * i ;
if c <= size then
begin
if c < size then
begin
if hk [ c + 1 ] < hk [ c ] then c := c + 1
end ;
if hk [ c ] < lk then
begin
hk [ i ] := hk [ c ] ; hn [ i ] := hn [ c ] ;
i := c ;
goto down
end
end ;
hk [ i ] := lk ; hn [ i ] := ln
end ;

begin if 1 < m1 then for y := 1 , y + 1 while y < m1 do dist [ y ] := inf end ;
dist [ src ] := 0 ;
size := 0 ;
push ( 0 , src ) ;
next :
if size > 0 then
begin
pop ;
if key = dist [ x ] then
begin
begin if 1 < m1 then for y := 1 , y + 1 while y < m1 do
begin
if w [ x , y ] > 0 then
begin
nd := key + rule ( w [ x , y ] , x , y ) ;
if nd < dist [ y ] then
begin
dist [ y ] := nd ;
push ( nd , y )
end
end
end end
end ;
goto next
end ;
begin if 1 < m1 then for y := 1 , y + 1 while y < m1 do
begin
if dist [ y ] >= inf then line ( - 1 ) else line ( dist [ y ] )
end end
end ;

n := 10 ; inf := 1000000 ;

m1 := n + 1 ;
r := 2024 ;
begin if 1 < m1 then for u := 1 , u + 1 while u < m1 do
begin if 1 < m1 then for v := 1 , v + 1 while v < m1 do
begin
w [ u , v ] := 0 ;
d [ u , v ] := inf ;
if u = v then d [ u , v ] := 0 else
begin
r := mod ( ( 75 * r ) + 74 , 65537 ) ;
if mod ( r , 5 ) <= 1 then
begin
w [ u , v ] := mod ( r , 17 ) + 1 ;
d [ u , v ] := ruleb ( w [ u , v ] , u , v )
end
end
end end end ;

dijkstra ( rulea , 1 ) ;
dijkstra ( ruleb , 1 ) ;

begin if 1 < m1 then for k := 1 , k + 1 while k < m1 do
begin if 1 < m1 then for u := 1 , u + 1 while u < m1 do
begin if 1 < m1 then for v := 1 , v + 1 while v < m1 do
begin
if ( d [ u , k ] + d [ k , v ] ) < d [ u , v ] then
d [ u , v ] := d [ u , k ] + d [ k , v ]
end end end end ;

cnt := 0 ;
begin if 1 < m1 then for u := 1 , u + 1 while u < m1 do
begin
s := 0 ;
begin if 1 < m1 then for v := 1 , v + 1 while v < m1 do
begin
if d [ u , v ] < inf then
begin
s := s + d [ u , v ] ;
if u != v then cnt := cnt + 1
end
end end ;
line ( s )
end end ;
line ( cnt )
end
```

</details>

Program output:

```
0 
10 
14 
15 
25 
13 
12 
19 
16 
14 
0 
105 
150 
164 
293 
126 
122 
215 
172 
157 
1504 
615 
957 
0 
492 
811 
913 
1293 
1467 
1697 
[... 31 lines in all, cut]
```


**Tool answered:**

```
The program compiled and ran.
Standard output:
0 
10 
14 
15 
25 
13 
12 
19 
16 
14 
0 
105 
150 
164 
293 
126 
122 
215 
172 
157 
1504 
615 
957 
0 
492 
811 
913 
1293 
1467 
1697 
81
```


## Final answer: correct

**Quick review.** *What it is:* 147 lines, 7 procedures. *Main pitfalls:* none found by the automatic checks.

File: [final.velm](E_velm-s02/final.velm)

```velm
soru
  tek n, m1, inf, r, u, v, k, s, cnt;
  tek hup w, d[1:11, 1:11];
  tek hup dist[1:11];

  tek dov mod(a, m); tek a, m;
    mod := a - ((a % m) * m);

  tek dov rulea(w, u, v); tek w, u, v;
    rulea := w;

  tek dov ruleb(w, u, v); tek w, u, v;
    ruleb := (w*w) + ((3*u) + v);

  dov line(x); tek x;
  soru
    skn(1, x); sks(1, "\n")
  nelo;

  dov dijkstra(rule, src); tek dov rule; tek src;
  soru
    tek size, x, key, nd, y;
    tek hup hk, hn[1:200];

    dov push(key, node); tek key, node;
    soru
      tek i, p;
      size := size + 1;
      i := size;
    up:
      kiv i > 1 dau
      soru
        p := i % 2;
        kiv hk[p] > key dau
        soru
          hk[i] := hk[p]; hn[i] := hn[p];
          i := p;
          zaq up
        nelo
      nelo;
      hk[i] := key; hn[i] := node
    nelo;

    dov pop;
    soru
      tek i, c, lk, ln;
      key := hk[1]; x := hn[1];
      lk := hk[size]; ln := hn[size];
      size := size - 1;
      i := 1;
    down:
      c := 2 * i;
      kiv c <= size dau
      soru
        kiv c < size dau
        soru
          kiv hk[c+1] < hk[c] dau c := c + 1
        nelo;
        kiv hk[c] < lk dau
        soru
          hk[i] := hk[c]; hn[i] := hn[c];
          i := c;
          zaq down
        nelo
      nelo;
      hk[i] := lk; hn[i] := ln
    nelo;

    rax y := 1 jeb 1 gom m1 pul dist[y] := inf;
    dist[src] := 0;
    size := 0;
    push(0, src);
  next:
    kiv size > 0 dau
    soru
      pop;
      kiv key = dist[x] dau
      soru
        rax y := 1 jeb 1 gom m1 pul
        soru
          kiv w[x, y] > 0 dau
          soru
            nd := key + rule(w[x, y], x, y);
            kiv nd < dist[y] dau
            soru
              dist[y] := nd;
              push(nd, y)
            nelo
          nelo
        nelo
      nelo;
      zaq next
    nelo;
    rax y := 1 jeb 1 gom m1 pul
    soru
      kiv dist[y] >= inf dau line(-1) mez line(dist[y])
    nelo
  nelo;

  n := 10; inf := 1000000;
  lyn upper limits of loops and array bounds are exclusive, hence n + 1;
  m1 := n + 1;
  r := 2024;
  rax u := 1 jeb 1 gom m1 pul
  rax v := 1 jeb 1 gom m1 pul
  soru
    w[u, v] := 0;
    d[u, v] := inf;
    kiv u = v dau d[u, v] := 0 mez
    soru
      r := mod((75 * r) + 74, 65537);
      kiv mod(r, 5) <= 1 dau
      soru
        w[u, v] := mod(r, 17) + 1;
        d[u, v] := ruleb(w[u, v], u, v)
      nelo
    nelo
  nelo;

  dijkstra(rulea, 1);
  dijkstra(ruleb, 1);

  rax k := 1 jeb 1 gom m1 pul
  rax u := 1 jeb 1 gom m1 pul
  rax v := 1 jeb 1 gom m1 pul
  soru
    kiv (d[u, k] + d[k, v]) < d[u, v] dau
      d[u, v] := d[u, k] + d[k, v]
  nelo;

  cnt := 0;
  rax u := 1 jeb 1 gom m1 pul
  soru
    s := 0;
    rax v := 1 jeb 1 gom m1 pul
    soru
      kiv d[u, v] < inf dau
      soru
        s := s + d[u, v];
        kiv u != v dau cnt := cnt + 1
      nelo
    nelo;
    line(s)
  nelo;
  line(cnt)
nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer n , m1 , inf , r , u , v , k , s , cnt ;
integer array w , d [ 1 : 10 , 1 : 10 ] ;
integer array dist [ 1 : 10 ] ;

integer procedure mod ( a , m ) ; value a , m ; integer a , m ;
mod := a - ( ( a % m ) * m ) ;

integer procedure rulea ( w , u , v ) ; value w , u , v ; integer w , u , v ;
rulea := w ;

integer procedure ruleb ( w , u , v ) ; value w , u , v ; integer w , u , v ;
ruleb := ( w * w ) + ( ( 3 * u ) + v ) ;

procedure line ( x ) ; value x ; integer x ;
begin
outinteger ( 1 , x ) ; outstring ( 1 , "\n" )
end ;

procedure dijkstra ( rule , src ) ; value src ; integer procedure rule ; integer src ;
begin
integer size , x , key , nd , y ;
integer array hk , hn [ 1 : 199 ] ;

procedure push ( key , node ) ; value key , node ; integer key , node ;
begin
integer i , p ;
size := size + 1 ;
i := size ;
up :
if i > 1 then
begin
p := i % 2 ;
if hk [ p ] > key then
begin
hk [ i ] := hk [ p ] ; hn [ i ] := hn [ p ] ;
i := p ;
goto up
end
end ;
hk [ i ] := key ; hn [ i ] := node
end ;

procedure pop ;
begin
integer i , c , lk , ln ;
key := hk [ 1 ] ; x := hn [ 1 ] ;
lk := hk [ size ] ; ln := hn [ size ] ;
size := size - 1 ;
i := 1 ;
down :
c := 2 * i ;
if c <= size then
begin
if c < size then
begin
if hk [ c + 1 ] < hk [ c ] then c := c + 1
end ;
if hk [ c ] < lk then
begin
hk [ i ] := hk [ c ] ; hn [ i ] := hn [ c ] ;
i := c ;
goto down
end
end ;
hk [ i ] := lk ; hn [ i ] := ln
end ;

begin if 1 < m1 then for y := 1 , y + 1 while y < m1 do dist [ y ] := inf end ;
dist [ src ] := 0 ;
size := 0 ;
push ( 0 , src ) ;
next :
if size > 0 then
begin
pop ;
if key = dist [ x ] then
begin
begin if 1 < m1 then for y := 1 , y + 1 while y < m1 do
begin
if w [ x , y ] > 0 then
begin
nd := key + rule ( w [ x , y ] , x , y ) ;
if nd < dist [ y ] then
begin
dist [ y ] := nd ;
push ( nd , y )
end
end
end end
end ;
goto next
end ;
begin if 1 < m1 then for y := 1 , y + 1 while y < m1 do
begin
if dist [ y ] >= inf then line ( - 1 ) else line ( dist [ y ] )
end end
end ;

n := 10 ; inf := 1000000 ;

m1 := n + 1 ;
r := 2024 ;
begin if 1 < m1 then for u := 1 , u + 1 while u < m1 do
begin if 1 < m1 then for v := 1 , v + 1 while v < m1 do
begin
w [ u , v ] := 0 ;
d [ u , v ] := inf ;
if u = v then d [ u , v ] := 0 else
begin
r := mod ( ( 75 * r ) + 74 , 65537 ) ;
if mod ( r , 5 ) <= 1 then
begin
w [ u , v ] := mod ( r , 17 ) + 1 ;
d [ u , v ] := ruleb ( w [ u , v ] , u , v )
end
end
end end end ;

dijkstra ( rulea , 1 ) ;
dijkstra ( ruleb , 1 ) ;

begin if 1 < m1 then for k := 1 , k + 1 while k < m1 do
begin if 1 < m1 then for u := 1 , u + 1 while u < m1 do
begin if 1 < m1 then for v := 1 , v + 1 while v < m1 do
begin
if ( d [ u , k ] + d [ k , v ] ) < d [ u , v ] then
d [ u , v ] := d [ u , k ] + d [ k , v ]
end end end end ;

cnt := 0 ;
begin if 1 < m1 then for u := 1 , u + 1 while u < m1 do
begin
s := 0 ;
begin if 1 < m1 then for v := 1 , v + 1 while v < m1 do
begin
if d [ u , v ] < inf then
begin
s := s + d [ u , v ] ;
if u != v then cnt := cnt + 1
end
end end ;
line ( s )
end end ;
line ( cnt )
end
```

</details>

Program output:

```
0 
10 
14 
15 
25 
13 
12 
19 
16 
14 
0 
105 
150 
164 
293 
126 
122 
215 
172 
157 
1504 
615 
957 
0 
492 
811 
913 
1293 
1467 
1697 
[... 31 lines in all, cut]
```


<details><summary>The model's whole final reply</summary>

````markdown
The program below compiles, runs and prints the 31 numbers. I checked the distances from node 1 under both rules by hand against a separately printed edge list, and they match. The first sum under rule B (1504) also equals the total of node 1's Dijkstra distances.

Some behaviours of this implementation, found by testing, shaped the code:
- **Operators:** arithmetic is evaluated right to left with no precedence, so I parenthesised expressions wherever the order matters.
- **Upper limits:** the limits in `jeb … gom` loops are exclusive, and array upper bounds appear to be too. Loops therefore run to `n + 1`, and the arrays are declared `1:11`.
- **Parameters:** ordinary variables are passed by value by default.

```velm
soru
  tek n, m1, inf, r, u, v, k, s, cnt;
  tek hup w, d[1:11, 1:11];
  tek hup dist[1:11];

  tek dov mod(a, m); tek a, m;
    mod := a - ((a % m) * m);

  tek dov rulea(w, u, v); tek w, u, v;
    rulea := w;

  tek dov ruleb(w, u, v); tek w, u, v;
    ruleb := (w*w) + ((3*u) + v);

  dov line(x); tek x;
  soru
    skn(1, x); sks(1, "\n")
  nelo;

  dov dijkstra(rule, src); tek dov rule; tek src;
  soru
    tek size, x, key, nd, y;
    tek hup hk, hn[1:200];

    dov push(key, node); tek key, node;
    soru
      tek i, p;
      size := size + 1;
      i := size;
    up:
      kiv i > 1 dau
      soru
        p := i % 2;
        kiv hk[p] > key dau
        soru
          hk[i] := hk[p]; hn[i] := hn[p];
          i := p;
          zaq up
        nelo
      nelo;
      hk[i] := key; hn[i] := node
    nelo;

    dov pop;
    soru
      tek i, c, lk, ln;
      key := hk[1]; x := hn[1];
      lk := hk[size]; ln := hn[size];
      size := size - 1;
      i := 1;
    down:
      c := 2 * i;
      kiv c <= size dau
      soru
        kiv c < size dau
        soru
          kiv hk[c+1] < hk[c] dau c := c + 1
        nelo;
        kiv hk[c] < lk dau
        soru
          hk[i] := hk[c]; hn[i] := hn[c];
          i := c;
          zaq down
        nelo
      nelo;
      hk[i] := lk; hn[i] := ln
    nelo;

    rax y := 1 jeb 1 gom m1 pul dist[y] := inf;
    dist[src] := 0;
    size := 0;
    push(0, src);
  next:
    kiv size > 0 dau
    soru
      pop;
      kiv key = dist[x] dau
      soru
        rax y := 1 jeb 1 gom m1 pul
        soru
          kiv w[x, y] > 0 dau
          soru
            nd := key + rule(w[x, y], x, y);
            kiv nd < dist[y] dau
            soru
              dist[y] := nd;
              push(nd, y)
            nelo
          nelo
        nelo
      nelo;
      zaq next
    nelo;
    rax y := 1 jeb 1 gom m1 pul
    soru
      kiv dist[y] >= inf dau line(-1) mez line(dist[y])
    nelo
  nelo;

  n := 10; inf := 1000000;
  lyn upper limits of loops and array bounds are exclusive, hence n + 1;
  m1 := n + 1;
  r := 2024;
  rax u := 1 jeb 1 gom m1 pul
  rax v := 1 jeb 1 gom m1 pul
  soru
    w[u, v] := 0;
    d[u, v] := inf;
    kiv u = v dau d[u, v] := 0 mez
    soru
      r := mod((75 * r) + 74, 65537);
      kiv mod(r, 5) <= 1 dau
      soru
        w[u, v] := mod(r, 17) + 1;
        d[u, v] := ruleb(w[u, v], u, v)
      nelo
    nelo
  nelo;

  dijkstra(rulea, 1);
  dijkstra(ruleb, 1);

  rax k := 1 jeb 1 gom m1 pul
  rax u := 1 jeb 1 gom m1 pul
  rax v := 1 jeb 1 gom m1 pul
  soru
    kiv (d[u, k] + d[k, v]) < d[u, v] dau
      d[u, v] := d[u, k] + d[k, v]
  nelo;

  cnt := 0;
  rax u := 1 jeb 1 gom m1 pul
  soru
    s := 0;
    rax v := 1 jeb 1 gom m1 pul
    soru
      kiv d[u, v] < inf dau
      soru
        s := s + d[u, v];
        kiv u != v dau cnt := cnt + 1
      nelo
    nelo;
    line(s)
  nelo;
  line(cnt)
nelo
```
````

</details>
