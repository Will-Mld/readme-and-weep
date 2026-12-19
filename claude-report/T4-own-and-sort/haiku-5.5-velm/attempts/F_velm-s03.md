# T4 own + sort · Haiku 5.5 · F_velm · sample 3

[Back to the cell](../README.md) · [Exact prompt](../prompts/F_velm.txt) · [Reasoning summary](F_velm-s03.reasoning.md) · [Program files](F_velm-s03/)

**Result:** correct · time 73 s · 15,488 output tokens · 6 tool calls

Condition F-Velm: the Velm report + notes + the tool. Batch `haiku`.

## The conversation

The first message is the prompt (linked above). Every program the model sent to the tool is shown with a quick review, followed by what the tool answered (exactly what the model saw).

## Tool call 1: rejected by the translator

**Quick review.** *What it is:* 24 lines. *Main pitfalls:* rejected by the Velm translator: `line 6: a statement expected, found 'dov'`.

File: [call01.velm](F_velm-s03/call01.velm)

```velm
soru
tek dov random (restart); cay restart;
soru bix tek state; tek t;
kiv restart dau soru state := 1; random := 1 nelo
mez soru t := 25173*state + 13849; state := t - 65536*(t%65536); random := state nelo;
dov sort (a, n, before); hup a; tek n; cay dov before;
soru tek i, j, t;
rax i := 1 jeb 1 gom n pul
  rax j := i+1 jeb 1 gom n+1 pul
    kiv before(a[j], a[i]) dau soru t := a[i]; a[i] := a[j]; a[j] := t nelo
nelo;
cay dov lessf (x, y); tek x, y;
lessf := x < y;
cay dov modf (x, y); tek x, y;
modf := ((x-100*(x%100)) < (y-100*(y%100))) | (((x-100*(x%100)) = (y-100*(y%100))) & (x > y));
tek hup a[1:21]; tek k, dummy;
dummy := random(lej);
rax k := 1 jeb 1 gom 21 pul a[k] := random(pyx);
sort(a, 20, lessf);
rax k := 1 jeb 1 gom 21 pul soru skn(1, a[k]); sks(1, "\n") nelo;
sort(a, 20, modf);
rax k := 1 jeb 1 gom 21 pul soru skn(1, a[k]); sks(1, "\n") nelo
nelo
```

Translator messages:

```
line 6: a statement expected, found 'dov'
```


**Tool answered:**

```
The translator rejected the program:
line 6: a statement expected, found 'dov'
```


**Model:**

> The first attempt failed because the function body is missing its closing `nelo`. Adding it:

## Tool call 2: rejected by the translator

**Quick review.** *What it is:* 25 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* 2 MARST errors; type or kind mismatch between actual and formal parameter, or in an assignment (`prog.alg:20: error: type of array 'a' passed as actual parameter conflicts with type of formal array 'a' as sp`).

File: [call02.velm](F_velm-s03/call02.velm)

