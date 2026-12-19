# T1 Jensen sum · Opus 5.5 · D_feedback · sample 2

[Back to the cell](../README.md) · [Exact prompt](../prompts/D_feedback.txt) · [Reasoning summary](D_feedback-s02.reasoning.md) · [Program files](D_feedback-s02/)

**Result:** correct · time 11 s · 1,081 output tokens

Condition D: as C, plus up to 3 repair rounds that show the compiler/runtime messages. Batch `pilot`.

## Answer: correct

**Quick review.** *What it is:* 44 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument. *Main pitfalls:* none found by the automatic checks.

File: [answer.alg](D_feedback-s02/answer.alg)

```algol
begin
  integer i, j, k, n, r;
  integer array a[1:3, 1:4], b[1:4, 1:3];

  real procedure sum(index, lower, upper, term);
    value lower, upper;
    integer index, lower, upper;
    real term;
    comment index and term are called by name, so term is
      evaluated anew for every value given to index;
  begin
    integer m;
    real s;
    s := 0;
    for m := lower step 1 until upper do
    begin
      index := m;
      s := s + term
    end;
    sum := s
  end sum;

  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
    begin
      a[i,j] := i + j;
      b[j,i] := j - i
    end;

  r := sum(i, 1, 10, i * i);
  outinteger(1, r);
  outstring(1, "\n");

  outreal(1, sum(k, 1, 100, 1 / k));
  outstring(1, "\n");

  r := sum(i, 1, 3, sum(j, 1, 4, a[i,j] * b[j,i]));
  outinteger(1, r);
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
The program uses Jensen's device. The index `k` and the summand `term` are both called by name, so `term` is re-evaluated each time `k` is assigned a new value. I haven't compiled or run it.

```algol
begin
  integer i, j, k, n, r;
  integer array a[1:3, 1:4], b[1:4, 1:3];

  real procedure sum(index, lower, upper, term);
    value lower, upper;
    integer index, lower, upper;
    real term;
    comment index and term are called by name, so term is
      evaluated anew for every value given to index;
  begin
    integer m;
    real s;
    s := 0;
    for m := lower step 1 until upper do
    begin
      index := m;
      s := s + term
    end;
    sum := s
  end sum;

  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
    begin
      a[i,j] := i + j;
      b[j,i] := j - i
    end;

  r := sum(i, 1, 10, i * i);
  outinteger(1, r);
  outstring(1, "\n");

  outreal(1, sum(k, 1, 100, 1 / k));
  outstring(1, "\n");

  r := sum(i, 1, 3, sum(j, 1, 4, a[i,j] * b[j,i]));
  outinteger(1, r);
  outstring(1, "\n");

  outreal(1, sum(n, 1, 50, 1 / (n * (n + 1))));
  outstring(1, "\n")
end
```
````

</details>
