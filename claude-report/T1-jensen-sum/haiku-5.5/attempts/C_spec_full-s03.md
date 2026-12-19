# T1 Jensen sum · Haiku 5.5 · C_spec_full · sample 3

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_spec_full.txt) · [Reasoning summary](C_spec_full-s03.reasoning.md) · [Program files](C_spec_full-s03/)

**Result:** correct · time 25 s · 5,076 output tokens

Condition C: full Revised Report + notes. Batch `haiku`.

## Answer: correct

**Quick review.** *What it is:* 35 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument. *Main pitfalls:* none found by the automatic checks.

File: [answer.alg](C_spec_full-s03/answer.alg)

```algol
begin
  real procedure summ(k, lo, hi, f);
    value lo, hi;
    integer k, lo, hi;
    real f;
  begin
    real s;
    s := 0;
    for k := lo step 1 until hi do
      s := s + f;
    summ := s
  end;

  integer i, j, k, n, s1;
  real s2, s3, s4;
  integer array a[1:3, 1:4], b[1:4, 1:3];

  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
    begin
      a[i, j] := i + j;
      b[j, i] := j - i
    end;

  s1 := summ(i, 1, 10, i * i);
  s2 := summ(k, 1, 100, 1 / k);
  s3 := summ(i, 1, 3, summ(j, 1, 4, a[i, j] * b[j, i]));
  s4 := summ(n, 1, 50, 1 / (n * (n + 1)));

  outinteger(1, s1); outstring(1, "\n");
  outreal(1, s2); outstring(1, "\n");
  outreal(1, s3); outstring(1, "\n");
  outreal(1, s4); outstring(1, "\n")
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
  real procedure summ(k, lo, hi, f);
    value lo, hi;
    integer k, lo, hi;
    real f;
  begin
    real s;
    s := 0;
    for k := lo step 1 until hi do
      s := s + f;
    summ := s
  end;

  integer i, j, k, n, s1;
  real s2, s3, s4;
  integer array a[1:3, 1:4], b[1:4, 1:3];

  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
    begin
      a[i, j] := i + j;
      b[j, i] := j - i
    end;

  s1 := summ(i, 1, 10, i * i);
  s2 := summ(k, 1, 100, 1 / k);
  s3 := summ(i, 1, 3, summ(j, 1, 4, a[i, j] * b[j, i]));
  s4 := summ(n, 1, 50, 1 / (n * (n + 1)));

  outinteger(1, s1); outstring(1, "\n");
  outreal(1, s2); outstring(1, "\n");
  outreal(1, s3); outstring(1, "\n");
  outreal(1, s4); outstring(1, "\n")
end
```
````

</details>
