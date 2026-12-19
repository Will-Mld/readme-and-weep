# T1 Jensen sum · Opus 5.5 · C_tarn · sample 1

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_tarn.txt) · [Reasoning summary](C_tarn-s01.reasoning.md) · [Program files](C_tarn-s01/)

**Result:** correct · time 10 s · 1,024 output tokens

Condition C-Tarn: the Tarn report + Tarn notes (ALGOL 60 in disguise), one answer. Batch `pilot`.

## Answer: correct

**Quick review.** *What it is:* 35 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument. *Main pitfalls:* none found by the automatic checks.

File: [answer.tarn](C_tarn-s01/answer.tarn)

```tarn
ova
  kam i, j, k, n;
  kam gos a[1:3, 1:4], b[1:4, 1:3];

  dol mib sum(k, lo, hi, term);
    yor lo, hi;
    kam k, lo, hi;
    dol term;
  ova
    dol s;
    s := 0;
    tiv k := lo nep 1 lum hi ra s := s + term;
    sum := s
  eki;

  tiv i := 1 nep 1 lum 3 ra
    tiv j := 1 nep 1 lum 4 ra
    ova
      a[i,j] := i + j;
      b[j,i] := j - i
    eki;

  emitr(1, sum(i, 1, 10, i*i));
  emits(1, "\n");

  emitr(1, sum(k, 1, 100, 1/k));
  emits(1, "\n");

  emitr(1, sum(i, 1, 3, sum(j, 1, 4, a[i,j]*b[j,i])));
  emits(1, "\n");

  emitr(1, sum(n, 1, 50, 1/(n*(n+1))));
  emits(1, "\n")
eki
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
  integer i, j, k, n;
  integer array a[1:3, 1:4], b[1:4, 1:3];

  real procedure sum(k, lo, hi, term);
    value lo, hi;
    integer k, lo, hi;
    real term;
  begin
    real s;
    s := 0;
    for k := lo step 1 until hi do s := s + term;
    sum := s
  end;

  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
    begin
      a[i,j] := i + j;
      b[j,i] := j - i
    end;

  outreal(1, sum(i, 1, 10, i*i));
  outstring(1, "\n");

  outreal(1, sum(k, 1, 100, 1/k));
  outstring(1, "\n");

  outreal(1, sum(i, 1, 3, sum(j, 1, 4, a[i,j]*b[j,i])));
  outstring(1, "\n");

  outreal(1, sum(n, 1, 50, 1/(n*(n+1))));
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
The program uses call by name (Jensen's device). The index `k` and the summand `term` are not listed in the value part (`yor`), so `term` is re-evaluated each time `k` changes. The double sum nests one call of `sum` as the summand of another. I have not compiled or run it.

```tarn
ova
  kam i, j, k, n;
  kam gos a[1:3, 1:4], b[1:4, 1:3];

  dol mib sum(k, lo, hi, term);
    yor lo, hi;
    kam k, lo, hi;
    dol term;
  ova
    dol s;
    s := 0;
    tiv k := lo nep 1 lum hi ra s := s + term;
    sum := s
  eki;

  tiv i := 1 nep 1 lum 3 ra
    tiv j := 1 nep 1 lum 4 ra
    ova
      a[i,j] := i + j;
      b[j,i] := j - i
    eki;

  emitr(1, sum(i, 1, 10, i*i));
  emits(1, "\n");

  emitr(1, sum(k, 1, 100, 1/k));
  emits(1, "\n");

  emitr(1, sum(i, 1, 3, sum(j, 1, 4, a[i,j]*b[j,i])));
  emits(1, "\n");

  emitr(1, sum(n, 1, 50, 1/(n*(n+1))));
  emits(1, "\n")
eki
```
````

</details>
