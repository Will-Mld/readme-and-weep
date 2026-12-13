# T4 own + sort · flint-1.1 · A_notes · sample 2

[Back to the cell](../README.md) · [Exact prompt](../prompts/A_notes.txt) · [Model's reasoning](A_notes-s02.reasoning.md) · [Program files](A_notes-s02/)

**Result:** rejected by MARST · time 5.2 min · 15,011 output tokens · done_reason stop

Condition A: implementation notes only. Run `pilot1`, seed 2017.

## Answer: rejected by MARST

**Quick review.** *What it is:* 50 lines, 2 procedures; state in an `own` variable; remainder via integer division `%`; no sort with a comparison parameter detected. *Main pitfalls:* 32 MARST errors; identifiers used without a declaration in scope (`prog.alg:49: error: identifier 'restart' not declared (see line 6)`); the text does not start with `begin` (a `program` header, a title or prose before it) (`prog.alg:1: error: invalid start of program or precompiled procedure`); syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:9: error: invalid use of delimiter 'else' outside if statement`); text after an `end` is silently a comment up to the next `;`, `end` or `else` (the classic ALGOL 60 trap); borrowed from other languages: Pascal typed parameters `(x: integer)`, `end if` / `end for` closers, underscores in identifiers.

File: [answer.alg](A_notes-s02/answer.alg)

```algol
array a: integer[1..20];

integer function random(restart: Boolean);
    own state: integer;
begin
    if restart then
        state := 1;
    else
        state := (25173 * state + 13849) % 65536;
    random := state;
end

boolean function lt(x: integer, y: integer);
begin
    lt := x < y;
end

boolean function mod_before(x: integer, y: integer);
begin
    mod_before := (x % 100 < y % 100) | ((x % 100 == y % 100) & (x > y));
end

procedure sort(n: integer, before: boolean function);
    integer i, j, tmp;
begin
    for i := 1 step 1 until n - 1 do
        for j := 1 step 1 until n - i do
            if before(a[j+1], a[j]) then
                tmp := a[j];
                a[j] := a[j+1];
                a[j+1] := tmp;
        od
od

procedure main;
    integer i;
begin
    random(true);
    for i := 1 step 1 until 20 do
        a[i] := random(false);
    sort(20, lt);
    for i := 1 step 1 until 20 do
        outinteger(1, a[i]);
        outstring(1, "\n");
    sort(20, mod_before);
    for i := 1 step 1 until 20 do
        outinteger(1, a[i]);
        outstring(1, "\n");
end
```

MARST messages:

```
prog.alg:1: error: invalid start of program or precompiled procedure
prog.alg:1: error: real constant '1.' incomplete
prog.alg:3: error: invalid start of program or precompiled procedure
prog.alg:4: error: invalid start of program or precompiled procedure
prog.alg:9: warning: unlabelled dummy statement
prog.alg:9: error: invalid use of delimiter 'else' outside if statement
prog.alg:13: warning: unlabelled dummy statement
prog.alg:13: warning: comment sequence following 'end' contains delimiter(s)
prog.alg:14: warning: semicolon found after program
prog.alg:15: error: only one program allowed
prog.alg:15: error: identifier 'main_program' multiply declared (see line 5)
prog.alg:18: warning: unlabelled dummy statement
prog.alg:18: warning: comment sequence following 'end' contains delimiter(s)
prog.alg:18: error: invalid character '_'
prog.alg:19: warning: semicolon found after program
prog.alg:20: error: only one program allowed
prog.alg:20: error: identifier 'main_program' multiply declared (see line 5)
prog.alg:20: error: invalid character '_'
prog.alg:23: warning: unlabelled dummy statement
prog.alg:23: warning: comment sequence following 'end' contains delimiter(s)
prog.alg:24: warning: semicolon found after program
prog.alg:24: error: invalid start of program or precompiled procedure
prog.alg:26: error: only one program allowed
prog.alg:26: error: identifier 'main_program' multiply declared (see line 5)
prog.alg:35: error: invalid use of identifier 'odod'
[... 44 lines in all, cut]
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
```algol
array a: integer[1..20];

integer function random(restart: Boolean);
    own state: integer;
begin
    if restart then
        state := 1;
    else
        state := (25173 * state + 13849) % 65536;
    random := state;
end

boolean function lt(x: integer, y: integer);
begin
    lt := x < y;
end

boolean function mod_before(x: integer, y: integer);
begin
    mod_before := (x % 100 < y % 100) | ((x % 100 == y % 100) & (x > y));
end

procedure sort(n: integer, before: boolean function);
    integer i, j, tmp;
begin
    for i := 1 step 1 until n - 1 do
        for j := 1 step 1 until n - i do
            if before(a[j+1], a[j]) then
                tmp := a[j];
                a[j] := a[j+1];
                a[j+1] := tmp;
        od
od

procedure main;
    integer i;
begin
    random(true);
    for i := 1 step 1 until 20 do
        a[i] := random(false);
    sort(20, lt);
    for i := 1 step 1 until 20 do
        outinteger(1, a[i]);
        outstring(1, "\n");
    sort(20, mod_before);
    for i := 1 step 1 until 20 do
        outinteger(1, a[i]);
        outstring(1, "\n");
end
```
````

</details>
