# T4 own + sort · flint-1.1 · A_notes · sample 3

[Back to the cell](../README.md) · [Exact prompt](../prompts/A_notes.txt) · [Model's reasoning](A_notes-s03.reasoning.md) · [Program files](A_notes-s03/)

**Result:** rejected by MARST · time 6.4 min · 18,287 output tokens · done_reason stop

Condition A: implementation notes only. Run `pilot1`, seed 3017.

## Answer: rejected by MARST

**Quick review.** *What it is:* 56 lines, 1 procedure; state in an `own` variable; remainder via integer division `%`; no sort with a comparison parameter detected. *Main pitfalls:* 52 MARST errors; the text does not start with `begin` (a `program` header, a title or prose before it) (`prog.alg:1: error: invalid start of program or precompiled procedure`); identifiers used without a declaration in scope (`prog.alg:55: error: identifier 'restart' not declared (see line 6)`); syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:25: error: missing bracket 'begin'`); text after an `end` is silently a comment up to the next `;`, `end` or `else` (the classic ALGOL 60 trap); borrowed from other languages: Pascal typed parameters `(x: integer)`, Pascal result type `): integer;`, Pascal `for … to …` loops, `end if` / `end for` closers.

File: [answer.alg](A_notes-s03/answer.alg)

```algol
array a[1:20];

function random(restart: Boolean) : integer;
  own integer state;
begin
  if restart then begin
    state := 1;
    random := 1;
  end else begin
    state := (25173 * state + 13849) % 65536;
    random := state;
  end
end

function less_than(x, y: integer) : Boolean;
begin
  less_than := x < y;
end

function mod_before(x, y: integer) : Boolean;
begin
  mod_before := (x % 100 < y % 100) | ((x % 100 == y % 100) & (x > y));
end

procedure sort(a: array; n: integer; before: function);
  integer i, j, temp;
begin
  for i := 1 to n - 1 do begin
    for j := 1 to n - i do begin
      if before(a[j+1], a[j]) then begin
        temp := a[j];
        a[j] := a[j+1];
        a[j+1] := temp;
      end;
    end;
  end;
end

program main;
begin
  integer r, i;
  r := random(true);
  for i := 1 to 20 do a[i] := random(false);
  sort(a, 20, less_than);
  for i := 1 to 20 do begin
    outinteger(1, a[i]);
    outstring(1, "\n");
  end;
  sort(a, 20, mod_before);
  for i := 1 to 20 do begin
    outinteger(1, a[i]);
    outstring(1, "\n");
  end;
  stop
end
```

MARST messages:

```
prog.alg:1: error: invalid start of program or precompiled procedure
prog.alg:3: error: invalid start of program or precompiled procedure
prog.alg:4: error: invalid start of program or precompiled procedure
prog.alg:9: warning: unlabelled dummy statement
prog.alg:13: warning: unlabelled dummy statement
prog.alg:15: error: invalid character '_'
prog.alg:15: warning: comment sequence following 'end' contains delimiter(s)
prog.alg:16: warning: semicolon found after program
prog.alg:17: error: only one program allowed
prog.alg:17: error: identifier 'main_program' multiply declared (see line 5)
prog.alg:17: error: invalid character '_'
prog.alg:20: warning: unlabelled dummy statement
prog.alg:20: error: invalid character '_'
prog.alg:20: warning: comment sequence following 'end' contains delimiter(s)
prog.alg:21: warning: semicolon found after program
prog.alg:22: error: only one program allowed
prog.alg:22: error: identifier 'main_program' multiply declared (see line 5)
prog.alg:22: error: invalid character '_'
prog.alg:25: warning: unlabelled dummy statement
prog.alg:25: warning: comment sequence following 'end' contains delimiter(s)
prog.alg:25: warning: semicolon found after program
prog.alg:25: error: only one program allowed
prog.alg:25: error: identifier 'main_program' multiply declared (see line 5)
prog.alg:25: error: missing bracket 'begin'
prog.alg:25: error: declarator 'integer' in invalid position
[... 69 lines in all, cut]
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
```algol
array a[1:20];

function random(restart: Boolean) : integer;
  own integer state;
begin
  if restart then begin
    state := 1;
    random := 1;
  end else begin
    state := (25173 * state + 13849) % 65536;
    random := state;
  end
end

function less_than(x, y: integer) : Boolean;
begin
  less_than := x < y;
end

function mod_before(x, y: integer) : Boolean;
begin
  mod_before := (x % 100 < y % 100) | ((x % 100 == y % 100) & (x > y));
end

procedure sort(a: array; n: integer; before: function);
  integer i, j, temp;
begin
  for i := 1 to n - 1 do begin
    for j := 1 to n - i do begin
      if before(a[j+1], a[j]) then begin
        temp := a[j];
        a[j] := a[j+1];
        a[j+1] := temp;
      end;
    end;
  end;
end

program main;
begin
  integer r, i;
  r := random(true);
  for i := 1 to 20 do a[i] := random(false);
  sort(a, 20, less_than);
  for i := 1 to 20 do begin
    outinteger(1, a[i]);
    outstring(1, "\n");
  end;
  sort(a, 20, mod_before);
  for i := 1 to 20 do begin
    outinteger(1, a[i]);
    outstring(1, "\n");
  end;
  stop
end
```
````

</details>
