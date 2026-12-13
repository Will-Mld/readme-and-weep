# T4 own + sort · flint-1.1 · C_spec_full · sample 3

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_spec_full.txt) · [Model's reasoning](C_spec_full-s03.reasoning.md) · [Program files](C_spec_full-s03/)

**Result:** rejected by MARST · time 9.0 min · 23,105 output tokens · done_reason stop

Condition C: full Revised Report + notes. Run `pilot1`, seed 3017.

## Answer: rejected by MARST

**Quick review.** *What it is:* 40 lines, 4 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* 21 MARST errors; identifiers used without a declaration in scope (`prog.alg:39: error: identifier 'restart' not declared (see line 8)`); declarations after statements (in ALGOL 60 a block's declarations come first) (`prog.alg:6: error: declarator 'own' in invalid position`); the text does not start with `begin` (a `program` header, a title or prose before it) (`prog.alg:34: error: invalid start of program or precompiled procedure`); text after an `end` is silently a comment up to the next `;`, `end` or `else` (the classic ALGOL 60 trap); borrowed from other languages: `end if` / `end for` closers.

File: [answer.alg](C_spec_full-s03/answer.alg)

```algol
begin
integer array A[1:20];
integer k;
integer procedure random (restart);
Boolean restart;
own integer state;
begin
if restart then state := 1
else state := (25173 * state + 13849) - ((25173 * state + 13849) % 65536) * 65536;
random := state;
end
Boolean procedure less (x, y);
integer x, y;
begin
less := x < y;
end
Boolean procedure customLess (x, y);
integer x, y;
begin
customLess := (x - (x % 100) * 100 < y - (y % 100) * 100) | ((x - (x % 100) * 100 = y - (y % 100) * 100) & x > y);
end
procedure sort (a, n, before);
array a;
integer n;
procedure before;
begin
integer i, j, t;
for i := 1 step 1 until n do
for j := i+1 step 1 until n do
if before(a[j], a[i]) then begin t := a[i]; a[i] := a[j]; a[j] := t end
end
end
random(true);
for k := 1 step 1 until 20 do A[k] := random(false);
sort(A, 20, less);
for k := 1 step 1 until 20 do begin outinteger(1, A[k]); outstring(1, "\n") end
sort(A, 20, customLess);
for k := 1 step 1 until 20 do begin outinteger(1, A[k]); outstring(1, "\n") end
end
```

MARST messages:

```
prog.alg:6: error: declarator 'own' in invalid position
prog.alg:12: warning: unlabelled dummy statement
prog.alg:12: warning: comment sequence following 'end' contains delimiter(s)
prog.alg:13: error: declarator 'integer' in invalid position
prog.alg:17: warning: unlabelled dummy statement
prog.alg:17: warning: comment sequence following 'end' contains delimiter(s)
prog.alg:18: error: declarator 'integer' in invalid position
prog.alg:22: warning: unlabelled dummy statement
prog.alg:22: warning: comment sequence following 'end' contains delimiter(s)
prog.alg:23: error: declarator 'array' in invalid position
prog.alg:24: error: declarator 'integer' in invalid position
prog.alg:25: error: declarator 'procedure' in invalid position
prog.alg:33: warning: comment sequence following 'end' contains delimiter(s)
prog.alg:34: warning: semicolon found after program
prog.alg:34: error: invalid start of program or precompiled procedure
prog.alg:35: error: invalid start of program or precompiled procedure
prog.alg:36: error: invalid start of program or precompiled procedure
prog.alg:36: error: invalid start of program or precompiled procedure
prog.alg:37: warning: comment sequence following 'end' contains delimiter(s)
prog.alg:38: error: invalid start of program or precompiled procedure
prog.alg:38: error: invalid start of program or precompiled procedure
prog.alg:39: error: identifier 'restart' not declared (see line 8)
prog.alg:39: error: identifier 'state' not declared (see line 8)
prog.alg:39: error: identifier 'less' not declared (see line 15)
prog.alg:39: error: identifier 'x' not declared (see line 15)
[... 31 lines in all, cut]
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
```algol
begin
integer array A[1:20];
integer k;
integer procedure random (restart);
Boolean restart;
own integer state;
begin
if restart then state := 1
else state := (25173 * state + 13849) - ((25173 * state + 13849) % 65536) * 65536;
random := state;
end
Boolean procedure less (x, y);
integer x, y;
begin
less := x < y;
end
Boolean procedure customLess (x, y);
integer x, y;
begin
customLess := (x - (x % 100) * 100 < y - (y % 100) * 100) | ((x - (x % 100) * 100 = y - (y % 100) * 100) & x > y);
end
procedure sort (a, n, before);
array a;
integer n;
procedure before;
begin
integer i, j, t;
for i := 1 step 1 until n do
for j := i+1 step 1 until n do
if before(a[j], a[i]) then begin t := a[i]; a[i] := a[j]; a[j] := t end
end
end
random(true);
for k := 1 step 1 until 20 do A[k] := random(false);
sort(A, 20, less);
for k := 1 step 1 until 20 do begin outinteger(1, A[k]); outstring(1, "\n") end
sort(A, 20, customLess);
for k := 1 step 1 until 20 do begin outinteger(1, A[k]); outstring(1, "\n") end
end
```
````

</details>
