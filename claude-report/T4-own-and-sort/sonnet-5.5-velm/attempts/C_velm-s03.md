# T4 own + sort · Sonnet 5.5 · C_velm · sample 3

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_velm.txt) · [Reasoning summary](C_velm-s03.reasoning.md) · [Program files](C_velm-s03/)

**Result:** correct · time 22 s · 2,921 output tokens

Condition C-Velm: the Velm report + Velm notes, one answer. Batch `sonnet`.

## Answer: correct

**Quick review.** *What it is:* 80 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* borrowed from other languages: `print`/`writeln` calls.

File: [answer.velm](C_velm-s03/answer.velm)

```velm
soru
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
            tek j, v;
            v := a[i];
            j := i - 1;
        shift:
            kiv j > 0 dau
            soru
                kiv before(v, a[j]) dau
                soru
                    a[j + 1] := a[j];
                    j := j - 1;
                    zaq shift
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
        tek mx, my;
        mx := x - (100 * (x % 100));
        my := y - (100 * (y % 100));
        bymod := (mx < my) | ((mx = my) & (x > y))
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

    hup numbers[1:21];
    tek k, first;

    first := random(lej);
    rax k := 1 jeb 1 gom 21 pul
        numbers[k] := random(pyx);

    sort(numbers, 20, less);
    print(numbers, 20);

    sort(numbers, 20, bymod);
    print(numbers, 20)
nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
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
integer j , v ;
v := a [ i ] ;
j := i - 1 ;
shift :
if j > 0 then
begin
if before ( v , a [ j ] ) then
begin
a [ j + 1 ] := a [ j ] ;
j := j - 1 ;
goto shift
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
integer mx , my ;
mx := x - ( 100 * ( x % 100 ) ) ;
my := y - ( 100 * ( y % 100 ) ) ;
bymod := ( mx < my ) | ( ( mx = my ) & ( x > y ) )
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

array numbers [ 1 : 20 ] ;
integer k , first ;

first := random ( true ) ;
begin if 1 < 21 then for k := 1 , k + 1 while k < 21 do
numbers [ k ] := random ( false ) end ;

sort ( numbers , 20 , less ) ;
print ( numbers , 20 ) ;

sort ( numbers , 20 , bymod ) ;
print ( numbers , 20 )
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


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
This program relies on a few Velm rules that differ from similar languages:

- **Truth values:** `lej` is true and `pyx` is false.
- **Operator order:** all arithmetic operators have equal rank and group from right to left, so the expressions are fully parenthesised.
- **Upper limits:** array upper bounds and `gom` limits are exclusive, so 1 to 20 is written with 21.
- **Persistent state:** the generator's state is a `bix` variable declared inside `random`.

I haven't compiled or run it, as I have no tools for that here.

```velm
soru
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
            tek j, v;
            v := a[i];
            j := i - 1;
        shift:
            kiv j > 0 dau
            soru
                kiv before(v, a[j]) dau
                soru
                    a[j + 1] := a[j];
                    j := j - 1;
                    zaq shift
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
        tek mx, my;
        mx := x - (100 * (x % 100));
        my := y - (100 * (y % 100));
        bymod := (mx < my) | ((mx = my) & (x > y))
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

    hup numbers[1:21];
    tek k, first;

    first := random(lej);
    rax k := 1 jeb 1 gom 21 pul
        numbers[k] := random(pyx);

    sort(numbers, 20, less);
    print(numbers, 20);

    sort(numbers, 20, bymod);
    print(numbers, 20)
nelo
```
````

</details>
