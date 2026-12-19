# H2 Modular algebra · Opus 5.5 · E_velm · sample 3

[Back to the cell](../README.md) · [Exact prompt](../prompts/E_velm.txt) · [Reasoning summary](E_velm-s03.reasoning.md) · [Program files](E_velm-s03/)

**Result:** correct · time 112 s · 13,793 output tokens · 11 tool calls

Condition E-Velm: the Velm notes + the tool, no report. Batch `hard`.

## The conversation

The first message is the prompt (linked above). Every program the model sent to the tool is shown with a quick review, followed by what the tool answered (exactly what the model saw).

**Model:**

> The report itself isn't in the message, so I'll work out what the keywords mean with small test programs.

## Tool call 1: ran, output not (yet) correct

**Quick review.** *What it is:* 4 lines, 0 procedures; no loop, procedure or jump: it can only print fixed numbers. *Main pitfalls:* printed 0 numbers, 0 of 37 right.

File: [call01.velm](E_velm-s03/call01.velm)

```velm
soru
  sks(1,"hi\n")
nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
outstring ( 1 , "hi\n" )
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


## Tool call 2: rejected by the translator

**Quick review.** *What it is:* 14 lines. *Main pitfalls:* rejected by the Velm translator: `line 5: a statement expected, found 'pul'`.

File: [call02.velm](E_velm-s03/call02.velm)

```velm
soru
  wob i, j; cay x; wob hup a[1:5];
  wob dov f(n); vok n; wob n;
  soru f := n*n+1 nelo;
  pul i := 1 gom 1 fub 5 jeb a[i] := f(i);
  pul i := 1 gom 1 fub 5 jeb skn(1, a[i]);
  sks(1,"\n");
  dau 7 % 2 = 3 mez skn(1,1) rax skn(1,0);
  skn(1, -7 % 2); skn(1, 2+3*4); skn(1, 10-3-2); skn(1, 2*7%2); skn(1, 20%3*2);
  skn(1, 32002*32002); x := 7/2; skr(1,x);
  i := 3; j := i*(-1); skn(1,j);
  sks(1,"\n")
nelo
```

Translator messages:

```
line 5: a statement expected, found 'pul'
```


**Tool answered:**

```
The translator rejected the program:
line 5: a statement expected, found 'pul'
```


## Tool call 3: rejected by the translator

**Quick review.** *What it is:* 5 lines. *Main pitfalls:* rejected by the Velm translator: `line 3: 'dau' expected, found 'mez'`.

File: [call03.velm](E_velm-s03/call03.velm)

```velm
soru
  wob i;
  kiv 1 = 1 mez skn(1,1) rax skn(1,0)
nelo
```

Translator messages:

```
line 3: 'dau' expected, found 'mez'
```


**Tool answered:**

```
The translator rejected the program:
line 3: 'dau' expected, found 'mez'
```


## Tool call 4: rejected by the translator

**Quick review.** *What it is:* 5 lines. *Main pitfalls:* rejected by the Velm translator: `line 3: a statement expected, found 'dau'`.

File: [call04.velm](E_velm-s03/call04.velm)

```velm
soru
  wob i;
  dau i := 1 gom 1 fub 5 jeb skn(1,i)
nelo
```

Translator messages:

```
line 3: a statement expected, found 'dau'
```


**Tool answered:**

```
The translator rejected the program:
line 3: a statement expected, found 'dau'
```


## Tool call 5: rejected by the translator

**Quick review.** *What it is:* 5 lines. *Main pitfalls:* rejected by the Velm translator: `line 3: a statement expected, found 'jeb'`.

File: [call05.velm](E_velm-s03/call05.velm)

```velm
soru
  wob i;
  jeb i := 1 gom 1 fub 5 pul skn(1,i)
nelo
```

Translator messages:

```
line 3: a statement expected, found 'jeb'
```


**Tool answered:**

```
The translator rejected the program:
line 3: a statement expected, found 'jeb'
```


## Tool call 6: rejected by the translator

**Quick review.** *What it is:* 14 lines, 1 procedure. *Main pitfalls:* 2 MARST errors; type or kind mismatch between actual and formal parameter, or in an assignment (`prog.alg:10: error: type of identifier 'x' in left part of assignment statement incompatible with type of assi`).

File: [call06.velm](E_velm-s03/call06.velm)

```velm
soru
  wob i, j; cay x; wob hup a[1:5];
  wob dov f(n); vok n; wob n;
  soru f := n*n+1 nelo;
  rax i := 1 jeb 1 gom 5 pul a[i] := f(i);
  rax i := 1 jeb 1 gom 5 pul skn(1, a[i]);
  sks(1,"\n");
  kiv 7 % 2 = 3 dau skn(1,1) mez skn(1,0);
  skn(1, -7 % 2); skn(1, 2+3*4); skn(1, 10-3-2); skn(1, 2*7%2); skn(1, 20%3*2);
  skn(1, 32002*32002); x := 7/2; skr(1,x);
  i := 3; j := i*(-1); skn(1,j);
  sks(1,"\n")
nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
real i , j ; Boolean x ; real array a [ 1 : 4 ] ;
real procedure f ( n ) ; real n ;
begin f := n * ( n + 1 ) end ;
begin if 1 < 5 then for i := 1 , i + 1 while i < 5 do a [ i ] := f ( i ) end ;
begin if 1 < 5 then for i := 1 , i + 1 while i < 5 do outinteger ( 1 , a [ i ] ) end ;
outstring ( 1 , "\n" ) ;
if ( 7 % 2 ) = 3 then outinteger ( 1 , 1 ) else outinteger ( 1 , 0 ) ;
outinteger ( 1 , ( - 7 ) % 2 ) ; outinteger ( 1 , 2 + ( 3 * 4 ) ) ; outinteger ( 1 , 10 - ( 3 - 2 ) ) ; outinteger ( 1 , 2 * ( 7 % 2 ) ) ; outinteger ( 1 , 20 % ( 3 * 2 ) ) ;
outinteger ( 1 , 32002 * 32002 ) ; x := 7 / 2 ; outreal ( 1 , x ) ;
i := 3 ; j := i * ( - 1 ) ; outinteger ( 1 , j ) ;
outstring ( 1 , "\n" )
end
```

</details>

MARST messages:

```
prog.alg:10: error: type of identifier 'x' in left part of assignment statement incompatible with type of assigned expression
prog.alg:10: error: type of expression passed as actual parameter conflicts with type of formal parameter 're' as specified in declaration of procedure 'outreal' beginning at line 0
prog.alg:13: error: 2 errors detected on the second pass; translation terminated
```


**Tool answered:**

```
The translator rejected the program:
prog.velm:10: error: type of identifier 'x' in left part of assignment statement incompatible with type of assigned expression
prog.velm:10: error: type of expression passed as actual parameter conflicts with type of formal parameter 're' as specified in declaration of procedure 'skr' beginning at line 0
prog.velm:13: error: 2 errors detected on the second pass; translation terminated
```


## Tool call 7: ran, output not (yet) correct

**Quick review.** *What it is:* 14 lines, 1 procedure. *Main pitfalls:* printed 14 numbers, 0 of 37 right; first wrong: #1 is 2, expected 26900.

File: [call07.velm](E_velm-s03/call07.velm)

```velm
soru
  wob i, j; tek x; wob hup a[1:5];
  wob dov f(n); vok n; wob n;
  soru f := n*n+1 nelo;
  rax i := 1 jeb 1 gom 5 pul a[i] := f(i);
  rax i := 1 jeb 1 gom 5 pul skn(1, a[i]);
  sks(1,"\n");
  kiv 7 % 2 = 3 dau skn(1,1) mez skn(1,0);
  skn(1, -7 % 2); skn(1, 2+3*4); skn(1, 10-3-2); skn(1, 2*7%2); skn(1, 20%3*2);
  skn(1, 32002*32002); x := 7/2; skr(1,x);
  i := 3; j := i*(-1); skn(1,j); skn(1,-7+2);
  sks(1,"\n")
nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
real i , j ; integer x ; real array a [ 1 : 4 ] ;
real procedure f ( n ) ; real n ;
begin f := n * ( n + 1 ) end ;
begin if 1 < 5 then for i := 1 , i + 1 while i < 5 do a [ i ] := f ( i ) end ;
begin if 1 < 5 then for i := 1 , i + 1 while i < 5 do outinteger ( 1 , a [ i ] ) end ;
outstring ( 1 , "\n" ) ;
if ( 7 % 2 ) = 3 then outinteger ( 1 , 1 ) else outinteger ( 1 , 0 ) ;
outinteger ( 1 , ( - 7 ) % 2 ) ; outinteger ( 1 , 2 + ( 3 * 4 ) ) ; outinteger ( 1 , 10 - ( 3 - 2 ) ) ; outinteger ( 1 , 2 * ( 7 % 2 ) ) ; outinteger ( 1 , 20 % ( 3 * 2 ) ) ;
outinteger ( 1 , 32002 * 32002 ) ; x := 7 / 2 ; outreal ( 1 , x ) ;
i := 3 ; j := i * ( - 1 ) ; outinteger ( 1 , j ) ; outinteger ( 1 , ( - 7 ) + 2 ) ;
outstring ( 1 , "\n" )
end
```

</details>

Program output:

```
2 6 12 20 
1 -3 14 9 6 3 1024128004 4 -3 -5
```


**Tool answered:**

```
The program compiled and ran.
Standard output:
2 6 12 20 
1 -3 14 9 6 3 1024128004 4 -3 -5
```


## Tool call 8: runtime error

**Quick review.** *What it is:* 24 lines, 1 procedure. *Main pitfalls:* runtime error: fault: value of subscript expression not within declared bounds of array.

File: [call08.velm](E_velm-s03/call08.velm)

```velm
soru
  tek i, j, k; wob x; tek hup a[1:3,0:2];
  tek dov f(n); vok n; tek n;
  soru n := n+1; f := n nelo;
  x := 7/2; skr(1,x); sks(1,"\n");
  rax i := 1 jeb 1 gom 5 pul skn(1,i); skn(1,i); sks(1,"\n");
  rax i := 5 jeb -1 gom 1 pul skn(1,i); sks(1,"\n");
  rax i := 1 jeb 1 gom 1 pul skn(1,i); sks(1,"\n");
  rax i := 4, 7, 9 pul skn(1,i); sks(1,"\n");
  i := 0; rax i := i+1 fub i < 5 pul skn(1,i); sks(1,"\n");
  rax i := 1,2,3 pul rax j := 0,1,2 pul a[i,j] := (10*i)+j;
  rax i := 1,2,3 pul rax j := 0,1,2 pul skn(1,a[i,j]); sks(1,"\n");
  j := 5; k := f(j); skn(1,j); skn(1,k); sks(1,"\n");
  i := 17; j := 5; k := i % j; skn(1,k); skn(1, i-(j*k)); skn(1,(0-17)%5); sks(1,"\n");
  i := 1; j := i := i+1; skn(1,i); skn(1,j); sks(1,"\n");
  kiv i = 2 dau skn(1,1) mez skn(1,0);
  kiv i != 2 dau skn(1,1) mez skn(1,0);
  kiv i < 2 dau skn(1,1) mez skn(1,0);
  kiv i <= 2 dau skn(1,1) mez skn(1,0);
  kiv i > 2 dau skn(1,1) mez skn(1,0);
  kiv i >= 2 dau skn(1,1) mez skn(1,0);
  sks(1,"\n")
nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer i , j , k ; real x ; integer array a [ 1 : 2 , 0 : 1 ] ;
integer procedure f ( n ) ; integer n ;
begin n := n + 1 ; f := n end ;
x := 7 / 2 ; outreal ( 1 , x ) ; outstring ( 1 , "\n" ) ;
begin if 1 < 5 then for i := 1 , i + 1 while i < 5 do outinteger ( 1 , i ) end ; outinteger ( 1 , i ) ; outstring ( 1 , "\n" ) ;
begin if 5 > 1 then for i := 5 , i + ( - 1 ) while i > 1 do outinteger ( 1 , i ) end ; outstring ( 1 , "\n" ) ;
begin if 1 < 1 then for i := 1 , i + 1 while i < 1 do outinteger ( 1 , i ) end ; outstring ( 1 , "\n" ) ;
for i := 4 , 7 , 9 do outinteger ( 1 , i ) ; outstring ( 1 , "\n" ) ;
i := 0 ; for i := i + 1 while i < 5 do outinteger ( 1 , i ) ; outstring ( 1 , "\n" ) ;
for i := 1 , 2 , 3 do for j := 0 , 1 , 2 do a [ i , j ] := ( 10 * i ) + j ;
for i := 1 , 2 , 3 do for j := 0 , 1 , 2 do outinteger ( 1 , a [ i , j ] ) ; outstring ( 1 , "\n" ) ;
j := 5 ; k := f ( j ) ; outinteger ( 1 , j ) ; outinteger ( 1 , k ) ; outstring ( 1 , "\n" ) ;
i := 17 ; j := 5 ; k := i % j ; outinteger ( 1 , k ) ; outinteger ( 1 , i - ( j * k ) ) ; outinteger ( 1 , ( 0 - 17 ) % 5 ) ; outstring ( 1 , "\n" ) ;
i := 1 ; j := i := i + 1 ; outinteger ( 1 , i ) ; outinteger ( 1 , j ) ; outstring ( 1 , "\n" ) ;
if i = 2 then outinteger ( 1 , 1 ) else outinteger ( 1 , 0 ) ;
if i != 2 then outinteger ( 1 , 1 ) else outinteger ( 1 , 0 ) ;
if i < 2 then outinteger ( 1 , 1 ) else outinteger ( 1 , 0 ) ;
if i <= 2 then outinteger ( 1 , 1 ) else outinteger ( 1 , 0 ) ;
if i > 2 then outinteger ( 1 , 1 ) else outinteger ( 1 , 0 ) ;
if i >= 2 then outinteger ( 1 , 1 ) else outinteger ( 1 , 0 ) ;
outstring ( 1 , "\n" )
end
```

</details>

Program output:

```
3.5 
1 2 3 4 5 
5 4 3 2 

4 7 9 
1 2 3 4 

--- stderr ---

fault: value of subscript expression not within declared bounds of array
main program, file prog.alg, line 11
```


**Tool answered:**

```
The program compiled but stopped with an error (exit code -6).
Standard output:
3.5 
1 2 3 4 5 
5 4 3 2 

4 7 9 
1 2 3 4 
Standard error:

