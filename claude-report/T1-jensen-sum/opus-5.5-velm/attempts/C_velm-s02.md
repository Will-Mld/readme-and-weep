# T1 Jensen sum · Opus 5.5 · C_velm · sample 2

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_velm.txt) · [Reasoning summary](C_velm-s02.reasoning.md) · [Program files](C_velm-s02/)

**Result:** C compile error · time 14 s · 1,266 output tokens

Condition C-Velm: the Velm report + Velm notes, one answer. Batch `velm`.

## Answer: C compile error

**Quick review.** *What it is:* 32 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument. *Main pitfalls:* MARST accepted it but the C compiler failed: conflicting types for ‘sigma_3’; have ‘void(void)’.

File: [answer.velm](C_velm-s02/answer.velm)

```velm
soru
  tek i, j, k, n;
  tek hup a[1:4, 1:5], b[1:5, 1:4];

  wob dov sigma(x, lo, hi, term);
    vok x, term;
    tek x, lo, hi;
    wob term;
  soru
    wob s;
    s := 0;
    rax x := lo jeb 1 gom hi + 1 pul s := s + term;
    sigma := s
  nelo;

  rax i := 1 jeb 1 gom 4 pul
    rax j := 1 jeb 1 gom 5 pul
    soru
      a[i,j] := i + j;
      b[j,i] := j - i
    nelo;

  skr(1, sigma(i, 1, 10, i * i));
  sks(1, "\n");
  skr(1, sigma(k, 1, 100, 1 / k));
  sks(1, "\n");
  skr(1, sigma(i, 1, 3, sigma(j, 1, 4, a[i,j] * b[j,i])));
  sks(1, "\n");
  skr(1, sigma(n, 1, 50, 1 / (n * (n + 1))));
  sks(1, "\n")
nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer i , j , k , n ;
integer array a [ 1 : 3 , 1 : 4 ] , b [ 1 : 4 , 1 : 3 ] ;

real procedure sigma ( x , lo , hi , term ) ;
value lo , hi ;
integer x , lo , hi ;
real term ;
begin
real s ;
s := 0 ;
begin if lo < ( hi + 1 ) then for x := lo , x + 1 while x < ( hi + 1 ) do s := s + term end ;
sigma := s
end ;

begin if 1 < 4 then for i := 1 , i + 1 while i < 4 do
begin if 1 < 5 then for j := 1 , j + 1 while j < 5 do
begin
a [ i , j ] := i + j ;
b [ j , i ] := j - i
end end end ;

outreal ( 1 , sigma ( i , 1 , 10 , i * i ) ) ;
outstring ( 1 , "\n" ) ;
outreal ( 1 , sigma ( k , 1 , 100 , 1 / k ) ) ;
outstring ( 1 , "\n" ) ;
outreal ( 1 , sigma ( i , 1 , 3 , sigma ( j , 1 , 4 , a [ i , j ] * b [ j , i ] ) ) ) ;
outstring ( 1 , "\n" ) ;
outreal ( 1 , sigma ( n , 1 , 50 , 1 / ( n * ( n + 1 ) ) ) ) ;
outstring ( 1 , "\n" )
end
```

</details>

C compiler messages:

```
prog.c:202:13: error: conflicting types for ‘sigma_3’; have ‘void(void)’
  202 | static void sigma_3(void)
      |             ^~~~~~~
prog.c:131:13: note: previous definition of ‘sigma_3’ with type ‘struct desc(struct arg,  struct arg,  struct arg,  struct arg)’
  131 | struct desc sigma_3 /* local real procedure */
      |             ^~~~~~~
prog.c: In function ‘_thunk_5’:
prog.c:299:62: error: too many arguments to function ‘sigma_3’
  299 |       res.u.real_val = get_real((global_dsa = (void *)dsa_0, sigma_3(
      |                                                              ^~~~~~~
prog.c:202:13: note: declared here
  202 | static void sigma_3(void)
      |             ^~~~~~~
prog.c:299:60: error: invalid use of void expression
  299 |       res.u.real_val = get_real((global_dsa = (void *)dsa_0, sigma_3(
[... 86 lines in all, cut]
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
The program uses one procedure, `sigma`, which takes the index and the summand by name (`vok`), so the summand is re-evaluated for each index value. In Velm, array upper bounds and `gom` limits are exclusive. The arrays are therefore declared `[1:4, 1:5]` and `[1:5, 1:4]` to hold the elements you specified, and the loops run to the upper bound plus 1. I haven't compiled or run it.

```velm
soru
  tek i, j, k, n;
  tek hup a[1:4, 1:5], b[1:5, 1:4];

  wob dov sigma(x, lo, hi, term);
    vok x, term;
    tek x, lo, hi;
    wob term;
  soru
    wob s;
    s := 0;
    rax x := lo jeb 1 gom hi + 1 pul s := s + term;
    sigma := s
  nelo;

  rax i := 1 jeb 1 gom 4 pul
    rax j := 1 jeb 1 gom 5 pul
    soru
      a[i,j] := i + j;
      b[j,i] := j - i
    nelo;

  skr(1, sigma(i, 1, 10, i * i));
  sks(1, "\n");
  skr(1, sigma(k, 1, 100, 1 / k));
  sks(1, "\n");
  skr(1, sigma(i, 1, 3, sigma(j, 1, 4, a[i,j] * b[j,i])));
  sks(1, "\n");
  skr(1, sigma(n, 1, 50, 1 / (n * (n + 1))));
  sks(1, "\n")
nelo
```
````

</details>
