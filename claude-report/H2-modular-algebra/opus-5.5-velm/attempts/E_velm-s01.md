# H2 Modular algebra · Opus 5.5 · E_velm · sample 1

[Back to the cell](../README.md) · [Exact prompt](../prompts/E_velm.txt) · [Reasoning summary](E_velm-s01.reasoning.md) · [Program files](E_velm-s01/)

**Result:** correct · time 107 s · 13,033 output tokens · 10 tool calls

Condition E-Velm: the Velm notes + the tool, no report. Batch `hard`.

## The conversation

The first message is the prompt (linked above). Every program the model sent to the tool is shown with a quick review, followed by what the tool answered (exactly what the model saw).

## Tool call 1: rejected by the translator

**Quick review.** *What it is:* 7 lines, 0 procedures; no loop, procedure or jump: it can only print fixed numbers. *Main pitfalls:* 2 MARST errors; type or kind mismatch between actual and formal parameter, or in an assignment (`prog.alg:4: error: type of identifier 'i' in left part of assignment statement incompatible with type of assig`).

File: [call01.velm](E_velm-s01/call01.velm)

```velm
soru
 cay i;
 i := 7;
 skn(1, i);
 sks(1, "hi\n")
nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
Boolean i ;
i := 7 ;
outinteger ( 1 , i ) ;
outstring ( 1 , "hi\n" )
end
```

</details>

MARST messages:

```
prog.alg:4: error: type of identifier 'i' in left part of assignment statement incompatible with type of assigned expression
prog.alg:4: error: type of expression passed as actual parameter conflicts with type of formal parameter 'int' as specified in declaration of procedure 'outinteger' beginning at line 0
prog.alg:6: error: 2 errors detected on the second pass; translation terminated
```


**Tool answered:**

```
The translator rejected the program:
prog.velm:4: error: type of identifier 'i' in left part of assignment statement incompatible with type of assigned expression
prog.velm:4: error: type of expression passed as actual parameter conflicts with type of formal parameter 'int' as specified in declaration of procedure 'skn' beginning at line 0
prog.velm:6: error: 2 errors detected on the second pass; translation terminated
```


## Tool call 2: rejected by the translator

**Quick review.** *What it is:* 7 lines. *Main pitfalls:* rejected by the Velm translator: `line 2: '[' or ',' expected, found ';'`.

File: [call02.velm](E_velm-s01/call02.velm)

```velm
soru
 tek i; wob j; cay k; hup l;
 i := 7; j := 7; k := 7; l := 7;
 kiv 1 < 2 dau sks(1, "then\n") mez sks(1, "else\n");
 rax i := 1 pul 1 jeb 3 gom skn(1, i)
nelo
```

Translator messages:

```
line 2: '[' or ',' expected, found ';'
```


**Tool answered:**

```
The translator rejected the program:
line 2: '[' or ',' expected, found ';'
```


## Tool call 3: rejected by the translator

**Quick review.** *What it is:* 9 lines. *Main pitfalls:* rejected by the Velm translator: `line 5: a statement expected, found '1'`.

File: [call03.velm](E_velm-s01/call03.velm)

```velm
soru
 wob i;
 i := 7;
 kiv 1 < 2 dau sks(1, "then\n") mez sks(1, "else\n");
 rax i := 1 pul 1 jeb 3 gom skn(1, i);
 skn(1, 7 % 2); skn(1, (0-7) % 2); skn(1, 2+3*4); skn(1, 10-3-2);
 skn(1, 2^3)
nelo
```

Translator messages:

```
line 5: a statement expected, found '1'
```


**Tool answered:**

```
The translator rejected the program:
line 5: a statement expected, found '1'
```


## Tool call 4: rejected by the translator

**Quick review.** *What it is:* 7 lines. *Main pitfalls:* rejected by the Velm translator: `line 2: '[' or ',' expected, found ';'`.

File: [call04.velm](E_velm-s01/call04.velm)

```velm
soru
 hup i;
 i := 7;
 skn(1, i);
 skr(1, i/2)
nelo
```

Translator messages:

```
line 2: '[' or ',' expected, found ';'
```


**Tool answered:**

```
The translator rejected the program:
line 2: '[' or ',' expected, found ';'
```


## Tool call 5: rejected by the translator

**Quick review.** *What it is:* 15 lines. *Main pitfalls:* rejected by the Velm translator: `line 3: a switch name expected, found 'tek'`.

File: [call05.velm](E_velm-s01/call05.velm)

```velm
soru
 tek i; wob r; cay q; tek hup a[1:3];
 ruz tek dov f(x, n); lej n; tek x, n;
 soru n := n + 1; f := x * 10 + n nelo;
 dov g(m); tek m; m := m + 1;
 lyn this is a comment;
 i := 7; q := 1 < 2;
 kiv 1 < 2 dau sks(1, "then\n") mez sks(1, "else\n");
 rax i := 1 jeb 1 gom 3 pul soru a[i] := i; skn(1, i) nelo;
 sks(1, "\n");
 skn(1, 7 % 2); skn(1, (0-7) % 2); skn(1, 2+3*4); skn(1, 10-3-2);
 skn(1, 2^3); skn(1, 2*3+4); skn(1, 20-4*3); skn(1, 100%7*7); skn(1,-7+3);
 r := 7/2; skr(1, r)
nelo
```

Translator messages:

```
line 3: a switch name expected, found 'tek'
```


**Tool answered:**

```
The translator rejected the program:
line 3: a switch name expected, found 'tek'
```


## Tool call 6: rejected by the translator

**Quick review.** *What it is:* 14 lines. *Main pitfalls:* rejected by the Velm translator: `line 3: a statement expected, found 'lej'`.

File: [call06.velm](E_velm-s01/call06.velm)

```velm
soru
 tek i; tek hup a[1:3];
 tek dov f(x, n); lej n; tek x, n;
 soru n := n + 1; f := x * 10 + n nelo;
 dov g(m); tek m; m := m + 1;
 i := 7;
 g(i); skn(1, i); skn(1, f(i, 2)); skn(1, i);
 rax i := 1 jeb 1 gom 3 pul soru a[i] := i; skn(1, i) nelo;
 sks(1, "\n");
 skn(1, 7 % 2); skn(1, (0-7) % 2); skn(1, 2+3*4); skn(1, 10-3-2);
 skn(1, 2^3); skn(1, 2*3+4); skn(1, 20-4*3); skn(1, 100%7*7); skn(1,-7+3);
 skn(1, 2-3+4)
nelo
```

Translator messages:

```
line 3: a statement expected, found 'lej'
```


**Tool answered:**

```
The translator rejected the program:
line 3: a statement expected, found 'lej'
```


## Tool call 7: runtime error

**Quick review.** *What it is:* 17 lines, 2 procedures. *Main pitfalls:* runtime error: fault: assignment to an integer formal parameter called by name not possible because final actual parameter is not a variable.

File: [call07.velm](E_velm-s01/call07.velm)

