# T4 own + sort · flint-1.1 · B_spec_noex · sample 2

[Back to the cell](../README.md) · [Exact prompt](../prompts/B_spec_noex.txt) · [Model's reasoning](B_spec_noex-s02.reasoning.md) · [Program files](B_spec_noex-s02/)

**Result:** rejected by MARST · time 9.7 min · 22,885 output tokens · done_reason stop

Condition B: Revised Report without its examples + notes. Run `pilot1`, seed 2017.

## Answer: rejected by MARST

**Quick review.** *What it is:* 12 lines, 4 procedures; state in an `own` variable; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* 34 MARST errors; the text does not start with `begin` (a `program` header, a title or prose before it) (`prog.alg:6: error: invalid start of program or precompiled procedure`); characters MARST does not accept (e.g. `_` in names, `{ }`) (`prog.alg:3: error: invalid character '�'`); syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:3: error: missing semicolon, 'else', or 'end' after statement`); borrowed from other languages: Pascal `for … to …` loops.

File: [answer.alg](B_spec_noex-s02/answer.alg)

```algol
begin
  Boolean procedure byLess(x, y); integer x; integer y; byLess := x < y;
  Boolean procedure byMod(x, y); integer x; integer y; byMod := (x - (x ÷ 100) * 100 < y - (y ÷ 100) * 100) or ((x - (x ÷ 100) * 100 = y - (y ÷ 100) * 100) and (x > y));
  integer procedure random(restart); Boolean restart; begin own integer state; if restart then state := 1 else state := (25173 * state + 13849) - ((25173 * state + 13849) ÷ 65536) * 65536; random := state; end;
  procedure sort(a, n, cmp); array a; integer n; procedure cmp; integer i, j, k; begin for i := 1 to n - 1 do for j := 1 to n - i do if cmp(a[j+1], a[j]) then begin k := a[j]; a[j] := a[j+1]; a[j+1] := k; end; end;
  integer n, i, dummy; integer array a[1:20]; n := 20; dummy := random(true); for i := 1 to n do a[i] := random(false);
  sort(a, n, byLess);
  for i := 1 to n do begin outinteger(1, a[i]); outstring(1, "\n"); end;
  sort(a, n, byMod);
  for i := 1 to n do begin outinteger(1, a[i]); outstring(1, "\n"); end;
end
```

MARST messages:

```
prog.alg:3: error: invalid character '�'
prog.alg:3: error: invalid character '�'
prog.alg:3: error: invalid character '�'
prog.alg:3: error: invalid character '�'
prog.alg:3: error: missing semicolon, 'else', or 'end' after statement
prog.alg:3: error: invalid character '�'
prog.alg:3: error: invalid character '�'
prog.alg:3: error: invalid character '�'
prog.alg:3: error: invalid character '�'
prog.alg:4: error: invalid character '�'
prog.alg:4: error: invalid character '�'
prog.alg:4: error: missing right parenthesis after expression
prog.alg:4: error: missing semicolon, 'else', or 'end' after statement
prog.alg:4: warning: unlabelled dummy statement
prog.alg:5: error: identifier 'i' missing from formal parameter list
prog.alg:5: error: identifier 'j' missing from formal parameter list
prog.alg:5: error: identifier 'k' missing from formal parameter list
prog.alg:5: error: missing 'do' delimiter after for list
prog.alg:5: error: invalid use of identifier 'ton'
prog.alg:5: warning: unlabelled dummy statement
prog.alg:5: warning: unlabelled dummy statement
prog.alg:6: warning: semicolon found after program
prog.alg:6: error: invalid start of program or precompiled procedure
prog.alg:6: error: invalid start of program or precompiled procedure
prog.alg:6: error: invalid start of program or precompiled procedure
[... 39 lines in all, cut]
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
```algol
begin
  Boolean procedure byLess(x, y); integer x; integer y; byLess := x < y;
  Boolean procedure byMod(x, y); integer x; integer y; byMod := (x - (x ÷ 100) * 100 < y - (y ÷ 100) * 100) or ((x - (x ÷ 100) * 100 = y - (y ÷ 100) * 100) and (x > y));
  integer procedure random(restart); Boolean restart; begin own integer state; if restart then state := 1 else state := (25173 * state + 13849) - ((25173 * state + 13849) ÷ 65536) * 65536; random := state; end;
  procedure sort(a, n, cmp); array a; integer n; procedure cmp; integer i, j, k; begin for i := 1 to n - 1 do for j := 1 to n - i do if cmp(a[j+1], a[j]) then begin k := a[j]; a[j] := a[j+1]; a[j+1] := k; end; end;
  integer n, i, dummy; integer array a[1:20]; n := 20; dummy := random(true); for i := 1 to n do a[i] := random(false);
  sort(a, n, byLess);
  for i := 1 to n do begin outinteger(1, a[i]); outstring(1, "\n"); end;
  sort(a, n, byMod);
  for i := 1 to n do begin outinteger(1, a[i]); outstring(1, "\n"); end;
end
```
````

</details>
