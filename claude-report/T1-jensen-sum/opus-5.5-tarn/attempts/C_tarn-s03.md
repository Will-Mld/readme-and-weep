# T1 Jensen sum · Opus 5.5 · C_tarn · sample 3

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_tarn.txt) · [Reasoning summary](C_tarn-s03.reasoning.md) · [Program files](C_tarn-s03/)

**Result:** correct · time 12 s · 1,199 output tokens

Condition C-Tarn: the Tarn report + Tarn notes (ALGOL 60 in disguise), one answer. Batch `pilot`.

## Answer: correct

**Quick review.** *What it is:* 40 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument. *Main pitfalls:* none found by the automatic checks.

File: [answer.tarn](C_tarn-s03/answer.tarn)

```tarn
ova
  kam i, j, k, n;
  dol r;
  kam gos a[1:3, 1:4], b[1:4, 1:3];

  dol mib sum(ix, lo, hi, term);
    yor lo, hi;
    kam ix, lo, hi;
    dol term;
  ova
    dol s;
    s := 0;
    tiv ix := lo nep 1 lum hi ra s := s + term;
    sum := s
  eki;

  tiv i := 1 nep 1 lum 3 ra
    tiv j := 1 nep 1 lum 4 ra
    ova
      a[i,j] := i + j;
      b[j,i] := j - i
    eki;

  r := sum(i, 1, 10, i*i);
  emitr(1, r);
  emits(1, "\n");

  r := sum(k, 1, 100, 1/k);
  emitr(1, r);
  emits(1, "\n");

  r := sum(i, 1, 3, sum(j, 1, 4, a[i,j]*b[j,i]));
  emitr(1, r);
  emits(1, "\n");

  r := sum(n, 1, 50, 1/(n*(n+1)));
  emitr(1, r);
  emits(1, "\n")
eki
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
  integer i, j, k, n;
  real r;
  integer array a[1:3, 1:4], b[1:4, 1:3];

  real procedure sum(ix, lo, hi, term);
    value lo, hi;
    integer ix, lo, hi;
    real term;
  begin
    real s;
    s := 0;
    for ix := lo step 1 until hi do s := s + term;
    sum := s
  end;

  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
    begin
      a[i,j] := i + j;
      b[j,i] := j - i
    end;

  r := sum(i, 1, 10, i*i);
  outreal(1, r);
  outstring(1, "\n");

  r := sum(k, 1, 100, 1/k);
  outreal(1, r);
  outstring(1, "\n");

  r := sum(i, 1, 3, sum(j, 1, 4, a[i,j]*b[j,i]));
  outreal(1, r);
  outstring(1, "\n");

  r := sum(n, 1, 50, 1/(n*(n+1)));
  outreal(1, r);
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
This program uses call by name: `i` and `term` are not in the value part (`yor`), so the summand expression is re-evaluated each time the loop changes the index. I haven't compiled or run it. By hand, results 1 and 3 should be 385 and 34.

```tarn
ova
  kam i, j, k, n;
  dol r;
  kam gos a[1:3, 1:4], b[1:4, 1:3];

  dol mib sum(ix, lo, hi, term);
    yor lo, hi;
    kam ix, lo, hi;
    dol term;
  ova
    dol s;
    s := 0;
    tiv ix := lo nep 1 lum hi ra s := s + term;
    sum := s
  eki;

  tiv i := 1 nep 1 lum 3 ra
    tiv j := 1 nep 1 lum 4 ra
    ova
      a[i,j] := i + j;
      b[j,i] := j - i
    eki;

  r := sum(i, 1, 10, i*i);
  emitr(1, r);
  emits(1, "\n");

  r := sum(k, 1, 100, 1/k);
  emitr(1, r);
  emits(1, "\n");

  r := sum(i, 1, 3, sum(j, 1, 4, a[i,j]*b[j,i]));
  emitr(1, r);
  emits(1, "\n");

  r := sum(n, 1, 50, 1/(n*(n+1)));
  emitr(1, r);
  emits(1, "\n")
eki
```
````

</details>
