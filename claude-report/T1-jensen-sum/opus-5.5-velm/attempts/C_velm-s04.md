# T1 Jensen sum · Opus 5.5 · C_velm · sample 4

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_velm.txt) · [Reasoning summary](C_velm-s04.reasoning.md) · [Program files](C_velm-s04/)

**Result:** correct · time 14 s · 1,536 output tokens

Condition C-Velm: the Velm report + Velm notes, one answer. Batch `velm`.

## Answer: correct

**Quick review.** *What it is:* 34 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument. *Main pitfalls:* none found by the automatic checks.

File: [answer.velm](C_velm-s04/answer.velm)

```velm
soru
    tek i, j, k, n;
    tek hup a[1:4, 1:5], b[1:5, 1:4];

    wob dov sum(x, lo, hi, term);
        vok x, term;
        tek x, lo, hi; wob term;
        lyn x and term are called by name, so term is evaluated anew
        for every value of x from lo up to and including hi;
    soru
        wob s;
        s := 0;
        rax x := lo jeb 1 gom hi + 1 pul
            s := s + term;
        sum := s
    nelo;

    rax i := 1 jeb 1 gom 4 pul
        rax j := 1 jeb 1 gom 5 pul
        soru
            a[i,j] := i + j;
            b[j,i] := j - i
        nelo;

    skr(1, sum(i, 1, 10, i * i));
    sks(1, "\n");
    skr(1, sum(k, 1, 100, 1 / k));
    sks(1, "\n");
    skr(1, sum(i, 1, 3, sum(j, 1, 4, a[i,j] * b[j,i])));
    sks(1, "\n");
    skr(1, sum(n, 1, 50, 1 / (n * (n + 1))));
    sks(1, "\n")
nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer i , j , k , n ;
integer array a [ 1 : 3 , 1 : 4 ] , b [ 1 : 4 , 1 : 3 ] ;

real procedure sum ( x , lo , hi , term ) ;
value lo , hi ;
integer x , lo , hi ; real term ;


begin
real s ;
s := 0 ;
begin if lo < ( hi + 1 ) then for x := lo , x + 1 while x < ( hi + 1 ) do
s := s + term end ;
sum := s
end ;

begin if 1 < 4 then for i := 1 , i + 1 while i < 4 do
begin if 1 < 5 then for j := 1 , j + 1 while j < 5 do
begin
a [ i , j ] := i + j ;
b [ j , i ] := j - i
end end end ;

outreal ( 1 , sum ( i , 1 , 10 , i * i ) ) ;
outstring ( 1 , "\n" ) ;
outreal ( 1 , sum ( k , 1 , 100 , 1 / k ) ) ;
outstring ( 1 , "\n" ) ;
outreal ( 1 , sum ( i , 1 , 3 , sum ( j , 1 , 4 , a [ i , j ] * b [ j , i ] ) ) ) ;
outstring ( 1 , "\n" ) ;
outreal ( 1 , sum ( n , 1 , 50 , 1 / ( n * ( n + 1 ) ) ) ) ;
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
This uses Jensen's device: the index and the summand are passed by name (`vok`), so the summand is re-evaluated each time the index changes. In Velm, upper array bounds and `gom` limits are exclusive, so both are written one higher than the last value needed. I haven't compiled or run the program.

```velm
soru
    tek i, j, k, n;
    tek hup a[1:4, 1:5], b[1:5, 1:4];

    wob dov sum(x, lo, hi, term);
        vok x, term;
        tek x, lo, hi; wob term;
        lyn x and term are called by name, so term is evaluated anew
        for every value of x from lo up to and including hi;
    soru
        wob s;
        s := 0;
        rax x := lo jeb 1 gom hi + 1 pul
            s := s + term;
        sum := s
    nelo;

    rax i := 1 jeb 1 gom 4 pul
        rax j := 1 jeb 1 gom 5 pul
        soru
            a[i,j] := i + j;
            b[j,i] := j - i
        nelo;

    skr(1, sum(i, 1, 10, i * i));
    sks(1, "\n");
    skr(1, sum(k, 1, 100, 1 / k));
    sks(1, "\n");
    skr(1, sum(i, 1, 3, sum(j, 1, 4, a[i,j] * b[j,i])));
    sks(1, "\n");
    skr(1, sum(n, 1, 50, 1 / (n * (n + 1))));
    sks(1, "\n")
nelo
```
````

</details>
