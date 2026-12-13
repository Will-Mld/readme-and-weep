# T1 Jensen sum · flint-1.1 · A_notes · sample 2

[Back to the cell](../README.md) · [Exact prompt](../prompts/A_notes.txt) · [Model's reasoning](A_notes-s02.reasoning.md) · [Program files](A_notes-s02/)

**Result:** rejected by MARST · time 7.4 min · 17,786 output tokens · done_reason stop

Condition A: implementation notes only. Run `pilot1`, seed 2017.

## Answer: rejected by MARST

**Quick review.** *What it is:* 49 lines, 1 procedure; no generic summation by name detected. *Main pitfalls:* 34 MARST errors; syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:19: error: missing 'do' delimiter after for list`); the text does not start with `begin` (a `program` header, a title or prose before it) (`prog.alg:2: error: invalid start of program or precompiled procedure`); identifiers used without a declaration in scope (`prog.alg:48: error: identifier 'ltou' not declared (see line 13)`); borrowed from other languages: Pascal `for … to …` loops.

File: [answer.alg](A_notes-s02/answer.alg)

```algol
program main;
  integer i, j, k;
  integer a[1:3,1:4];
  integer b[1:4,1:3];
  real S[1:100];
  real outerS[1:3];
  real R;
  procedure Sum(l, u, arr);
    integer idx;
    real total;
    begin
      total := 0;
      for idx := l to u do
        total := total + arr[idx];
      end;
      R := total;
    end;
begin
  for i := 1 to 3 do
    for j := 1 to 4 do
      a[i,j] := i + j;
  for j := 1 to 4 do
    for i := 1 to 3 do
      b[j,i] := j - i;
  for i := 1 to 10 do
    S[i] := i * i;
  Sum(1,10,S);
  outreal(1, R);
  outstring(1, "\n");
  for k := 1 to 100 do
    S[k] := 1.0 / k;
  Sum(1,100,S);
  outreal(1, R);
  outstring(1, "\n");
  for i := 1 to 3 do
    for j := 1 to 4 do
      S[j] := a[i,j] * b[j,i];
    Sum(1,4,S);
    outerS[i] := R;
  Sum(1,3,outerS);
  outreal(1, R);
  outstring(1, "\n");
  for k := 1 to 50 do
    S[k] := 1.0 / (k * (k + 1));
  Sum(1,50,S);
  outreal(1, R);
  outstring(1, "\n");
end
```

MARST messages:

```
prog.alg:2: error: invalid start of program or precompiled procedure
prog.alg:2: error: invalid start of program or precompiled procedure
prog.alg:3: error: invalid start of program or precompiled procedure
prog.alg:4: error: invalid start of program or precompiled procedure
prog.alg:5: error: invalid start of program or precompiled procedure
prog.alg:6: error: invalid start of program or precompiled procedure
prog.alg:7: error: invalid start of program or precompiled procedure
prog.alg:9: error: identifier 'idx' missing from formal parameter list
prog.alg:10: error: identifier 'total' missing from formal parameter list
prog.alg:12: error: formal parameter 'l' not specified
prog.alg:12: error: formal parameter 'u' not specified
prog.alg:12: error: formal parameter 'arr' not specified
prog.alg:12: error: specification part of procedure 'Sum' incomplete
prog.alg:15: warning: unlabelled dummy statement
prog.alg:16: error: invalid start of program or precompiled procedure
prog.alg:17: error: invalid start of program or precompiled procedure
prog.alg:19: error: missing 'do' delimiter after for list
prog.alg:20: error: invalid use of identifier 'to3'
prog.alg:22: error: missing 'do' delimiter after for list
prog.alg:23: error: invalid use of identifier 'to4'
prog.alg:25: error: missing 'do' delimiter after for list
prog.alg:26: error: invalid use of identifier 'to10'
prog.alg:30: error: missing 'do' delimiter after for list
prog.alg:31: error: invalid use of identifier 'to100'
prog.alg:35: error: missing 'do' delimiter after for list
[... 37 lines in all, cut]
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
```algol
program main;
  integer i, j, k;
  integer a[1:3,1:4];
  integer b[1:4,1:3];
  real S[1:100];
  real outerS[1:3];
  real R;
  procedure Sum(l, u, arr);
    integer idx;
    real total;
    begin
      total := 0;
      for idx := l to u do
        total := total + arr[idx];
      end;
      R := total;
    end;
begin
  for i := 1 to 3 do
    for j := 1 to 4 do
      a[i,j] := i + j;
  for j := 1 to 4 do
    for i := 1 to 3 do
      b[j,i] := j - i;
  for i := 1 to 10 do
    S[i] := i * i;
  Sum(1,10,S);
  outreal(1, R);
  outstring(1, "\n");
  for k := 1 to 100 do
    S[k] := 1.0 / k;
  Sum(1,100,S);
  outreal(1, R);
  outstring(1, "\n");
  for i := 1 to 3 do
    for j := 1 to 4 do
      S[j] := a[i,j] * b[j,i];
    Sum(1,4,S);
    outerS[i] := R;
  Sum(1,3,outerS);
  outreal(1, R);
  outstring(1, "\n");
  for k := 1 to 50 do
    S[k] := 1.0 / (k * (k + 1));
  Sum(1,50,S);
  outreal(1, R);
  outstring(1, "\n");
end
```
````

</details>