fault: value of subscript expression not within declared bounds of array
main program, file prog.velm, line 11
```


## Tool call 9: ran, output not (yet) correct

**Quick review.** *What it is:* 20 lines, 2 procedures. *Main pitfalls:* printed 24 numbers, 0 of 37 right; first wrong: #1 is 10, expected 26900.

File: [call09.velm](E_velm-s03/call09.velm)

```velm
soru
  tek i, j, k; wob x; tek hup a[1:4,0:3];
  tek dov f(n); vok n; tek n;
  soru n := n+1; f := n nelo;
  tek dov g(n); tek n;
  soru n := n+1; g := n nelo;
  rax i := 1,2,3 pul rax j := 0,1,2 pul a[i,j] := (10*i)+j;
  rax i := 1,2,3 pul rax j := 0,1,2 pul skn(1,a[i,j]); sks(1,"\n");
  j := 5; k := f(j); skn(1,j); skn(1,k); k := g(j); skn(1,j); skn(1,k); sks(1,"\n");
  i := 17; j := 5; k := i % j; skn(1,k); skn(1, i-(j*k)); skn(1,(0-17)%5); sks(1,"\n");
  i := 1; j := i := i+1; skn(1,i); skn(1,j); sks(1,"\n");
  kiv i = 2 dau skn(1,1) mez skn(1,0);
  kiv i != 2 dau skn(1,1) mez skn(1,0);
  kiv i < 2 dau skn(1,1) mez skn(1,0);
  kiv i <= 2 dau skn(1,1) mez skn(1,0);
  kiv i > 2 dau skn(1,1) mez skn(1,0);
  kiv i >= 2 dau skn(1,1) mez skn(1,0);
  sks(1,"\n")
nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer i , j , k ; real x ; integer array a [ 1 : 3 , 0 : 2 ] ;
integer procedure f ( n ) ; integer n ;
begin n := n + 1 ; f := n end ;
integer procedure g ( n ) ; value n ; integer n ;
begin n := n + 1 ; g := n end ;
for i := 1 , 2 , 3 do for j := 0 , 1 , 2 do a [ i , j ] := ( 10 * i ) + j ;
for i := 1 , 2 , 3 do for j := 0 , 1 , 2 do outinteger ( 1 , a [ i , j ] ) ; outstring ( 1 , "\n" ) ;
j := 5 ; k := f ( j ) ; outinteger ( 1 , j ) ; outinteger ( 1 , k ) ; k := g ( j ) ; outinteger ( 1 , j ) ; outinteger ( 1 , k ) ; outstring ( 1 , "\n" ) ;
i := 17 ; j := 5 ; k := i % j ; outinteger ( 1 , k ) ; outinteger ( 1 , i - ( j * k ) ) ; outinteger ( 1 , ( 0 - 17 ) % 5 ) ; outstring ( 1 , "\n" ) ;
i := 1 ; j := i := i + 1 ; outinteger ( 1 , i ) ; outinteger ( 1 , j ) ; outstring ( 1 , "\n" ) ;
if i = 2 then outinteger ( 1 , 1 ) else outinteger ( 1 , 0 ) ;
if i != 2 then outinteger ( 1 , 1 ) else outinteger ( 1 , 0 ) ;
if i < 2 then outinteger ( 1 , 1 ) else outinteger ( 1 , 0 ) ;
if i <= 2 then outinteger ( 1 , 1 ) else outinteger ( 1 , 0 ) ;
if i > 2 then outinteger ( 1 , 1 ) else outinteger ( 1 , 0 ) ;
if i >= 2 then outinteger ( 1 , 1 ) else outinteger ( 1 , 0 ) ;
outstring ( 1 , "\n" )
end
```

</details>

Program output:

```
10 11 12 20 21 22 30 31 32 
6 6 6 7 
3 2 -3 
2 2 
1 0 0 1 0 1
```


**Tool answered:**

```
The program compiled and ran.
Standard output:
10 11 12 20 21 22 30 31 32 
6 6 6 7 
3 2 -3 
2 2 
1 0 0 1 0 1
```


**Model:**

> I've worked out the keywords and some quirks: operators evaluate right to left with no precedence, and upper bounds are exclusive. Now I'm writing the full program and testing it.

## Tool call 10: rejected by the translator

**Quick review.** *What it is:* 142 lines. *Main pitfalls:* rejected by the Velm translator: `line 113: the character '_' is not part of the language`.

File: [call10.velm](E_velm-s03/call10.velm)

```velm
soru
  tek p, i, j, k, h, q, d, s, de, df, z;
  tek hup a[0:8,0:8], w[0:8,0:15], b[0:8];
  tek hup t[0:12], u[0:12], v[0:12], c[0:12], r[0:12];
  tek hup e[0:12], f[0:12];

  tek dov m(x); tek x;
  soru tek y;
    y := x - ((x % p) * p);
    kiv y < 0 dau y := y + p;
    m := y
  nelo;

  tek dov inv(x); tek x;
  soru tek y, g, n;
    y := 1; g := m(x); n := p - 2;
    rax n := n fub n > 0 pul
    soru
      kiv (n - ((n % 2) * 2)) = 1 dau y := m(y * g);
      g := m(g * g);
      n := n % 2
    nelo;
    inv := y
  nelo;

  dov mullin(x); tek x;
  soru tek y;
    rax y := 11 jeb -1 gom 0 pul
      t[y] := m(t[y-1] + (m(x) * t[y]));
    t[0] := m(m(x) * t[0])
  nelo;

  dov nl; sks(1, "\n");

  p := 32003;
  h := 12345;
  rax i := 1 jeb 1 gom 7 pul
  soru
    rax j := 1 jeb 1 gom 7 pul
    soru
      h := m((h * h) + ((7 * h) + 3));
      a[i,j] := h;
      w[i,j] := h
    nelo;
    b[i] := m((3 * (i * i)) + ((7 * i) + 1));
    w[i,7] := b[i];
    rax j := 1 jeb 1 gom 7 pul w[i,7+j] := 0;
    w[i,7+i] := 1
  nelo;

  rax k := 1 jeb 1 gom 7 pul
  soru
    q := inv(w[k,k]);
    rax i := k+1 jeb 1 gom 7 pul
    soru
      h := m(w[i,k] * q);
      rax j := k jeb 1 gom 14 pul
        w[i,j] := m(w[i,j] - (h * w[k,j]))
    nelo
  nelo;
  d := 1;
  rax k := 1 jeb 1 gom 7 pul
  soru
    r[k] := w[k,k];
    d := m(d * w[k,k])
  nelo;
  skn(1, d); nl;

  rax k := 6 jeb -1 gom 0 pul
  soru
    q := inv(w[k,k]);
    rax j := k jeb 1 gom 14 pul w[k,j] := m(w[k,j] * q);
    rax i := 1 jeb 1 gom k pul
    soru
      h := w[i,k];
      rax j := k jeb 1 gom 14 pul
        w[i,j] := m(w[i,j] - (h * w[k,j]))
    nelo
  nelo;
  rax i := 1 jeb 1 gom 7 pul skn(1, w[i,7]); nl;
  rax i := 1 jeb 1 gom 7 pul skn(1, w[1,7+i]); nl;

  d := 0; s := 0;
  rax i := 1 jeb 1 gom 7 pul
  rax j := 1 jeb 1 gom 7 pul
  soru
    h := 0;
    rax k := 1 jeb 1 gom 7 pul h := m(h + (a[i,k] * a[k,j]));
    s := m(s + h);
    kiv i = j dau d := m(d + h)
  nelo;
  skn(1, d); skn(1, s); nl;
  rax i := 1 jeb 1 gom 7 pul skn(1, r[i]); nl;

  rax i := 0 jeb 1 gom 12 pul t[i] := 0;
  t[0] := 1;
  mullin(0-3); mullin(7); mullin(0-12); mullin(4);
  rax i := 0 jeb 1 gom 12 pul soru u[i] := t[i]; t[i] := 0 nelo;
  t[0] := 9; t[1] := 5; t[2] := 1;
  mullin(0-3); mullin(0-12); mullin(0-2);
  rax i := 0 jeb 1 gom 12 pul v[i] := t[i];

  rax i := 0 jeb 1 gom 10 pul
    c[i] := m((29 * (i * (i * i))) + ((17 * i) + 5));
  rax k := 9 jeb -1 gom 3 pul
  soru
    h := c[k];
    rax j := 0 jeb 1 gom 5 pul
      c[(k-4)+j] := m(c[(k-4)+j] - (h * u[j]))
  nelo;
  rax i := 0 jeb 1 gom 4 pul skn(1, c[i]); nl;

  comment_free: 
  rax i := 0 jeb 1 gom 11 pul soru e[i+1] := v[i]; f[i+1] := u[i] nelo;
  e[0] := 1; f[0] := 1;
  de := 6; df := 5;
  rax z := 0 fub df > 0 pul
  soru
    q := inv(f[df]);
    rax k := de jeb -1 gom df-1 pul
    soru
      h := m(e[k] * q);
      rax j := 1 jeb 1 gom df+1 pul
        e[(k-df)+j] := m(e[(k-df)+j] - (h * f[j]))
    nelo;
    rax z := 0 fub e[de] = 0 pul de := de - 1;
    rax i := 0 jeb 1 gom 12 pul
    soru h := e[i]; e[i] := f[i]; f[i] := h nelo;
    h := de; de := df; df := h
  nelo;
  q := inv(e[de]);
  rax i := 1 jeb 1 gom de pul skn(1, m(e[i] * q)); nl;

  rax k := 0 jeb 1 gom 10 pul
  soru
    h := 0;
    rax i := 0 jeb 1 gom k+1 pul h := m(h + (u[i] * v[k-i]));
    skn(1, h)
  nelo;
  nl