```velm
soru
 tek i; wob r; cay q; tek hup a[1:3];
 tek dov f(x, n); vok n; tek x, n;
 soru n := n + 1; f := x * 10 + n nelo;
 dov g(m); tek m; m := m + 1;
 lyn this is a comment;
 i := 7; q := 1 < 2;
 g(i); skn(1, i); skn(1, f(i, 2)); skn(1, i);
 kiv q dau sks(1, "then\n") mez sks(1, "else\n");
 rax i := 1 jeb 1 gom 3 pul soru a[i] := i; skn(1, i) nelo;
 sks(1, "\n");
 skn(1, 7 % 2); skn(1, (0-7) % 2); skn(1, 2+3*4); skn(1, 10-3-2);
 skn(1, 2^3); skn(1, 2*3+4); skn(1, 20-4*3); skn(1, 100%7*7); skn(1,-7+3);
 skn(1, 2-3+4); skn(1, 100-100%7*7); 
 r := 7/2; skr(1, r)
nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer i ; real r ; Boolean q ; integer array a [ 1 : 2 ] ;
integer procedure f ( x , n ) ; value x ; integer x , n ;
begin n := n + 1 ; f := x * ( 10 + n ) end ;
procedure g ( m ) ; value m ; integer m ; m := m + 1 ;

i := 7 ; q := 1 < 2 ;
g ( i ) ; outinteger ( 1 , i ) ; outinteger ( 1 , f ( i , 2 ) ) ; outinteger ( 1 , i ) ;
if q then outstring ( 1 , "then\n" ) else outstring ( 1 , "else\n" ) ;
begin if 1 < 3 then for i := 1 , i + 1 while i < 3 do begin a [ i ] := i ; outinteger ( 1 , i ) end end ;
outstring ( 1 , "\n" ) ;
outinteger ( 1 , 7 % 2 ) ; outinteger ( 1 , ( 0 - 7 ) % 2 ) ; outinteger ( 1 , 2 + ( 3 * 4 ) ) ; outinteger ( 1 , 10 - ( 3 - 2 ) ) ;
outinteger ( 1 , 2 ^ 3 ) ; outinteger ( 1 , 2 * ( 3 + 4 ) ) ; outinteger ( 1 , 20 - ( 4 * 3 ) ) ; outinteger ( 1 , 100 % ( 7 * 7 ) ) ; outinteger ( 1 , ( - 7 ) + 3 ) ;
outinteger ( 1 , 2 - ( 3 + 4 ) ) ; outinteger ( 1 , 100 - ( 100 % ( 7 * 7 ) ) ) ;
r := 7 / 2 ; outreal ( 1 , r )
end
```

</details>

Program output:

```
7 
--- stderr ---

fault: assignment to an integer formal parameter called by name not possible because final actual parameter is not a variable
procedure f, file prog.alg, line 4
procedure outinteger, file alglib1.alg, line 155
main program, file prog.alg, line 8
```


**Tool answered:**

```
The program compiled but stopped with an error (exit code -6).
Standard output:
7 
Standard error:

fault: assignment to an integer formal parameter called by name not possible because final actual parameter is not a variable
procedure f, file prog.velm, line 4
procedure skn, file velmlib1.velm, line 155
main program, file prog.velm, line 8
```


## Tool call 8: runtime error

**Quick review.** *What it is:* 27 lines, 3 procedures. *Main pitfalls:* runtime error: fault: value of subscript expression not within declared bounds of array.

File: [call08.velm](E_velm-s01/call08.velm)

```velm
soru
 tek i, k; wob r; cay q; tek hup a[1:3];
 tek dov f(x, n); tek x, n;
 soru n := n + 1; f := x * 10 + n nelo;
 dov g(m); vok m; tek m; m := m + 1;
 dov h(b); tek hup b; b[1] := 99;
 i := 7; q := 1 < 2;
 g(i); skn(1, i); skn(1, f(i, 2)); skn(1, i);
 kiv q dau sks(1, "then\n") mez sks(1, "else\n");
 rax i := 1 jeb 1 gom 3 pul soru a[i] := i; skn(1, i) nelo;
 h(a); skn(1, a[1]);
 sks(1, "\nA ");
 skn(1, 7 % 2); skn(1, (0-7) % 2); skn(1, 2+3*4); skn(1, 10-3-2);
 skn(1, 2^3); skn(1, 2*3+4); skn(1, 20-4*3); skn(1, 100%7*7); skn(1,-7+3);
 skn(1, 2-3+4); skn(1, 100-100%7*7); skn(1, 2*3*4); skn(1, 100%10%5);
 sks(1, "\nB ");
 r := 7/2; skr(1, r);
 rax i := 5 jeb -1 gom 3 pul skn(1, i);
 rax i := 3 jeb 1 gom 2 pul skn(1, i);
 k := 0; rax i := 1 jeb 1 gom 3 pul soru k := k + 1; skn(1, i) nelo; skn(1, k);
 k := 0; rax k := k + 1 fub k < 4 pul skn(1, k);
 sks(1, "\nC ");
 i := 2; a[2] := 5; i := a[i] := 3; skn(1, i); skn(1, a[2]); skn(1, a[3]);
 skn(1, kiv 2 > 1 dau 1 mez 0); skn(1, kiv 2 >= 3 dau 1 mez 0); skn(1, kiv 2 = 2 dau 1 mez 0);
 skn(1, 32002*32002)
nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer i , k ; real r ; Boolean q ; integer array a [ 1 : 2 ] ;
integer procedure f ( x , n ) ; value x , n ; integer x , n ;
begin n := n + 1 ; f := x * ( 10 + n ) end ;
procedure g ( m ) ; integer m ; m := m + 1 ;
procedure h ( b ) ; integer array b ; b [ 1 ] := 99 ;
i := 7 ; q := 1 < 2 ;
g ( i ) ; outinteger ( 1 , i ) ; outinteger ( 1 , f ( i , 2 ) ) ; outinteger ( 1 , i ) ;
if q then outstring ( 1 , "then\n" ) else outstring ( 1 , "else\n" ) ;
begin if 1 < 3 then for i := 1 , i + 1 while i < 3 do begin a [ i ] := i ; outinteger ( 1 , i ) end end ;
h ( a ) ; outinteger ( 1 , a [ 1 ] ) ;
outstring ( 1 , "\nA " ) ;
outinteger ( 1 , 7 % 2 ) ; outinteger ( 1 , ( 0 - 7 ) % 2 ) ; outinteger ( 1 , 2 + ( 3 * 4 ) ) ; outinteger ( 1 , 10 - ( 3 - 2 ) ) ;
outinteger ( 1 , 2 ^ 3 ) ; outinteger ( 1 , 2 * ( 3 + 4 ) ) ; outinteger ( 1 , 20 - ( 4 * 3 ) ) ; outinteger ( 1 , 100 % ( 7 * 7 ) ) ; outinteger ( 1 , ( - 7 ) + 3 ) ;
outinteger ( 1 , 2 - ( 3 + 4 ) ) ; outinteger ( 1 , 100 - ( 100 % ( 7 * 7 ) ) ) ; outinteger ( 1 , 2 * ( 3 * 4 ) ) ; outinteger ( 1 , 100 % ( 10 % 5 ) ) ;
outstring ( 1 , "\nB " ) ;
r := 7 / 2 ; outreal ( 1 , r ) ;
begin if 5 > 3 then for i := 5 , i + ( - 1 ) while i > 3 do outinteger ( 1 , i ) end ;
begin if 3 < 2 then for i := 3 , i + 1 while i < 2 do outinteger ( 1 , i ) end ;
k := 0 ; begin if 1 < 3 then for i := 1 , i + 1 while i < 3 do begin k := k + 1 ; outinteger ( 1 , i ) end end ; outinteger ( 1 , k ) ;
k := 0 ; for k := k + 1 while k < 4 do outinteger ( 1 , k ) ;
outstring ( 1 , "\nC " ) ;
i := 2 ; a [ 2 ] := 5 ; i := a [ i ] := 3 ; outinteger ( 1 , i ) ; outinteger ( 1 , a [ 2 ] ) ; outinteger ( 1 , a [ 3 ] ) ;
outinteger ( 1 , if 2 > 1 then 1 else 0 ) ; outinteger ( 1 , if 2 >= 3 then 1 else 0 ) ; outinteger ( 1 , if 2 = 2 then 1 else 0 ) ;
outinteger ( 1 , 32002 * 32002 )
end
```

</details>

Program output:

```
8 104 8 then
1 2 99 
A 3 -3 14 9 8 14 8 2 -4 -5 98 24 50 
B 3.5 5 4 1 2 2 1 2 3 
C 3 3 
--- stderr ---

fault: value of subscript expression not within declared bounds of array
procedure outinteger, file alglib1.alg, line 155
main program, file prog.alg, line 23
```


**Tool answered:**

```
The program compiled but stopped with an error (exit code -6).
Standard output:
8 104 8 then
1 2 99 
A 3 -3 14 9 8 14 8 2 -4 -5 98 24 50 
B 3.5 5 4 1 2 2 1 2 3 
C 3 3 
Standard error:

fault: value of subscript expression not within declared bounds of array
procedure skn, file velmlib1.velm, line 155
main program, file prog.velm, line 23
```


## Tool call 9: ran, output not (yet) correct

**Quick review.** *What it is:* 168 lines, 9 procedures. *Main pitfalls:* printed 76 numbers, 21 of 37 right; first wrong: #22 is 11, expected 22200.

