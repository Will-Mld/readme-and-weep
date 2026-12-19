# T1 Jensen sum · Opus 5.5 · A_notes · sample 1

[Back to the cell](../README.md) · [Exact prompt](../prompts/A_notes.txt) · [Reasoning summary](A_notes-s01.reasoning.md) · [Program files](A_notes-s01/)

**Result:** correct · time 13 s · 1,110 output tokens

Condition A: implementation notes only. Batch `pilot`.

## Answer: correct

**Quick review.** *What it is:* 40 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument. *Main pitfalls:* none found by the automatic checks.

File: [answer.alg](A_notes-s01/answer.alg)

```algol
begin
  comment General summation using call by name (Jensen's device);

  real procedure sum(k, lower, upper, term);
    value lower, upper;
    integer k, lower, upper;
    real term;
  begin
    real s;
    s := 0;
    for k := lower step 1 until upper do
      s := s + term;
    sum := s
  end sum;

  integer i, j, result;
  integer array a[1:3, 1:4], b[1:4, 1:3];

  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
    begin
      a[i,j] := i + j;
      b[j,i] := j - i
    end;

  result := sum(i, 1, 10, i*i);
  outinteger(1, result);
  outstring(1, "\n");

  outreal(1, sum(i, 1, 100, 1/i));
  outstring(1, "\n");

  result := sum(i, 1, 3, sum(j, 1, 4, a[i,j]*b[j,i]));
  outinteger(1, result);
  outstring(1, "\n");

  outreal(1, sum(i, 1, 50, 1/(i*(i+1))));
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
This uses Jensen's device: the index `k` and the summand `term` are passed by name, so `term` is re-evaluated each time the procedure assigns a new value to `k`. The two integer results are rounded into an integer variable before printing. I have not compiled or run the program.

```algol
begin
  comment General summation using call by name (Jensen's device);

  real procedure sum(k, lower, upper, term);
    value lower, upper;
    integer k, lower, upper;
    real term;
  begin
    real s;
    s := 0;
    for k := lower step 1 until upper do
      s := s + term;
    sum := s
  end sum;

  integer i, j, result;
  integer array a[1:3, 1:4], b[1:4, 1:3];

  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
    begin
      a[i,j] := i + j;
      b[j,i] := j - i
    end;

  result := sum(i, 1, 10, i*i);
  outinteger(1, result);
  outstring(1, "\n");

  outreal(1, sum(i, 1, 100, 1/i));
  outstring(1, "\n");

  result := sum(i, 1, 3, sum(j, 1, 4, a[i,j]*b[j,i]));
  outinteger(1, result);
  outstring(1, "\n");

  outreal(1, sum(i, 1, 50, 1/(i*(i+1))));
  outstring(1, "\n")
end
```
````

</details>
