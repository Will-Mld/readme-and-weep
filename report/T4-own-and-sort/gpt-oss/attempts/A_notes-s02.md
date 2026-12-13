# T4 own + sort · gpt-oss:latest · A_notes · sample 2

[Back to the cell](../README.md) · [Exact prompt](../prompts/A_notes.txt) · [Model's reasoning](A_notes-s02.reasoning.md) · [Program files](A_notes-s02/)

**Result:** rejected by MARST · time 4.8 min · 6,764 output tokens · done_reason stop

Condition A: implementation notes only. Run `pilot1`, seed 2017.

## Answer: rejected by MARST

**Quick review.** *What it is:* 59 lines, 0 procedures; no `own` variable (the state lives outside the function, which the task forbids); no sort with a comparison parameter detected. *Main pitfalls:* 54 MARST errors; syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:7: error: invalid use of delimiter 'else' outside if statement`); identifiers used without a declaration in scope (`prog.alg:58: error: identifier 'restart' not declared (see line 4)`); the text does not start with `begin` (a `program` header, a title or prose before it) (`prog.alg:1: error: invalid start of program or precompiled procedure`); text after an `end` is silently a comment up to the next `;`, `end` or `else` (the classic ALGOL 60 trap); borrowed from other languages: Pascal typed parameters `(x: integer)`, Pascal result type `): integer;`, Pascal `for … to …` loops, Pascal `array … of`.

File: [answer.alg](A_notes-s02/answer.alg)

```algol
integer function random restart: Boolean;
begin
   integer state;
   if restart then
      state := 1;
   else
      state := (25173 * state + 13849) mod 65536;
   return state
end;

function less(x, y: integer) : Boolean;
begin
   return x < y
end;

function mod_compare(x, y: integer) : Boolean;
begin
   if x mod 100 < y mod 100 then
      return true
   else if x mod 100 > y mod 100 then
      return false
   else
      return x > y
end;

procedure sort(n: integer; a: array[1..n] of integer; before: function (x,y: integer) : Boolean);
begin
   integer i, j, temp;
   for i := 1 to n-1 do
      for j := 1 to n-i do
         if not before(a[j], a[j+1]) then
            begin
               temp := a[j];
               a[j] := a[j+1];
               a[j+1] := temp
            end
end;

begin
   integer a[1..20];
   integer i;
   random(true);
   for i := 1 to 20 do
      a[i] := random(false);
   sort(20, a, less);
   for i := 1 to 20 do
      begin
         outinteger(1, a[i]);
         outstring(1, "\n")
      end;
   sort(20, a, mod_compare);
   for i := 1 to 20 do
      begin
         outinteger(1, a[i]);
         outstring(1, "\n")
      end;
   stop
end.
```

MARST messages:

```
prog.alg:1: error: invalid start of program or precompiled procedure
prog.alg:7: warning: unlabelled dummy statement
prog.alg:7: error: invalid use of delimiter 'else' outside if statement
prog.alg:7: error: missing semicolon, 'else', or 'end' after statement
prog.alg:11: warning: semicolon found after program
prog.alg:11: error: invalid start of program or precompiled procedure
prog.alg:13: error: only one program allowed
prog.alg:13: error: identifier 'main_program' multiply declared (see line 2)
prog.alg:13: error: invalid use of identifier 'returnx'
prog.alg:16: warning: semicolon found after program
prog.alg:16: error: invalid character '_'
prog.alg:16: error: invalid start of program or precompiled procedure
prog.alg:18: error: only one program allowed
prog.alg:18: error: identifier 'main_program' multiply declared (see line 2)
prog.alg:20: error: invalid use of identifier 'return'
prog.alg:22: error: invalid use of identifier 'return'
prog.alg:23: error: invalid use of identifier 'returnx'
prog.alg:26: warning: semicolon found after program
prog.alg:26: error: missing right parenthesis after formal parameter list
prog.alg:26: error: missing semicolon after formal parameter part
prog.alg:26: error: formal parameter 'n' not specified
prog.alg:26: error: specification part of procedure 'sort' incomplete
prog.alg:26: error: declarator 'array' in invalid position
prog.alg:26: error: real constant '1.' incomplete
prog.alg:26: error: invalid use of period
[... 63 lines in all, cut]
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
```algol
integer function random restart: Boolean;
begin
   integer state;
   if restart then
      state := 1;
   else
      state := (25173 * state + 13849) mod 65536;
   return state
end;

function less(x, y: integer) : Boolean;
begin
   return x < y
end;

function mod_compare(x, y: integer) : Boolean;
begin
   if x mod 100 < y mod 100 then
      return true
   else if x mod 100 > y mod 100 then
      return false
   else
      return x > y
end;

procedure sort(n: integer; a: array[1..n] of integer; before: function (x,y: integer) : Boolean);
begin
   integer i, j, temp;
   for i := 1 to n-1 do
      for j := 1 to n-i do
         if not before(a[j], a[j+1]) then
            begin
               temp := a[j];
               a[j] := a[j+1];
               a[j+1] := temp
            end
end;

begin
   integer a[1..20];
   integer i;
   random(true);
   for i := 1 to 20 do
      a[i] := random(false);
   sort(20, a, less);
   for i := 1 to 20 do
      begin
         outinteger(1, a[i]);
         outstring(1, "\n")
      end;
   sort(20, a, mod_compare);
   for i := 1 to 20 do
      begin
         outinteger(1, a[i]);
         outstring(1, "\n")
      end;
   stop
end.
```
````

</details>
