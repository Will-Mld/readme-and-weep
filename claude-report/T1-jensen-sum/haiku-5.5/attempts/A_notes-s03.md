# T1 Jensen sum · Haiku 5.5 · A_notes · sample 3

[Back to the cell](../README.md) · [Exact prompt](../prompts/A_notes.txt) · [Reasoning summary](A_notes-s03.reasoning.md) · [Program files](A_notes-s03/)

**Result:** correct · time 20 s · 4,022 output tokens

Condition A: implementation notes only. Batch `haiku`.

## Answer: correct

**Quick review.** *What it is:* 40 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument. *Main pitfalls:* none found by the automatic checks.

File: [answer.alg](A_notes-s03/answer.alg)

```algol
begin
  integer i, j, k, n;
  real s1, s2, s3, s4;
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

  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
      a[i, j] := i + j;

  for j := 1 step 1 until 4 do
    for i := 1 step 1 until 3 do
      b[j, i] := j - i;

  s1 := sum(i, 1, 10, i * i);
  s2 := sum(k, 1, 100, 1 / k);
  s3 := sum(i, 1, 3, sum(j, 1, 4, a[i, j] * b[j, i]));
  s4 := sum(n, 1, 50, 1 / (n * (n + 1)));

  outinteger(1, entier(s1));
  outstring(1, "\n");
  outreal(1, s2);
  outstring(1, "\n");
  outinteger(1, entier(s3));
  outstring(1, "\n");
  outreal(1, s4);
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
  real s1, s2, s3, s4;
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

  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
      a[i, j] := i + j;

  for j := 1 step 1 until 4 do
    for i := 1 step 1 until 3 do
      b[j, i] := j - i;

  s1 := sum(i, 1, 10, i * i);
  s2 := sum(k, 1, 100, 1 / k);
  s3 := sum(i, 1, 3, sum(j, 1, 4, a[i, j] * b[j, i]));
  s4 := sum(n, 1, 50, 1 / (n * (n + 1)));

  outinteger(1, entier(s1));
  outstring(1, "\n");
  outreal(1, s2);
  outstring(1, "\n");
  outinteger(1, entier(s3));
  outstring(1, "\n");
  outreal(1, s4);
  outstring(1, "\n")
end
```
````

</details>
