# T4 own + sort · qwen4:35b-a3b · C_spec_full · sample 1

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_spec_full.txt) · [Model's reasoning](C_spec_full-s01.reasoning.md) · [Program files](C_spec_full-s01/)

**Result:** rejected by MARST · time 15.1 min · 20,932 output tokens · done_reason stop

Condition C: full Revised Report + notes. Run `pilot1`, seed 1017.

## Answer: rejected by MARST

**Quick review.** *What it is:* 34 lines, 4 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* 4 MARST errors; type or kind mismatch between actual and formal parameter, or in an assignment (`prog.alg:18: error: expression following 'if' is not of Boolean type`); the function result handled wrongly (assignment to the procedure name, or a typeless procedure used as a function) (`prog.alg:18: error: invalid use of typeless procedure 'before' in function designator`).

File: [answer.alg](C_spec_full-s01/answer.alg)

```algol
begin
   integer procedure random(restart); Boolean restart;
      begin own integer state;
         if restart then state := 1
         else state := (25173 * state + 13849) % 65536;
         random := state
      end random;
   Boolean procedure less(x, y); integer x, y;
      less := x < y;
   Boolean procedure modless(x, y); integer x, y;
      modless := (x % 100 < y % 100) | ((x % 100 = y % 100) & (x > y));
   procedure sort(a, n, before); integer n; array a; procedure before;
      begin integer i, j, m, t;
         for i := 1 step 1 until n-1 do
            begin
               m := i;
               for j := i+1 step 1 until n do
                  if before(a[j], a[m]) then m := j;
               if m != i then
                  begin t := a[i]; a[i] := a[m]; a[m] := t end
            end
      end sort;
   integer array A[1:20];
   integer i;
   random(true);
   for i := 1 step 1 until 20 do A[i] := random(false);
   sort(A, 20, less);
   for i := 1 step 1 until 20 do
      begin outinteger(1, A[i]); outstring(1, "\n") end;
   sort(A, 20, modless);
   for i := 1 step 1 until 20 do
      begin outinteger(1, A[i]); outstring(1, "\n") end
end
```

MARST messages:

```
prog.alg:18: error: invalid use of typeless procedure 'before' in function designator
prog.alg:18: error: expression following 'if' is not of Boolean type
prog.alg:27: error: type of array 'A' passed as actual parameter conflicts with type of formal array 'a' as specified in declaration of procedure 'sort' beginning at line 12
prog.alg:30: error: type of array 'A' passed as actual parameter conflicts with type of formal array 'a' as specified in declaration of procedure 'sort' beginning at line 12
prog.alg:33: error: 4 errors detected on the second pass; translation terminated
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
```algol
begin
   integer procedure random(restart); Boolean restart;
      begin own integer state;
         if restart then state := 1
         else state := (25173 * state + 13849) % 65536;
         random := state
      end random;
   Boolean procedure less(x, y); integer x, y;
      less := x < y;
   Boolean procedure modless(x, y); integer x, y;
      modless := (x % 100 < y % 100) | ((x % 100 = y % 100) & (x > y));
   procedure sort(a, n, before); integer n; array a; procedure before;
      begin integer i, j, m, t;
         for i := 1 step 1 until n-1 do
            begin
               m := i;
               for j := i+1 step 1 until n do
                  if before(a[j], a[m]) then m := j;
               if m != i then
                  begin t := a[i]; a[i] := a[m]; a[m] := t end
            end
      end sort;
   integer array A[1:20];
   integer i;
   random(true);
   for i := 1 step 1 until 20 do A[i] := random(false);
   sort(A, 20, less);
   for i := 1 step 1 until 20 do
      begin outinteger(1, A[i]); outstring(1, "\n") end;
   sort(A, 20, modless);
   for i := 1 step 1 until 20 do
      begin outinteger(1, A[i]); outstring(1, "\n") end
end
```
````

</details>
