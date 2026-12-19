# T1 Jensen sum · Sonnet 5.5 · C_tarn · sample 2

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_tarn.txt) · [Reasoning summary](C_tarn-s02.reasoning.md) · [Program files](C_tarn-s02/)

**Result:** correct · time 9 s · 1,137 output tokens

Condition C-Tarn: the Tarn report + Tarn notes (ALGOL 60 in disguise), one answer. Batch `sonnet`.

## Answer: correct

**Quick review.** *What it is:* 38 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument. *Main pitfalls:* none found by the automatic checks.

File: [answer.tarn](C_tarn-s02/answer.tarn)

```tarn
ova
    kam i, j, k, n, r;
    kam gos a[1:3, 1:4], b[1:4, 1:3];

    dol mib Sum(idx, lo, hi, term);
        yor lo, hi;
        kam idx, lo, hi;
        dol term;
    ova
        dol s;
        s := 0;
        tiv idx := lo nep 1 lum hi ra
            s := s + term;
        Sum := s
    eki;

    r := Sum(i, 1, 10, i*i);
    emitn(1, r);
    emits(1, "\n");

    emitr(1, Sum(k, 1, 100, 1/k));
    emits(1, "\n");

    tiv i := 1 nep 1 lum 3 ra
        tiv j := 1 nep 1 lum 4 ra
        ova
            a[i,j] := i + j;
            b[j,i] := j - i
        eki;

    r := Sum(i, 1, 3, Sum(j, 1, 4, a[i,j] * b[j,i]));
    emitn(1, r);
    emits(1, "\n");

    emitr(1, Sum(n, 1, 50, 1/(n*(n+1))));
    emits(1, "\n")
eki
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
    integer i, j, k, n, r;
    integer array a[1:3, 1:4], b[1:4, 1:3];

    real procedure Sum(idx, lo, hi, term);
        value lo, hi;
        integer idx, lo, hi;
        real term;
    begin
        real s;
        s := 0;
        for idx := lo step 1 until hi do
            s := s + term;
        Sum := s
    end;

    r := Sum(i, 1, 10, i*i);
    outinteger(1, r);
    outstring(1, "\n");

    outreal(1, Sum(k, 1, 100, 1/k));
    outstring(1, "\n");

    for i := 1 step 1 until 3 do
        for j := 1 step 1 until 4 do
        begin
            a[i,j] := i + j;
            b[j,i] := j - i
        end;

    r := Sum(i, 1, 3, Sum(j, 1, 4, a[i,j] * b[j,i]));
    outinteger(1, r);
    outstring(1, "\n");

    outreal(1, Sum(n, 1, 50, 1/(n*(n+1))));
    outstring(1, "\n")
end
```

</details>

Program output:

```
385 
5.18737751764 
34 
0.980392156863
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
The program uses Jensen's device. The index `i` and the summand `term` are passed by name, so `term` is re-evaluated for each value of the index. The bounds are passed by value. The accumulator `s` is local to each activation, so one call can safely be nested inside another for the double sum.

The two integer results are assigned to a `kam` variable before printing, so they print as integers.

```tarn
ova
    kam i, j, k, n, r;
    kam gos a[1:3, 1:4], b[1:4, 1:3];

    dol mib Sum(idx, lo, hi, term);
        yor lo, hi;
        kam idx, lo, hi;
        dol term;
    ova
        dol s;
        s := 0;
        tiv idx := lo nep 1 lum hi ra
            s := s + term;
        Sum := s
    eki;

    r := Sum(i, 1, 10, i*i);
    emitn(1, r);
    emits(1, "\n");

    emitr(1, Sum(k, 1, 100, 1/k));
    emits(1, "\n");

    tiv i := 1 nep 1 lum 3 ra
        tiv j := 1 nep 1 lum 4 ra
        ova
            a[i,j] := i + j;
            b[j,i] := j - i
        eki;

    r := Sum(i, 1, 3, Sum(j, 1, 4, a[i,j] * b[j,i]));
    emitn(1, r);
    emits(1, "\n");

    emitr(1, Sum(n, 1, 50, 1/(n*(n+1))));
    emits(1, "\n")
eki
```
````

</details>
