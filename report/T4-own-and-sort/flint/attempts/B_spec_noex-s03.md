# T4 own + sort · flint-1.1 · B_spec_noex · sample 3

[Back to the cell](../README.md) · [Exact prompt](../prompts/B_spec_noex.txt) · [Model's reasoning](B_spec_noex-s03.reasoning.md) · [Program files](B_spec_noex-s03/)

**Result:** rejected by MARST · time 6.1 min · 14,688 output tokens · done_reason stop

Condition B: Revised Report without its examples + notes. Run `pilot1`, seed 3017.

## Answer: rejected by MARST

**Quick review.** *What it is:* 47 lines, 4 procedures; state in an `own` variable; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* 41 MARST errors; identifiers used without a declaration in scope (`prog.alg:46: error: identifier 'restart' not declared (see line 9)`); characters MARST does not accept (e.g. `_` in names, `{ }`) (`prog.alg:9: error: invalid character '�'`); declarations after statements (in ALGOL 60 a block's declarations come first) (`prog.alg:7: error: declarator 'integer' in invalid position`).

File: [answer.alg](B_spec_noex-s03/answer.alg)

```algol
begin
  integer array a[1:20];
  integer n, i;

  n := 20;

  integer procedure random(restart) ;
    own integer state;
    if restart then state := 1; else state := (25173 * state + 13849) - 65536 * ((25173 * state + 13849) ÷ 65536);
    random := state;

  boolean procedure lt(x, y) ;
    lt := x < y;

  boolean procedure modlt(x, y) ;
    integer xm, ym;
    xm := x - 100 * (x ÷ 100);
    ym := y - 100 * (y ÷ 100);
    modlt := (xm < ym) ∨ (xm = ym ∧ x > y);

  procedure sort(a, n, before) ;
    array a;
    integer n;
    procedure before;
    integer i, j, t;
    for i := 1, n-1, 1 do
      for j := 1, n-i, 1 do
        if not before(a[j], a[j+1]) then
          t := a[j];
          a[j] := a[j+1];
          a[j+1] := t;

  i := random(true);
  for i := 1, n do
    a[i] := random(false);

  sort(a, n, lt);
  for i := 1, n do
    outinteger(1, a[i]);
    outstring(1, "\n");

  sort(a, n, modlt);
  for i := 1, n do
    outinteger(1, a[i]);
    outstring(1, "\n");
end
```

MARST messages:

```
prog.alg:7: error: declarator 'integer' in invalid position
prog.alg:8: error: declarator 'own' in invalid position
prog.alg:9: warning: unlabelled dummy statement
prog.alg:9: error: invalid use of delimiter 'else' outside if statement
prog.alg:9: error: invalid character '�'
prog.alg:9: error: invalid character '�'
prog.alg:9: error: missing right parenthesis after expression
prog.alg:9: error: missing semicolon, 'else', or 'end' after statement
prog.alg:12: error: declarator 'Boolean' in invalid position
prog.alg:15: error: declarator 'Boolean' in invalid position
prog.alg:16: error: declarator 'integer' in invalid position
prog.alg:17: error: invalid character '�'
prog.alg:17: error: invalid character '�'
prog.alg:18: error: invalid character '�'
prog.alg:18: error: invalid character '�'
prog.alg:19: error: invalid character '�'
prog.alg:19: error: invalid character '�'
prog.alg:19: error: invalid character '�'
prog.alg:19: error: missing semicolon, 'else', or 'end' after statement
prog.alg:19: error: invalid character '�'
prog.alg:19: error: invalid character '�'
prog.alg:19: error: invalid character '�'
prog.alg:21: error: declarator 'procedure' in invalid position
prog.alg:22: error: declarator 'array' in invalid position
prog.alg:23: error: declarator 'integer' in invalid position
[... 44 lines in all, cut]
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
```algol
begin
  integer array a[1:20];
  integer n, i;

  n := 20;

  integer procedure random(restart) ;
    own integer state;
    if restart then state := 1; else state := (25173 * state + 13849) - 65536 * ((25173 * state + 13849) ÷ 65536);
    random := state;

  boolean procedure lt(x, y) ;
    lt := x < y;

  boolean procedure modlt(x, y) ;
    integer xm, ym;
    xm := x - 100 * (x ÷ 100);
    ym := y - 100 * (y ÷ 100);
    modlt := (xm < ym) ∨ (xm = ym ∧ x > y);

  procedure sort(a, n, before) ;
    array a;
    integer n;
    procedure before;
    integer i, j, t;
    for i := 1, n-1, 1 do
      for j := 1, n-i, 1 do
        if not before(a[j], a[j+1]) then
          t := a[j];
          a[j] := a[j+1];
          a[j+1] := t;

  i := random(true);
  for i := 1, n do
    a[i] := random(false);

  sort(a, n, lt);
  for i := 1, n do
    outinteger(1, a[i]);
    outstring(1, "\n");

  sort(a, n, modlt);
  for i := 1, n do
    outinteger(1, a[i]);
    outstring(1, "\n");
end
```
````

</details>
