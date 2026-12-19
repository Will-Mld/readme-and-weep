# T1 Jensen sum · Sonnet 5.5 · C_spec_full · sample 1

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_spec_full.txt) · [Reasoning summary](C_spec_full-s01.reasoning.md) · [Program files](C_spec_full-s01/)

**Result:** correct · time 10 s · 903 output tokens

Condition C: full Revised Report + notes. Batch `sonnet`.

## Answer: correct

**Quick review.** *What it is:* 38 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument. *Main pitfalls:* none found by the automatic checks.

File: [answer.alg](C_spec_full-s01/answer.alg)

```algol
begin
    integer i, j, k, n, r;
    integer array a[1:3, 1:4], b[1:4, 1:3];

    real procedure Sum(index, lo, hi, term);
        value lo, hi;
        integer index, lo, hi;
        real term;
    begin
        real s;
        s := 0;
        for index := lo step 1 until hi do
            s := s + term;
        Sum := s
    end Sum;

    for i := 1 step 1 until 3 do
        for j := 1 step 1 until 4 do
        begin
            a[i,j] := i + j;
            b[j,i] := j - i
        end;

    r := Sum(i, 1, 10, i * i);
    outinteger(1, r);
    outstring(1, "\n");

    outreal(1, Sum(k, 1, 100, 1 / k));
    outstring(1, "\n");

    r := Sum(i, 1, 3, Sum(j, 1, 4, a[i,j] * b[j,i]));
    outinteger(1, r);
    outstring(1, "\n");

    outreal(1, Sum(n, 1, 50, 1 / (n * (n + 1))));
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
This uses Jensen's device. The index `i` and the summand `term` are passed by name, so `term` is re-evaluated for each value of the index. In the third result, one call to `Sum` is nested inside another. I haven't compiled or run it.

```algol
begin
    integer i, j, k, n, r;
    integer array a[1:3, 1:4], b[1:4, 1:3];

    real procedure Sum(index, lo, hi, term);
        value lo, hi;
        integer index, lo, hi;
        real term;
    begin
        real s;
        s := 0;
        for index := lo step 1 until hi do
            s := s + term;
        Sum := s
    end Sum;

    for i := 1 step 1 until 3 do
        for j := 1 step 1 until 4 do
        begin
            a[i,j] := i + j;
            b[j,i] := j - i
        end;

    r := Sum(i, 1, 10, i * i);
    outinteger(1, r);
    outstring(1, "\n");

    outreal(1, Sum(k, 1, 100, 1 / k));
    outstring(1, "\n");

    r := Sum(i, 1, 3, Sum(j, 1, 4, a[i,j] * b[j,i]));
    outinteger(1, r);
    outstring(1, "\n");

    outreal(1, Sum(n, 1, 50, 1 / (n * (n + 1))));
    outstring(1, "\n")
end
```
````

</details>
