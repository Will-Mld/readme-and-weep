# T1 Jensen sum · Sonnet 5.5 · C_velm · sample 2

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_velm.txt) · [Reasoning summary](C_velm-s02.reasoning.md) · [Program files](C_velm-s02/)

**Result:** correct · time 16 s · 1,981 output tokens

Condition C-Velm: the Velm report + Velm notes, one answer. Batch `sonnet`.

## Answer: correct

**Quick review.** *What it is:* 36 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument. *Main pitfalls:* none found by the automatic checks.

File: [answer.velm](C_velm-s02/answer.velm)

```velm
soru
    tek i, j, k, n;
    hup a[1:4, 1:5], b[1:5, 1:4];

    wob dov Sum(index, lo, hi, term);
        vok index, term;
        tek index, lo, hi;
        wob term;
    soru
        wob s;
        s := 0;
        rax index := lo jeb 1 gom hi + 1 pul
            s := s + term;
        Sum := s
    nelo;

    rax i := 1 jeb 1 gom 4 pul
        rax j := 1 jeb 1 gom 5 pul
        soru
            a[i, j] := i + j;
            b[j, i] := j - i
        nelo;

    skn(1, entier(Sum(i, 1, 10, i * i) + 0.5));
    sks(1, "\n");

    skr(1, Sum(k, 1, 100, 1 / k));
    sks(1, "\n");

    skn(1, entier(Sum(i, 1, 3, Sum(j, 1, 4, a[i, j] * b[j, i])) + 0.5));
    sks(1, "\n");

    skr(1, Sum(n, 1, 50, 1 / (n * (n + 1))));
    sks(1, "\n")
nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer i , j , k , n ;
array a [ 1 : 3 , 1 : 4 ] , b [ 1 : 4 , 1 : 3 ] ;

real procedure Sum ( index , lo , hi , term ) ;
value lo , hi ;
integer index , lo , hi ;
real term ;
begin
real s ;
s := 0 ;
begin if lo < ( hi + 1 ) then for index := lo , index + 1 while index < ( hi + 1 ) do
s := s + term end ;
Sum := s
end ;

begin if 1 < 4 then for i := 1 , i + 1 while i < 4 do
begin if 1 < 5 then for j := 1 , j + 1 while j < 5 do
begin
a [ i , j ] := i + j ;
b [ j , i ] := j - i
end end end ;

outinteger ( 1 , entier ( Sum ( i , 1 , 10 , i * i ) + 0.5 ) ) ;
outstring ( 1 , "\n" ) ;

outreal ( 1 , Sum ( k , 1 , 100 , 1 / k ) ) ;
outstring ( 1 , "\n" ) ;

outinteger ( 1 , entier ( Sum ( i , 1 , 3 , Sum ( j , 1 , 4 , a [ i , j ] * b [ j , i ] ) ) + 0.5 ) ) ;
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
```velm
soru
    tek i, j, k, n;
    hup a[1:4, 1:5], b[1:5, 1:4];

    wob dov Sum(index, lo, hi, term);
        vok index, term;
        tek index, lo, hi;
        wob term;
    soru
        wob s;
        s := 0;
        rax index := lo jeb 1 gom hi + 1 pul
            s := s + term;
        Sum := s
    nelo;

    rax i := 1 jeb 1 gom 4 pul
        rax j := 1 jeb 1 gom 5 pul
        soru
            a[i, j] := i + j;
            b[j, i] := j - i
        nelo;

    skn(1, entier(Sum(i, 1, 10, i * i) + 0.5));
    sks(1, "\n");

    skr(1, Sum(k, 1, 100, 1 / k));
    sks(1, "\n");

    skn(1, entier(Sum(i, 1, 3, Sum(j, 1, 4, a[i, j] * b[j, i])) + 0.5));
    sks(1, "\n");

    skr(1, Sum(n, 1, 50, 1 / (n * (n + 1))));
    sks(1, "\n")
nelo
```
````

</details>
