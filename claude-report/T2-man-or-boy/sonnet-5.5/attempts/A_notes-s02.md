# T2 Man or boy · Sonnet 5.5 · A_notes · sample 2

[Back to the cell](../README.md) · [Exact prompt](../prompts/A_notes.txt) · [Reasoning summary](A_notes-s02.reasoning.md) · [Program files](A_notes-s02/)

**Result:** correct · time 8 s · 987 output tokens

Condition A: implementation notes only. Batch `sonnet`.

## Answer: correct

**Quick review.** *What it is:* 36 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name. *Main pitfalls:* none found by the automatic checks.

File: [answer.alg](A_notes-s02/answer.alg)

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
            integer dummy;
            dummy := B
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
This is Knuth's "man or boy" test with different starting constants. ALGOL 60's call by name and nested procedures express it directly.

Two details in the program:

- `k` is passed by value, so each activation has its own copy. `x1` to `x5` are passed by name, so they are re-evaluated on every use.
- `x4` and `x5` can have side effects. `x4` is therefore stored in a temporary first, which guarantees it is evaluated before `x5` in the generated C code.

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
            integer dummy;
            dummy := B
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