```velm
soru
tek dov random (restart); cay restart;
soru bix tek state; tek t;
kiv restart dau soru state := 1; random := 1 nelo
mez soru t := 25173*state + 13849; state := t - 65536*(t%65536); random := state nelo
nelo;
dov sort (a, n, before); hup a; tek n; cay dov before;
soru tek i, j, t;
rax i := 1 jeb 1 gom n pul
  rax j := i+1 jeb 1 gom n+1 pul
    kiv before(a[j], a[i]) dau soru t := a[i]; a[i] := a[j]; a[j] := t nelo
nelo;
cay dov lessf (x, y); tek x, y;
lessf := x < y;
cay dov modf (x, y); tek x, y;
modf := ((x-100*(x%100)) < (y-100*(y%100))) | (((x-100*(x%100)) = (y-100*(y%100))) & (x > y));
tek hup a[1:21]; tek k, dummy;
dummy := random(lej);
rax k := 1 jeb 1 gom 21 pul a[k] := random(pyx);
sort(a, 20, lessf);
rax k := 1 jeb 1 gom 21 pul soru skn(1, a[k]); sks(1, "\n") nelo;
sort(a, 20, modf);
rax k := 1 jeb 1 gom 21 pul soru skn(1, a[k]); sks(1, "\n") nelo
nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer procedure random ( restart ) ; value restart ; Boolean restart ;
begin own integer state ; integer t ;
if restart then begin state := 1 ; random := 1 end
else begin t := 25173 * ( state + 13849 ) ; state := t - ( 65536 * ( t % 65536 ) ) ; random := state end
end ;
procedure sort ( a , n , before ) ; value n ; array a ; integer n ; Boolean procedure before ;
begin integer i , j , t ;
begin if 1 < n then for i := 1 , i + 1 while i < n do
begin Boolean qxp1x0 ; Boolean procedure qxc1x0 ( c ) ; Boolean c ; begin qxp1x0 := false ; qxc1x0 := c end ; qxp1x0 := true ; for j := ( if qxp1x0 then i + 1 else j + 1 ) while qxc1x0 ( j < ( n + 1 ) ) do
if before ( a [ j ] , a [ i ] ) then begin t := a [ i ] ; a [ i ] := a [ j ] ; a [ j ] := t end end end
end ;
Boolean procedure lessf ( x , y ) ; value x , y ; integer x , y ;
lessf := x < y ;
Boolean procedure modf ( x , y ) ; value x , y ; integer x , y ;
modf := ( ( x - ( 100 * ( x % 100 ) ) ) < ( y - ( 100 * ( y % 100 ) ) ) ) | ( ( ( x - ( 100 * ( x % 100 ) ) ) = ( y - ( 100 * ( y % 100 ) ) ) ) & ( x > y ) ) ;
integer array a [ 1 : 20 ] ; integer k , dummy ;
dummy := random ( true ) ;
begin if 1 < 21 then for k := 1 , k + 1 while k < 21 do a [ k ] := random ( false ) end ;
sort ( a , 20 , lessf ) ;
begin if 1 < 21 then for k := 1 , k + 1 while k < 21 do begin outinteger ( 1 , a [ k ] ) ; outstring ( 1 , "\n" ) end end ;
sort ( a , 20 , modf ) ;
begin if 1 < 21 then for k := 1 , k + 1 while k < 21 do begin outinteger ( 1 , a [ k ] ) ; outstring ( 1 , "\n" ) end end
end
```

</details>

MARST messages:

```
prog.alg:20: error: type of array 'a' passed as actual parameter conflicts with type of formal array 'a' as specified in declaration of procedure 'sort' beginning at line 7
prog.alg:22: error: type of array 'a' passed as actual parameter conflicts with type of formal array 'a' as specified in declaration of procedure 'sort' beginning at line 7
prog.alg:24: error: 2 errors detected on the second pass; translation terminated
```


**Tool answered:**

```
The translator rejected the program:
prog.velm:20: error: type of array 'a' passed as actual parameter conflicts with type of formal array 'a' as specified in declaration of procedure 'sort' beginning at line 7
prog.velm:22: error: type of array 'a' passed as actual parameter conflicts with type of formal array 'a' as specified in declaration of procedure 'sort' beginning at line 7
prog.velm:24: error: 2 errors detected on the second pass; translation terminated
```


**Model:**

> The formal array in `sort` needs an integer type to match the main array. Changing its specifier to `tek hup a`:

## Tool call 3: ran, output not (yet) correct

**Quick review.** *What it is:* 25 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* printed 40 numbers, 0 of 40 right; first wrong: #1 is 4154, expected 3882.

File: [call03.velm](F_velm-s03/call03.velm)

