# T1 Jensen sum · Opus 5.5 · C_tarn · sample 2

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_tarn.txt) · [Reasoning summary](C_tarn-s02.reasoning.md) · [Program files](C_tarn-s02/)

**Result:** correct · time 11 s · 1,093 output tokens

Condition C-Tarn: the Tarn report + Tarn notes (ALGOL 60 in disguise), one answer. Batch `pilot`.

## Answer: correct

**Quick review.** *What it is:* 41 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument. *Main pitfalls:* none found by the automatic checks.

File: [answer.tarn](C_tarn-s02/answer.tarn)

```tarn
ova
  kam i, j, k, n, r;
  dol x;
  kam gos a[1:3, 1:4], b[1:4, 1:3];

  dol mib sum(i, lo, hi, term);
    yor lo, hi;
    kam i, lo, hi;
    dol term;
  ova
    dol s;
    s := 0;
    tiv i := lo nep 1 lum hi ra
      s := s + term;
    sum := s
  eki;

  r := sum(i, 1, 10, i * i);
  emitn(1, r);
  emits(1, "\n");

  x := sum(k, 1, 100, 1 / k);
  emitr(1, x);
  emits(1, "\n");

  tiv i := 1 nep 1 lum 3 ra
    tiv j := 1 nep 1 lum 4 ra
    ova
      a[i, j] := i + j;
      b[j, i] := j - i
    eki;

  r := sum(i, 1, 3, sum(j, 1, 4, a[i, j] * b[j, i]));
  emitn(1, r);
  emits(1, "\n");

  x := sum(n, 1, 50, 1 / (n * (n + 1)));
  emitr(1, x);
  emits(1, "\n")
eki
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
  integer i, j, k, n, r;
  real x;
  integer array a[1:3, 1:4], b[1:4, 1:3];

  real procedure sum(i, lo, hi, term);
    value lo, hi;
    integer i, lo, hi;
    real term;
  begin
    real s;
    s := 0;
    for i := lo step 1 until hi do
      s := s + term;
    sum := s
  end;

  r := sum(i, 1, 10, i * i);
  outinteger(1, r);
  outstring(1, "\n");

  x := sum(k, 1, 100, 1 / k);
  outreal(1, x);
  outstring(1, "\n");

  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
    begin
      a[i, j] := i + j;
      b[j, i] := j - i
    end;

  r := sum(i, 1, 3, sum(j, 1, 4, a[i, j] * b[j, i]));
  outinteger(1, r);
  outstring(1, "\n");

  x := sum(n, 1, 50, 1 / (n * (n + 1)));
  outreal(1, x);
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
The program uses one procedure, `sum`, whose index `i` and summand `term` are called by name. Each time the loop uses `term`, the summand expression is re-evaluated with the current index value. Because `s` is local to each activation, the nested call for the double sum works correctly. I have not compiled or run it.

```tarn
ova
  kam i, j, k, n, r;
  dol x;
  kam gos a[1:3, 1:4], b[1:4, 1:3];

  dol mib sum(i, lo, hi, term);
    yor lo, hi;
    kam i, lo, hi;
    dol term;
  ova
    dol s;
    s := 0;
    tiv i := lo nep 1 lum hi ra
      s := s + term;
    sum := s
  eki;

  r := sum(i, 1, 10, i * i);
  emitn(1, r);
  emits(1, "\n");

  x := sum(k, 1, 100, 1 / k);
  emitr(1, x);
  emits(1, "\n");

  tiv i := 1 nep 1 lum 3 ra
    tiv j := 1 nep 1 lum 4 ra
    ova
      a[i, j] := i + j;
      b[j, i] := j - i
    eki;

  r := sum(i, 1, 3, sum(j, 1, 4, a[i, j] * b[j, i]));
  emitn(1, r);
  emits(1, "\n");

  x := sum(n, 1, 50, 1 / (n * (n + 1)));
  emitr(1, x);
  emits(1, "\n")
eki
```
````

</details>
