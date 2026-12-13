# T1 Jensen sum · flint-1.1 · B_spec_noex · sample 1

[Back to the cell](../README.md) · [Exact prompt](../prompts/B_spec_noex.txt) · [Model's reasoning](B_spec_noex-s01.reasoning.md) · [Program files](B_spec_noex-s01/)

**Result:** rejected by MARST · time 17.0 min · 26,483 output tokens · done_reason stop

Condition B: Revised Report without its examples + notes. Run `pilot1`, seed 1017.

## Answer: rejected by MARST

**Quick review.** *What it is:* 41 lines, 1 procedure; no generic summation by name detected. *Main pitfalls:* 22 MARST errors; the text does not start with `begin` (a `program` header, a title or prose before it) (`prog.alg:20: error: invalid start of program or precompiled procedure`); procedure heading: formal parameters, `value` part and specifications do not agree (`prog.alg:10: error: formal parameter 'lo' not specified`); syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:14: error: missing semicolon after procedure declaration`).

File: [answer.alg](B_spec_noex-s01/answer.alg)

```algol
begin
  real result;
  real total;
  integer i;
  integer j;
  array a[1:3, 1:4];
  array b[1:4, 1:3];
  procedure sum(lo, hi, f);
    begin
      result := 0;
      for x := lo step 1 until hi do
        result := result + f;
    end
  end;
  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
      a[i,j] := i + j;
    end
  end;
  for j := 1 step 1 until 4 do
    for i := 1 step 1 until 3 do
      b[j,i] := j - i;
    end
  end;
  sum(1,10, x*x);
  outreal(1, result);
  sum(1,100, 1/x);
  outreal(1, result);
  total := 0;
  for i := 1 step 1 until 3 do
    begin
      sum(1,4, a[i,x] * b[x,i]);
      total := total + result;
    end
  end;
  outreal(1, total);
  sum(1,50, 1/(x*(x+1)));
  outreal(1, result);
  stop;
end
```

MARST messages:

```
prog.alg:10: error: formal parameter 'lo' not specified
prog.alg:10: error: formal parameter 'hi' not specified
prog.alg:10: error: formal parameter 'f' not specified
prog.alg:10: error: specification part of procedure 'sum' incomplete
prog.alg:14: warning: unlabelled dummy statement
prog.alg:14: error: missing semicolon after procedure declaration
prog.alg:19: warning: unlabelled dummy statement
prog.alg:19: error: equal number of 'begin' and 'end' brackets found
prog.alg:20: error: invalid start of program or precompiled procedure
prog.alg:24: error: invalid start of program or precompiled procedure
prog.alg:25: error: invalid start of program or precompiled procedure
prog.alg:26: error: invalid start of program or precompiled procedure
prog.alg:27: error: invalid start of program or precompiled procedure
prog.alg:28: error: invalid start of program or precompiled procedure
prog.alg:29: error: invalid start of program or precompiled procedure
prog.alg:30: error: invalid start of program or precompiled procedure
prog.alg:33: error: invalid start of program or precompiled procedure
prog.alg:35: error: invalid start of program or precompiled procedure
prog.alg:36: error: invalid start of program or precompiled procedure
prog.alg:37: error: invalid start of program or precompiled procedure
prog.alg:38: error: invalid start of program or precompiled procedure
prog.alg:40: error: invalid start of program or precompiled procedure
prog.alg:40: error: invalid start of program or precompiled procedure
prog.alg:40: error: identifier 'x' not declared (see line 11)
prog.alg:40: error: 22 errors detected on the first pass; translation terminated
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
```algol
begin
  real result;
  real total;
  integer i;
  integer j;
  array a[1:3, 1:4];
  array b[1:4, 1:3];
  procedure sum(lo, hi, f);
    begin
      result := 0;
      for x := lo step 1 until hi do
        result := result + f;
    end
  end;
  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
      a[i,j] := i + j;
    end
  end;
  for j := 1 step 1 until 4 do
    for i := 1 step 1 until 3 do
      b[j,i] := j - i;
    end
  end;
  sum(1,10, x*x);
  outreal(1, result);
  sum(1,100, 1/x);
  outreal(1, result);
  total := 0;
  for i := 1 step 1 until 3 do
    begin
      sum(1,4, a[i,x] * b[x,i]);
      total := total + result;
    end
  end;
  outreal(1, total);
  sum(1,50, 1/(x*(x+1)));
  outreal(1, result);
  stop;
end
```
````

</details>