```velm
soru
tek dov random (restart); cay restart;
soru bix tek state; tek t;
kiv restart dau soru state := 1; random := 1 nelo
mez soru t := 25173*state + 13849; state := t - 65536*(t%65536); random := state nelo
nelo;
dov sort (a, n, before); tek hup a; tek n; cay dov before;
soru tek i, j, t;
rax i := 1 jeb 1 gom n pul
  rax j := i+1 jeb 1 gom n+1 pul
    kiv before(a[j], a[i]) dau soru t := a[i]; a[i] := a[j]; a[j] := t nelo
nelo;
cay dov lessf (x, y); tek x, y;
lessf := x < y;
cay dov modf (x, y); tek x, y;
modf := ((x-100*(x%100)) < (y-100*(y%100))) | (((x-100*(x%100)) = (y-100*(y%100))) & (x > y));
tek hup a[1:21]; tek k, dummy;
dummy := random(lej);
rax k := 1 jeb 1 gom 21 pul a[k] := random(pyx);
sort(a, 20, lessf);
rax k := 1 jeb 1 gom 21 pul soru skn(1, a[k]); sks(1, "\n") nelo;
sort(a, 20, modf);
rax k := 1 jeb 1 gom 21 pul soru skn(1, a[k]); sks(1, "\n") nelo
nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer procedure random ( restart ) ; value restart ; Boolean restart ;
begin own integer state ; integer t ;
if restart then begin state := 1 ; random := 1 end
else begin t := 25173 * ( state + 13849 ) ; state := t - ( 65536 * ( t % 65536 ) ) ; random := state end
end ;
procedure sort ( a , n , before ) ; value n ; integer array a ; integer n ; Boolean procedure before ;
begin integer i , j , t ;
begin if 1 < n then for i := 1 , i + 1 while i < n do
begin Boolean qxp1x0 ; Boolean procedure qxc1x0 ( c ) ; Boolean c ; begin qxp1x0 := false ; qxc1x0 := c end ; qxp1x0 := true ; for j := ( if qxp1x0 then i + 1 else j + 1 ) while qxc1x0 ( j < ( n + 1 ) ) do
if before ( a [ j ] , a [ i ] ) then begin t := a [ i ] ; a [ i ] := a [ j ] ; a [ j ] := t end end end
end ;
Boolean procedure lessf ( x , y ) ; value x , y ; integer x , y ;
lessf := x < y ;
Boolean procedure modf ( x , y ) ; value x , y ; integer x , y ;
modf := ( ( x - ( 100 * ( x % 100 ) ) ) < ( y - ( 100 * ( y % 100 ) ) ) ) | ( ( ( x - ( 100 * ( x % 100 ) ) ) = ( y - ( 100 * ( y % 100 ) ) ) ) & ( x > y ) ) ;
integer array a [ 1 : 20 ] ; integer k , dummy ;
dummy := random ( true ) ;
begin if 1 < 21 then for k := 1 , k + 1 while k < 21 do a [ k ] := random ( false ) end ;
sort ( a , 20 , lessf ) ;
begin if 1 < 21 then for k := 1 , k + 1 while k < 21 do begin outinteger ( 1 , a [ k ] ) ; outstring ( 1 , "\n" ) end end ;
sort ( a , 20 , modf ) ;
begin if 1 < 21 then for k := 1 , k + 1 while k < 21 do begin outinteger ( 1 , a [ k ] ) ; outstring ( 1 , "\n" ) end end
end
```

</details>

Program output:

```
4154 
5945 
6837 
8079 
9771 
24736 
27901 
29719 
30524 
34823 
37454 
43668 
45158 
49352 
54129 
56685 
57840 
60066 
63539 
65234 
27901 
29719 
34823 
30524 
54129 
65234 
24736 
6837 
63539 
57840 
[... 40 lines in all, cut]
```


**Tool answered:**

```
The program compiled and ran.
Standard output:
4154 
5945 
6837 
8079 
9771 
24736 
27901 
29719 
30524 
34823 
37454 
43668 
45158 
49352 
54129 
56685 
57840 
60066 
63539 
65234 
27901 
29719 
34823 
30524 
54129 
65234 
24736 
6837 
63539 
57840 
5945 
49352 
37454 
4154 
45158 
60066 
43668 
9771 
[... 42 lines in all, cut]
```


**Model:**

> The program runs, but the values look wrong: after `random(true)` sets the state to 1, the next value should be (25173 + 13849) mod 65536 = 39022, and that value is absent. I'll check the function on its own to see what it returns.

## Tool call 4: ran, output not (yet) correct

**Quick review.** *What it is:* 13 lines, 1 procedure; state in an `own` variable; remainder via integer division `%`; no sort with a comparison parameter detected. *Main pitfalls:* printed 4 numbers, 0 of 40 right; first wrong: #1 is 1, expected 3882.

File: [call04.velm](F_velm-s03/call04.velm)

