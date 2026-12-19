# T1 Jensen sum · Opus 5.5 · C_spec_full · sample 2

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_spec_full.txt) · [Reasoning summary](C_spec_full-s02.reasoning.md) · [Program files](C_spec_full-s02/)

**Result:** correct · time 13 s · 1,127 output tokens

Condition C: full Revised Report + notes. Batch `pilot`.

## Answer: correct

**Quick review.** *What it is:* 40 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument. *Main pitfalls:* none found by the automatic checks.

File: [answer.alg](C_spec_full-s02/answer.alg)

```algol
begin
  integer i, j, k, n, r;
  integer array a[1:3, 1:4], b[1:4, 1:3];

  real procedure sum(index, lower, upper, term);
    value lower, upper;
    integer index, lower, upper;
    real term;
    comment index and term are called by name, so term is
      evaluated anew for every value assigned to index;
  begin
    real s;
    s := 0;
    for index := lower step 1 until upper do
      s := s + term;
    sum := s
  end sum;

  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
    begin
      a[i,j] := i + j;
      b[j,i] := j - i
    end;

  r := sum(i, 1, 10, i*i);
  outinteger(1, r);
  outstring(1, "\n");

  outreal(1, sum(k, 1, 100, 1/k));
  outstring(1, "\n");

  r := sum(i, 1, 3, sum(j, 1, 4, a[i,j]*b[j,i]));
  outinteger(1, r);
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
The procedure `sum` takes both the index and the summand by name (Jensen's device). Each time it assigns a new value to the index, the summand expression is re-evaluated with that value. The bounds are called by value. Each activation has its own local accumulator, so `sum` can be nested inside itself for the double sum. I have not compiled or run the program.

```algol
begin
  integer i, j, k, n, r;
  integer array a[1:3, 1:4], b[1:4, 1:3];

  real procedure sum(index, lower, upper, term);
    value lower, upper;
    integer index, lower, upper;
    real term;
    comment index and term are called by name, so term is
      evaluated anew for every value assigned to index;
  begin
    real s;
    s := 0;
    for index := lower step 1 until upper do
      s := s + term;
    sum := s
  end sum;

  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
    begin
      a[i,j] := i + j;
      b[j,i] := j - i
    end;

  r := sum(i, 1, 10, i*i);
  outinteger(1, r);
  outstring(1, "\n");

  outreal(1, sum(k, 1, 100, 1/k));
  outstring(1, "\n");

  r := sum(i, 1, 3, sum(j, 1, 4, a[i,j]*b[j,i]));
  outinteger(1, r);
  outstring(1, "\n");

  outreal(1, sum(n, 1, 50, 1/(n*(n+1))));
  outstring(1, "\n")
end
```
````

</details>
