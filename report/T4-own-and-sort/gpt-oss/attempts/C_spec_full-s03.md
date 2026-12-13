# T4 own + sort · gpt-oss:latest · C_spec_full · sample 3

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_spec_full.txt) · [Model's reasoning](C_spec_full-s03.reasoning.md) · [Program files](C_spec_full-s03/)

**Result:** rejected by MARST · time 20.0 min · 29,940 output tokens · done_reason stop

Condition C: full Revised Report + notes. Run `pilot1`, seed 3017.

## Answer: rejected by MARST

**Quick review.** *What it is:* 67 lines, 4 procedures; state in an `own` variable; no sort with a comparison parameter detected. *Main pitfalls:* 26 MARST errors; identifiers used without a declaration in scope (`prog.alg:66: error: identifier 'temp65536' not declared (see line 14)`); characters MARST does not accept (e.g. `_` in names, `{ }`) (`prog.alg:14: error: invalid character '�'`); declarations after statements (in ALGOL 60 a block's declarations come first) (`prog.alg:20: error: declarator 'integer' in invalid position`); text after an `end` is silently a comment up to the next `;`, `end` or `else` (the classic ALGOL 60 trap).

File: [answer.alg](C_spec_full-s03/answer.alg)

```algol
begin
   integer array a[1:20];
   integer i;

   procedure random(restart); value r; integer r; Boolean restart;
   begin
      own integer state;
      if restart then
         state := 1
      else
         begin
            integer temp, q;
            temp := 25173 * state + 13849;
            q := temp ÷ 65536;
            state := temp - 65536 * q
         end;
      r := state
   end random

   procedure less(x, y); value l; integer x, y; Boolean l;
   begin
      l := x < y
   end less

   procedure lessmod(x, y); value l; integer x, y; Boolean l;
   begin
      integer r1, r2;
      r1 := x - 100 * (x ÷ 100);
      r2 := y - 100 * (y ÷ 100);
      if r1 < r2 then
         l := true
      else
         if r1 = r2 then
            l := x > y
         else
            l := false
   end lessmod

   procedure sort(a, n, before); integer n; Booleanprocedure before;
   begin
      integer temp, i, j;
      for i := 1 step 1 until n-1 do
         for j := 1 step 1 until n-i do
            if before(a[j], a[j+1]) then
               begin
                  temp := a[j];
                  a[j] := a[j+1];
                  a[j+1] := temp
               end
   end sort

   random(true);
   for i := 1 step 1 until 20 do
      a[i] := random(false);
   sort(a, 20, less);
   for i := 1 step 1 until 20 do
      begin
         outinteger(1, a[i]); outstring(1, "\n")
      end;
   sort(a, 20, lessmod);
   for i := 1 step 1 until 20 do
      begin
         outinteger(1, a[i]); outstring(1, "\n")
      end;
   stop
end
```

MARST messages:

```
prog.alg:5: error: identifier 'r' missing from formal parameter list
prog.alg:14: error: invalid character '�'
prog.alg:14: error: invalid character '�'
prog.alg:20: warning: comment sequence following 'end' contains delimiter(s)
prog.alg:20: error: invalid use of delimiter 'value'
prog.alg:20: error: declarator 'integer' in invalid position
prog.alg:20: error: declarator 'Boolean' in invalid position
prog.alg:25: warning: comment sequence following 'end' contains delimiter(s)
prog.alg:25: error: invalid use of delimiter 'value'
prog.alg:25: error: declarator 'integer' in invalid position
prog.alg:25: error: declarator 'Boolean' in invalid position
prog.alg:28: error: invalid character '�'
prog.alg:28: error: invalid character '�'
prog.alg:29: error: invalid character '�'
prog.alg:29: error: invalid character '�'
prog.alg:39: warning: comment sequence following 'end' contains delimiter(s)
prog.alg:39: error: declarator 'integer' in invalid position
prog.alg:52: warning: comment sequence following 'end' contains delimiter(s)
prog.alg:66: error: identifier 'temp65536' not declared (see line 14)
prog.alg:66: error: identifier 'l' not declared (see line 22)
prog.alg:66: error: identifier 'x' not declared (see line 22)
prog.alg:66: error: identifier 'y' not declared (see line 22)
prog.alg:66: error: identifier 'x100' not declared (see line 28)
prog.alg:66: error: identifier 'y100' not declared (see line 29)
prog.alg:66: error: identifier 'Booleanprocedurebefore' not declared (see line 39)
[... 31 lines in all, cut]
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
```algol
begin
   integer array a[1:20];
   integer i;

   procedure random(restart); value r; integer r; Boolean restart;
   begin
      own integer state;
      if restart then
         state := 1
      else
         begin
            integer temp, q;
            temp := 25173 * state + 13849;
            q := temp ÷ 65536;
            state := temp - 65536 * q
         end;
      r := state
   end random

   procedure less(x, y); value l; integer x, y; Boolean l;
   begin
      l := x < y
   end less

   procedure lessmod(x, y); value l; integer x, y; Boolean l;
   begin
      integer r1, r2;
      r1 := x - 100 * (x ÷ 100);
      r2 := y - 100 * (y ÷ 100);
      if r1 < r2 then
         l := true
      else
         if r1 = r2 then
            l := x > y
         else
            l := false
   end lessmod

   procedure sort(a, n, before); integer n; Booleanprocedure before;
   begin
      integer temp, i, j;
      for i := 1 step 1 until n-1 do
         for j := 1 step 1 until n-i do
            if before(a[j], a[j+1]) then
               begin
                  temp := a[j];
                  a[j] := a[j+1];
                  a[j+1] := temp
               end
   end sort

   random(true);
   for i := 1 step 1 until 20 do
      a[i] := random(false);
   sort(a, 20, less);
   for i := 1 step 1 until 20 do
      begin
         outinteger(1, a[i]); outstring(1, "\n")
      end;
   sort(a, 20, lessmod);
   for i := 1 step 1 until 20 do
      begin
         outinteger(1, a[i]); outstring(1, "\n")
      end;
   stop
end
```
````

</details>
