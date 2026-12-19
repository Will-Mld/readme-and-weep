# T1 Jensen sum · Sonnet 5.5 · A_notes · sample 1

[Back to the cell](../README.md) · [Exact prompt](../prompts/A_notes.txt) · [Reasoning summary](A_notes-s01.reasoning.md) · [Program files](A_notes-s01/)

**Result:** correct · time 8 s · 776 output tokens

Condition A: implementation notes only. Batch `sonnet`.

## Answer: correct

**Quick review.** *What it is:* 38 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument. *Main pitfalls:* none found by the automatic checks.

File: [answer.alg](A_notes-s01/answer.alg)

```algol
begin
    integer i, j, k, n, result;
    integer array a[1:3, 1:4], b[1:4, 1:3];

    real procedure sum(index, lower, upper, term);
        value lower, upper;
        integer index, lower, upper;
        real term;
    begin
        real s;
        s := 0.0;
        for index := lower step 1 until upper do
            s := s + term;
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
This program uses Jensen's device. The index `i` and the summand `term` are both passed by name, so each time `term` is evaluated it sees the current value of the index. The accumulator `s` is local to each activation, which lets one call to `sum` be nested safely inside another.

```algol
begin
    integer i, j, k, n, result;
    integer array a[1:3, 1:4], b[1:4, 1:3];

    real procedure sum(index, lower, upper, term);
        value lower, upper;
        integer index, lower, upper;
        real term;
    begin
        real s;
        s := 0.0;
        for index := lower step 1 until upper do
            s := s + term;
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
