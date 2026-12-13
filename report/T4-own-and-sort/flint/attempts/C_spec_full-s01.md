# T4 own + sort · flint-1.1 · C_spec_full · sample 1

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_spec_full.txt) · [Model's reasoning](C_spec_full-s01.reasoning.md) · [Program files](C_spec_full-s01/)

**Result:** rejected by MARST · time 9.0 min · 22,968 output tokens · done_reason stop

Condition C: full Revised Report + notes. Run `pilot1`, seed 1017.

## Answer: rejected by MARST

**Quick review.** *What it is:* 59 lines, 1 procedure; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* 20 MARST errors; identifiers used without a declaration in scope (`prog.alg:58: error: identifier 'integerprocedurerandom' not declared (see line 5)`); declarations after statements (in ALGOL 60 a block's declarations come first) (`prog.alg:6: error: declarator 'Boolean' in invalid position`); syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:12: error: invalid use of delimiter 'else' outside if statement`); text after an `end` is silently a comment up to the next `;`, `end` or `else` (the classic ALGOL 60 trap); borrowed from other languages: `end if` / `end for` closers.

File: [answer.alg](C_spec_full-s01/answer.alg)

```algol
begin
  integer array a[1:20];
  integer i, x;

  integerprocedure random(restart);
  Boolean restart;
  begin
    own integer state;
    if restart then
      state := 1;
    else
      state := (25173 * state + 13849) - ((25173 * state + 13849) % 65536) * 65536;
    random := state;
  end

  Booleanprocedure lessThan(x,y);
  integer x;
  integer y;
  lessThan := x < y;

  Booleanprocedure modLess(x,y);
  integer x;
  integer y;
  begin
    integer r, s;
    r := x - (x % 100) * 100;
    s := y - (y % 100) * 100;
    modLess := (r < s) | (r = s & x > y);
  end

  procedure sort(A, n, before);
  integer array A;
  integer n;
  procedure before;
  begin
    integer i, min, j, tmp;
    for i := 1 step 1 until n - 1 do
      min := i;
      for j := i + 1 step 1 until n do
        if before(A[j], A[min]) then min := j;
      if min != i then
        tmp := A[i];
        A[i] := A[min];
        A[min] := tmp;
  end

  x := random(true);
  for i := 1 step 1 until 20 do
    a[i] := random(false);
  sort(a, 20, lessThan);
  for i := 1 step 1 until 20 do
    outinteger(1, a[i]);
    outstring(1, "\n");
  sort(a, 20, modLess);
  for i := 1 step 1 until 20 do
    outinteger(1, a[i]);
    outstring(1, "\n");
end
```

MARST messages:

```
prog.alg:6: error: declarator 'Boolean' in invalid position
prog.alg:12: warning: unlabelled dummy statement
prog.alg:12: error: invalid use of delimiter 'else' outside if statement
prog.alg:16: warning: unlabelled dummy statement
prog.alg:16: warning: comment sequence following 'end' contains delimiter(s)
prog.alg:17: error: declarator 'integer' in invalid position
prog.alg:18: error: declarator 'integer' in invalid position
prog.alg:22: error: declarator 'integer' in invalid position
prog.alg:23: error: declarator 'integer' in invalid position
prog.alg:31: warning: unlabelled dummy statement
prog.alg:31: warning: comment sequence following 'end' contains delimiter(s)
prog.alg:32: error: declarator 'integer' in invalid position
prog.alg:33: error: declarator 'integer' in invalid position
prog.alg:34: error: declarator 'procedure' in invalid position
prog.alg:47: warning: unlabelled dummy statement
prog.alg:47: warning: comment sequence following 'end' contains delimiter(s)
prog.alg:58: warning: unlabelled dummy statement
prog.alg:58: error: identifier 'integerprocedurerandom' not declared (see line 5)
prog.alg:58: error: identifier 'restart' not declared (see line 5)
prog.alg:58: error: identifier 'random' not declared (see line 13)
prog.alg:58: error: identifier 'lessThan' not declared (see line 19)
prog.alg:58: error: identifier 'y' not declared (see line 19)
prog.alg:58: error: identifier 'BooleanproceduremodLess' not declared (see line 21)
prog.alg:58: error: identifier 'modLess' not declared (see line 28)
prog.alg:58: error: identifier 'n' not declared (see line 37)
[... 29 lines in all, cut]
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
```algol
begin
  integer array a[1:20];
  integer i, x;

  integerprocedure random(restart);
  Boolean restart;
  begin
    own integer state;
    if restart then
      state := 1;
    else
      state := (25173 * state + 13849) - ((25173 * state + 13849) % 65536) * 65536;
    random := state;
  end

  Booleanprocedure lessThan(x,y);
  integer x;
  integer y;
  lessThan := x < y;

  Booleanprocedure modLess(x,y);
  integer x;
  integer y;
  begin
    integer r, s;
    r := x - (x % 100) * 100;
    s := y - (y % 100) * 100;
    modLess := (r < s) | (r = s & x > y);
  end

  procedure sort(A, n, before);
  integer array A;
  integer n;
  procedure before;
  begin
    integer i, min, j, tmp;
    for i := 1 step 1 until n - 1 do
      min := i;
      for j := i + 1 step 1 until n do
        if before(A[j], A[min]) then min := j;
      if min != i then
        tmp := A[i];
        A[i] := A[min];
        A[min] := tmp;
  end

  x := random(true);
  for i := 1 step 1 until 20 do
    a[i] := random(false);
  sort(a, 20, lessThan);
  for i := 1 step 1 until 20 do
    outinteger(1, a[i]);
    outstring(1, "\n");
  sort(a, 20, modLess);
  for i := 1 step 1 until 20 do
    outinteger(1, a[i]);
    outstring(1, "\n");
end
```
````

</details>
