# T2 Man or boy · Sonnet 5.5 · C_velm · sample 3

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_velm.txt) · [Reasoning summary](C_velm-s03.reasoning.md) · [Program files](C_velm-s03/)

**Result:** correct · time 14 s · 1,840 output tokens

Condition C-Velm: the Velm report + Velm notes, one answer. Batch `sonnet`.

## Answer: correct

**Quick review.** *What it is:* 31 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name. *Main pitfalls:* none found by the automatic checks.

File: [answer.velm](C_velm-s03/answer.velm)

```velm
soru
    tek i;

    tek dov A(k, x1, x2, x3, x4, x5);
        vok x1, x2, x3, x4, x5;
        tek k, x1, x2, x3, x4, x5;
    soru
        tek t;

        tek dov B;
        soru
            k := k - 1;
            B := A := A(k, B, x1, x2, x3, x4)
        nelo;

        kiv k <= 0 dau
        soru
            t := x4;
            A := t + x5
        nelo
        mez
            t := B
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
integer t ;

integer procedure B ;
begin
k := k - 1 ;
B := A := A ( k , B , x1 , x2 , x3 , x4 )
end ;

if k <= 0 then
begin
t := x4 ;
A := t + x5
end
else
t := B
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
This is a variant of Knuth's "man or boy" test. The program relies on these points of Velm:

- **Parameter passing:** `vok` lists the parameters passed **by name**, so `x1`..`x5` are listed there. `k` is left out, so each activation gets its own copy.
- **Loop bound:** the upper bound of `jeb ... gom` is exclusive, so `gom 11` runs `i` from 0 to 10.
- **Evaluation order:** `x4` is evaluated into a local variable before `x5`. Both can have side effects, so this fixes their order.

```velm
soru
    tek i;

    tek dov A(k, x1, x2, x3, x4, x5);
        vok x1, x2, x3, x4, x5;
        tek k, x1, x2, x3, x4, x5;
    soru
        tek t;

        tek dov B;
        soru
            k := k - 1;
            B := A := A(k, B, x1, x2, x3, x4)
        nelo;

        kiv k <= 0 dau
        soru
            t := x4;
            A := t + x5
        nelo
        mez
            t := B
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