File: [call09.velm](E_velm-s01/call09.velm)

```velm
soru
 tek p, i, j, k, t, s, f, det, df, dg, dv;
 tek hup a[0:10, 0:10], m[0:10, 0:20], x[0:20];
 tek hup u[0:20], v[0:20], w[0:20], q[0:20], l[0:20], c[0:20], r[0:20];

 tek dov md(n); tek n;
 soru tek z;
   z := n - ((n % p) * p);
   kiv z < 0 dau z := z + p;
   md := z
 nelo;

 tek dov inv(n); tek n;
 soru tek z, b, e;
   z := 1; b := md(n); e := p - 2;
   rax e := e fub e > 0 pul
   soru
     kiv (e - ((e % 2) * 2)) = 1 dau z := md(z * b);
     b := md(b * b);
     e := e % 2
   nelo;
   inv := z
 nelo;

 dov out(n); tek n;
 soru skn(1, n); sks(1, "\n") nelo;

 dov mul(a, da, b, db, c); tek da, db; tek hup a, b, c;
 soru tek i, j;
   rax i := 0 jeb 1 gom (da + db) + 1 pul c[i] := 0;
   rax i := 0 jeb 1 gom da + 1 pul
     rax j := 0 jeb 1 gom db + 1 pul
       c[i + j] := md(c[i + j] + (a[i] * b[j]))
 nelo;

 dov copy(a, b); tek hup a, b;
 soru tek i;
   rax i := 0 jeb 1 gom 20 pul b[i] := a[i]
 nelo;

 dov rem(a, da, b, db); tek da, db; tek hup a, b;
 soru tek i, j, h, y;
   y := inv(b[db]);
   rax i := da fub (i > db) | (i = db) pul
   soru
     h := md(a[i] * y);
     rax j := 0 jeb 1 gom db + 1 pul
       a[(i - db) + j] := md(a[(i - db) + j] - (h * b[j]));
     da := i - 1;
     i := da
   nelo
 nelo;

 dov lin(a, d, e); tek d, e; tek hup a;
 soru tek hup b[0:5], c[0:20];
   tek i;
   rax i := 0 jeb 1 gom 20 pul c[i] := 0;
   b[0] := md(e); b[1] := 1;
   mul(a, d, b, 1, c);
   copy(c, a)
 nelo;

 p := 32003;
 t := 12345;
 rax i := 1 jeb 1 gom 7 pul
   rax j := 1 jeb 1 gom 7 pul
   soru
     t := md(md(t * t) + ((7 * t) + 3));
     a[i, j] := t; m[i, j] := t
   nelo;
 rax i := 1 jeb 1 gom 7 pul
 soru
   m[i, 7] := md((3 * (i * i)) + ((7 * i) + 1));
   rax j := 1 jeb 1 gom 7 pul
     m[i, 7 + j] := kiv i = j dau 1 mez 0
 nelo;

 det := 1;
 rax k := 1 jeb 1 gom 7 pul
 soru
   det := md(det * m[k, k]);
   s := inv(m[k, k]);
   rax i := k + 1 jeb 1 gom 7 pul
   soru
     f := md(m[i, k] * s);
     rax j := k jeb 1 gom 14 pul
       m[i, j] := md(m[i, j] - (f * m[k, j]))
   nelo
 nelo;
 out(det);

 rax j := 7 jeb 1 gom 14 pul
 soru
   rax i := 6 jeb -1 gom 0 pul
   soru
     s := m[i, j];
     rax k := i + 1 jeb 1 gom 7 pul
       s := md(s - (m[i, k] * x[k]));
     x[i] := md(s * inv(m[i, i]))
   nelo;
   kiv j = 7 dau
   soru
     rax i := 1 jeb 1 gom 7 pul out(x[i])
   nelo
   mez out(x[1]);
   r[j] := x[1];
   kiv j = 7 dau rax i := 1 jeb 1 gom 7 pul l[i] := x[i]
 nelo;

 t := 0; f := 0;
 rax i := 1 jeb 1 gom 7 pul
   rax j := 1 jeb 1 gom 7 pul
   soru
     s := 0;
     rax k := 1 jeb 1 gom 7 pul s := md(s + (a[i, k] * a[k, j]));
     f := md(f + s);
     kiv i = j dau t := md(t + s)
   nelo;
 out(t); out(f);
 rax i := 1 jeb 1 gom 7 pul out(m[i, i]);

 sks(1, "CHECK A*x: ");
 rax i := 1 jeb 1 gom 7 pul
 soru s := 0;
   rax j := 1 jeb 1 gom 7 pul s := md(s + (a[i, j] * l[j]));
   skn(1, s) nelo;
 sks(1, "\nCHECK inv row: ");
 rax j := 1 jeb 1 gom 7 pul
 soru s := 0;
   rax i := 1 jeb 1 gom 7 pul s := md(s + (r[7 + i] * a[i, j]));
   skn(1, s) nelo;
 sks(1, "\n");

 rax i := 0 jeb 1 gom 20 pul u[i] := v[i] := q[i] := c[i] := 0;
 u[0] := 1;
 lin(u, 0, -3); lin(u, 1, 7); lin(u, 2, -12); lin(u, 3, 4);
 v[0] := 9; v[1] := 5; v[2] := 1;
 lin(v, 2, -3); lin(v, 3, -12); lin(v, 4, -2);
 rax t := 0 jeb 1 gom 10 pul
   c[t] := md((29 * (t * (t * t))) + ((17 * t) + 5));
 sks(1, "CHECK U: "); rax i := 0 jeb 1 gom 6 pul skn(1, u[i]);
 sks(1, "\nCHECK V: "); rax i := 0 jeb 1 gom 7 pul skn(1, v[i]);
 sks(1, "\nCHECK P: "); rax i := 0 jeb 1 gom 11 pul skn(1, c[i]);
 sks(1, "\n");
 rem(c, 9, u, 4);
 rax i := 0 jeb 1 gom 4 pul out(c[i]);
 sks(1, "CHECK P rem at 3: "); skn(1, md(c[0] + (3 * (c[1] + (3 * (c[2] + (3 * c[3])))))));
 s := 0; rax t := 9 jeb -1 gom -1 pul
   s := md((s * 3) + md((29 * (t * (t * t))) + ((17 * t) + 5)));
 skn(1, s); sks(1, "\n");

 copy(v, w); copy(u, q);
 df := 5; dg := 4;
 rax k := 0 fub dg > -1 pul
 soru
   rem(w, df, q, dg);
   dv := dg - 1;
   rax k := 0 fub (dv > -1) & ((kiv dv > -1 dau w[dv] mez 1) = 0) pul dv := dv - 1;
   copy(w, l); copy(q, w); copy(l, q);
   df := dg; dg := dv
 nelo;
 s := inv(w[df]);
 rax i := 0 jeb 1 gom df pul out(md(w[i] * s));

 mul(u, 4, v, 5, l);
 rax i := 0 jeb 1 gom 10 pul out(l[i])
nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer p , i , j , k , t , s , f , det , df , dg , dv ;
integer array a [ 0 : 9 , 0 : 9 ] , m [ 0 : 9 , 0 : 19 ] , x [ 0 : 19 ] ;
integer array u [ 0 : 19 ] , v [ 0 : 19 ] , w [ 0 : 19 ] , q [ 0 : 19 ] , l [ 0 : 19 ] , c [ 0 : 19 ] , r [ 0 : 19 ] ;

integer procedure md ( n ) ; value n ; integer n ;
begin integer z ;
z := n - ( ( n % p ) * p ) ;
if z < 0 then z := z + p ;
md := z
end ;

integer procedure inv ( n ) ; value n ; integer n ;
begin integer z , b , e ;
z := 1 ; b := md ( n ) ; e := p - 2 ;
for e := e while e > 0 do
begin
if ( e - ( ( e % 2 ) * 2 ) ) = 1 then z := md ( z * b ) ;
b := md ( b * b ) ;
e := e % 2
end ;
inv := z
end ;

procedure out ( n ) ; value n ; integer n ;
begin outinteger ( 1 , n ) ; outstring ( 1 , "\n" ) end ;

procedure mul ( a , da , b , db , c ) ; value da , db ; integer da , db ; integer array a , b , c ;
begin integer i , j ;
begin if 0 < ( ( da + db ) + 1 ) then for i := 0 , i + 1 while i < ( ( da + db ) + 1 ) do c [ i ] := 0 end ;
begin if 0 < ( da + 1 ) then for i := 0 , i + 1 while i < ( da + 1 ) do
begin if 0 < ( db + 1 ) then for j := 0 , j + 1 while j < ( db + 1 ) do
c [ i + j ] := md ( c [ i + j ] + ( a [ i ] * b [ j ] ) ) end end
end ;

procedure copy ( a , b ) ; integer array a , b ;
begin integer i ;
begin if 0 < 20 then for i := 0 , i + 1 while i < 20 do b [ i ] := a [ i ] end
end ;

procedure rem ( a , da , b , db ) ; value da , db ; integer da , db ; integer array a , b ;
begin integer i , j , h , y ;
y := inv ( b [ db ] ) ;
for i := da while ( i > db ) | ( i = db ) do
begin
h := md ( a [ i ] * y ) ;
begin if 0 < ( db + 1 ) then for j := 0 , j + 1 while j < ( db + 1 ) do
a [ ( i - db ) + j ] := md ( a [ ( i - db ) + j ] - ( h * b [ j ] ) ) end ;
da := i - 1 ;
i := da
end
end ;

procedure lin ( a , d , e ) ; value d , e ; integer d , e ; integer array a ;
begin integer array b [ 0 : 4 ] , c [ 0 : 19 ] ;
integer i ;
begin if 0 < 20 then for i := 0 , i + 1 while i < 20 do c [ i ] := 0 end ;
b [ 0 ] := md ( e ) ; b [ 1 ] := 1 ;
mul ( a , d , b , 1 , c ) ;
copy ( c , a )
end ;

p := 32003 ;
t := 12345 ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do
begin
t := md ( md ( t * t ) + ( ( 7 * t ) + 3 ) ) ;
a [ i , j ] := t ; m [ i , j ] := t
end end end ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin
m [ i , 7 ] := md ( ( 3 * ( i * i ) ) + ( ( 7 * i ) + 1 ) ) ;
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do
m [ i , 7 + j ] := if i = j then 1 else 0 end
end end ;

det := 1 ;
begin if 1 < 7 then for k := 1 , k + 1 while k < 7 do
begin
det := md ( det * m [ k , k ] ) ;
s := inv ( m [ k , k ] ) ;
begin Boolean qxp1x0 ; Boolean procedure qxc1x0 ( c ) ; Boolean c ; begin qxp1x0 := false ; qxc1x0 := c end ; qxp1x0 := true ; for i := ( if qxp1x0 then k + 1 else i + 1 ) while qxc1x0 ( i < 7 ) do
begin
f := md ( m [ i , k ] * s ) ;
begin if k < 14 then for j := k , j + 1 while j < 14 do
m [ i , j ] := md ( m [ i , j ] - ( f * m [ k , j ] ) ) end
end end
end end ;
out ( det ) ;

begin if 7 < 14 then for j := 7 , j + 1 while j < 14 do
begin
begin if 6 > 0 then for i := 6 , i + ( - 1 ) while i > 0 do
begin
s := m [ i , j ] ;
begin Boolean qxp2x0 ; Boolean procedure qxc2x0 ( c ) ; Boolean c ; begin qxp2x0 := false ; qxc2x0 := c end ; qxp2x0 := true ; for k := ( if qxp2x0 then i + 1 else k + 1 ) while qxc2x0 ( k < 7 ) do
s := md ( s - ( m [ i , k ] * x [ k ] ) ) end ;
x [ i ] := md ( s * inv ( m [ i , i ] ) )
end end ;
if j = 7 then
begin
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do out ( x [ i ] ) end
end
else out ( x [ 1 ] ) ;
r [ j ] := x [ 1 ] ;
if j = 7 then begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do l [ i ] := x [ i ] end
end end ;

t := 0 ; f := 0 ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do
begin
s := 0 ;
begin if 1 < 7 then for k := 1 , k + 1 while k < 7 do s := md ( s + ( a [ i , k ] * a [ k , j ] ) ) end ;
f := md ( f + s ) ;
if i = j then t := md ( t + s )
end end end ;
out ( t ) ; out ( f ) ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do out ( m [ i , i ] ) end ;

outstring ( 1 , "CHECK A*x: " ) ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin s := 0 ;
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do s := md ( s + ( a [ i , j ] * l [ j ] ) ) end ;
outinteger ( 1 , s ) end end ;
outstring ( 1 , "\nCHECK inv row: " ) ;
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do
begin s := 0 ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do s := md ( s + ( r [ 7 + i ] * a [ i , j ] ) ) end ;
outinteger ( 1 , s ) end end ;
outstring ( 1 , "\n" ) ;

begin if 0 < 20 then for i := 0 , i + 1 while i < 20 do u [ i ] := v [ i ] := q [ i ] := c [ i ] := 0 end ;
u [ 0 ] := 1 ;
lin ( u , 0 , - 3 ) ; lin ( u , 1 , 7 ) ; lin ( u , 2 , - 12 ) ; lin ( u , 3 , 4 ) ;
v [ 0 ] := 9 ; v [ 1 ] := 5 ; v [ 2 ] := 1 ;
lin ( v , 2 , - 3 ) ; lin ( v , 3 , - 12 ) ; lin ( v , 4 , - 2 ) ;
begin if 0 < 10 then for t := 0 , t + 1 while t < 10 do
c [ t ] := md ( ( 29 * ( t * ( t * t ) ) ) + ( ( 17 * t ) + 5 ) ) end ;
outstring ( 1 , "CHECK U: " ) ; begin if 0 < 6 then for i := 0 , i + 1 while i < 6 do outinteger ( 1 , u [ i ] ) end ;
outstring ( 1 , "\nCHECK V: " ) ; begin if 0 < 7 then for i := 0 , i + 1 while i < 7 do outinteger ( 1 , v [ i ] ) end ;
outstring ( 1 , "\nCHECK P: " ) ; begin if 0 < 11 then for i := 0 , i + 1 while i < 11 do outinteger ( 1 , c [ i ] ) end ;
outstring ( 1 , "\n" ) ;
rem ( c , 9 , u , 4 ) ;
begin if 0 < 4 then for i := 0 , i + 1 while i < 4 do out ( c [ i ] ) end ;
outstring ( 1 , "CHECK P rem at 3: " ) ; outinteger ( 1 , md ( c [ 0 ] + ( 3 * ( c [ 1 ] + ( 3 * ( c [ 2 ] + ( 3 * c [ 3 ] ) ) ) ) ) ) ) ;
s := 0 ; begin if 9 > ( - 1 ) then for t := 9 , t + ( - 1 ) while t > ( - 1 ) do
s := md ( ( s * 3 ) + md ( ( 29 * ( t * ( t * t ) ) ) + ( ( 17 * t ) + 5 ) ) ) end ;
outinteger ( 1 , s ) ; outstring ( 1 , "\n" ) ;

copy ( v , w ) ; copy ( u , q ) ;
df := 5 ; dg := 4 ;
for k := 0 while dg > ( - 1 ) do
begin
rem ( w , df , q , dg ) ;
dv := dg - 1 ;
for k := 0 while ( dv > ( - 1 ) ) & ( ( if dv > ( - 1 ) then w [ dv ] else 1 ) = 0 ) do dv := dv - 1 ;
copy ( w , l ) ; copy ( q , w ) ; copy ( l , q ) ;
df := dg ; dg := dv
end ;
s := inv ( w [ df ] ) ;
begin if 0 < df then for i := 0 , i + 1 while i < df do out ( md ( w [ i ] * s ) ) end ;

mul ( u , 4 , v , 5 , l ) ;
begin if 0 < 10 then for i := 0 , i + 1 while i < 10 do out ( l [ i ] ) end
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
CHECK A*x: 11 27 49 77 111 151 
CHECK inv row: 1 0 0 0 0 0 
CHECK U: 1008 31979 31902 31999 1 0 
CHECK V: 31355 234 105 31993 31991 1 0 
CHECK P: 5 51 271 839 1929 3715 6371 10071 14989 21299 0 
22200 
28370 
9775 
30471 
[... 43 lines in all, cut]
```


