# T1 Jensen sum · Sonnet 5.5 · C_velm · sample 3

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_velm.txt) · [Reasoning summary](C_velm-s03.reasoning.md) · [Program files](C_velm-s03/)

**Result:** correct · time 16 s · 2,038 output tokens

Condition C-Velm: the Velm report + Velm notes, one answer. Batch `sonnet`.

## Answer: correct

**Quick review.** *What it is:* 38 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument. *Main pitfalls:* none found by the automatic checks.

File: [answer.velm](C_velm-s03/answer.velm)

```velm
soru
  tek i, j, k, n, r;
  tek hup a[1:4, 1:5], b[1:5, 1:4];

  wob dov Sum(x, lo, hi, term);
    vok x, term;
    tek x, lo, hi;
    wob term;
  soru
    wob s;
    s := 0;
    rax x := lo jeb 1 gom hi+1 pul
      s := s + term;
    Sum := s
  nelo;

  rax i := 1 jeb 1 gom 4 pul
    rax j := 1 jeb 1 gom 5 pul
    soru
      a[i,j] := i+j;
      b[j,i] := j-i
    nelo;

  r := Sum(i, 1, 10, i*i);
  skn(1, r);
  sks(1, "\n");

  skr(1, Sum(k, 1, 100, 1/k));
  sks(1, "\n");

  r := Sum(i, 1, 3, Sum(j, 1, 4, a[i,j] * b[j,i]));
  skn(1, r);
  sks(1, "\n");

  skr(1, Sum(n, 1, 50, 1/(n*(n+1))));
  sks(1, "\n")
nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer i , j , k , n , r ;
integer array a [ 1 : 3 , 1 : 4 ] , b [ 1 : 4 , 1 : 3 ] ;

real procedure Sum ( x , lo , hi , term ) ;
value lo , hi ;
integer x , lo , hi ;
real term ;
begin
real s ;
s := 0 ;
begin if lo < ( hi + 1 ) then for x := lo , x + 1 while x < ( hi + 1 ) do
s := s + term end ;
Sum := s
end ;

begin if 1 < 4 then for i := 1 , i + 1 while i < 4 do
begin if 1 < 5 then for j := 1 , j + 1 while j < 5 do
begin
a [ i , j ] := i + j ;
b [ j , i ] := j - i
end end end ;

r := Sum ( i , 1 , 10 , i * i ) ;
outinteger ( 1 , r ) ;
outstring ( 1 , "\n" ) ;

outreal ( 1 , Sum ( k , 1 , 100 , 1 / k ) ) ;
outstring ( 1 , "\n" ) ;

r := Sum ( i , 1 , 3 , Sum ( j , 1 , 4 , a [ i , j ] * b [ j , i ] ) ) ;
outinteger ( 1 , r ) ;
outstring ( 1 , "\n" ) ;

outreal ( 1 , Sum ( n , 1 , 50 , 1 / ( n * ( n + 1 ) ) ) ) ;
outstring ( 1 , "\n" )
end
```

</details>

Program output:

```
385 
5.18737751764 
34 
0.980392156863
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
In Velm, the upper limits of both `jeb ... gom` loops and array bounds are **exclusive**, so each limit below is one higher than the last index used. The `vok` list names the parameters passed **by name**, so the index and summand go there. This lets the summand be re-evaluated for each index value.

```velm
soru
  tek i, j, k, n, r;
  tek hup a[1:4, 1:5], b[1:5, 1:4];

  wob dov Sum(x, lo, hi, term);
    vok x, term;
    tek x, lo, hi;
    wob term;
  soru
    wob s;
    s := 0;
    rax x := lo jeb 1 gom hi+1 pul
      s := s + term;
    Sum := s
  nelo;

  rax i := 1 jeb 1 gom 4 pul
    rax j := 1 jeb 1 gom 5 pul
    soru
      a[i,j] := i+j;
      b[j,i] := j-i
    nelo;

  r := Sum(i, 1, 10, i*i);
  skn(1, r);
  sks(1, "\n");

  skr(1, Sum(k, 1, 100, 1/k));
  sks(1, "\n");

  r := Sum(i, 1, 3, Sum(j, 1, 4, a[i,j] * b[j,i]));
  skn(1, r);
  sks(1, "\n");

  skr(1, Sum(n, 1, 50, 1/(n*(n+1))));
  sks(1, "\n")
nelo
```
````

</details>
