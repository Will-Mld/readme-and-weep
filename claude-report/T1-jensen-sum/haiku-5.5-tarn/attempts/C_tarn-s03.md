# T1 Jensen sum · Haiku 5.5 · C_tarn · sample 3

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_tarn.txt) · [Reasoning summary](C_tarn-s03.reasoning.md) · [Program files](C_tarn-s03/)

**Result:** correct · time 49 s · 10,965 output tokens

Condition C-Tarn: the Tarn report + Tarn notes (ALGOL 60 in disguise), one answer. Batch `haiku`.

## Answer: correct

**Quick review.** *What it is:* 26 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument. *Main pitfalls:* none found by the automatic checks.

File: [answer.tarn](C_tarn-s03/answer.tarn)

```tarn
ova
kam i, j, n, ires;
dol res;
kam gos a[1:3, 1:4], b[1:4, 1:3];
dol mib Sum (ix, lo, hi, t); yor lo, hi; kam ix, lo, hi; dol t;
ova dol acc;
  acc := 0;
  tiv ix := lo nep 1 lum hi ra acc := acc + t;
  Sum := acc
eki;
tiv i := 1 nep 1 lum 3 ra tiv j := 1 nep 1 lum 4 ra a[i, j] := i + j;
tiv j := 1 nep 1 lum 4 ra tiv i := 1 nep 1 lum 3 ra b[j, i] := j - i;
ires := Sum(i, 1, 10, i * i);
emitn(1, ires);
emits(1, "\n");
res := Sum(n, 1, 100, 1 / n);
emitr(1, res);
emits(1, "\n");
ires := Sum(j, 1, 4, Sum(i, 1, 3, a[i, j] * b[j, i]));
emitn(1, ires);
emits(1, "\n");
res := Sum(n, 1, 50, 1 / (n * (n + 1)));
emitr(1, res);
emits(1, "\n")
eki
```

<details><summary>The same program translated to ALGOL 60 (what MARST compiled)</summary>

```algol
begin
integer i, j, n, ires;
real res;
integer array a[1:3, 1:4], b[1:4, 1:3];
real procedure Sum (ix, lo, hi, t); value lo, hi; integer ix, lo, hi; real t;
begin real acc;
  acc := 0;
  for ix := lo step 1 until hi do acc := acc + t;
  Sum := acc
end;
for i := 1 step 1 until 3 do for j := 1 step 1 until 4 do a[i, j] := i + j;
for j := 1 step 1 until 4 do for i := 1 step 1 until 3 do b[j, i] := j - i;
ires := Sum(i, 1, 10, i * i);
outinteger(1, ires);
outstring(1, "\n");
res := Sum(n, 1, 100, 1 / n);
outreal(1, res);
outstring(1, "\n");
ires := Sum(j, 1, 4, Sum(i, 1, 3, a[i, j] * b[j, i]));
outinteger(1, ires);
outstring(1, "\n");
res := Sum(n, 1, 50, 1 / (n * (n + 1)));
outreal(1, res);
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
```tarn
ova
kam i, j, n, ires;
dol res;
kam gos a[1:3, 1:4], b[1:4, 1:3];
dol mib Sum (ix, lo, hi, t); yor lo, hi; kam ix, lo, hi; dol t;
ova dol acc;
  acc := 0;
  tiv ix := lo nep 1 lum hi ra acc := acc + t;
  Sum := acc
eki;
tiv i := 1 nep 1 lum 3 ra tiv j := 1 nep 1 lum 4 ra a[i, j] := i + j;
tiv j := 1 nep 1 lum 4 ra tiv i := 1 nep 1 lum 3 ra b[j, i] := j - i;
ires := Sum(i, 1, 10, i * i);
emitn(1, ires);
emits(1, "\n");
res := Sum(n, 1, 100, 1 / n);
emitr(1, res);
emits(1, "\n");
ires := Sum(j, 1, 4, Sum(i, 1, 3, a[i, j] * b[j, i]));
emitn(1, ires);
emits(1, "\n");
res := Sum(n, 1, 50, 1 / (n * (n + 1)));
emitr(1, res);
emits(1, "\n")
eki
```
````

</details>