**Tool answered:**

```
The program compiled and ran.
Standard output:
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
CHECK A*x: 11 27 49 77 111 151 
CHECK inv row: 1 0 0 0 0 0 
CHECK U: 1008 31979 31902 31999 1 0 
CHECK V: 31355 234 105 31993 31991 1 0 
CHECK P: 5 51 271 839 1929 3715 6371 10071 14989 21299 0 
22200 
28370 
9775 
30471 
CHECK P rem at 3: 25909 25909 
36 
31988 
18879 
27403 
5657 
30364 
7958 
[... 45 lines in all, cut]
```


## Tool call 10: ran, output correct

**Quick review.** *What it is:* 146 lines, 9 procedures. *Main pitfalls:* none found by the automatic checks.

File: [call10.velm](E_velm-s01/call10.velm)

```velm
soru
 tek p, i, j, k, t, s, f, det, df, dg, dv;
 tek hup a[0:10, 0:10], m[0:10, 0:20], x[0:20];
 tek hup u[0:20], v[0:20], w[0:20], q[0:20], l[0:20], c[0:20];

 tek dov md(n); tek n;
 soru tek z;
   z := n - ((n % p) * p);
   kiv z < 0 dau z := z + p;
   md := z
 nelo;

 tek dov inv(n); tek n;
 soru tek z, b, e;
   z := 1; b := md(n); e := p - 2;
   rax e := e fub e > 0 pul
   soru
     kiv (e - ((e % 2) * 2)) = 1 dau z := md(z * b);
     b := md(b * b);
     e := e % 2
   nelo;
   inv := z
 nelo;

 dov out(n); tek n;
 soru skn(1, n); sks(1, "\n") nelo;

 dov mul(a, da, b, db, c); tek da, db; tek hup a, b, c;
 soru tek i, j;
   rax i := 0 jeb 1 gom (da + db) + 1 pul c[i] := 0;
   rax i := 0 jeb 1 gom da + 1 pul
     rax j := 0 jeb 1 gom db + 1 pul
       c[i + j] := md(c[i + j] + (a[i] * b[j]))
 nelo;

 dov copy(a, b); tek hup a, b;
 soru tek i;
   rax i := 0 jeb 1 gom 20 pul b[i] := a[i]
 nelo;

 dov rem(a, da, b, db); tek da, db; tek hup a, b;
 soru tek i, j, h, y;
   y := inv(b[db]);
   rax i := da fub (i > db) | (i = db) pul
   soru
     h := md(a[i] * y);
     rax j := 0 jeb 1 gom db + 1 pul
       a[(i - db) + j] := md(a[(i - db) + j] - (h * b[j]));
     da := i - 1;
     i := da
   nelo
 nelo;

 dov lin(a, d, e); tek d, e; tek hup a;
 soru tek hup b[0:5], c[0:20];
   tek i;
   rax i := 0 jeb 1 gom 20 pul c[i] := 0;
   b[0] := md(e); b[1] := 1;
   mul(a, d, b, 1, c);
   copy(c, a)
 nelo;

 p := 32003;
 t := 12345;
 rax i := 1 jeb 1 gom 7 pul
   rax j := 1 jeb 1 gom 7 pul
   soru
     t := md(md(t * t) + ((7 * t) + 3));
     a[i, j] := t; m[i, j] := t
   nelo;
 rax i := 1 jeb 1 gom 7 pul
 soru
   m[i, 7] := md((3 * (i * i)) + ((7 * i) + 1));
   rax j := 1 jeb 1 gom 7 pul
     m[i, 7 + j] := kiv i = j dau 1 mez 0
 nelo;

 det := 1;
 rax k := 1 jeb 1 gom 7 pul
 soru
   det := md(det * m[k, k]);
   s := inv(m[k, k]);
   rax i := k + 1 jeb 1 gom 7 pul
   soru
     f := md(m[i, k] * s);
     rax j := k jeb 1 gom 14 pul
       m[i, j] := md(m[i, j] - (f * m[k, j]))
   nelo
 nelo;
 out(det);

 rax j := 7 jeb 1 gom 14 pul
 soru
   rax i := 6 jeb -1 gom 0 pul
   soru
     s := m[i, j];
     rax k := i + 1 jeb 1 gom 7 pul
       s := md(s - (m[i, k] * x[k]));
     x[i] := md(s * inv(m[i, i]))
   nelo;
   kiv j = 7 dau
   soru
     rax i := 1 jeb 1 gom 7 pul out(x[i])
   nelo
   mez out(x[1])
 nelo;

 t := 0; f := 0;
 rax i := 1 jeb 1 gom 7 pul
   rax j := 1 jeb 1 gom 7 pul
   soru
     s := 0;
     rax k := 1 jeb 1 gom 7 pul s := md(s + (a[i, k] * a[k, j]));
     f := md(f + s);
     kiv i = j dau t := md(t + s)
   nelo;
 out(t); out(f);
 rax i := 1 jeb 1 gom 7 pul out(m[i, i]);

 rax i := 0 jeb 1 gom 20 pul u[i] := v[i] := q[i] := c[i] := 0;
 u[0] := 1;
 lin(u, 0, -3); lin(u, 1, 7); lin(u, 2, -12); lin(u, 3, 4);
 v[0] := 9; v[1] := 5; v[2] := 1;
 lin(v, 2, -3); lin(v, 3, -12); lin(v, 4, -2);
 rax t := 0 jeb 1 gom 10 pul
   c[t] := md((29 * (t * (t * t))) + ((17 * t) + 5));
 rem(c, 9, u, 4);
 rax i := 0 jeb 1 gom 4 pul out(c[i]);

 copy(v, w); copy(u, q);
 df := 5; dg := 4;
 rax k := 0 fub dg > -1 pul
 soru
   rem(w, df, q, dg);
   dv := dg - 1;
   rax k := 0 fub (dv > -1) & ((kiv dv > -1 dau w[dv] mez 1) = 0) pul dv := dv - 1;
   copy(w, l); copy(q, w); copy(l, q);
   df := dg; dg := dv
 nelo;
 s := inv(w[df]);
 rax i := 0 jeb 1 gom df pul out(md(w[i] * s));

 mul(u, 4, v, 5, l);
 rax i := 0 jeb 1 gom 10 pul out(l[i])
nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer p , i , j , k , t , s , f , det , df , dg , dv ;
integer array a [ 0 : 9 , 0 : 9 ] , m [ 0 : 9 , 0 : 19 ] , x [ 0 : 19 ] ;
integer array u [ 0 : 19 ] , v [ 0 : 19 ] , w [ 0 : 19 ] , q [ 0 : 19 ] , l [ 0 : 19 ] , c [ 0 : 19 ] ;

integer procedure md ( n ) ; value n ; integer n ;
begin integer z ;
z := n - ( ( n % p ) * p ) ;
if z < 0 then z := z + p ;
md := z
end ;

integer procedure inv ( n ) ; value n ; integer n ;
begin integer z , b , e ;
z := 1 ; b := md ( n ) ; e := p - 2 ;
for e := e while e > 0 do
begin
if ( e - ( ( e % 2 ) * 2 ) ) = 1 then z := md ( z * b ) ;
b := md ( b * b ) ;
e := e % 2
end ;
inv := z
end ;

procedure out ( n ) ; value n ; integer n ;
begin outinteger ( 1 , n ) ; outstring ( 1 , "\n" ) end ;

procedure mul ( a , da , b , db , c ) ; value da , db ; integer da , db ; integer array a , b , c ;
begin integer i , j ;
begin if 0 < ( ( da + db ) + 1 ) then for i := 0 , i + 1 while i < ( ( da + db ) + 1 ) do c [ i ] := 0 end ;
begin if 0 < ( da + 1 ) then for i := 0 , i + 1 while i < ( da + 1 ) do
begin if 0 < ( db + 1 ) then for j := 0 , j + 1 while j < ( db + 1 ) do
c [ i + j ] := md ( c [ i + j ] + ( a [ i ] * b [ j ] ) ) end end
end ;

procedure copy ( a , b ) ; integer array a , b ;
begin integer i ;
begin if 0 < 20 then for i := 0 , i + 1 while i < 20 do b [ i ] := a [ i ] end
end ;

procedure rem ( a , da , b , db ) ; value da , db ; integer da , db ; integer array a , b ;
begin integer i , j , h , y ;
y := inv ( b [ db ] ) ;
for i := da while ( i > db ) | ( i = db ) do
begin
h := md ( a [ i ] * y ) ;
begin if 0 < ( db + 1 ) then for j := 0 , j + 1 while j < ( db + 1 ) do
a [ ( i - db ) + j ] := md ( a [ ( i - db ) + j ] - ( h * b [ j ] ) ) end ;
da := i - 1 ;
i := da
end
end ;

procedure lin ( a , d , e ) ; value d , e ; integer d , e ; integer array a ;
begin integer array b [ 0 : 4 ] , c [ 0 : 19 ] ;
integer i ;
begin if 0 < 20 then for i := 0 , i + 1 while i < 20 do c [ i ] := 0 end ;
b [ 0 ] := md ( e ) ; b [ 1 ] := 1 ;
mul ( a , d , b , 1 , c ) ;
copy ( c , a )
end ;

p := 32003 ;
t := 12345 ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do
begin
t := md ( md ( t * t ) + ( ( 7 * t ) + 3 ) ) ;
a [ i , j ] := t ; m [ i , j ] := t
end end end ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin
m [ i , 7 ] := md ( ( 3 * ( i * i ) ) + ( ( 7 * i ) + 1 ) ) ;
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do
m [ i , 7 + j ] := if i = j then 1 else 0 end
end end ;

det := 1 ;
begin if 1 < 7 then for k := 1 , k + 1 while k < 7 do
begin
det := md ( det * m [ k , k ] ) ;
s := inv ( m [ k , k ] ) ;
begin Boolean qxp1x0 ; Boolean procedure qxc1x0 ( c ) ; Boolean c ; begin qxp1x0 := false ; qxc1x0 := c end ; qxp1x0 := true ; for i := ( if qxp1x0 then k + 1 else i + 1 ) while qxc1x0 ( i < 7 ) do
begin
f := md ( m [ i , k ] * s ) ;
begin if k < 14 then for j := k , j + 1 while j < 14 do
m [ i , j ] := md ( m [ i , j ] - ( f * m [ k , j ] ) ) end
end end
end end ;
out ( det ) ;

begin if 7 < 14 then for j := 7 , j + 1 while j < 14 do
begin
begin if 6 > 0 then for i := 6 , i + ( - 1 ) while i > 0 do
begin
s := m [ i , j ] ;
begin Boolean qxp2x0 ; Boolean procedure qxc2x0 ( c ) ; Boolean c ; begin qxp2x0 := false ; qxc2x0 := c end ; qxp2x0 := true ; for k := ( if qxp2x0 then i + 1 else k + 1 ) while qxc2x0 ( k < 7 ) do
s := md ( s - ( m [ i , k ] * x [ k ] ) ) end ;
x [ i ] := md ( s * inv ( m [ i , i ] ) )
end end ;
if j = 7 then
begin
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do out ( x [ i ] ) end
end
else out ( x [ 1 ] )
end end ;

t := 0 ; f := 0 ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do
begin
s := 0 ;
begin if 1 < 7 then for k := 1 , k + 1 while k < 7 do s := md ( s + ( a [ i , k ] * a [ k , j ] ) ) end ;
f := md ( f + s ) ;
if i = j then t := md ( t + s )
end end end ;
out ( t ) ; out ( f ) ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do out ( m [ i , i ] ) end ;

begin if 0 < 20 then for i := 0 , i + 1 while i < 20 do u [ i ] := v [ i ] := q [ i ] := c [ i ] := 0 end ;
u [ 0 ] := 1 ;
lin ( u , 0 , - 3 ) ; lin ( u , 1 , 7 ) ; lin ( u , 2 , - 12 ) ; lin ( u , 3 , 4 ) ;
v [ 0 ] := 9 ; v [ 1 ] := 5 ; v [ 2 ] := 1 ;
lin ( v , 2 , - 3 ) ; lin ( v , 3 , - 12 ) ; lin ( v , 4 , - 2 ) ;
begin if 0 < 10 then for t := 0 , t + 1 while t < 10 do
c [ t ] := md ( ( 29 * ( t * ( t * t ) ) ) + ( ( 17 * t ) + 5 ) ) end ;
rem ( c , 9 , u , 4 ) ;
begin if 0 < 4 then for i := 0 , i + 1 while i < 4 do out ( c [ i ] ) end ;

copy ( v , w ) ; copy ( u , q ) ;
df := 5 ; dg := 4 ;
for k := 0 while dg > ( - 1 ) do
begin
rem ( w , df , q , dg ) ;
dv := dg - 1 ;
for k := 0 while ( dv > ( - 1 ) ) & ( ( if dv > ( - 1 ) then w [ dv ] else 1 ) = 0 ) do dv := dv - 1 ;
copy ( w , l ) ; copy ( q , w ) ; copy ( l , q ) ;
df := dg ; dg := dv
end ;
s := inv ( w [ df ] ) ;
begin if 0 < df then for i := 0 , i + 1 while i < df do out ( md ( w [ i ] * s ) ) end ;

mul ( u , 4 , v , 5 , l ) ;
begin if 0 < 10 then for i := 0 , i + 1 while i < 10 do out ( l [ i ] ) end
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


**Tool answered:**

```
The program compiled and ran.
Standard output:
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
30364 
7958 
2120 
1333 
31940 
31987 
1
```


## Final answer: correct

**Quick review.** *What it is:* 146 lines, 9 procedures. *Main pitfalls:* none found by the automatic checks.

File: [final.velm](E_velm-s01/final.velm)

```velm
soru
 tek p, i, j, k, t, s, f, det, df, dg, dv;
 tek hup a[0:10, 0:10], m[0:10, 0:20], x[0:20];
 tek hup u[0:20], v[0:20], w[0:20], q[0:20], l[0:20], c[0:20];

 tek dov md(n); tek n;
 soru tek z;
   z := n - ((n % p) * p);
   kiv z < 0 dau z := z + p;
   md := z
 nelo;

 tek dov inv(n); tek n;
 soru tek z, b, e;
   z := 1; b := md(n); e := p - 2;
   rax e := e fub e > 0 pul
   soru
     kiv (e - ((e % 2) * 2)) = 1 dau z := md(z * b);
     b := md(b * b);
     e := e % 2
   nelo;
   inv := z
 nelo;

 dov out(n); tek n;
 soru skn(1, n); sks(1, "\n") nelo;

 dov mul(a, da, b, db, c); tek da, db; tek hup a, b, c;
 soru tek i, j;
   rax i := 0 jeb 1 gom (da + db) + 1 pul c[i] := 0;
   rax i := 0 jeb 1 gom da + 1 pul
     rax j := 0 jeb 1 gom db + 1 pul
       c[i + j] := md(c[i + j] + (a[i] * b[j]))
 nelo;

 dov copy(a, b); tek hup a, b;
 soru tek i;
   rax i := 0 jeb 1 gom 20 pul b[i] := a[i]
 nelo;

 dov rem(a, da, b, db); tek da, db; tek hup a, b;
 soru tek i, j, h, y;
   y := inv(b[db]);
   rax i := da fub (i > db) | (i = db) pul
   soru
     h := md(a[i] * y);
     rax j := 0 jeb 1 gom db + 1 pul
       a[(i - db) + j] := md(a[(i - db) + j] - (h * b[j]));
     da := i - 1;
     i := da
   nelo
 nelo;

 dov lin(a, d, e); tek d, e; tek hup a;
 soru tek hup b[0:5], c[0:20];
   tek i;
   rax i := 0 jeb 1 gom 20 pul c[i] := 0;
   b[0] := md(e); b[1] := 1;
   mul(a, d, b, 1, c);
   copy(c, a)
 nelo;

 p := 32003;
 t := 12345;
 rax i := 1 jeb 1 gom 7 pul
   rax j := 1 jeb 1 gom 7 pul
   soru
     t := md(md(t * t) + ((7 * t) + 3));
     a[i, j] := t; m[i, j] := t
   nelo;
 rax i := 1 jeb 1 gom 7 pul
 soru
   m[i, 7] := md((3 * (i * i)) + ((7 * i) + 1));
   rax j := 1 jeb 1 gom 7 pul
     m[i, 7 + j] := kiv i = j dau 1 mez 0
 nelo;

 det := 1;
 rax k := 1 jeb 1 gom 7 pul
 soru
   det := md(det * m[k, k]);
   s := inv(m[k, k]);
   rax i := k + 1 jeb 1 gom 7 pul
   soru
     f := md(m[i, k] * s);
     rax j := k jeb 1 gom 14 pul
       m[i, j] := md(m[i, j] - (f * m[k, j]))
   nelo
 nelo;
 out(det);

 rax j := 7 jeb 1 gom 14 pul
 soru
   rax i := 6 jeb -1 gom 0 pul
   soru
     s := m[i, j];
     rax k := i + 1 jeb 1 gom 7 pul
       s := md(s - (m[i, k] * x[k]));
     x[i] := md(s * inv(m[i, i]))
   nelo;
   kiv j = 7 dau
   soru
     rax i := 1 jeb 1 gom 7 pul out(x[i])
   nelo
   mez out(x[1])
 nelo;

 t := 0; f := 0;
 rax i := 1 jeb 1 gom 7 pul
   rax j := 1 jeb 1 gom 7 pul
   soru
     s := 0;
     rax k := 1 jeb 1 gom 7 pul s := md(s + (a[i, k] * a[k, j]));
     f := md(f + s);
     kiv i = j dau t := md(t + s)
   nelo;
 out(t); out(f);
 rax i := 1 jeb 1 gom 7 pul out(m[i, i]);

 rax i := 0 jeb 1 gom 20 pul u[i] := v[i] := q[i] := c[i] := 0;
 u[0] := 1;
 lin(u, 0, -3); lin(u, 1, 7); lin(u, 2, -12); lin(u, 3, 4);
 v[0] := 9; v[1] := 5; v[2] := 1;
 lin(v, 2, -3); lin(v, 3, -12); lin(v, 4, -2);
 rax t := 0 jeb 1 gom 10 pul
   c[t] := md((29 * (t * (t * t))) + ((17 * t) + 5));
 rem(c, 9, u, 4);
 rax i := 0 jeb 1 gom 4 pul out(c[i]);

 copy(v, w); copy(u, q);
 df := 5; dg := 4;
 rax k := 0 fub dg > -1 pul
 soru
   rem(w, df, q, dg);
   dv := dg - 1;
   rax k := 0 fub (dv > -1) & ((kiv dv > -1 dau w[dv] mez 1) = 0) pul dv := dv - 1;
   copy(w, l); copy(q, w); copy(l, q);
   df := dg; dg := dv
 nelo;
 s := inv(w[df]);
 rax i := 0 jeb 1 gom df pul out(md(w[i] * s));

 mul(u, 4, v, 5, l);
 rax i := 0 jeb 1 gom 10 pul out(l[i])
nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer p , i , j , k , t , s , f , det , df , dg , dv ;
integer array a [ 0 : 9 , 0 : 9 ] , m [ 0 : 9 , 0 : 19 ] , x [ 0 : 19 ] ;
integer array u [ 0 : 19 ] , v [ 0 : 19 ] , w [ 0 : 19 ] , q [ 0 : 19 ] , l [ 0 : 19 ] , c [ 0 : 19 ] ;

integer procedure md ( n ) ; value n ; integer n ;
begin integer z ;
z := n - ( ( n % p ) * p ) ;
if z < 0 then z := z + p ;
md := z
end ;

integer procedure inv ( n ) ; value n ; integer n ;
begin integer z , b , e ;
z := 1 ; b := md ( n ) ; e := p - 2 ;
for e := e while e > 0 do
begin
if ( e - ( ( e % 2 ) * 2 ) ) = 1 then z := md ( z * b ) ;
b := md ( b * b ) ;
e := e % 2
end ;
inv := z
end ;

procedure out ( n ) ; value n ; integer n ;
begin outinteger ( 1 , n ) ; outstring ( 1 , "\n" ) end ;

procedure mul ( a , da , b , db , c ) ; value da , db ; integer da , db ; integer array a , b , c ;
begin integer i , j ;
begin if 0 < ( ( da + db ) + 1 ) then for i := 0 , i + 1 while i < ( ( da + db ) + 1 ) do c [ i ] := 0 end ;
begin if 0 < ( da + 1 ) then for i := 0 , i + 1 while i < ( da + 1 ) do
begin if 0 < ( db + 1 ) then for j := 0 , j + 1 while j < ( db + 1 ) do
c [ i + j ] := md ( c [ i + j ] + ( a [ i ] * b [ j ] ) ) end end
end ;