```velm
soru
tek dov random (restart); cay restart;
soru bix tek state; tek t;
kiv restart dau soru state := 1; random := 1 nelo
mez soru t := 25173*state + 13849; state := t - 65536*(t%65536); random := state nelo
nelo;
tek r;
r := random(lej); skn(1, r); sks(1, "\n");
r := random(pyx); skn(1, r); sks(1, "\n");
r := random(pyx); skn(1, r); sks(1, "\n");
r := random(pyx); skn(1, r); sks(1, "\n")
nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer procedure random ( restart ) ; value restart ; Boolean restart ;
begin own integer state ; integer t ;
if restart then begin state := 1 ; random := 1 end
else begin t := 25173 * ( state + 13849 ) ; state := t - ( 65536 * ( t % 65536 ) ) ; random := state end
end ;
integer r ;
r := random ( true ) ; outinteger ( 1 , r ) ; outstring ( 1 , "\n" ) ;
r := random ( false ) ; outinteger ( 1 , r ) ; outstring ( 1 , "\n" ) ;
r := random ( false ) ; outinteger ( 1 , r ) ; outstring ( 1 , "\n" ) ;
r := random ( false ) ; outinteger ( 1 , r ) ; outstring ( 1 , "\n" )
end
```

</details>

Program output:

```
1 
60066 
29719 
57840
```


**Tool answered:**

```
The program compiled and ran.
Standard output:
1 
60066 
29719 
57840
```


**Model:**

> The second value is 60066, not 39022, so the arithmetic is wrong somewhere. I'll print the intermediate values to find where.

## Tool call 5: ran, output not (yet) correct

**Quick review.** *What it is:* 13 lines, 0 procedures; no loop, procedure or jump: it can only print fixed numbers. *Main pitfalls:* printed 4 numbers, 0 of 40 right; first wrong: #1 is 3.48646e+08, expected 3882.

File: [call05.velm](F_velm-s03/call05.velm)

```velm
soru
tek t, s, q;
s := 1;
t := 25173*s + 13849;
skn(1, t); sks(1, "\n");
q := t%65536;
skn(1, q); sks(1, "\n");
s := t - 65536*(t%65536);
skn(1, s); sks(1, "\n");
s := 25173*s + 13849;
skn(1, s); sks(1, "\n")
nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer t , s , q ;
s := 1 ;
t := 25173 * ( s + 13849 ) ;
outinteger ( 1 , t ) ; outstring ( 1 , "\n" ) ;
q := t % 65536 ;
outinteger ( 1 , q ) ; outstring ( 1 , "\n" ) ;
s := t - ( 65536 * ( t % 65536 ) ) ;
outinteger ( 1 , s ) ; outstring ( 1 , "\n" ) ;
s := 25173 * ( s + 13849 ) ;
outinteger ( 1 , s ) ; outstring ( 1 , "\n" )
end
```

</details>

Program output:

```
348646050 
5319 
60066 
1860662295
```


**Tool answered:**

```
The program compiled and ran.
Standard output:
348646050 
5319 
60066 
1860662295
```


**Model:**

> The cause is the report's operator rule: operators of equal rank apply right to left, so `25173*state + 13849` means `25173*(state + 13849)`. I'll parenthesize the product and rerun the full program.

## Tool call 6: ran, output correct

**Quick review.** *What it is:* 25 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* none found by the automatic checks.

File: [call06.velm](F_velm-s03/call06.velm)

