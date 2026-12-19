# T2 Man or boy · Sonnet 5.5 · C_tarn · sample 3

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_tarn.txt) · [Reasoning summary](C_tarn-s03.reasoning.md) · [Program files](C_tarn-s03/)

**Result:** correct · time 10 s · 1,194 output tokens

Condition C-Tarn: the Tarn report + Tarn notes (ALGOL 60 in disguise), one answer. Batch `sonnet`.

## Answer: correct

**Quick review.** *What it is:* 24 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name. *Main pitfalls:* none found by the automatic checks.

File: [answer.tarn](C_tarn-s03/answer.tarn)

```tarn
ova
    kam i;

    kam mib A(k, x1, x2, x3, x4, x5);
        yor k;
        kam k, x1, x2, x3, x4, x5;
    ova
        kam mib B;
        ova
            k := k - 1;
            B := A := A(k, B, x1, x2, x3, x4)
        eki;

        zu k <= 0 ba A := x4 + x5
        ko B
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
        integer procedure B;
        begin
            k := k - 1;
            B := A := A(k, B, x1, x2, x3, x4)
        end;

        if k <= 0 then A := x4 + x5
        else B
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
This is Knuth's "man or boy" test with different starting arguments. Tarn supports it directly:

- **Call by name:** `x1` to `x5` are not listed in a `yor` part, so they are re-evaluated every time they are used.
- **Call by value:** `k` is listed in the `yor` part, so each activation of `A` has its own copy.
- **Nested function:** `B` is declared inside `A`. It can decrease that activation's `k` and set that activation's result.

```tarn
ova
    kam i;

    kam mib A(k, x1, x2, x3, x4, x5);
        yor k;
        kam k, x1, x2, x3, x4, x5;
    ova
        kam mib B;
        ova
            k := k - 1;
            B := A := A(k, B, x1, x2, x3, x4)
        eki;

        zu k <= 0 ba A := x4 + x5
        ko B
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