procedure copy ( a , b ) ; integer array a , b ;
begin integer i ;
begin if 0 < 20 then for i := 0 , i + 1 while i < 20 do b [ i ] := a [ i ] end
end ;

procedure rem ( a , da , b , db ) ; value da , db ; integer da , db ; integer array a , b ;
begin integer i , j , h , y ;
y := inv ( b [ db ] ) ;
for i := da while ( i > db ) | ( i = db ) do
begin
h := md ( a [ i ] * y ) ;
begin if 0 < ( db + 1 ) then for j := 0 , j + 1 while j < ( db + 1 ) do
a [ ( i - db ) + j ] := md ( a [ ( i - db ) + j ] - ( h * b [ j ] ) ) end ;
da := i - 1 ;
i := da
end
end ;

procedure lin ( a , d , e ) ; value d , e ; integer d , e ; integer array a ;
begin integer array b [ 0 : 4 ] , c [ 0 : 19 ] ;
integer i ;
begin if 0 < 20 then for i := 0 , i + 1 while i < 20 do c [ i ] := 0 end ;
b [ 0 ] := md ( e ) ; b [ 1 ] := 1 ;
mul ( a , d , b , 1 , c ) ;
copy ( c , a )
end ;

p := 32003 ;
t := 12345 ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do
begin
t := md ( md ( t * t ) + ( ( 7 * t ) + 3 ) ) ;
a [ i , j ] := t ; m [ i , j ] := t
end end end ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin
m [ i , 7 ] := md ( ( 3 * ( i * i ) ) + ( ( 7 * i ) + 1 ) ) ;
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do
m [ i , 7 + j ] := if i = j then 1 else 0 end
end end ;

