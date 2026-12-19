# T1 Jensen sum · Opus 5.5 · A_notes · sample 2

[Back to the cell](../README.md) · [Exact prompt](../prompts/A_notes.txt) · [Reasoning summary](A_notes-s02.reasoning.md) · [Program files](A_notes-s02/)

**Result:** correct · time 13 s · 1,095 output tokens

Condition A: implementation notes only. Batch `pilot`.

## Answer: correct

**Quick review.** *What it is:* 42 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument. *Main pitfalls:* none found by the automatic checks.

File: [answer.alg](A_notes-s02/answer.alg)

```algol
begin
  real procedure sum(k, lo, hi, term);
    value lo, hi;
    integer k, lo, hi;
    real term;
  begin
    integer m;
    real s;
    s := 0;
    for m := lo step 1 until hi do
    begin
      k := m;
      s := s + term
    end;
    sum := s
  end sum;

  integer i, j, k, n, r;
  integer array a[1:3, 1:4], b[1:4, 1:3];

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
This program uses Jensen's device. The index `k` and the summand `term` are passed by name, so `term` is re-evaluated each time the procedure assigns a new value to `k`. I haven't compiled or run it.

```algol
begin
  real procedure sum(k, lo, hi, term);
    value lo, hi;
    integer k, lo, hi;
    real term;
  begin
    integer m;
    real s;
    s := 0;
    for m := lo step 1 until hi do
    begin
      k := m;
      s := s + term
    end;
    sum := s
  end sum;

  integer i, j, k, n, r;
  integer array a[1:3, 1:4], b[1:4, 1:3];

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
