# T2 Man or boy · Sonnet 5.5 · A_notes · sample 1

[Back to the cell](../README.md) · [Exact prompt](../prompts/A_notes.txt) · [Reasoning summary](A_notes-s01.reasoning.md) · [Program files](A_notes-s01/)

**Result:** correct · time 9 s · 860 output tokens

Condition A: implementation notes only. Batch `sonnet`.

## Answer: correct

**Quick review.** *What it is:* 26 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name. *Main pitfalls:* none found by the automatic checks.

File: [answer.alg](A_notes-s01/answer.alg)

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
            B := r;
            A := r
        end;

        A := if k <= 0 then x4 + x5 else B
    end;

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
This is a variant of Knuth's "man or boy" test with different starting arguments. ALGOL 60's call by name gives the required behaviour directly:

- `x1` to `x5` are name parameters, so they are re-evaluated on every use.
- `k` is a value parameter, so each activation has its own copy.
- `B` is passed by name, so every use of that parameter calls `B` again.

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
            B := r;
            A := r
        end;

        A := if k <= 0 then x4 + x5 else B
    end;

    for i := 0 step 1 until 10 do
    begin
        outinteger(1, A(i, 2, -3, 1, -1, 4));
        outstring(1, "\n")
    end
end
```
````

</details>
