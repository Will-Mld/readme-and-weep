# T1 Jensen sum · Opus 5.5 · A_notes · sample 3

[Back to the cell](../README.md) · [Exact prompt](../prompts/A_notes.txt) · [Reasoning summary](A_notes-s03.reasoning.md) · [Program files](A_notes-s03/)

**Result:** correct · time 10 s · 1,019 output tokens

Condition A: implementation notes only. Batch `pilot`.

## Answer: correct

**Quick review.** *What it is:* 39 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument. *Main pitfalls:* none found by the automatic checks.

File: [answer.alg](A_notes-s03/answer.alg)

```algol
begin
  comment general summation: i and term are called by name,
    so term is re-evaluated for each value of the index i;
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

  integer i, j, k, n;
  integer array a[1:3, 1:4];
  integer array b[1:4, 1:3];

  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
    begin
      a[i, j] := i + j;
      b[j, i] := j - i
    end;

  outreal(1, sum(i, 1, 10, i * i));
  outstring(1, "\n");

  outreal(1, sum(k, 1, 100, 1 / k));
  outstring(1, "\n");

  outreal(1, sum(i, 1, 3, sum(j, 1, 4, a[i, j] * b[j, i])));
  outstring(1, "\n");

  outreal(1, sum(n, 1, 50, 1 / (n * (n + 1))));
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
The program uses one procedure, `sum`, based on Jensen's device. The index and the summand are passed by name, so the summand is re-evaluated for every value of the index. For the double sum, the inner call to `sum` is itself the summand of the outer call. I have not compiled or run it.

```algol
begin
  comment general summation: i and term are called by name,
    so term is re-evaluated for each value of the index i;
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

  integer i, j, k, n;
  integer array a[1:3, 1:4];
  integer array b[1:4, 1:3];

  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
    begin
      a[i, j] := i + j;
      b[j, i] := j - i
    end;

  outreal(1, sum(i, 1, 10, i * i));
  outstring(1, "\n");

  outreal(1, sum(k, 1, 100, 1 / k));
  outstring(1, "\n");

  outreal(1, sum(i, 1, 3, sum(j, 1, 4, a[i, j] * b[j, i])));
  outstring(1, "\n");

  outreal(1, sum(n, 1, 50, 1 / (n * (n + 1))));
  outstring(1, "\n")
end
```
````

</details>
