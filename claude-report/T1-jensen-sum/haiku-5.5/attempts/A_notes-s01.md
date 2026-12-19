# T1 Jensen sum · Haiku 5.5 · A_notes · sample 1

[Back to the cell](../README.md) · [Exact prompt](../prompts/A_notes.txt) · [Reasoning summary](A_notes-s01.reasoning.md) · [Program files](A_notes-s01/)

**Result:** correct · time 20 s · 3,476 output tokens

Condition A: implementation notes only. Batch `haiku`.

## Answer: correct

**Quick review.** *What it is:* 42 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument. *Main pitfalls:* none found by the automatic checks.

File: [answer.alg](A_notes-s01/answer.alg)

```algol
begin
  integer i, j, k, n;
  integer array a[1:3, 1:4], b[1:4, 1:3];
  real r;

  real procedure sum(idx, lo, hi, term);
    value lo, hi;
    integer idx, lo, hi;
    real term;
  begin
    real s;
    s := 0;
    for idx := lo step 1 until hi do
      s := s + term;
    sum := s
  end;

  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
      a[i, j] := i + j;

  for j := 1 step 1 until 4 do
    for i := 1 step 1 until 3 do
      b[j, i] := j - i;

  r := sum(i, 1, 10, i * i);
  outinteger(1, entier(r + 0.5));
  outstring(1, "\n");

  r := sum(k, 1, 100, 1 / k);
  outreal(1, r);
  outstring(1, "\n");

  r := sum(i, 1, 3, sum(j, 1, 4, a[i, j] * b[j, i]));
  outinteger(1, entier(r + 0.5));
  outstring(1, "\n");

  r := sum(n, 1, 50, 1 / (n * (n + 1)));
  outreal(1, r);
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
  real r;

  real procedure sum(idx, lo, hi, term);
    value lo, hi;
    integer idx, lo, hi;
    real term;
  begin
    real s;
    s := 0;
    for idx := lo step 1 until hi do
      s := s + term;
    sum := s
  end;

  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
      a[i, j] := i + j;

  for j := 1 step 1 until 4 do
    for i := 1 step 1 until 3 do
      b[j, i] := j - i;

  r := sum(i, 1, 10, i * i);
  outinteger(1, entier(r + 0.5));
  outstring(1, "\n");

  r := sum(k, 1, 100, 1 / k);
  outreal(1, r);
  outstring(1, "\n");

  r := sum(i, 1, 3, sum(j, 1, 4, a[i, j] * b[j, i]));
  outinteger(1, entier(r + 0.5));
  outstring(1, "\n");

  r := sum(n, 1, 50, 1 / (n * (n + 1)));
  outreal(1, r);
  outstring(1, "\n")
end
```
````

</details>
