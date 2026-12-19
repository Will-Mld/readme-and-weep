# T4 own + sort · Sonnet 5.5 · C_velm · sample 1

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_velm.txt) · [Reasoning summary](C_velm-s01.reasoning.md) · [Program files](C_velm-s01/)

**Result:** correct · time 22 s · 3,127 output tokens

Condition C-Velm: the Velm report + Velm notes, one answer. Batch `sonnet`.

## Answer: correct

**Quick review.** *What it is:* 80 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* borrowed from other languages: `print`/`writeln` calls.

File: [answer.velm](C_velm-s01/answer.velm)

```velm
soru
    tek hup v[1:21];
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
            state := t - ((t % 65536) * 65536)
            nelo;
        random := state
    nelo;

    cay dov ascending(x, y);
    tek x, y;
    ascending := x < y;

    cay dov bymod(x, y);
    tek x, y;
    soru
        tek p, q;
        p := x - ((x % 100) * 100);
        q := y - ((y % 100) * 100);
        bymod := (p < q) | ((p = q) & (x > y))
    nelo;

    dov sort(a, n, before);
    tek hup a;
    tek n;
    cay dov before;
    soru
        tek m;
        rax m := 2 jeb 1 gom n + 1 pul
            soru
                tek key, j;
                key := a[m];
                j := m - 1;
            next:
                kiv j > 0 dau
                    soru
                    kiv before(key, a[j]) dau
                        soru
                        a[j + 1] := a[j];
                        j := j - 1;
                        zaq next
                        nelo
                    nelo;
                a[j + 1] := key
            nelo
    nelo;

    dov print(a, n);
    tek hup a;
    tek n;
    soru
        tek m;
        rax m := 1 jeb 1 gom n + 1 pul
            soru
            skn(1, a[m]);
            sks(1, "\n")
            nelo
    nelo;

    k := random(lej);
    rax i := 1 jeb 1 gom 21 pul
        v[i] := random(pyx);

    sort(v, 20, ascending);
    print(v, 20);

    sort(v, 20, bymod);
    print(v, 20)
nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer array v [ 1 : 20 ] ;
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
state := t - ( ( t % 65536 ) * 65536 )
end ;
random := state
end ;

Boolean procedure ascending ( x , y ) ; value x , y ;
integer x , y ;
ascending := x < y ;

Boolean procedure bymod ( x , y ) ; value x , y ;
integer x , y ;
begin
integer p , q ;
p := x - ( ( x % 100 ) * 100 ) ;
q := y - ( ( y % 100 ) * 100 ) ;
bymod := ( p < q ) | ( ( p = q ) & ( x > y ) )
end ;

procedure sort ( a , n , before ) ; value n ;
integer array a ;
integer n ;
Boolean procedure before ;
begin
integer m ;
begin if 2 < ( n + 1 ) then for m := 2 , m + 1 while m < ( n + 1 ) do
begin
integer key , j ;
key := a [ m ] ;
j := m - 1 ;
next :
if j > 0 then
begin
if before ( key , a [ j ] ) then
begin
a [ j + 1 ] := a [ j ] ;
j := j - 1 ;
goto next
end
end ;
a [ j + 1 ] := key
end end
end ;

procedure print ( a , n ) ; value n ;
integer array a ;
integer n ;
begin
integer m ;
begin if 1 < ( n + 1 ) then for m := 1 , m + 1 while m < ( n + 1 ) do
begin
outinteger ( 1 , a [ m ] ) ;
outstring ( 1 , "\n" )
end end
end ;

k := random ( true ) ;
begin if 1 < 21 then for i := 1 , i + 1 while i < 21 do
v [ i ] := random ( false ) end ;

sort ( v , 20 , ascending ) ;
print ( v , 20 ) ;

sort ( v , 20 , bymod ) ;
print ( v , 20 )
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
This program uses insertion sort. It accounts for these Velm rules:

- `lej` is true and `pyx` is false.
- Array upper bounds and `gom` limits are exclusive.
- Arithmetic operators have equal rank and group from right to left, so expressions are parenthesized.
- The generator state is an own (`bix`) variable inside `random`.

I haven't compiled or run it. Each number is printed with the trailing space that `skn` adds, followed by a line break.

```velm
soru
    tek hup v[1:21];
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
            state := t - ((t % 65536) * 65536)
            nelo;
        random := state
    nelo;

    cay dov ascending(x, y);
    tek x, y;
    ascending := x < y;

    cay dov bymod(x, y);
    tek x, y;
    soru
        tek p, q;
        p := x - ((x % 100) * 100);
        q := y - ((y % 100) * 100);
        bymod := (p < q) | ((p = q) & (x > y))
    nelo;

    dov sort(a, n, before);
    tek hup a;
    tek n;
    cay dov before;
    soru
        tek m;
        rax m := 2 jeb 1 gom n + 1 pul
            soru
                tek key, j;
                key := a[m];
                j := m - 1;
            next:
                kiv j > 0 dau
                    soru
                    kiv before(key, a[j]) dau
                        soru
                        a[j + 1] := a[j];
                        j := j - 1;
                        zaq next
                        nelo
                    nelo;
                a[j + 1] := key
            nelo
    nelo;

    dov print(a, n);
    tek hup a;
    tek n;
    soru
        tek m;
        rax m := 1 jeb 1 gom n + 1 pul
            soru
            skn(1, a[m]);
            sks(1, "\n")
            nelo
    nelo;

    k := random(lej);
    rax i := 1 jeb 1 gom 21 pul
        v[i] := random(pyx);

    sort(v, 20, ascending);
    print(v, 20);

    sort(v, 20, bymod);
    print(v, 20)
nelo
```
````

</details>
