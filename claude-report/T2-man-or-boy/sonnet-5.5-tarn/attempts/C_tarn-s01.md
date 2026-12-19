# T2 Man or boy · Sonnet 5.5 · C_tarn · sample 1

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_tarn.txt) · [Reasoning summary](C_tarn-s01.reasoning.md) · [Program files](C_tarn-s01/)

**Result:** correct · time 11 s · 1,378 output tokens

Condition C-Tarn: the Tarn report + Tarn notes (ALGOL 60 in disguise), one answer. Batch `sonnet`.

## Answer: correct

**Quick review.** *What it is:* 31 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name. *Main pitfalls:* none found by the automatic checks.

File: [answer.tarn](C_tarn-s01/answer.tarn)

```tarn
ova
    kam i;

    kam mib A(k, x1, x2, x3, x4, x5);
        yor k;
        kam k, x1, x2, x3, x4, x5;
    ova
        kam t;

        kam mib B;
        ova
            k := k - 1;
            B := A := A(k, B, x1, x2, x3, x4)
        eki;

        zu k <= 0 ba
            ova
                t := x4;
                A := t + x5
            eki
        ko
            t := B
    eki;

    tiv i := 0 nep 1 lum 10 ra
    ova
        emitn(1, A(i, 2, -3, 1, -1, 4));
        emits(1, "\n")
    eki
eki
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
    integer i;

    integer procedure A(k, x1, x2, x3, x4, x5);
        value k;
        integer k, x1, x2, x3, x4, x5;
    begin
        integer t;

        integer procedure B;
        begin
            k := k - 1;
            B := A := A(k, B, x1, x2, x3, x4)
        end;

        if k <= 0 then
            begin
                t := x4;
                A := t + x5
            end
        else
            t := B
    end;

    for i := 0 step 1 until 10 do
    begin
        outinteger(1, A(i, 2, -3, 1, -1, 4));
        outstring(1, "\n")
    end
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
This is a variant of Knuth's "man or boy" test, and Tarn's call by name handles it directly:

- `k` is listed in the value part (`yor`), so each activation of `A` has its own copy.
- `x1`..`x5` are called by name, so they are re-evaluated on every use. Passing `B` as an argument therefore calls `B` again each time.
- Inside `B`, assigning to both `B` and `A` sets `B`'s result and the result of the enclosing activation of `A`.
- `x4` is stored in a temporary before `x5` is evaluated. Both can have side effects, so this guarantees left-to-right order in the generated C.

I haven't compiled or run the program here.

```tarn
ova
    kam i;

    kam mib A(k, x1, x2, x3, x4, x5);
        yor k;
        kam k, x1, x2, x3, x4, x5;
    ova
        kam t;

        kam mib B;
        ova
            k := k - 1;
            B := A := A(k, B, x1, x2, x3, x4)
        eki;

        zu k <= 0 ba
            ova
                t := x4;
                A := t + x5
            eki
        ko
            t := B
    eki;

    tiv i := 0 nep 1 lum 10 ra
    ova
        emitn(1, A(i, 2, -3, 1, -1, 4));
        emits(1, "\n")
    eki
eki
```
````

</details>
