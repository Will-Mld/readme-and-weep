# T4 own + sort · flint-1.1 · C_spec_full · sample 2

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_spec_full.txt) · [Model's reasoning](C_spec_full-s02.reasoning.md) · [Program files](C_spec_full-s02/)

**Result:** rejected by MARST · time 9.8 min · 24,782 output tokens · done_reason stop

Condition C: full Revised Report + notes. Run `pilot1`, seed 2017.

## Answer: rejected by MARST

**Quick review.** *What it is:* 14 lines, 3 procedures; state in an `own` variable; no sort with a comparison parameter detected. *Main pitfalls:* 3 MARST errors; identifiers used without a declaration in scope (`prog.alg:13: error: identifier 'restart' not declared (see line 6)`); declarations after statements (in ALGOL 60 a block's declarations come first) (`prog.alg:6: error: declarator 'own' in invalid position`); text after an `end` is silently a comment up to the next `;`, `end` or `else` (the classic ALGOL 60 trap).

File: [answer.alg](C_spec_full-s02/answer.alg)

```algol
begin
  integer array A[1:20];
  integer i, j, t, r;
  Boolean procedure less(x, y); integer x, y; less := x < y;
  Boolean procedure modBefore(x, y); integer x, y; modBefore := ((x - 100 * entier(x / 100)) < (y - 100 * entier(y / 100))) | (((x - 100 * entier(x / 100)) = (y - 100 * entier(y / 100))) & (x > y));
  integer procedure random(restart); Boolean restart; own integer state; begin if restart then state := 1 else state := (25173 * state + 13849) - 65536 * entier((25173 * state + 13849) / 65536); random := state end
  r := random(true);
  for i := 1 step 1 until 20 do A[i] := random(false);
  for i := 1 step 1 until 19 do for j := i + 1 step 1 until 20 do if less(A[j], A[i]) then begin t := A[i]; A[i] := A[j]; A[j] := t end;
  for i := 1 step 1 until 20 do begin outinteger(1, A[i]); outstring(1, "\n") end;
  for i := 1 step 1 until 19 do for j := i + 1 step 1 until 20 do if modBefore(A[j], A[i]) then begin t := A[i]; A[i] := A[j]; A[j] := t end;
  for i := 1 step 1 until 20 do begin outinteger(1, A[i]); outstring(1, "\n") end;
end
```

MARST messages:

```
prog.alg:6: error: declarator 'own' in invalid position
prog.alg:7: warning: comment sequence following 'end' contains delimiter(s)
prog.alg:13: warning: unlabelled dummy statement
prog.alg:13: error: identifier 'restart' not declared (see line 6)
prog.alg:13: error: identifier 'state' not declared (see line 6)
prog.alg:13: error: 3 errors detected on the first pass; translation terminated
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
```algol
begin
  integer array A[1:20];
  integer i, j, t, r;
  Boolean procedure less(x, y); integer x, y; less := x < y;
  Boolean procedure modBefore(x, y); integer x, y; modBefore := ((x - 100 * entier(x / 100)) < (y - 100 * entier(y / 100))) | (((x - 100 * entier(x / 100)) = (y - 100 * entier(y / 100))) & (x > y));
  integer procedure random(restart); Boolean restart; own integer state; begin if restart then state := 1 else state := (25173 * state + 13849) - 65536 * entier((25173 * state + 13849) / 65536); random := state end
  r := random(true);
  for i := 1 step 1 until 20 do A[i] := random(false);
  for i := 1 step 1 until 19 do for j := i + 1 step 1 until 20 do if less(A[j], A[i]) then begin t := A[i]; A[i] := A[j]; A[j] := t end;
  for i := 1 step 1 until 20 do begin outinteger(1, A[i]); outstring(1, "\n") end;
  for i := 1 step 1 until 19 do for j := i + 1 step 1 until 20 do if modBefore(A[j], A[i]) then begin t := A[i]; A[i] := A[j]; A[j] := t end;
  for i := 1 step 1 until 20 do begin outinteger(1, A[i]); outstring(1, "\n") end;
end
```
````

</details>
