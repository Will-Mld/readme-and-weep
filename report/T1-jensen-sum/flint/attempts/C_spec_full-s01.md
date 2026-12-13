# T1 Jensen sum · flint-1.1 · C_spec_full · sample 1

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_spec_full.txt) · [Model's reasoning](C_spec_full-s01.reasoning.md) · [Program files](C_spec_full-s01/)

**Result:** rejected by MARST · time 9.6 min · 20,422 output tokens · done_reason stop

Condition C: full Revised Report + notes. Run `pilot1`, seed 1017.

## Answer: rejected by MARST

**Quick review.** *What it is:* 42 lines, 1 procedure; no generic summation by name detected. *Main pitfalls:* 4 MARST errors; procedure heading: formal parameters, `value` part and specifications do not agree (`prog.alg:10: error: formal parameter 'lo' not specified`); text after an `end` is silently a comment up to the next `;`, `end` or `else` (the classic ALGOL 60 trap); borrowed from other languages: `end if` / `end for` closers.

File: [answer.alg](C_spec_full-s01/answer.alg)

```algol
begin
  integer array a[1:3,1:4];
  integer array b[1:4,1:3];
  real sum;
  real total;
  integer i, j;

  procedure Sum(lo, hi, expr); value lo, hi;
  begin
    integer i;
    sum := 0;
    for i := lo step 1 until hi do sum := sum + expr;
  end

  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
      a[i,j] := i + j;
  for j := 1 step 1 until 4 do
    for i := 1 step 1 until 3 do
      b[j,i] := j - i;

  Sum(1,10, i*i);
  outreal(1, sum);
  outstring(1, "\n");

  Sum(1,100, 1/i);
  outreal(1, sum);
  outstring(1, "\n");

  Sum(1,50, 1/(i*(i+1)));
  outreal(1, sum);
  outstring(1, "\n");

  total := 0;
  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
      total := total + a[i,j] * b[j,i];
  Sum(1,1,total);
  outreal(1, sum);
  outstring(1, "\n");
end
```

MARST messages:

```
prog.alg:10: error: formal parameter 'lo' not specified
prog.alg:10: error: formal parameter 'hi' not specified
prog.alg:10: error: formal parameter 'expr' not specified
prog.alg:10: error: specification part of procedure 'Sum' incomplete
prog.alg:15: warning: unlabelled dummy statement
prog.alg:15: warning: comment sequence following 'end' contains delimiter(s)
prog.alg:41: warning: unlabelled dummy statement
prog.alg:41: error: 4 errors detected on the first pass; translation terminated
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
```algol
begin
  integer array a[1:3,1:4];
  integer array b[1:4,1:3];
  real sum;
  real total;
  integer i, j;

  procedure Sum(lo, hi, expr); value lo, hi;
  begin
    integer i;
    sum := 0;
    for i := lo step 1 until hi do sum := sum + expr;
  end

  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
      a[i,j] := i + j;
  for j := 1 step 1 until 4 do
    for i := 1 step 1 until 3 do
      b[j,i] := j - i;

  Sum(1,10, i*i);
  outreal(1, sum);
  outstring(1, "\n");

  Sum(1,100, 1/i);
  outreal(1, sum);
  outstring(1, "\n");

  Sum(1,50, 1/(i*(i+1)));
  outreal(1, sum);
  outstring(1, "\n");

  total := 0;
  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
      total := total + a[i,j] * b[j,i];
  Sum(1,1,total);
  outreal(1, sum);
  outstring(1, "\n");
end
```
````

</details>
