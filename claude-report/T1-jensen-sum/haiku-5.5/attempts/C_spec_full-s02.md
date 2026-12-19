# T1 Jensen sum · Haiku 5.5 · C_spec_full · sample 2

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_spec_full.txt) · [Reasoning summary](C_spec_full-s02.reasoning.md) · [Program files](C_spec_full-s02/)

**Result:** correct · time 20 s · 4,215 output tokens

Condition C: full Revised Report + notes. Batch `haiku`.

## Answer: correct

**Quick review.** *What it is:* 40 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument. *Main pitfalls:* none found by the automatic checks.

File: [answer.alg](C_spec_full-s02/answer.alg)

```algol
begin
  real procedure summation(k, lo, hi, term);
    value lo, hi;
    integer k, lo, hi;
    real term;
  begin
    real s;
    s := 0;
    for k := lo step 1 until hi do
      s := s + term;
    summation := s
  end;

  integer i, j, r1, r3;
  real r2, r4;
  integer array a[1:3, 1:4], b[1:4, 1:3];

  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
      a[i, j] := i + j;

  for j := 1 step 1 until 4 do
    for i := 1 step 1 until 3 do
      b[j, i] := j - i;

  r1 := summation(i, 1, 10, i * i);
  r2 := summation(i, 1, 100, 1.0 / i);
  r3 := summation(i, 1, 3, summation(j, 1, 4, a[i, j] * b[j, i]));
  r4 := summation(i, 1, 50, 1.0 / (i * (i + 1)));

  outinteger(1, r1);
  outstring(1, "\n");
  outreal(1, r2);
  outstring(1, "\n");
  outinteger(1, r3);
  outstring(1, "\n");
  outreal(1, r4);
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
```algol
begin
  real procedure summation(k, lo, hi, term);
    value lo, hi;
    integer k, lo, hi;
    real term;
  begin
    real s;
    s := 0;
    for k := lo step 1 until hi do
      s := s + term;
    summation := s
  end;

  integer i, j, r1, r3;
  real r2, r4;
  integer array a[1:3, 1:4], b[1:4, 1:3];

  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
      a[i, j] := i + j;

  for j := 1 step 1 until 4 do
    for i := 1 step 1 until 3 do
      b[j, i] := j - i;

  r1 := summation(i, 1, 10, i * i);
  r2 := summation(i, 1, 100, 1.0 / i);
  r3 := summation(i, 1, 3, summation(j, 1, 4, a[i, j] * b[j, i]));
  r4 := summation(i, 1, 50, 1.0 / (i * (i + 1)));

  outinteger(1, r1);
  outstring(1, "\n");
  outreal(1, r2);
  outstring(1, "\n");
  outinteger(1, r3);
  outstring(1, "\n");
  outreal(1, r4);
  outstring(1, "\n")
end
```
````

</details>
