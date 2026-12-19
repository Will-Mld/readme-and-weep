# T2 Man or boy · Sonnet 5.5 · A_notes · sample 3

[Back to the cell](../README.md) · [Exact prompt](../prompts/A_notes.txt) · [Reasoning summary](A_notes-s03.reasoning.md) · [Program files](A_notes-s03/)

**Result:** correct · time 8 s · 891 output tokens

Condition A: implementation notes only. Batch `sonnet`.

## Answer: correct

**Quick review.** *What it is:* 31 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name. *Main pitfalls:* none found by the automatic checks.

File: [answer.alg](A_notes-s03/answer.alg)

```algol
begin
    integer i;

    integer procedure A(k, x1, x2, x3, x4, x5);
        value k;
        integer k, x1, x2, x3, x4, x5;
    begin
        integer dummy;

        integer procedure B;
        begin
            integer result;
            k := k - 1;
            result := A(k, B, x1, x2, x3, x4);
            B := result;
            A := result
        end;

        if k <= 0 then
            A := x4 + x5
        else
            dummy := B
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
This is a variant of Knuth's "man or boy" test. ALGOL 60's call by name provides the required behaviour directly. The formals `x1` to `x5` are re-evaluated on every use, `k` is passed by value, and passing `B` as an actual parameter makes each use of that formal call `B` again. I have not compiled or run the program.

```algol
begin
    integer i;

    integer procedure A(k, x1, x2, x3, x4, x5);
        value k;
        integer k, x1, x2, x3, x4, x5;
    begin
        integer dummy;

        integer procedure B;
        begin
            integer result;
            k := k - 1;
            result := A(k, B, x1, x2, x3, x4);
            B := result;
            A := result
        end;

        if k <= 0 then
            A := x4 + x5
        else
            dummy := B
    end;

    for i := 0 step 1 until 10 do
    begin
        outinteger(1, A(i, 2, -3, 1, -1, 4));
        outstring(1, "\n")
    end
end
```

`outinteger` writes a space after each number, so each output line has a trailing space.
````

</details>