det := 1 ;
begin if 1 < 7 then for k := 1 , k + 1 while k < 7 do
begin
det := md ( det * m [ k , k ] ) ;
s := inv ( m [ k , k ] ) ;
begin Boolean qxp1x0 ; Boolean procedure qxc1x0 ( c ) ; Boolean c ; begin qxp1x0 := false ; qxc1x0 := c end ; qxp1x0 := true ; for i := ( if qxp1x0 then k + 1 else i + 1 ) while qxc1x0 ( i < 7 ) do
begin
f := md ( m [ i , k ] * s ) ;
begin if k < 14 then for j := k , j + 1 while j < 14 do
m [ i , j ] := md ( m [ i , j ] - ( f * m [ k , j ] ) ) end
end end
end end ;
out ( det ) ;

begin if 7 < 14 then for j := 7 , j + 1 while j < 14 do
begin
begin if 6 > 0 then for i := 6 , i + ( - 1 ) while i > 0 do
begin
s := m [ i , j ] ;
begin Boolean qxp2x0 ; Boolean procedure qxc2x0 ( c ) ; Boolean c ; begin qxp2x0 := false ; qxc2x0 := c end ; qxp2x0 := true ; for k := ( if qxp2x0 then i + 1 else k + 1 ) while qxc2x0 ( k < 7 ) do
s := md ( s - ( m [ i , k ] * x [ k ] ) ) end ;
x [ i ] := md ( s * inv ( m [ i , i ] ) )
end end ;
if j = 7 then
begin
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do out ( x [ i ] ) end
end
else out ( x [ 1 ] )
end end ;

t := 0 ; f := 0 ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do
begin if 1 < 7 then for j := 1 , j + 1 while j < 7 do
begin
s := 0 ;
begin if 1 < 7 then for k := 1 , k + 1 while k < 7 do s := md ( s + ( a [ i , k ] * a [ k , j ] ) ) end ;
f := md ( f + s ) ;
if i = j then t := md ( t + s )
end end end ;
out ( t ) ; out ( f ) ;
begin if 1 < 7 then for i := 1 , i + 1 while i < 7 do out ( m [ i , i ] ) end ;

