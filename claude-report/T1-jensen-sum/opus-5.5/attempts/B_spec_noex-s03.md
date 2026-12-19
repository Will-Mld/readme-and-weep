# T1 Jensen sum · Opus 5.5 · B_spec_noex · sample 3

[Back to the cell](../README.md) · [Exact prompt](../prompts/B_spec_noex.txt) · [Reasoning summary](B_spec_noex-s03.reasoning.md) · [Program files](B_spec_noex-s03/)

**Result:** correct · time 12 s · 1,117 output tokens

Condition B: Revised Report without its examples + notes. Batch `pilot`.

## Answer: correct

**Quick review.** *What it is:* 36 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument. *Main pitfalls:* none found by the automatic checks.

File: [answer.alg](B_spec_noex-s03/answer.alg)

```algol
begin
  integer i, j, k, n;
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
  end sum;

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

Program output:

```
385 
5.18737751764 
34 
0.980392156863
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
The procedure `sum` uses call by name (Jensen's device). `i` and `term` are name parameters, so each assignment to `i` in the loop changes the value of `term` when it is next evaluated. `lo` and `hi` are called by value. For the double sum, the inner call to `sum` is the summand of the outer call, so it is re-evaluated for every `i`.

I have not compiled or run this. By hand, the first result should be 385 and the third 34.

```algol
begin
  integer i, j, k, n;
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
  end sum;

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
````

</details>
