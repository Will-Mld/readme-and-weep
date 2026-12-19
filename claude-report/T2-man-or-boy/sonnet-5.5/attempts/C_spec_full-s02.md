# T2 Man or boy · Sonnet 5.5 · C_spec_full · sample 2

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_spec_full.txt) · [Reasoning summary](C_spec_full-s02.reasoning.md) · [Program files](C_spec_full-s02/)

**Result:** correct · time 10 s · 1,109 output tokens

Condition C: full Revised Report + notes. Batch `sonnet`.

## Answer: correct

**Quick review.** *What it is:* 36 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name. *Main pitfalls:* none found by the automatic checks.

File: [answer.alg](C_spec_full-s02/answer.alg)

```algol
begin
    integer i;

    integer procedure A(k, x1, x2, x3, x4, x5);
        value k;
        integer k, x1, x2, x3, x4, x5;
    begin
        integer procedure B;
        begin
            integer r;
            k := k - 1;
            r := A(k, B, x1, x2, x3, x4);
            A := r;
            B := r
        end B;

        if k <= 0 then
        begin
            integer t;
            t := x4;
            A := t + x5
        end
        else
        begin
            integer d;
            d := B
        end
    end A;

    for i := 0 step 1 until 10 do
    begin
        outinteger(1, A(i, 2, -3, 1, -1, 4));
        outstring(1, "\n")
    end
end
```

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
This is a variant of Knuth's "man or boy" test with different starting constants.

- **Call by name:** `x1`..`x5` are left out of the value list, so each use re-evaluates the actual argument. Passing `B` therefore calls `B` again every time that parameter is used.
- **Value parameter:** `k` is called by value, so each activation has its own copy, which its local `B` decrements.
- **Evaluation order:** when `k <= 0`, `x4` is stored in a temporary before `x5` is evaluated. Both can have side effects, and this fixes the order as left to right even though the compiler translates to C.

```algol
begin
    integer i;

    integer procedure A(k, x1, x2, x3, x4, x5);
        value k;
        integer k, x1, x2, x3, x4, x5;
    begin
        integer procedure B;
        begin
            integer r;
            k := k - 1;
            r := A(k, B, x1, x2, x3, x4);
            A := r;
            B := r
        end B;

        if k <= 0 then
        begin
            integer t;
            t := x4;
            A := t + x5
        end
        else
        begin
            integer d;
            d := B
        end
    end A;

    for i := 0 step 1 until 10 do
    begin
        outinteger(1, A(i, 2, -3, 1, -1, 4));
        outstring(1, "\n")
    end
end
```
````

</details>
