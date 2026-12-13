# T1 Jensen sum · qwen4:35b-a3b · D_feedback · sample 2

[Back to the cell](../README.md) · [Exact prompt](../prompts/D_feedback.txt) · [Model's reasoning](D_feedback-s02.reasoning.md) · [Program files](D_feedback-s02/)

**Result:** correct · time 19.7 min · 30,945 output tokens · done_reason stop

Condition D: as C, plus up to 3 repair rounds that show the compiler/runtime messages. Run `pilot1`, seed 2017.

## Answer: correct

**Quick review.** *What it is:* 28 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument. *Main pitfalls:* none found by the automatic checks.

File: [answer.alg](D_feedback-s02/answer.alg)

```algol
begin
  real procedure Sum(v, lo, hi, e); integer v, lo, hi; real e;
    begin
      real s;
      s := 0;
      for v := lo step 1 until hi do s := s + e;
      Sum := s
    end Sum;
  integer i, j, r1, r3;
  real r2, r4;
  integer array a[1:3,1:4], b[1:4,1:3];
  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
      begin a[i,j] := i + j; b[j,i] := j - i end;
  r1 := Sum(i, 1, 10, i*i);
  outinteger(1, r1);
  outstring(1, "\n");
  r2 := Sum(i, 1, 100, 1/i);
  outreal(1, r2);
  outstring(1, "\n");
  r3 := Sum(i, 1, 3, Sum(j, 1, 4, a[i,j]*b[j,i]));
  outinteger(1, r3);
  outstring(1, "\n");
  r4 := Sum(i, 1, 50, 1/(i*(i+1)));
  outreal(1, r4);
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
Looking at this task, the key design issue is that a single summation procedure must handle **nested** calls (part 3), where the inner summand depends on the *outer* summation index. A procedure‑local loop variable would be shadowed by the inner activation, so the summation index itself must be supplied by the caller as a **call‑by‑name** parameter (which the Modified Report/MARST requires to be specified in the heading). The summand is likewise call‑by‑name, so it is re‑evaluated for every index value.

For part 3, the outer call uses the caller's variable `i` as its index and the inner call uses `j`; since these are ordinary variables of the enclosing block, the inner summand `a[i,j]*b[j,i]` sees the current outer index correctly.

```algol
begin
  real procedure Sum(v, lo, hi, e); integer v, lo, hi; real e;
    begin
      real s;
      s := 0;
      for v := lo step 1 until hi do s := s + e;
      Sum := s
    end Sum;
  integer i, j, r1, r3;
  real r2, r4;
  integer array a[1:3,1:4], b[1:4,1:3];
  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
      begin a[i,j] := i + j; b[j,i] := j - i end;
  r1 := Sum(i, 1, 10, i*i);
  outinteger(1, r1);
  outstring(1, "\n");
  r2 := Sum(i, 1, 100, 1/i);
  outreal(1, r2);
  outstring(1, "\n");
  r3 := Sum(i, 1, 3, Sum(j, 1, 4, a[i,j]*b[j,i]));
  outinteger(1, r3);
  outstring(1, "\n");
  r4 := Sum(i, 1, 50, 1/(i*(i+1)));
  outreal(1, r4);
  outstring(1, "\n")
end
```
````

</details>