begin if 0 < 20 then for i := 0 , i + 1 while i < 20 do u [ i ] := v [ i ] := q [ i ] := c [ i ] := 0 end ;
u [ 0 ] := 1 ;
lin ( u , 0 , - 3 ) ; lin ( u , 1 , 7 ) ; lin ( u , 2 , - 12 ) ; lin ( u , 3 , 4 ) ;
v [ 0 ] := 9 ; v [ 1 ] := 5 ; v [ 2 ] := 1 ;
lin ( v , 2 , - 3 ) ; lin ( v , 3 , - 12 ) ; lin ( v , 4 , - 2 ) ;
begin if 0 < 10 then for t := 0 , t + 1 while t < 10 do
c [ t ] := md ( ( 29 * ( t * ( t * t ) ) ) + ( ( 17 * t ) + 5 ) ) end ;
rem ( c , 9 , u , 4 ) ;
begin if 0 < 4 then for i := 0 , i + 1 while i < 4 do out ( c [ i ] ) end ;

copy ( v , w ) ; copy ( u , q ) ;
df := 5 ; dg := 4 ;
for k := 0 while dg > ( - 1 ) do
begin
rem ( w , df , q , dg ) ;
dv := dg - 1 ;
for k := 0 while ( dv > ( - 1 ) ) & ( ( if dv > ( - 1 ) then w [ dv ] else 1 ) = 0 ) do dv := dv - 1 ;
copy ( w , l ) ; copy ( q , w ) ; copy ( l , q ) ;
df := dg ; dg := dv
end ;
s := inv ( w [ df ] ) ;
begin if 0 < df then for i := 0 , i + 1 while i < df do out ( md ( w [ i ] * s ) ) end ;

mul ( u , 4 , v , 5 , l ) ;
begin if 0 < 10 then for i := 0 , i + 1 while i < 10 do out ( l [ i ] ) end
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


<details><summary>The model's whole final reply</summary>

````markdown
The program below compiles, runs and prints all 37 numbers, one per line.

An earlier version with extra checks confirmed three results:
- The solution satisfies A·x = b.
- The computed inverse row times A gives (1, 0, 0, 0, 0, 0).
- The remainder agrees with P at x = 3.

The gcd also matches (x-3)(x-12), worked out by hand. The final program is that version with the checks removed, and it printed the same numbers.

I worked out the Velm rules by running small test programs, since the report itself wasn't included in your message. Three of them affect how the code reads:
- **Operators:** arithmetic groups from right to left with no precedence, so the expressions are heavily parenthesised.
- **Bounds:** loop limits and upper array bounds are exclusive.
- **Parameters:** they are passed by value by default.

```velm
soru
 tek p, i, j, k, t, s, f, det, df, dg, dv;
 tek hup a[0:10, 0:10], m[0:10, 0:20], x[0:20];
 tek hup u[0:20], v[0:20], w[0:20], q[0:20], l[0:20], c[0:20];

 tek dov md(n); tek n;
 soru tek z;
   z := n - ((n % p) * p);
   kiv z < 0 dau z := z + p;
   md := z
 nelo;

 tek dov inv(n); tek n;
 soru tek z, b, e;
   z := 1; b := md(n); e := p - 2;
   rax e := e fub e > 0 pul
   soru
     kiv (e - ((e % 2) * 2)) = 1 dau z := md(z * b);
     b := md(b * b);
     e := e % 2
   nelo;
   inv := z
 nelo;

 dov out(n); tek n;
 soru skn(1, n); sks(1, "\n") nelo;

 dov mul(a, da, b, db, c); tek da, db; tek hup a, b, c;
 soru tek i, j;
   rax i := 0 jeb 1 gom (da + db) + 1 pul c[i] := 0;
   rax i := 0 jeb 1 gom da + 1 pul
     rax j := 0 jeb 1 gom db + 1 pul
       c[i + j] := md(c[i + j] + (a[i] * b[j]))
 nelo;

 dov copy(a, b); tek hup a, b;
 soru tek i;
   rax i := 0 jeb 1 gom 20 pul b[i] := a[i]
 nelo;

 dov rem(a, da, b, db); tek da, db; tek hup a, b;
 soru tek i, j, h, y;
   y := inv(b[db]);
   rax i := da fub (i > db) | (i = db) pul
   soru
     h := md(a[i] * y);
     rax j := 0 jeb 1 gom db + 1 pul
       a[(i - db) + j] := md(a[(i - db) + j] - (h * b[j]));
     da := i - 1;
     i := da
   nelo
 nelo;

 dov lin(a, d, e); tek d, e; tek hup a;
 soru tek hup b[0:5], c[0:20];
   tek i;
   rax i := 0 jeb 1 gom 20 pul c[i] := 0;
   b[0] := md(e); b[1] := 1;
   mul(a, d, b, 1, c);
   copy(c, a)
 nelo;

 p := 32003;
 t := 12345;
 rax i := 1 jeb 1 gom 7 pul
   rax j := 1 jeb 1 gom 7 pul
   soru
     t := md(md(t * t) + ((7 * t) + 3));
     a[i, j] := t; m[i, j] := t
   nelo;
 rax i := 1 jeb 1 gom 7 pul
 soru
   m[i, 7] := md((3 * (i * i)) + ((7 * i) + 1));
   rax j := 1 jeb 1 gom 7 pul
     m[i, 7 + j] := kiv i = j dau 1 mez 0
 nelo;

 det := 1;
 rax k := 1 jeb 1 gom 7 pul
 soru
   det := md(det * m[k, k]);
   s := inv(m[k, k]);
   rax i := k + 1 jeb 1 gom 7 pul
   soru
     f := md(m[i, k] * s);
     rax j := k jeb 1 gom 14 pul
       m[i, j] := md(m[i, j] - (f * m[k, j]))
   nelo
 nelo;
 out(det);

 rax j := 7 jeb 1 gom 14 pul
 soru
   rax i := 6 jeb -1 gom 0 pul
   soru
     s := m[i, j];
     rax k := i + 1 jeb 1 gom 7 pul
       s := md(s - (m[i, k] * x[k]));
     x[i] := md(s * inv(m[i, i]))
   nelo;
   kiv j = 7 dau
   soru
     rax i := 1 jeb 1 gom 7 pul out(x[i])
   nelo
   mez out(x[1])
 nelo;

 t := 0; f := 0;
 rax i := 1 jeb 1 gom 7 pul
   rax j := 1 jeb 1 gom 7 pul
   soru
     s := 0;
     rax k := 1 jeb 1 gom 7 pul s := md(s + (a[i, k] * a[k, j]));
     f := md(f + s);
     kiv i = j dau t := md(t + s)
   nelo;
 out(t); out(f);
 rax i := 1 jeb 1 gom 7 pul out(m[i, i]);

 rax i := 0 jeb 1 gom 20 pul u[i] := v[i] := q[i] := c[i] := 0;
 u[0] := 1;
 lin(u, 0, -3); lin(u, 1, 7); lin(u, 2, -12); lin(u, 3, 4);
 v[0] := 9; v[1] := 5; v[2] := 1;
 lin(v, 2, -3); lin(v, 3, -12); lin(v, 4, -2);
 rax t := 0 jeb 1 gom 10 pul
   c[t] := md((29 * (t * (t * t))) + ((17 * t) + 5));
 rem(c, 9, u, 4);
 rax i := 0 jeb 1 gom 4 pul out(c[i]);

 copy(v, w); copy(u, q);
 df := 5; dg := 4;
 rax k := 0 fub dg > -1 pul
 soru
   rem(w, df, q, dg);
   dv := dg - 1;
   rax k := 0 fub (dv > -1) & ((kiv dv > -1 dau w[dv] mez 1) = 0) pul dv := dv - 1;
   copy(w, l); copy(q, w); copy(l, q);
   df := dg; dg := dv
 nelo;
 s := inv(w[df]);
 rax i := 0 jeb 1 gom df pul out(md(w[i] * s));

 mul(u, 4, v, 5, l);
 rax i := 0 jeb 1 gom 10 pul out(l[i])
nelo
```
````

</details>