nelo
```

Translator messages:

```
line 113: the character '_' is not part of the language
```


**Tool answered:**

```
The translator rejected the program:
line 113: the character '_' is not part of the language
```


## Tool call 11: ran, output not (yet) correct

**Quick review.** *What it is:* 160 lines, 5 procedures. *Main pitfalls:* printed 109 numbers, 37 of 37 right.

File: [call11.velm](E_velm-s03/call11.velm)

```velm
soru
  tek p, i, j, k, h, q, d, s, de, df, z;
  tek hup a[0:8,0:8], w[0:8,0:15], b[0:8];
  tek hup t[0:12], u[0:12], v[0:12], c[0:12], r[0:12];
  tek hup e[0:12], f[0:12];

  tek dov m(x); tek x;
  soru tek y;
    y := x - ((x % p) * p);
    kiv y < 0 dau y := y + p;
    m := y
  nelo;

  tek dov inv(x); tek x;
  soru tek y, g, n;
    y := 1; g := m(x); n := p - 2;
    rax n := n fub n > 0 pul
    soru
      kiv (n - ((n % 2) * 2)) = 1 dau y := m(y * g);
      g := m(g * g);
      n := n % 2
    nelo;
    inv := y
  nelo;

  dov mullin(x); tek x;
  soru tek y;
    rax y := 11 jeb -1 gom 0 pul
      t[y] := m(t[y-1] + (m(x) * t[y]));
    t[0] := m(m(x) * t[0])
  nelo;

  dov nl; sks(1, "\n");

  p := 32003;
  h := 12345;
  rax i := 1 jeb 1 gom 7 pul
  soru
    rax j := 1 jeb 1 gom 7 pul
    soru
      h := m((h * h) + ((7 * h) + 3));
      a[i,j] := h;
      w[i,j] := h
    nelo;
    b[i] := m((3 * (i * i)) + ((7 * i) + 1));
    w[i,7] := b[i];
    rax j := 1 jeb 1 gom 7 pul w[i,7+j] := 0;
    w[i,7+i] := 1
  nelo;

  rax k := 1 jeb 1 gom 7 pul
  soru
    q := inv(w[k,k]);
    rax i := k+1 jeb 1 gom 7 pul
    soru
      h := m(w[i,k] * q);
      rax j := k jeb 1 gom 14 pul
        w[i,j] := m(w[i,j] - (h * w[k,j]))
    nelo
  nelo;
  d := 1;
  rax k := 1 jeb 1 gom 7 pul
  soru
    r[k] := w[k,k];
    d := m(d * w[k,k])
  nelo;
  skn(1, d); nl;

  rax k := 6 jeb -1 gom 0 pul
  soru
    q := inv(w[k,k]);
    rax j := k jeb 1 gom 14 pul w[k,j] := m(w[k,j] * q);
    rax i := 1 jeb 1 gom k pul
    soru
      h := w[i,k];
      rax j := k jeb 1 gom 14 pul
        w[i,j] := m(w[i,j] - (h * w[k,j]))
    nelo
  nelo;
  rax i := 1 jeb 1 gom 7 pul skn(1, w[i,7]); nl;
  rax i := 1 jeb 1 gom 7 pul skn(1, w[1,7+i]); nl;

  d := 0; s := 0;
  rax i := 1 jeb 1 gom 7 pul
  rax j := 1 jeb 1 gom 7 pul
  soru
    h := 0;
    rax k := 1 jeb 1 gom 7 pul h := m(h + (a[i,k] * a[k,j]));
    s := m(s + h);
    kiv i = j dau d := m(d + h)
  nelo;
  skn(1, d); skn(1, s); nl;
  rax i := 1 jeb 1 gom 7 pul skn(1, r[i]); nl;

  rax i := 0 jeb 1 gom 12 pul t[i] := 0;
  t[0] := 1;
  mullin(0-3); mullin(7); mullin(0-12); mullin(4);
  rax i := 0 jeb 1 gom 12 pul soru u[i] := t[i]; t[i] := 0 nelo;
  t[0] := 9; t[1] := 5; t[2] := 1;
  mullin(0-3); mullin(0-12); mullin(0-2);
  rax i := 0 jeb 1 gom 12 pul v[i] := t[i];

  rax i := 0 jeb 1 gom 10 pul
    c[i] := m((29 * (i * (i * i))) + ((17 * i) + 5));
  rax k := 9 jeb -1 gom 3 pul
  soru
    h := c[k];
    rax j := 0 jeb 1 gom 5 pul
      c[(k-4)+j] := m(c[(k-4)+j] - (h * u[j]))
  nelo;
  rax i := 0 jeb 1 gom 4 pul skn(1, c[i]); nl;

  rax i := 0 jeb 1 gom 11 pul soru e[i+1] := v[i]; f[i+1] := u[i] nelo;
  e[0] := 1; f[0] := 1;
  de := 6; df := 5;
  rax z := 0 fub df > 0 pul
  soru
    q := inv(f[df]);
    rax k := de jeb -1 gom df-1 pul
    soru
      h := m(e[k] * q);
      rax j := 1 jeb 1 gom df+1 pul
        e[(k-df)+j] := m(e[(k-df)+j] - (h * f[j]))
    nelo;
    rax z := 0 fub e[de] = 0 pul de := de - 1;
    rax i := 0 jeb 1 gom 12 pul
    soru h := e[i]; e[i] := f[i]; f[i] := h nelo;
    h := de; de := df; df := h
  nelo;
  q := inv(e[de]);
  rax i := 1 jeb 1 gom de pul skn(1, m(e[i] * q)); nl;

  rax k := 0 jeb 1 gom 10 pul
  soru
    h := 0;
    rax i := 0 jeb 1 gom k+1 pul h := m(h + (u[i] * v[k-i]));
    skn(1, h)
  nelo;
  nl;

  sks(1, "CHECKS\n");
  rax i := 1 jeb 1 gom 7 pul
  soru
    h := 0; d := 0;
    rax j := 1 jeb 1 gom 7 pul
    soru h := m(h + (a[i,j] * w[j,7])); d := m(d + (w[1,7+j] * a[j,i])) nelo;
    skn(1, h); skn(1, b[i]); skn(1, d); nl
  nelo;
  rax i := 1 jeb 1 gom 7 pul soru rax j := 1 jeb 1 gom 7 pul skn(1, a[i,j]); nl nelo;
  rax z := 3, 32003-7, 12, 32003-4 pul
  soru
    h := 0; d := 0; s := 0;
    rax i := 9 jeb -1 gom -1 pul h := m(m(h * z) + m((29 * (i * (i * i))) + ((17 * i) + 5)));
    rax i := 3 jeb -1 gom -1 pul d := m((d * z) + c[i]);
    rax i := 4 jeb -1 gom -1 pul s := m((s * z) + u[i]);
    skn(1, h); skn(1, d); skn(1, s); nl
  nelo;
  rax i := 0 jeb 1 gom 6 pul skn(1, v[i]); nl
nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer p , i , j , k , h , q , d , s , de , df , z ;
integer array a [ 0 : 7 , 0 : 7 ] , w [ 0 : 7 , 0 : 14 ] , b [ 0 : 7 ] ;
integer array t [ 0 : 11 ] , u [ 0 : 11 ] , v [ 0 : 11 ] , c [ 0 : 11 ] , r [ 0 : 11 ] ;
integer array e [ 0 : 11 ] , f [ 0 : 11 ] ;

integer procedure m ( x ) ; value x ; integer x ;
begin integer y ;
y := x - ( ( x % p ) * p ) ;
if y < 0 then y := y + p ;
m := y
end ;

integer procedure inv ( x ) ; value x ; integer x ;
begin integer y , g , n ;
y := 1 ; g := m ( x ) ; n := p - 2 ;
for n := n while n > 0 do
begin
if ( n - ( ( n % 2 ) * 2 ) ) = 1 then y := m ( y * g ) ;
g := m ( g * g ) ;
n := n % 2
end ;
inv := y
end ;

procedure mullin ( x ) ; value x ; integer x ;
begin integer y ;
begin if 11 > 0 then for y := 11 , y + ( - 1 ) while y > 0 do
t [ y ] := m ( t [ y - 1 ] + ( m ( x ) * t [ y ] ) ) end ;
t [ 0 ] := m ( m ( x ) * t [ 0 ] )
end ;

procedure nl ; outstring ( 1 , "\n" ) ;

p := 32003 ;
h := 12345 ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do
begin
h := m ( ( h * h ) + ( ( 7 * h ) + 3 ) ) ;
a [ i , j ] := h ;
w [ i , j ] := h
end end ;
b [ i ] := m ( ( 3 * ( i * i ) ) + ( ( 7 * i ) + 1 ) ) ;
w [ i , 7 ] := b [ i ] ;
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do w [ i , 7 + j ] := 0 end ;
w [ i , 7 + i ] := 1
end end ;

begin if 1 < 7 then for k := 1 , k + 1 while k < 7 do
begin
q := inv ( w [ k , k ] ) ;
begin Boolean qxp1x0 ; Boolean procedure qxc1x0 ( c ) ; Boolean c ; begin qxp1x0 := false ; qxc1x0 := c end ; qxp1x0 := true ; for i := ( if qxp1x0 then k + 1 else i + 1 ) while qxc1x0 ( i < 7 ) do
begin
h := m ( w [ i , k ] * q ) ;
begin if k < 14 then for j := k , j + 1 while j < 14 do
w [ i , j ] := m ( w [ i , j ] - ( h * w [ k , j ] ) ) end
end end
end end ;
d := 1 ;
begin if 1 < 7 then for k := 1 , k + 1 while k < 7 do
begin
r [ k ] := w [ k , k ] ;
d := m ( d * w [ k , k ] )
end end ;
outinteger ( 1 , d ) ; nl ;

begin if 6 > 0 then for k := 6 , k + ( - 1 ) while k > 0 do
begin
q := inv ( w [ k , k ] ) ;
begin if k < 14 then for j := k , j + 1 while j < 14 do w [ k , j ] := m ( w [ k , j ] * q ) end ;
begin if 1 < k then for i := 1 , i + 1 while i < k do
begin
h := w [ i , k ] ;
begin if k < 14 then for j := k , j + 1 while j < 14 do
w [ i , j ] := m ( w [ i , j ] - ( h * w [ k , j ] ) ) end
end end
end end ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do outinteger ( 1 , w [ i , 7 ] ) end ; nl ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do outinteger ( 1 , w [ 1 , 7 + i ] ) end ; nl ;

d := 0 ; s := 0 ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do
begin
h := 0 ;
begin if 1 < 7 then for k := 1 , k + 1 while k < 7 do h := m ( h + ( a [ i , k ] * a [ k , j ] ) ) end ;
s := m ( s + h ) ;
if i = j then d := m ( d + h )
end end end ;
outinteger ( 1 , d ) ; outinteger ( 1 , s ) ; nl ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do outinteger ( 1 , r [ i ] ) end ; nl ;

begin if 0 < 12 then for i := 0 , i + 1 while i < 12 do t [ i ] := 0 end ;
t [ 0 ] := 1 ;
mullin ( 0 - 3 ) ; mullin ( 7 ) ; mullin ( 0 - 12 ) ; mullin ( 4 ) ;
begin if 0 < 12 then for i := 0 , i + 1 while i < 12 do begin u [ i ] := t [ i ] ; t [ i ] := 0 end end ;
t [ 0 ] := 9 ; t [ 1 ] := 5 ; t [ 2 ] := 1 ;
mullin ( 0 - 3 ) ; mullin ( 0 - 12 ) ; mullin ( 0 - 2 ) ;
begin if 0 < 12 then for i := 0 , i + 1 while i < 12 do v [ i ] := t [ i ] end ;

begin if 0 < 10 then for i := 0 , i + 1 while i < 10 do
c [ i ] := m ( ( 29 * ( i * ( i * i ) ) ) + ( ( 17 * i ) + 5 ) ) end ;
begin if 9 > 3 then for k := 9 , k + ( - 1 ) while k > 3 do
begin
h := c [ k ] ;
begin if 0 < 5 then for j := 0 , j + 1 while j < 5 do
c [ ( k - 4 ) + j ] := m ( c [ ( k - 4 ) + j ] - ( h * u [ j ] ) ) end
end end ;
begin if 0 < 4 then for i := 0 , i + 1 while i < 4 do outinteger ( 1 , c [ i ] ) end ; nl ;

begin if 0 < 11 then for i := 0 , i + 1 while i < 11 do begin e [ i + 1 ] := v [ i ] ; f [ i + 1 ] := u [ i ] end end ;
e [ 0 ] := 1 ; f [ 0 ] := 1 ;
de := 6 ; df := 5 ;
for z := 0 while df > 0 do
begin
q := inv ( f [ df ] ) ;
begin if de > ( df - 1 ) then for k := de , k + ( - 1 ) while k > ( df - 1 ) do
begin
h := m ( e [ k ] * q ) ;
begin if 1 < ( df + 1 ) then for j := 1 , j + 1 while j < ( df + 1 ) do
e [ ( k - df ) + j ] := m ( e [ ( k - df ) + j ] - ( h * f [ j ] ) ) end
end end ;
for z := 0 while e [ de ] = 0 do de := de - 1 ;
begin if 0 < 12 then for i := 0 , i + 1 while i < 12 do
begin h := e [ i ] ; e [ i ] := f [ i ] ; f [ i ] := h end end ;
h := de ; de := df ; df := h
end ;
q := inv ( e [ de ] ) ;
begin if 1 < de then for i := 1 , i + 1 while i < de do outinteger ( 1 , m ( e [ i ] * q ) ) end ; nl ;

