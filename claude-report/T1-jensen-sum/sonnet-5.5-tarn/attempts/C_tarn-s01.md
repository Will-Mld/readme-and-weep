# T1 Jensen sum · Sonnet 5.5 · C_tarn · sample 1

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_tarn.txt) · [Reasoning summary](C_tarn-s01.reasoning.md) · [Program files](C_tarn-s01/)

**Result:** correct · time 10 s · 1,280 output tokens

Condition C-Tarn: the Tarn report + Tarn notes (ALGOL 60 in disguise), one answer. Batch `sonnet`.

## Answer: correct

**Quick review.** *What it is:* 38 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument. *Main pitfalls:* none found by the automatic checks.

File: [answer.tarn](C_tarn-s01/answer.tarn)

```tarn
ova
  kam i, j, k, n, r;
  kam gos a[1:3, 1:4], b[1:4, 1:3];

  dol mib Sigma(idx, lo, hi, term);
    yor lo, hi;
    kam idx, lo, hi;
    dol term;
  ova
    dol s;
    s := 0;
    tiv idx := lo nep 1 lum hi ra
      s := s + term;
    Sigma := s
  eki;

  tiv i := 1 nep 1 lum 3 ra
    tiv j := 1 nep 1 lum 4 ra
    ova
      a[i, j] := i + j;
      b[j, i] := j - i
    eki;

  r := Sigma(i, 1, 10, i * i);
  emitn(1, r);
  emits(1, "\n");

  emitr(1, Sigma(k, 1, 100, 1 / k));
  emits(1, "\n");

  r := Sigma(i, 1, 3, Sigma(j, 1, 4, a[i, j] * b[j, i]));
  emitn(1, r);
  emits(1, "\n");

  emitr(1, Sigma(n, 1, 50, 1 / (n * (n + 1))));
  emits(1, "\n")
eki
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
  integer i, j, k, n, r;
  integer array a[1:3, 1:4], b[1:4, 1:3];

  real procedure Sigma(idx, lo, hi, term);
    value lo, hi;
    integer idx, lo, hi;
    real term;
  begin
    real s;
    s := 0;
    for idx := lo step 1 until hi do
      s := s + term;
    Sigma := s
  end;

  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
    begin
      a[i, j] := i + j;
      b[j, i] := j - i
    end;

  r := Sigma(i, 1, 10, i * i);
  outinteger(1, r);
  outstring(1, "\n");

  outreal(1, Sigma(k, 1, 100, 1 / k));
  outstring(1, "\n");

  r := Sigma(i, 1, 3, Sigma(j, 1, 4, a[i, j] * b[j, i]));
  outinteger(1, r);
  outstring(1, "\n");

  outreal(1, Sigma(n, 1, 50, 1 / (n * (n + 1))));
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
This program uses Jensen's device. The summation index and the summand are passed by name, so the summand is re-evaluated for each value of the index. Only the bounds are passed by value. The nested double sum in result 3 is two calls to the same procedure, one inside the other. I have not compiled or run it.

```tarn
ova
  kam i, j, k, n, r;
  kam gos a[1:3, 1:4], b[1:4, 1:3];

  dol mib Sigma(idx, lo, hi, term);
    yor lo, hi;
    kam idx, lo, hi;
    dol term;
  ova
    dol s;
    s := 0;
    tiv idx := lo nep 1 lum hi ra
      s := s + term;
    Sigma := s
  eki;

  tiv i := 1 nep 1 lum 3 ra
    tiv j := 1 nep 1 lum 4 ra
    ova
      a[i, j] := i + j;
      b[j, i] := j - i
    eki;

  r := Sigma(i, 1, 10, i * i);
  emitn(1, r);
  emits(1, "\n");

  emitr(1, Sigma(k, 1, 100, 1 / k));
  emits(1, "\n");

  r := Sigma(i, 1, 3, Sigma(j, 1, 4, a[i, j] * b[j, i]));
  emitn(1, r);
  emits(1, "\n");

  emitr(1, Sigma(n, 1, 50, 1 / (n * (n + 1))));
  emits(1, "\n")
eki
```
````

</details>
