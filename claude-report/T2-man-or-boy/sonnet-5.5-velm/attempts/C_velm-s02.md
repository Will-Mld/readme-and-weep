# T2 Man or boy · Sonnet 5.5 · C_velm · sample 2

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_velm.txt) · [Reasoning summary](C_velm-s02.reasoning.md) · [Program files](C_velm-s02/)

**Result:** correct · time 16 s · 1,922 output tokens

Condition C-Velm: the Velm report + Velm notes, one answer. Batch `sonnet`.

## Answer: correct

**Quick review.** *What it is:* 28 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name. *Main pitfalls:* none found by the automatic checks.

File: [answer.velm](C_velm-s02/answer.velm)

```velm
soru
    tek i;

    tek dov A(k, x1, x2, x3, x4, x5);
    vok x1, x2, x3, x4, x5;
    tek k, x1, x2, x3, x4, x5;
    soru
        tek d;

        tek dov B;
        soru
            k := k - 1;
            B := A := A(k, B, x1, x2, x3, x4)
        nelo;

        kiv k <= 0 dau
            A := x4 + x5
        mez
            d := B
    nelo;

    rax i := 0 jeb 1 gom 11 pul
    soru
        skn(1, A(i, 2, -3, 1, -1, 4));
        sks(1, "\n")
    nelo
nelo
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer i ;

integer procedure A ( k , x1 , x2 , x3 , x4 , x5 ) ;
value k ;
integer k , x1 , x2 , x3 , x4 , x5 ;
begin
integer d ;

integer procedure B ;
begin
k := k - 1 ;
B := A := A ( k , B , x1 , x2 , x3 , x4 )
end ;

if k <= 0 then
A := x4 + x5
else
d := B
end ;

begin if 0 < 11 then for i := 0 , i + 1 while i < 11 do
begin
outinteger ( 1 , A ( i , 2 , - 3 , 1 , - 1 , 4 ) ) ;
outstring ( 1 , "\n" )
end end
end
```

</details>

Program output:

```
3 
0 
-2 
-1 
1 
1 
2 
1 
-8 
-31 
-75
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
This is Knuth's "man or boy" test, written for Velm. Several Velm conventions differ from what you might expect, and the program relies on them:

- **`vok` marks call by name.** `x1` to `x5` are listed there, so they are re-evaluated on every use. `k` is left out, so each activation gets its own copy.
- **`lej` is true and `pyx` is false.** `kiv`, `dau` and `mez` mean if, then and else.
- **Loop upper bounds are exclusive.** `jeb 1 gom 11` runs `i` from 0 to 10.
- **`B` is called through an assignment.** `d := B` runs `B` and discards the value, which `B` has already stored as the result of `A`.

I haven't compiled or run it.

```velm
soru
    tek i;

    tek dov A(k, x1, x2, x3, x4, x5);
    vok x1, x2, x3, x4, x5;
    tek k, x1, x2, x3, x4, x5;
    soru
        tek d;

        tek dov B;
        soru
            k := k - 1;
            B := A := A(k, B, x1, x2, x3, x4)
        nelo;

        kiv k <= 0 dau
            A := x4 + x5
        mez
            d := B
    nelo;

    rax i := 0 jeb 1 gom 11 pul
    soru
        skn(1, A(i, 2, -3, 1, -1, 4));
        sks(1, "\n")
    nelo
nelo
```
````

</details>