begin if 0 < 10 then for k := 0 , k + 1 while k < 10 do
begin
h := 0 ;
begin if 0 < ( k + 1 ) then for i := 0 , i + 1 while i < ( k + 1 ) do h := m ( h + ( u [ i ] * v [ k - i ] ) ) end ;
outinteger ( 1 , h )
end end ;
nl ;

outstring ( 1 , "CHECKS\n" ) ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin
h := 0 ; d := 0 ;
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do
begin h := m ( h + ( a [ i , j ] * w [ j , 7 ] ) ) ; d := m ( d + ( w [ 1 , 7 + j ] * a [ j , i ] ) ) end end ;
outinteger ( 1 , h ) ; outinteger ( 1 , b [ i ] ) ; outinteger ( 1 , d ) ; nl
end end ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do begin begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do outinteger ( 1 , a [ i , j ] ) end ; nl end end ;
for z := 3 , 32003 - 7 , 12 , 32003 - 4 do
begin
h := 0 ; d := 0 ; s := 0 ;
begin if 9 > ( - 1 ) then for i := 9 , i + ( - 1 ) while i > ( - 1 ) do h := m ( m ( h * z ) + m ( ( 29 * ( i * ( i * i ) ) ) + ( ( 17 * i ) + 5 ) ) ) end ;
begin if 3 > ( - 1 ) then for i := 3 , i + ( - 1 ) while i > ( - 1 ) do d := m ( ( d * z ) + c [ i ] ) end ;
begin if 4 > ( - 1 ) then for i := 4 , i + ( - 1 ) while i > ( - 1 ) do s := m ( ( s * z ) + u [ i ] ) end ;
outinteger ( 1 , h ) ; outinteger ( 1 , d ) ; outinteger ( 1 , s ) ; nl
end ;
begin if 0 < 6 then for i := 0 , i + 1 while i < 6 do outinteger ( 1 , v [ i ] ) end ; nl
end
```

</details>

Program output:

```
26900 
27141 17936 28075 8942 23418 31100 
18962 10874 15853 31490 6811 3072 
10032 567 
23151 20438 18796 25190 28821 9121 
22200 28370 9775 30471 
36 31988 
18879 27403 5657 30364 7958 2120 1333 31940 31987 1 
CHECKS
11 11 1 
27 27 0 
49 49 0 
77 77 0 
111 111 0 
151 151 0 
23151 16605 8406 25054 11440 29410 
16874 23297 14399 20554 11182 15674 
957 26467 13679 25250 15472 12642 
21673 2597 9958 22173 7042 2408 
22780 31206 21576 31161 31010 19011 
13310 16659 12872 2951 24245 30627 
25909 25909 0 
27986 27986 0 
19028 19028 0 
3153 3153 0 
31355 234 105 31993 31991 1
```


**Tool answered:**

```
The program compiled and ran.
Standard output:
26900 
27141 17936 28075 8942 23418 31100 
18962 10874 15853 31490 6811 3072 
10032 567 
23151 20438 18796 25190 28821 9121 
22200 28370 9775 30471 
36 31988 
18879 27403 5657 30364 7958 2120 1333 31940 31987 1 
CHECKS
11 11 1 
27 27 0 
49 49 0 
77 77 0 
111 111 0 
151 151 0 
23151 16605 8406 25054 11440 29410 
16874 23297 14399 20554 11182 15674 
957 26467 13679 25250 15472 12642 
21673 2597 9958 22173 7042 2408 
22780 31206 21576 31161 31010 19011 
13310 16659 12872 2951 24245 30627 
25909 25909 0 
27986 27986 0 
19028 19028 0 
3153 3153 0 
31355 234 105 31993 31991 1
```


## Final answer: correct

**Quick review.** *What it is:* 141 lines, 5 procedures. *Main pitfalls:* none found by the automatic checks.

File: [final.velm](E_velm-s03/final.velm)

```velm
soru
  tek p, i, j, k, h, q, d, s, de, df, z;
  tek hup a[0:8,0:8], w[0:8,0:15], b[0:8];
  tek hup t[0:12], u[0:12], v[0:12], c[0:12], r[0:12];
  tek hup e[0:12], f[0:12];

  tek dov m(x); tek x;
  soru tek y;
    y := x - ((x % p) * p);
    kiv y < 0 dau y := y + p;
    m := y
  nelo;

  tek dov inv(x); tek x;
  soru tek y, g, n;
    y := 1; g := m(x); n := p - 2;
    rax n := n fub n > 0 pul
    soru
      kiv (n - ((n % 2) * 2)) = 1 dau y := m(y * g);
      g := m(g * g);
      n := n % 2
    nelo;
    inv := y
  nelo;

  dov mullin(x); tek x;
  soru tek y;
    rax y := 11 jeb -1 gom 0 pul
      t[y] := m(t[y-1] + (m(x) * t[y]));
    t[0] := m(m(x) * t[0])
  nelo;

  dov nl; sks(1, "\n");

  p := 32003;
  h := 12345;
  rax i := 1 jeb 1 gom 7 pul
  soru
    rax j := 1 jeb 1 gom 7 pul
    soru
      h := m((h * h) + ((7 * h) + 3));
      a[i,j] := h;
      w[i,j] := h
    nelo;
    b[i] := m((3 * (i * i)) + ((7 * i) + 1));
    w[i,7] := b[i];
    rax j := 1 jeb 1 gom 7 pul w[i,7+j] := 0;
    w[i,7+i] := 1
  nelo;

  rax k := 1 jeb 1 gom 7 pul
  soru
    q := inv(w[k,k]);
    rax i := k+1 jeb 1 gom 7 pul
    soru
      h := m(w[i,k] * q);
      rax j := k jeb 1 gom 14 pul
        w[i,j] := m(w[i,j] - (h * w[k,j]))
    nelo
  nelo;
  d := 1;
  rax k := 1 jeb 1 gom 7 pul
  soru
    r[k] := w[k,k];
    d := m(d * w[k,k])
  nelo;
  skn(1, d); nl;

  rax k := 6 jeb -1 gom 0 pul
  soru
    q := inv(w[k,k]);
    rax j := k jeb 1 gom 14 pul w[k,j] := m(w[k,j] * q);
    rax i := 1 jeb 1 gom k pul
    soru
      h := w[i,k];
      rax j := k jeb 1 gom 14 pul
        w[i,j] := m(w[i,j] - (h * w[k,j]))
    nelo
  nelo;
  rax i := 1 jeb 1 gom 7 pul skn(1, w[i,7]); nl;
  rax i := 1 jeb 1 gom 7 pul skn(1, w[1,7+i]); nl;

  d := 0; s := 0;
  rax i := 1 jeb 1 gom 7 pul
  rax j := 1 jeb 1 gom 7 pul
  soru
    h := 0;
    rax k := 1 jeb 1 gom 7 pul h := m(h + (a[i,k] * a[k,j]));
    s := m(s + h);
    kiv i = j dau d := m(d + h)
  nelo;
  skn(1, d); skn(1, s); nl;
  rax i := 1 jeb 1 gom 7 pul skn(1, r[i]); nl;

  rax i := 0 jeb 1 gom 12 pul t[i] := 0;
  t[0] := 1;
  mullin(0-3); mullin(7); mullin(0-12); mullin(4);
  rax i := 0 jeb 1 gom 12 pul soru u[i] := t[i]; t[i] := 0 nelo;
  t[0] := 9; t[1] := 5; t[2] := 1;
  mullin(0-3); mullin(0-12); mullin(0-2);
  rax i := 0 jeb 1 gom 12 pul v[i] := t[i];

  rax i := 0 jeb 1 gom 10 pul
    c[i] := m((29 * (i * (i * i))) + ((17 * i) + 5));
  rax k := 9 jeb -1 gom 3 pul
  soru
    h := c[k];
    rax j := 0 jeb 1 gom 5 pul
      c[(k-4)+j] := m(c[(k-4)+j] - (h * u[j]))
  nelo;
  rax i := 0 jeb 1 gom 4 pul skn(1, c[i]); nl;

  rax i := 0 jeb 1 gom 11 pul soru e[i+1] := v[i]; f[i+1] := u[i] nelo;
  e[0] := 1; f[0] := 1;
  de := 6; df := 5;
  rax z := 0 fub df > 0 pul
  soru
    q := inv(f[df]);
    rax k := de jeb -1 gom df-1 pul
    soru
      h := m(e[k] * q);
      rax j := 1 jeb 1 gom df+1 pul
        e[(k-df)+j] := m(e[(k-df)+j] - (h * f[j]))
    nelo;
    rax z := 0 fub e[de] = 0 pul de := de - 1;
    rax i := 0 jeb 1 gom 12 pul
    soru h := e[i]; e[i] := f[i]; f[i] := h nelo;
    h := de; de := df; df := h
  nelo;
  q := inv(e[de]);
  rax i := 1 jeb 1 gom de pul skn(1, m(e[i] * q)); nl;

  rax k := 0 jeb 1 gom 10 pul
  soru
    h := 0;
    rax i := 0 jeb 1 gom k+1 pul h := m(h + (u[i] * v[k-i]));
    skn(1, h)
  nelo;
  nl
nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer p , i , j , k , h , q , d , s , de , df , z ;
integer array a [ 0 : 7 , 0 : 7 ] , w [ 0 : 7 , 0 : 14 ] , b [ 0 : 7 ] ;
integer array t [ 0 : 11 ] , u [ 0 : 11 ] , v [ 0 : 11 ] , c [ 0 : 11 ] , r [ 0 : 11 ] ;
integer array e [ 0 : 11 ] , f [ 0 : 11 ] ;

integer procedure m ( x ) ; value x ; integer x ;
begin integer y ;
y := x - ( ( x % p ) * p ) ;
if y < 0 then y := y + p ;
m := y
end ;

integer procedure inv ( x ) ; value x ; integer x ;
begin integer y , g , n ;
y := 1 ; g := m ( x ) ; n := p - 2 ;
for n := n while n > 0 do
begin
if ( n - ( ( n % 2 ) * 2 ) ) = 1 then y := m ( y * g ) ;
g := m ( g * g ) ;
n := n % 2
end ;
inv := y
end ;

procedure mullin ( x ) ; value x ; integer x ;
begin integer y ;
begin if 11 > 0 then for y := 11 , y + ( - 1 ) while y > 0 do
t [ y ] := m ( t [ y - 1 ] + ( m ( x ) * t [ y ] ) ) end ;
t [ 0 ] := m ( m ( x ) * t [ 0 ] )
end ;

procedure nl ; outstring ( 1 , "\n" ) ;

p := 32003 ;
h := 12345 ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do
begin
h := m ( ( h * h ) + ( ( 7 * h ) + 3 ) ) ;
a [ i , j ] := h ;
w [ i , j ] := h
end end ;
b [ i ] := m ( ( 3 * ( i * i ) ) + ( ( 7 * i ) + 1 ) ) ;
w [ i , 7 ] := b [ i ] ;
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do w [ i , 7 + j ] := 0 end ;
w [ i , 7 + i ] := 1
end end ;

begin if 1 < 7 then for k := 1 , k + 1 while k < 7 do
begin
q := inv ( w [ k , k ] ) ;
begin Boolean qxp1x0 ; Boolean procedure qxc1x0 ( c ) ; Boolean c ; begin qxp1x0 := false ; qxc1x0 := c end ; qxp1x0 := true ; for i := ( if qxp1x0 then k + 1 else i + 1 ) while qxc1x0 ( i < 7 ) do
begin
h := m ( w [ i , k ] * q ) ;
begin if k < 14 then for j := k , j + 1 while j < 14 do
w [ i , j ] := m ( w [ i , j ] - ( h * w [ k , j ] ) ) end
end end
end end ;
d := 1 ;
begin if 1 < 7 then for k := 1 , k + 1 while k < 7 do
begin
r [ k ] := w [ k , k ] ;
d := m ( d * w [ k , k ] )
end end ;
outinteger ( 1 , d ) ; nl ;

begin if 6 > 0 then for k := 6 , k + ( - 1 ) while k > 0 do
begin
q := inv ( w [ k , k ] ) ;
begin if k < 14 then for j := k , j + 1 while j < 14 do w [ k , j ] := m ( w [ k , j ] * q ) end ;
begin if 1 < k then for i := 1 , i + 1 while i < k do
begin
h := w [ i , k ] ;
begin if k < 14 then for j := k , j + 1 while j < 14 do
w [ i , j ] := m ( w [ i , j ] - ( h * w [ k , j ] ) ) end
end end
end end ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do outinteger ( 1 , w [ i , 7 ] ) end ; nl ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do outinteger ( 1 , w [ 1 , 7 + i ] ) end ; nl ;

d := 0 ; s := 0 ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do
begin
h := 0 ;
begin if 1 < 7 then for k := 1 , k + 1 while k < 7 do h := m ( h + ( a [ i , k ] * a [ k , j ] ) ) end ;
s := m ( s + h ) ;
if i = j then d := m ( d + h )
end end end ;
outinteger ( 1 , d ) ; outinteger ( 1 , s ) ; nl ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do outinteger ( 1 , r [ i ] ) end ; nl ;

begin if 0 < 12 then for i := 0 , i + 1 while i < 12 do t [ i ] := 0 end ;
t [ 0 ] := 1 ;
mullin ( 0 - 3 ) ; mullin ( 7 ) ; mullin ( 0 - 12 ) ; mullin ( 4 ) ;
begin if 0 < 12 then for i := 0 , i + 1 while i < 12 do begin u [ i ] := t [ i ] ; t [ i ] := 0 end end ;
t [ 0 ] := 9 ; t [ 1 ] := 5 ; t [ 2 ] := 1 ;
mullin ( 0 - 3 ) ; mullin ( 0 - 12 ) ; mullin ( 0 - 2 ) ;
begin if 0 < 12 then for i := 0 , i + 1 while i < 12 do v [ i ] := t [ i ] end ;

begin if 0 < 10 then for i := 0 , i + 1 while i < 10 do
c [ i ] := m ( ( 29 * ( i * ( i * i ) ) ) + ( ( 17 * i ) + 5 ) ) end ;
begin if 9 > 3 then for k := 9 , k + ( - 1 ) while k > 3 do
begin
h := c [ k ] ;
begin if 0 < 5 then for j := 0 , j + 1 while j < 5 do
c [ ( k - 4 ) + j ] := m ( c [ ( k - 4 ) + j ] - ( h * u [ j ] ) ) end
end end ;
begin if 0 < 4 then for i := 0 , i + 1 while i < 4 do outinteger ( 1 , c [ i ] ) end ; nl ;

