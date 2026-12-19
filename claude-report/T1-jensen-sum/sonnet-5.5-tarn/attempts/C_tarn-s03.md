# T1 Jensen sum · Sonnet 5.5 · C_tarn · sample 3

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_tarn.txt) · [Reasoning summary](C_tarn-s03.reasoning.md) · [Program files](C_tarn-s03/)

**Result:** correct · time 10 s · 1,219 output tokens

Condition C-Tarn: the Tarn report + Tarn notes (ALGOL 60 in disguise), one answer. Batch `sonnet`.

## Answer: correct

**Quick review.** *What it is:* 39 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument. *Main pitfalls:* none found by the automatic checks.

File: [answer.tarn](C_tarn-s03/answer.tarn)

```tarn
ova
    kam i, j, k, n, r;
    gos dummy[1:1];
    kam gos a[1:3, 1:4], b[1:4, 1:3];

    dol mib total(idx, lo, hi, term);
        yor lo, hi;
        kam idx, lo, hi;
        dol term;
    ova
        dol s;
        s := 0;
        tiv idx := lo nep 1 lum hi ra
            s := s + term;
        total := s
    eki;

    r := total(i, 1, 10, i*i);
    emitn(1, r);
    emits(1, "\n");

    emitr(1, total(k, 1, 100, 1/k));
    emits(1, "\n");

    tiv i := 1 nep 1 lum 3 ra
        tiv j := 1 nep 1 lum 4 ra
        ova
            a[i,j] := i + j;
            b[j,i] := j - i
        eki;

    r := total(i, 1, 3, total(j, 1, 4, a[i,j] * b[j,i]));
    emitn(1, r);
    emits(1, "\n");

    emitr(1, total(n, 1, 50, 1/(n*(n+1))));
    emits(1, "\n")
eki
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
    integer i, j, k, n, r;
    array dummy[1:1];
    integer array a[1:3, 1:4], b[1:4, 1:3];

    real procedure total(idx, lo, hi, term);
        value lo, hi;
        integer idx, lo, hi;
        real term;
    begin
        real s;
        s := 0;
        for idx := lo step 1 until hi do
            s := s + term;
        total := s
    end;

    r := total(i, 1, 10, i*i);
    outinteger(1, r);
    outstring(1, "\n");

    outreal(1, total(k, 1, 100, 1/k));
    outstring(1, "\n");

    for i := 1 step 1 until 3 do
        for j := 1 step 1 until 4 do
        begin
            a[i,j] := i + j;
            b[j,i] := j - i
        end;

    r := total(i, 1, 3, total(j, 1, 4, a[i,j] * b[j,i]));
    outinteger(1, r);
    outstring(1, "\n");

    outreal(1, total(n, 1, 50, 1/(n*(n+1))));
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
The program uses Jensen's device. The index `i` and the summand `term` are passed by name, so each use of `term` inside the loop is re-evaluated with the current index value. The bounds are passed by value. For result 3, the inner call to `total` is the summand of the outer call.

```tarn
ova
    kam i, j, k, n, r;
    gos dummy[1:1];
    kam gos a[1:3, 1:4], b[1:4, 1:3];

    dol mib total(idx, lo, hi, term);
        yor lo, hi;
        kam idx, lo, hi;
        dol term;
    ova
        dol s;
        s := 0;
        tiv idx := lo nep 1 lum hi ra
            s := s + term;
        total := s
    eki;

    r := total(i, 1, 10, i*i);
    emitn(1, r);
    emits(1, "\n");

    emitr(1, total(k, 1, 100, 1/k));
    emits(1, "\n");

    tiv i := 1 nep 1 lum 3 ra
        tiv j := 1 nep 1 lum 4 ra
        ova
            a[i,j] := i + j;
            b[j,i] := j - i
        eki;

    r := total(i, 1, 3, total(j, 1, 4, a[i,j] * b[j,i]));
    emitn(1, r);
    emits(1, "\n");

    emitr(1, total(n, 1, 50, 1/(n*(n+1))));
    emits(1, "\n")
eki
```
````

</details>
