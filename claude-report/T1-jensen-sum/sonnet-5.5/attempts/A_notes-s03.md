# T1 Jensen sum · Sonnet 5.5 · A_notes · sample 3

[Back to the cell](../README.md) · [Exact prompt](../prompts/A_notes.txt) · [Reasoning summary](A_notes-s03.reasoning.md) · [Program files](A_notes-s03/)

**Result:** correct · time 7 s · 795 output tokens

Condition A: implementation notes only. Batch `sonnet`.

## Answer: correct

**Quick review.** *What it is:* 42 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument. *Main pitfalls:* none found by the automatic checks.

File: [answer.alg](A_notes-s03/answer.alg)

```algol
begin
    integer i, j, k, n, result;
    integer array a[1:3, 1:4], b[1:4, 1:3];

    real procedure sum(index, lower, upper, term);
        value lower, upper;
        integer index, lower, upper;
        real term;
    begin
        integer m;
        real s;
        s := 0.0;
        for m := lower step 1 until upper do
        begin
            index := m;
            s := s + term
        end;
        sum := s
    end;

    for i := 1 step 1 until 3 do
        for j := 1 step 1 until 4 do
        begin
            a[i,j] := i + j;
            b[j,i] := j - i
        end;

    result := sum(i, 1, 10, i*i);
    outinteger(1, result);
    outstring(1, "\n");

    outreal(1, sum(k, 1, 100, 1/k));
    outstring(1, "\n");

    result := sum(i, 1, 3, sum(j, 1, 4, a[i,j] * b[j,i]));
    outinteger(1, result);
    outstring(1, "\n");

    outreal(1, sum(n, 1, 50, 1/(n*(n+1))));
    outstring(1, "\n")
end
```

Program output:

```
385 
5.18737751764 
34 
0.980392156863
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
This uses Jensen's device. The index `i` and the summand `term` are both called by name, so each time `term` is referenced it is re-evaluated with the current value of the index. The double sum is a call to `sum` whose summand is another call to `sum`.

```algol
begin
    integer i, j, k, n, result;
    integer array a[1:3, 1:4], b[1:4, 1:3];

    real procedure sum(index, lower, upper, term);
        value lower, upper;
        integer index, lower, upper;
        real term;
    begin
        integer m;
        real s;
        s := 0.0;
        for m := lower step 1 until upper do
        begin
            index := m;
            s := s + term
        end;
        sum := s
    end;

    for i := 1 step 1 until 3 do
        for j := 1 step 1 until 4 do
        begin
            a[i,j] := i + j;
            b[j,i] := j - i
        end;

    result := sum(i, 1, 10, i*i);
    outinteger(1, result);
    outstring(1, "\n");

    outreal(1, sum(k, 1, 100, 1/k));
    outstring(1, "\n");

    result := sum(i, 1, 3, sum(j, 1, 4, a[i,j] * b[j,i]));
    outinteger(1, result);
    outstring(1, "\n");

    outreal(1, sum(n, 1, 50, 1/(n*(n+1))));
    outstring(1, "\n")
end
```
````

</details>