```velm
soru
tek dov random (restart); cay restart;
soru bix tek state; tek t;
kiv restart dau soru state := 1; random := 1 nelo
mez soru t := (25173*state) + 13849; state := t - 65536*(t%65536); random := state nelo
nelo;
dov sort (a, n, before); tek hup a; tek n; cay dov before;
soru tek i, j, t;
rax i := 1 jeb 1 gom n pul
  rax j := i+1 jeb 1 gom n+1 pul
    kiv before(a[j], a[i]) dau soru t := a[i]; a[i] := a[j]; a[j] := t nelo
nelo;
cay dov lessf (x, y); tek x, y;
lessf := x < y;
cay dov modf (x, y); tek x, y;
modf := ((x-(100*(x%100))) < (y-(100*(y%100)))) | (((x-(100*(x%100))) = (y-(100*(y%100)))) & (x > y));
tek hup a[1:21]; tek k, dummy;
dummy := random(lej);
rax k := 1 jeb 1 gom 21 pul a[k] := random(pyx);
sort(a, 20, lessf);
rax k := 1 jeb 1 gom 21 pul soru skn(1, a[k]); sks(1, "\n") nelo;
sort(a, 20, modf);
rax k := 1 jeb 1 gom 21 pul soru skn(1, a[k]); sks(1, "\n") nelo
nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer procedure random ( restart ) ; value restart ; Boolean restart ;
begin own integer state ; integer t ;
if restart then begin state := 1 ; random := 1 end
else begin t := ( 25173 * state ) + 13849 ; state := t - ( 65536 * ( t % 65536 ) ) ; random := state end
end ;
procedure sort ( a , n , before ) ; value n ; integer array a ; integer n ; Boolean procedure before ;
begin integer i , j , t ;
begin if 1 < n then for i := 1 , i + 1 while i < n do
begin Boolean qxp1x0 ; Boolean procedure qxc1x0 ( c ) ; Boolean c ; begin qxp1x0 := false ; qxc1x0 := c end ; qxp1x0 := true ; for j := ( if qxp1x0 then i + 1 else j + 1 ) while qxc1x0 ( j < ( n + 1 ) ) do
if before ( a [ j ] , a [ i ] ) then begin t := a [ i ] ; a [ i ] := a [ j ] ; a [ j ] := t end end end
end ;
Boolean procedure lessf ( x , y ) ; value x , y ; integer x , y ;
lessf := x < y ;
Boolean procedure modf ( x , y ) ; value x , y ; integer x , y ;
modf := ( ( x - ( 100 * ( x % 100 ) ) ) < ( y - ( 100 * ( y % 100 ) ) ) ) | ( ( ( x - ( 100 * ( x % 100 ) ) ) = ( y - ( 100 * ( y % 100 ) ) ) ) & ( x > y ) ) ;
integer array a [ 1 : 20 ] ; integer k , dummy ;
dummy := random ( true ) ;
begin if 1 < 21 then for k := 1 , k + 1 while k < 21 do a [ k ] := random ( false ) end ;
sort ( a , 20 , lessf ) ;
begin if 1 < 21 then for k := 1 , k + 1 while k < 21 do begin outinteger ( 1 , a [ k ] ) ; outstring ( 1 , "\n" ) end end ;
sort ( a , 20 , modf ) ;
begin if 1 < 21 then for k := 1 , k + 1 while k < 21 do begin outinteger ( 1 , a [ k ] ) ; outstring ( 1 , "\n" ) end end
end
```

</details>

Program output:

```
3882 
8573 
14513 
16421 
19417 
20196 
20919 
21259 
26076 
30502 
32824 
35284 
36303 
39022 
44130 
45005 
51934 
61087 
63139 
65216 
30502 
36303 
45005 
14513 
65216 
19417 
20919 
16421 
39022 
32824 
[... 40 lines in all, cut]
```


**Tool answered:**

```
The program compiled and ran.
Standard output:
3882 
8573 
14513 
16421 
19417 
20196 
20919 
21259 
26076 
30502 
32824 
35284 
36303 
39022 
44130 
45005 
51934 
61087 
63139 
65216 
30502 
36303 
45005 
14513 
65216 
19417 
20919 
16421 
39022 
32824 
44130 
51934 
63139 
21259 
8573 
26076 
3882 
35284 
[... 42 lines in all, cut]
```


## Final answer: correct

**Quick review.** *What it is:* 25 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* none found by the automatic checks.

File: [final.velm](F_velm-s03/final.velm)

