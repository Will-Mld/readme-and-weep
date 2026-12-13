# T4 own + sort · gpt-oss:latest · A_notes · sample 3

[Back to the cell](../README.md) · [Exact prompt](../prompts/A_notes.txt) · [Model's reasoning](A_notes-s03.reasoning.md) · [Program files](A_notes-s03/)

**Result:** rejected by MARST · time 5.4 min · 8,388 output tokens · done_reason stop

Condition A: implementation notes only. Run `pilot1`, seed 3017.

## Answer: rejected by MARST

**Quick review.** *What it is:* 72 lines, 1 procedure; no `own` variable (the state lives outside the function, which the task forbids); no sort with a comparison parameter detected. *Main pitfalls:* 45 MARST errors; identifiers used without a declaration in scope (`prog.alg:71: error: identifier 'restart' not declared (see line 5)`); procedure heading: formal parameters, `value` part and specifications do not agree (`prog.alg:33: error: missing formal parameter identifier`); the text does not start with `begin` (a `program` header, a title or prose before it) (`prog.alg:1: error: invalid start of program or precompiled procedure`); text after an `end` is silently a comment up to the next `;`, `end` or `else` (the classic ALGOL 60 trap); borrowed from other languages: Pascal `end.`, a `while` statement (ALGOL 60 only has `for … while …`), `mod` / `div` operators.

File: [answer.alg](A_notes-s03/answer.alg)

```algol
integer function random(value restart);
Boolean restart;
integer state;
begin
   if restart then
      begin state := 1; random := 1 end
   else
      begin state := (25173 * state + 13849) mod 65536;
             random := state
      end
end;

Boolean function less(x, y);
integer x, y;
begin
   less := x < y
end;

Boolean function modsort(x, y);
integer x, y;
integer xm, ym;
begin
   xm := x mod 100;
   ym := y mod 100;
   if xm < ym then
      modsort := true
   else if xm > ym then
      modsort := false
   else
      modsort := x > y
end;

procedure sort(array a, integer n, Boolean procedure before(x, y));
integer a[1:n];
integer i, j, temp;
Boolean procedure before(x, y);
integer x, y;
begin
   for i := 2 step 1 until n do
      begin
         temp := a[i];
         j := i - 1;
         while j >= 1 and before(temp, a[j]) do
            begin
               a[j+1] := a[j];
               j := j - 1
            end;
         a[j+1] := temp
      end
end;

begin
   random(true);
   integer arr[1:20];
   integer i;
   for i := 1 step 1 until 20 do
      arr[i] := random(false);
   sort(arr, 20, less);
   for i := 1 step 1 until 20 do
      begin
         outinteger(1, arr[i]);
         outstring(1, "\n")
      end;
   sort(arr, 20, modsort);
   for i := 1 step 1 until 20 do
      begin
         outinteger(1, arr[i]);
         outstring(1, "\n")
      end;
   stop
end.
```

MARST messages:

```
prog.alg:1: error: invalid start of program or precompiled procedure
prog.alg:2: error: invalid start of program or precompiled procedure
prog.alg:3: error: invalid start of program or precompiled procedure
prog.alg:8: error: missing semicolon, 'else', or 'end' after statement
prog.alg:13: warning: semicolon found after program
prog.alg:13: error: invalid start of program or precompiled procedure
prog.alg:14: error: invalid start of program or precompiled procedure
prog.alg:16: error: only one program allowed
prog.alg:16: error: identifier 'main_program' multiply declared (see line 4)
prog.alg:19: warning: semicolon found after program
prog.alg:19: error: invalid start of program or precompiled procedure
prog.alg:20: error: invalid start of program or precompiled procedure
prog.alg:21: error: invalid start of program or precompiled procedure
prog.alg:23: error: only one program allowed
prog.alg:23: error: identifier 'main_program' multiply declared (see line 4)
prog.alg:33: warning: semicolon found after program
prog.alg:33: error: missing formal parameter identifier
prog.alg:33: error: missing right parenthesis after formal parameter list
prog.alg:33: error: missing semicolon after formal parameter part
prog.alg:34: error: identifier 'a' missing from formal parameter list
prog.alg:34: error: missing semicolon after specification
prog.alg:35: error: identifier 'i' missing from formal parameter list
prog.alg:35: error: identifier 'j' missing from formal parameter list
prog.alg:35: error: identifier 'temp' missing from formal parameter list
prog.alg:36: error: identifier 'before' missing from formal parameter list
[... 51 lines in all, cut]
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
```algol
integer function random(value restart);
Boolean restart;
integer state;
begin
   if restart then
      begin state := 1; random := 1 end
   else
      begin state := (25173 * state + 13849) mod 65536;
             random := state
      end
end;

Boolean function less(x, y);
integer x, y;
begin
   less := x < y
end;

Boolean function modsort(x, y);
integer x, y;
integer xm, ym;
begin
   xm := x mod 100;
   ym := y mod 100;
   if xm < ym then
      modsort := true
   else if xm > ym then
      modsort := false
   else
      modsort := x > y
end;

procedure sort(array a, integer n, Boolean procedure before(x, y));
integer a[1:n];
integer i, j, temp;
Boolean procedure before(x, y);
integer x, y;
begin
   for i := 2 step 1 until n do
      begin
         temp := a[i];
         j := i - 1;
         while j >= 1 and before(temp, a[j]) do
            begin
               a[j+1] := a[j];
               j := j - 1
            end;
         a[j+1] := temp
      end
end;

begin
   random(true);
   integer arr[1:20];
   integer i;
   for i := 1 step 1 until 20 do
      arr[i] := random(false);
   sort(arr, 20, less);
   for i := 1 step 1 until 20 do
      begin
         outinteger(1, arr[i]);
         outstring(1, "\n")
      end;
   sort(arr, 20, modsort);
   for i := 1 step 1 until 20 do
      begin
         outinteger(1, arr[i]);
         outstring(1, "\n")
      end;
   stop
end.
```
````

</details>
