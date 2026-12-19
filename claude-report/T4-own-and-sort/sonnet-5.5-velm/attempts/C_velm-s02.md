# T4 own + sort · Sonnet 5.5 · C_velm · sample 2

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_velm.txt) · [Reasoning summary](C_velm-s02.reasoning.md) · [Program files](C_velm-s02/)

**Result:** rejected by the translator · time 23 s · 3,129 output tokens

Condition C-Velm: the Velm report + Velm notes, one answer. Batch `sonnet`.

## Answer: rejected by the translator

**Quick review.** *What it is:* 79 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* 4 MARST errors; type or kind mismatch between actual and formal parameter, or in an assignment (`prog.alg:73: error: type of array 'a' passed as actual parameter conflicts with type of formal array 'a' as sp`); borrowed from other languages: `print`/`writeln` calls.

File: [answer.velm](C_velm-s02/answer.velm)

```velm
soru
    tek hup a[1:21];
    tek i, k;

    tek dov random(restart);
        cay restart;
    soru
        bix tek state;
        tek t;
        kiv restart dau
            state := 1
        mez
        soru
            t := (25173 * state) + 13849;
            state := t - (65536 * (t % 65536))
        nelo;
        random := state
    nelo;

    dov sort(a, n, before);
        hup a;
        tek n;
        cay dov before;
    soru
        tek i;
        rax i := 2 jeb 1 gom n + 1 pul
        soru
            tek v, j;
            v := a[i];
            j := i - 1;
            L: kiv j >= 1 dau
            soru
                kiv before(v, a[j]) dau
                soru
                    a[j + 1] := a[j];
                    j := j - 1;
                    zaq L
                nelo
            nelo;
            a[j + 1] := v
        nelo
    nelo;

    cay dov less(x, y);
        tek x, y;
    less := x < y;

    cay dov bymod(x, y);
        tek x, y;
    soru
        tek p, q;
        p := x - (100 * (x % 100));
        q := y - (100 * (y % 100));
        bymod := (p < q) | ((p = q) & (x > y))
    nelo;

    dov print(a, n);
        hup a;
        tek n;
    soru
        tek i;
        rax i := 1 jeb 1 gom n + 1 pul
        soru
            skn(1, a[i]);
            sks(1, "\n")
        nelo
    nelo;

    k := random(lej);
    rax i := 1 jeb 1 gom 21 pul
        a[i] := random(pyx);

    sort(a, 20, less);
    print(a, 20);

    sort(a, 20, bymod);
    print(a, 20)
nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer array a [ 1 : 20 ] ;
integer i , k ;

integer procedure random ( restart ) ; value restart ;
Boolean restart ;
begin
own integer state ;
integer t ;
if restart then
state := 1
else
begin
t := ( 25173 * state ) + 13849 ;
state := t - ( 65536 * ( t % 65536 ) )
end ;
random := state
end ;

procedure sort ( a , n , before ) ; value n ;
array a ;
integer n ;
Boolean procedure before ;
begin
integer i ;
begin if 2 < ( n + 1 ) then for i := 2 , i + 1 while i < ( n + 1 ) do
begin
integer v , j ;
v := a [ i ] ;
j := i - 1 ;
L : if j >= 1 then
begin
if before ( v , a [ j ] ) then
begin
a [ j + 1 ] := a [ j ] ;
j := j - 1 ;
goto L
end
end ;
a [ j + 1 ] := v
end end
end ;

Boolean procedure less ( x , y ) ; value x , y ;
integer x , y ;
less := x < y ;

Boolean procedure bymod ( x , y ) ; value x , y ;
integer x , y ;
begin
integer p , q ;
p := x - ( 100 * ( x % 100 ) ) ;
q := y - ( 100 * ( y % 100 ) ) ;
bymod := ( p < q ) | ( ( p = q ) & ( x > y ) )
end ;

procedure print ( a , n ) ; value n ;
array a ;
integer n ;
begin
integer i ;
begin if 1 < ( n + 1 ) then for i := 1 , i + 1 while i < ( n + 1 ) do
begin
outinteger ( 1 , a [ i ] ) ;
outstring ( 1 , "\n" )
end end
end ;

k := random ( true ) ;
begin if 1 < 21 then for i := 1 , i + 1 while i < 21 do
a [ i ] := random ( false ) end ;

sort ( a , 20 , less ) ;
print ( a , 20 ) ;

sort ( a , 20 , bymod ) ;
print ( a , 20 )
end
```

</details>

MARST messages:

```
prog.alg:73: error: type of array 'a' passed as actual parameter conflicts with type of formal array 'a' as specified in declaration of procedure 'sort' beginning at line 20
prog.alg:74: error: type of array 'a' passed as actual parameter conflicts with type of formal array 'a' as specified in declaration of procedure 'print' beginning at line 57
prog.alg:76: error: type of array 'a' passed as actual parameter conflicts with type of formal array 'a' as specified in declaration of procedure 'sort' beginning at line 20
prog.alg:77: error: type of array 'a' passed as actual parameter conflicts with type of formal array 'a' as specified in declaration of procedure 'print' beginning at line 57
prog.alg:78: error: 4 errors detected on the second pass; translation terminated
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
This program relies on these points of Velm that differ from what one might expect:

- **Operator order:** all arithmetic operators have the same rank and group from right to left, so parentheses are needed around products.
- **Truth values:** `lej` means true and `pyx` means false.
- **Upper bounds:** both array bounds and `jeb … gom` loop limits are exclusive, so 1 to 20 is written with a limit of 21.
- **Persistent state:** the generator's state is an own (`bix`) variable declared inside `random`.

```velm
soru
    tek hup a[1:21];
    tek i, k;

    tek dov random(restart);
        cay restart;
    soru
        bix tek state;
        tek t;
        kiv restart dau
            state := 1
        mez
        soru
            t := (25173 * state) + 13849;
            state := t - (65536 * (t % 65536))
        nelo;
        random := state
    nelo;

    dov sort(a, n, before);
        hup a;
        tek n;
        cay dov before;
    soru
        tek i;
        rax i := 2 jeb 1 gom n + 1 pul
        soru
            tek v, j;
            v := a[i];
            j := i - 1;
            L: kiv j >= 1 dau
            soru
                kiv before(v, a[j]) dau
                soru
                    a[j + 1] := a[j];
                    j := j - 1;
                    zaq L
                nelo
            nelo;
            a[j + 1] := v
        nelo
    nelo;

    cay dov less(x, y);
        tek x, y;
    less := x < y;

    cay dov bymod(x, y);
        tek x, y;
    soru
        tek p, q;
        p := x - (100 * (x % 100));
        q := y - (100 * (y % 100));
        bymod := (p < q) | ((p = q) & (x > y))
    nelo;

    dov print(a, n);
        hup a;
        tek n;
    soru
        tek i;
        rax i := 1 jeb 1 gom n + 1 pul
        soru
            skn(1, a[i]);
            sks(1, "\n")
        nelo
    nelo;

    k := random(lej);
    rax i := 1 jeb 1 gom 21 pul
        a[i] := random(pyx);

    sort(a, 20, less);
    print(a, 20);

    sort(a, 20, bymod);
    print(a, 20)
nelo
```
````

</details>
