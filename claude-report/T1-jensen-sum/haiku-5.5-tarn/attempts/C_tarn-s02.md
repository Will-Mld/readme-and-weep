# T1 Jensen sum · Haiku 5.5 · C_tarn · sample 2

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_tarn.txt) · [Reasoning summary](C_tarn-s02.reasoning.md) · [Program files](C_tarn-s02/)

**Result:** correct · time 44 s · 9,780 output tokens

Condition C-Tarn: the Tarn report + Tarn notes (ALGOL 60 in disguise), one answer. Batch `haiku`.

## Answer: correct

**Quick review.** *What it is:* 26 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument. *Main pitfalls:* none found by the automatic checks.

File: [answer.tarn](C_tarn-s02/answer.tarn)

```tarn
ova
  kam i, j, k, n;
  kam r1, r3;
  dol r2, r4;
  kam gos a[1:3,1:4], b[1:4,1:3];
  dol mib Sum (q, lo, hi, f);
    yor lo, hi;
    kam q, lo, hi;
    dol f;
    ova dol acc;
      acc := 0;
      tiv q := lo nep 1 lum hi ra acc := acc + f;
      Sum := acc
    eki;
  tiv i := 1 nep 1 lum 3 ra tiv j := 1 nep 1 lum 4 ra a[i,j] := i + j;
  tiv j := 1 nep 1 lum 4 ra tiv i := 1 nep 1 lum 3 ra b[j,i] := j - i;
  r1 := Sum(i, 1, 10, i*i);
  r2 := Sum(k, 1, 100, 1/k);
  r3 := Sum(i, 1, 3, Sum(j, 1, 4, a[i,j]*b[j,i]));
  r4 := Sum(n, 1, 50, 1/(n*(n+1)));
  emitn(1, r1); emits(1, "\n");
  emitr(1, r2); emits(1, "\n");
  emitn(1, r3); emits(1, "\n");
  emitr(1, r4); emits(1, "\n")
eki
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
  integer i, j, k, n;
  integer r1, r3;
  real r2, r4;
  integer array a[1:3,1:4], b[1:4,1:3];
  real procedure Sum (q, lo, hi, f);
    value lo, hi;
    integer q, lo, hi;
    real f;
    begin real acc;
      acc := 0;
      for q := lo step 1 until hi do acc := acc + f;
      Sum := acc
    end;
  for i := 1 step 1 until 3 do for j := 1 step 1 until 4 do a[i,j] := i + j;
  for j := 1 step 1 until 4 do for i := 1 step 1 until 3 do b[j,i] := j - i;
  r1 := Sum(i, 1, 10, i*i);
  r2 := Sum(k, 1, 100, 1/k);
  r3 := Sum(i, 1, 3, Sum(j, 1, 4, a[i,j]*b[j,i]));
  r4 := Sum(n, 1, 50, 1/(n*(n+1)));
  outinteger(1, r1); outstring(1, "\n");
  outreal(1, r2); outstring(1, "\n");
  outinteger(1, r3); outstring(1, "\n");
  outreal(1, r4); outstring(1, "\n")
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
```tarn
ova
  kam i, j, k, n;
  kam r1, r3;
  dol r2, r4;
  kam gos a[1:3,1:4], b[1:4,1:3];
  dol mib Sum (q, lo, hi, f);
    yor lo, hi;
    kam q, lo, hi;
    dol f;
    ova dol acc;
      acc := 0;
      tiv q := lo nep 1 lum hi ra acc := acc + f;
      Sum := acc
    eki;
  tiv i := 1 nep 1 lum 3 ra tiv j := 1 nep 1 lum 4 ra a[i,j] := i + j;
  tiv j := 1 nep 1 lum 4 ra tiv i := 1 nep 1 lum 3 ra b[j,i] := j - i;
  r1 := Sum(i, 1, 10, i*i);
  r2 := Sum(k, 1, 100, 1/k);
  r3 := Sum(i, 1, 3, Sum(j, 1, 4, a[i,j]*b[j,i]));
  r4 := Sum(n, 1, 50, 1/(n*(n+1)));
  emitn(1, r1); emits(1, "\n");
  emitr(1, r2); emits(1, "\n");
  emitn(1, r3); emits(1, "\n");
  emitr(1, r4); emits(1, "\n")
eki
```
````

</details>
