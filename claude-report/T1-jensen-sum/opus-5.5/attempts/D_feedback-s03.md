# T1 Jensen sum · Opus 5.5 · D_feedback · sample 3

[Back to the cell](../README.md) · [Exact prompt](../prompts/D_feedback.txt) · [Reasoning summary](D_feedback-s03.reasoning.md) · [Program files](D_feedback-s03/)

**Result:** correct · time 13 s · 1,253 output tokens

Condition D: as C, plus up to 3 repair rounds that show the compiler/runtime messages. Batch `pilot`.

## Answer: correct

**Quick review.** *What it is:* 38 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument. *Main pitfalls:* none found by the automatic checks.

File: [answer.alg](D_feedback-s03/answer.alg)

```algol
begin
  integer i, j, k, n, result;
  integer array a[1:3, 1:4], b[1:4, 1:3];

  real procedure sum(index, lower, upper, term);
    value lower, upper;
    integer index, lower, upper;
    real term;
  begin
    real s;
    s := 0;
    for index := lower step 1 until upper do
      s := s + term;
    sum := s
  end;

  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
    begin
      a[i,j] := i + j;
      b[j,i] := j - i
    end;

  result := sum(i, 1, 10, i * i);
  outinteger(1, result);
  outstring(1, "\n");

  outreal(1, sum(k, 1, 100, 1 / k));
  outstring(1, "\n");

  result := sum(i, 1, 3, sum(j, 1, 4, a[i,j] * b[j,i]));
  outinteger(1, result);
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
The program uses Jensen's device. The index and the summand are called by name, so the summand expression is re-evaluated each time the procedure assigns a new value to the index. The bounds are called by value.

```algol
begin
  integer i, j, k, n, result;
  integer array a[1:3, 1:4], b[1:4, 1:3];

  real procedure sum(index, lower, upper, term);
    value lower, upper;
    integer index, lower, upper;
    real term;
  begin
    real s;
    s := 0;
    for index := lower step 1 until upper do
      s := s + term;
    sum := s
  end;

  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
    begin
      a[i,j] := i + j;
      b[j,i] := j - i
    end;

  result := sum(i, 1, 10, i * i);
  outinteger(1, result);
  outstring(1, "\n");

  outreal(1, sum(k, 1, 100, 1 / k));
  outstring(1, "\n");

  result := sum(i, 1, 3, sum(j, 1, 4, a[i,j] * b[j,i]));
  outinteger(1, result);
  outstring(1, "\n");

  outreal(1, sum(n, 1, 50, 1 / (n * (n + 1))));
  outstring(1, "\n")
end
```
````

</details>