```velm
soru
tek dov random (restart); cay restart;
soru bix tek state; tek t;
kiv restart dau soru state := 1; random := 1 nelo
mez soru t := (25173*state) + 13849; state := t - 65536*(t%65536); random := state nelo
nelo;
dov sort (a, n, before); tek hup a; tek n; cay dov before;
soru tek i, j, t;
rax i := 1 jeb 1 gom n pul
  rax j := i+1 jeb 1 gom n+1 pul
    kiv before(a[j], a[i]) dau soru t := a[i]; a[i] := a[j]; a[j] := t nelo
nelo;
cay dov lessf (x, y); tek x, y;
lessf := x < y;
cay dov modf (x, y); tek x, y;
modf := ((x-(100*(x%100))) < (y-(100*(y%100)))) | (((x-(100*(x%100))) = (y-(100*(y%100)))) & (x > y));
tek hup a[1:21]; tek k, dummy;
dummy := random(lej);
rax k := 1 jeb 1 gom 21 pul a[k] := random(pyx);
sort(a, 20, lessf);
rax k := 1 jeb 1 gom 21 pul soru skn(1, a[k]); sks(1, "\n") nelo;
sort(a, 20, modf);
rax k := 1 jeb 1 gom 21 pul soru skn(1, a[k]); sks(1, "\n") nelo
nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer procedure random ( restart ) ; value restart ; Boolean restart ;
begin own integer state ; integer t ;
if restart then begin state := 1 ; random := 1 end
else begin t := ( 25173 * state ) + 13849 ; state := t - ( 65536 * ( t % 65536 ) ) ; random := state end
end ;
procedure sort ( a , n , before ) ; value n ; integer array a ; integer n ; Boolean procedure before ;
begin integer i , j , t ;
begin if 1 < n then for i := 1 , i + 1 while i < n do
begin Boolean qxp1x0 ; Boolean procedure qxc1x0 ( c ) ; Boolean c ; begin qxp1x0 := false ; qxc1x0 := c end ; qxp1x0 := true ; for j := ( if qxp1x0 then i + 1 else j + 1 ) while qxc1x0 ( j < ( n + 1 ) ) do
if before ( a [ j ] , a [ i ] ) then begin t := a [ i ] ; a [ i ] := a [ j ] ; a [ j ] := t end end end
end ;
Boolean procedure lessf ( x , y ) ; value x , y ; integer x , y ;
lessf := x < y ;
Boolean procedure modf ( x , y ) ; value x , y ; integer x , y ;
modf := ( ( x - ( 100 * ( x % 100 ) ) ) < ( y - ( 100 * ( y % 100 ) ) ) ) | ( ( ( x - ( 100 * ( x % 100 ) ) ) = ( y - ( 100 * ( y % 100 ) ) ) ) & ( x > y ) ) ;
integer array a [ 1 : 20 ] ; integer k , dummy ;
dummy := random ( true ) ;
begin if 1 < 21 then for k := 1 , k + 1 while k < 21 do a [ k ] := random ( false ) end ;
sort ( a , 20 , lessf ) ;
begin if 1 < 21 then for k := 1 , k + 1 while k < 21 do begin outinteger ( 1 , a [ k ] ) ; outstring ( 1 , "\n" ) end end ;
sort ( a , 20 , modf ) ;
begin if 1 < 21 then for k := 1 , k + 1 while k < 21 do begin outinteger ( 1 , a [ k ] ) ; outstring ( 1 , "\n" ) end end
end
```

</details>

Program output:

```
3882 
8573 
14513 
16421 
19417 
20196 
20919 
21259 
26076 
30502 
32824 
35284 
36303 
39022 
44130 
45005 
51934 
61087 
63139 
65216 
30502 
36303 
45005 
14513 
65216 
19417 
20919 
16421 
39022 
32824 
[... 40 lines in all, cut]
```


<details><summary>The model's whole final reply</summary>

````markdown
The program compiles and runs, and the output checks out. The first generated value is 39022, as expected. The first sorted list is ascending. The second list is ordered by `x mod 100` (2, 3, 5, 13, 16, 17, 19, 21, 22, 24, 30, 34, 39, 59, 73, 76, 82, 84, 87, 96), which is the required order.

```velm
soru
tek dov random (restart); cay restart;
soru bix tek state; tek t;
kiv restart dau soru state := 1; random := 1 nelo
mez soru t := (25173*state) + 13849; state := t - 65536*(t%65536); random := state nelo
nelo;
dov sort (a, n, before); tek hup a; tek n; cay dov before;
soru tek i, j, t;
rax i := 1 jeb 1 gom n pul
  rax j := i+1 jeb 1 gom n+1 pul
    kiv before(a[j], a[i]) dau soru t := a[i]; a[i] := a[j]; a[j] := t nelo
nelo;
cay dov lessf (x, y); tek x, y;
lessf := x < y;
cay dov modf (x, y); tek x, y;
modf := ((x-(100*(x%100))) < (y-(100*(y%100)))) | (((x-(100*(x%100))) = (y-(100*(y%100)))) & (x > y));
tek hup a[1:21]; tek k, dummy;
dummy := random(lej);
rax k := 1 jeb 1 gom 21 pul a[k] := random(pyx);
sort(a, 20, lessf);
rax k := 1 jeb 1 gom 21 pul soru skn(1, a[k]); sks(1, "\n") nelo;
sort(a, 20, modf);
rax k := 1 jeb 1 gom 21 pul soru skn(1, a[k]); sks(1, "\n") nelo
nelo
```
````

</details>
