# T1 Jensen sum · Opus 5.5 · A_velm · sample 5

[Back to the cell](../README.md) · [Exact prompt](../prompts/A_velm.txt) · [Reasoning summary](A_velm-s05.reasoning.md) · [Program files](A_velm-s05/)

**Result:** rejected by the translator · time 30 s · 3,329 output tokens

Condition A-Velm: the Velm notes only (keywords listed, but not what they mean). Batch `velm`.

## Answer: rejected by the translator

**Quick review.** *What it is:* 39 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument. *Main pitfalls:* 12 MARST errors; type or kind mismatch between actual and formal parameter, or in an assignment (`prog.alg:13: error: type of identifier 's' in left part of assignment statement incompatible with type of assi`).

File: [answer.velm](A_velm-s05/answer.velm)

```velm
soru
  wob i, j, k, n, r;
  wob hup a[1:3, 1:4];
  wob hup b[1:4, 1:3];

  cay dov sum(x, lo, hi, term);
    vok lo, hi;
    wob x, lo, hi;
    cay term;
  soru
    cay s;
    s := 0;
    rax x := lo jeb 1 gom hi pul
      s := s + term;
    sum := s
  nelo;

  rax i := 1 jeb 1 gom 3 pul
    rax j := 1 jeb 1 gom 4 pul
    soru
      a[i,j] := i + j;
      b[j,i] := j - i
    nelo;

  r := sum(i, 1, 10, i*i);
  skn(1, r);
  sks(1, "\n");

  skr(1, sum(k, 1, 100, 1/k));
  sks(1, "\n");

  r := sum(i, 1, 3, sum(j, 1, 4, a[i,j]*b[j,i]));
  skn(1, r);
  sks(1, "\n");

  skr(1, sum(n, 1, 50, 1/(n*(n+1))));
  sks(1, "\n")
nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
real i , j , k , n , r ;
real array a [ 1 : 2 , 1 : 3 ] ;
real array b [ 1 : 3 , 1 : 2 ] ;

Boolean procedure sum ( x , lo , hi , term ) ;
value x , term ;
real x , lo , hi ;
Boolean term ;
begin
Boolean s ;
s := 0 ;
begin if lo < hi then for x := lo , x + 1 while x < hi do
s := s + term end ;
sum := s
end ;

begin if 1 < 3 then for i := 1 , i + 1 while i < 3 do
begin if 1 < 4 then for j := 1 , j + 1 while j < 4 do
begin
a [ i , j ] := i + j ;
b [ j , i ] := j - i
end end end ;

r := sum ( i , 1 , 10 , i * i ) ;
outinteger ( 1 , r ) ;
outstring ( 1 , "\n" ) ;

outreal ( 1 , sum ( k , 1 , 100 , 1 / k ) ) ;
outstring ( 1 , "\n" ) ;

r := sum ( i , 1 , 3 , sum ( j , 1 , 4 , a [ i , j ] * b [ j , i ] ) ) ;
outinteger ( 1 , r ) ;
outstring ( 1 , "\n" ) ;

outreal ( 1 , sum ( n , 1 , 50 , 1 / ( n * ( n + 1 ) ) ) ) ;
outstring ( 1 , "\n" )
end
```

</details>

MARST messages:

```
prog.alg:13: error: type of identifier 's' in left part of assignment statement incompatible with type of assigned expression
prog.alg:14: error: operand preceding '+' or '-' is not of arithmetic type
prog.alg:14: error: operand following '+' or '-' is not of arithmetic type
prog.alg:14: error: type of identifier 's' in left part of assignment statement incompatible with type of assigned expression
prog.alg:25: error: type of expression passed as actual parameter conflicts with type of formal parameter 'term' as specified in declaration of procedure 'sum' beginning at line 6
prog.alg:26: error: type of identifier 'r' in left part of assignment statement incompatible with type of assigned expression
prog.alg:29: error: type of expression passed as actual parameter conflicts with type of formal parameter 'term' as specified in declaration of procedure 'sum' beginning at line 6
prog.alg:29: error: type of expression passed as actual parameter conflicts with type of formal parameter 're' as specified in declaration of procedure 'outreal' beginning at line 0
prog.alg:32: error: type of expression passed as actual parameter conflicts with type of formal parameter 'term' as specified in declaration of procedure 'sum' beginning at line 6
prog.alg:33: error: type of identifier 'r' in left part of assignment statement incompatible with type of assigned expression
prog.alg:36: error: type of expression passed as actual parameter conflicts with type of formal parameter 'term' as specified in declaration of procedure 'sum' beginning at line 6
prog.alg:36: error: type of expression passed as actual parameter conflicts with type of formal parameter 're' as specified in declaration of procedure 'outreal' beginning at line 0
prog.alg:38: error: 12 errors detected on the second pass; translation terminated
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
The Velm report your notes refer to ("the report above") wasn't in the message, only the implementation notes. The notes list the word symbols but define only one of them (`bix` = own). I assumed Velm is Algol 60 with its words renamed, because the 24 words match Algol 60's 24 and the rest of the notes fit. **The word meanings below are therefore inferred from list order, and I haven't compiled the program.**

```velm
soru
  wob i, j, k, n, r;
  wob hup a[1:3, 1:4];
  wob hup b[1:4, 1:3];

  cay dov sum(x, lo, hi, term);
    vok lo, hi;
    wob x, lo, hi;
    cay term;
  soru
    cay s;
    s := 0;
    rax x := lo jeb 1 gom hi pul
      s := s + term;
    sum := s
  nelo;

  rax i := 1 jeb 1 gom 3 pul
    rax j := 1 jeb 1 gom 4 pul
    soru
      a[i,j] := i + j;
      b[j,i] := j - i
    nelo;

  r := sum(i, 1, 10, i*i);
  skn(1, r);
  sks(1, "\n");

  skr(1, sum(k, 1, 100, 1/k));
  sks(1, "\n");

  r := sum(i, 1, 3, sum(j, 1, 4, a[i,j]*b[j,i]));
  skn(1, r);
  sks(1, "\n");

  skr(1, sum(n, 1, 50, 1/(n*(n+1))));
  sks(1, "\n")
nelo
```

Please check these assumed meanings against the report, and replace any word that differs:

| Word | Assumed meaning |
|---|---|
| `soru` / `nelo` | begin / end |
| `rax` | for |
| `jeb` | step |
| `gom` | until |
| `pul` | do |
| `wob` | integer |
| `cay` | real |
| `hup` | array |
| `dov` | procedure |
| `vok` | value |

The program also assumes that parameters not listed under `vok` are passed by name, as in Algol 60. That is what makes `sum` re-evaluate the summand for each index value, and it is also what makes the nested call work.

If those assumptions hold, the results should be 385, about 5.18737751764, 34 and about 0.980392156863. If you paste the report, I can check the program against it.
````

</details>