begin if 0 < 11 then for i := 0 , i + 1 while i < 11 do begin e [ i + 1 ] := v [ i ] ; f [ i + 1 ] := u [ i ] end end ;
e [ 0 ] := 1 ; f [ 0 ] := 1 ;
de := 6 ; df := 5 ;
for z := 0 while df > 0 do
begin
q := inv ( f [ df ] ) ;
begin if de > ( df - 1 ) then for k := de , k + ( - 1 ) while k > ( df - 1 ) do
begin
h := m ( e [ k ] * q ) ;
begin if 1 < ( df + 1 ) then for j := 1 , j + 1 while j < ( df + 1 ) do
e [ ( k - df ) + j ] := m ( e [ ( k - df ) + j ] - ( h * f [ j ] ) ) end
end end ;
for z := 0 while e [ de ] = 0 do de := de - 1 ;
begin if 0 < 12 then for i := 0 , i + 1 while i < 12 do
begin h := e [ i ] ; e [ i ] := f [ i ] ; f [ i ] := h end end ;
h := de ; de := df ; df := h
end ;
q := inv ( e [ de ] ) ;
begin if 1 < de then for i := 1 , i + 1 while i < de do outinteger ( 1 , m ( e [ i ] * q ) ) end ; nl ;

begin if 0 < 10 then for k := 0 , k + 1 while k < 10 do
begin
h := 0 ;
begin if 0 < ( k + 1 ) then for i := 0 , i + 1 while i < ( k + 1 ) do h := m ( h + ( u [ i ] * v [ k - i ] ) ) end ;
outinteger ( 1 , h )
end end ;
nl
end
```

</details>

Program output:

```
26900 
27141 17936 28075 8942 23418 31100 
18962 10874 15853 31490 6811 3072 
10032 567 
23151 20438 18796 25190 28821 9121 
22200 28370 9775 30471 
36 31988 
18879 27403 5657 30364 7958 2120 1333 31940 31987 1
```


<details><summary>The model's whole final reply</summary>

````markdown
The final program compiles and runs. I tested it with check code appended, and these checks passed:

- **Linear system:** A·x reproduces b.
- **Inverse:** the computed first row times A gives (1, 0, 0, 0, 0, 0).
- **Remainder:** it agrees with P at all four roots of U.
- **GCD:** it is x² − 15x + 36, as expected from the shared factors (x − 3)(x − 12).

I removed the check code for the version below and haven't run it again since. det(A), the diagonal of U and the two sums for C had no separate check, though the first two come from the same elimination as the solution.

Your message didn't include the language report, so I worked out what the keywords mean from small test programs. They also showed three differences from ALGOL 60:

- Operators group from right to left with no precedence.
- Loop limits and upper array bounds are exclusive.
- Parameters are passed by value unless marked `vok`.

```velm
soru
  tek p, i, j, k, h, q, d, s, de, df, z;
  tek hup a[0:8,0:8], w[0:8,0:15], b[0:8];
  tek hup t[0:12], u[0:12], v[0:12], c[0:12], r[0:12];
  tek hup e[0:12], f[0:12];

  tek dov m(x); tek x;
  soru tek y;
    y := x - ((x % p) * p);
    kiv y < 0 dau y := y + p;
    m := y
  nelo;

  tek dov inv(x); tek x;
  soru tek y, g, n;
    y := 1; g := m(x); n := p - 2;
    rax n := n fub n > 0 pul
    soru
      kiv (n - ((n % 2) * 2)) = 1 dau y := m(y * g);
      g := m(g * g);
      n := n % 2
    nelo;
    inv := y
  nelo;

  dov mullin(x); tek x;
  soru tek y;
    rax y := 11 jeb -1 gom 0 pul
      t[y] := m(t[y-1] + (m(x) * t[y]));
    t[0] := m(m(x) * t[0])
  nelo;

  dov nl; sks(1, "\n");

  p := 32003;
  h := 12345;
  rax i := 1 jeb 1 gom 7 pul
  soru
    rax j := 1 jeb 1 gom 7 pul
    soru
      h := m((h * h) + ((7 * h) + 3));
      a[i,j] := h;
      w[i,j] := h
    nelo;
    b[i] := m((3 * (i * i)) + ((7 * i) + 1));
    w[i,7] := b[i];
    rax j := 1 jeb 1 gom 7 pul w[i,7+j] := 0;
    w[i,7+i] := 1
  nelo;

  rax k := 1 jeb 1 gom 7 pul
  soru
    q := inv(w[k,k]);
    rax i := k+1 jeb 1 gom 7 pul
    soru
      h := m(w[i,k] * q);
      rax j := k jeb 1 gom 14 pul
        w[i,j] := m(w[i,j] - (h * w[k,j]))
    nelo
  nelo;
  d := 1;
  rax k := 1 jeb 1 gom 7 pul
  soru
    r[k] := w[k,k];
    d := m(d * w[k,k])
  nelo;
  skn(1, d); nl;

  rax k := 6 jeb -1 gom 0 pul
  soru
    q := inv(w[k,k]);
    rax j := k jeb 1 gom 14 pul w[k,j] := m(w[k,j] * q);
    rax i := 1 jeb 1 gom k pul
    soru
      h := w[i,k];
      rax j := k jeb 1 gom 14 pul
        w[i,j] := m(w[i,j] - (h * w[k,j]))
    nelo
  nelo;
  rax i := 1 jeb 1 gom 7 pul skn(1, w[i,7]); nl;
  rax i := 1 jeb 1 gom 7 pul skn(1, w[1,7+i]); nl;

  d := 0; s := 0;
  rax i := 1 jeb 1 gom 7 pul
  rax j := 1 jeb 1 gom 7 pul
  soru
    h := 0;
    rax k := 1 jeb 1 gom 7 pul h := m(h + (a[i,k] * a[k,j]));
    s := m(s + h);
    kiv i = j dau d := m(d + h)
  nelo;
  skn(1, d); skn(1, s); nl;
  rax i := 1 jeb 1 gom 7 pul skn(1, r[i]); nl;

  rax i := 0 jeb 1 gom 12 pul t[i] := 0;
  t[0] := 1;
  mullin(0-3); mullin(7); mullin(0-12); mullin(4);
  rax i := 0 jeb 1 gom 12 pul soru u[i] := t[i]; t[i] := 0 nelo;
  t[0] := 9; t[1] := 5; t[2] := 1;
  mullin(0-3); mullin(0-12); mullin(0-2);
  rax i := 0 jeb 1 gom 12 pul v[i] := t[i];

  rax i := 0 jeb 1 gom 10 pul
    c[i] := m((29 * (i * (i * i))) + ((17 * i) + 5));
  rax k := 9 jeb -1 gom 3 pul
  soru
    h := c[k];
    rax j := 0 jeb 1 gom 5 pul
      c[(k-4)+j] := m(c[(k-4)+j] - (h * u[j]))
  nelo;
  rax i := 0 jeb 1 gom 4 pul skn(1, c[i]); nl;

  rax i := 0 jeb 1 gom 11 pul soru e[i+1] := v[i]; f[i+1] := u[i] nelo;
  e[0] := 1; f[0] := 1;
  de := 6; df := 5;
  rax z := 0 fub df > 0 pul
  soru
    q := inv(f[df]);
    rax k := de jeb -1 gom df-1 pul
    soru
      h := m(e[k] * q);
      rax j := 1 jeb 1 gom df+1 pul
        e[(k-df)+j] := m(e[(k-df)+j] - (h * f[j]))
    nelo;
    rax z := 0 fub e[de] = 0 pul de := de - 1;
    rax i := 0 jeb 1 gom 12 pul
    soru h := e[i]; e[i] := f[i]; f[i] := h nelo;
    h := de; de := df; df := h
  nelo;
  q := inv(e[de]);
  rax i := 1 jeb 1 gom de pul skn(1, m(e[i] * q)); nl;

  rax k := 0 jeb 1 gom 10 pul
  soru
    h := 0;
    rax i := 0 jeb 1 gom k+1 pul h := m(h + (u[i] * v[k-i]));
    skn(1, h)
  nelo;
  nl
nelo
```
````

</details>
