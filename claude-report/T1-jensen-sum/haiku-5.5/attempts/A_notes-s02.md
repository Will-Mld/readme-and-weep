# T1 Jensen sum · Haiku 5.5 · A_notes · sample 2

[Back to the cell](../README.md) · [Exact prompt](../prompts/A_notes.txt) · [Reasoning summary](A_notes-s02.reasoning.md) · [Program files](A_notes-s02/)

**Result:** correct · time 21 s · 4,168 output tokens

Condition A: implementation notes only. Batch `haiku`.

## Answer: correct

**Quick review.** *What it is:* 37 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument. *Main pitfalls:* none found by the automatic checks.

File: [answer.alg](A_notes-s02/answer.alg)

```algol
begin
  integer i, j, k, n;
  integer array a[1:3, 1:4], b[1:4, 1:3];

  real procedure summ(i, lo, hi, term);
    value lo, hi;
    integer i, lo, hi;
    real term;
  begin
    real s;
    s := 0;
    for i := lo step 1 until hi do
      s := s + term;
    summ := s
  end;

  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
      a[i, j] := i + j;

  for j := 1 step 1 until 4 do
    for i := 1 step 1 until 3 do
      b[j, i] := j - i;

  outinteger(1, entier(summ(i, 1, 10, 1.0*i*i) + 0.5));
  outstring(1, "\n");

  outreal(1, summ(k, 1, 100, 1.0/k));
  outstring(1, "\n");

  outinteger(1, entier(summ(i, 1, 3, summ(j, 1, 4, 1.0*a[i, j]*b[j, i])) + 0.5));
  outstring(1, "\n");

  outreal(1, summ(n, 1, 50, 1.0/(n*(n+1))));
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
  integer i, j, k, n;
  integer array a[1:3, 1:4], b[1:4, 1:3];

  real procedure summ(i, lo, hi, term);
    value lo, hi;
    integer i, lo, hi;
    real term;
  begin
    real s;
    s := 0;
    for i := lo step 1 until hi do
      s := s + term;
    summ := s
  end;

  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
      a[i, j] := i + j;

  for j := 1 step 1 until 4 do
    for i := 1 step 1 until 3 do
      b[j, i] := j - i;

  outinteger(1, entier(summ(i, 1, 10, 1.0*i*i) + 0.5));
  outstring(1, "\n");

  outreal(1, summ(k, 1, 100, 1.0/k));
  outstring(1, "\n");

  outinteger(1, entier(summ(i, 1, 3, summ(j, 1, 4, 1.0*a[i, j]*b[j, i])) + 0.5));
  outstring(1, "\n");

  outreal(1, summ(n, 1, 50, 1.0/(n*(n+1))));
  outstring(1, "\n")
end
```
````

</details>
