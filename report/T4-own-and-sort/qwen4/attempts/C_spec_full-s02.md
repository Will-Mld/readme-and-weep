# T4 own + sort · qwen4:35b-a3b · C_spec_full · sample 2

[Back to the cell](../README.md) · [Exact prompt](../prompts/C_spec_full.txt) · [Model's reasoning](C_spec_full-s02.reasoning.md) · [Program files](C_spec_full-s02/)

**Result:** wrong output · time 12.5 min · 17,793 output tokens · done_reason stop

Condition C: full Revised Report + notes. Run `pilot1`, seed 2017.

## Answer: wrong output

**Quick review.** *What it is:* 72 lines, 4 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* printed 40 numbers, 0 of 40 right; first wrong: #1 is 0, expected 3882.

File: [answer.alg](C_spec_full-s02/answer.alg)

```algol
begin
   integer array a[1:20];
   integer dummy, i;

   integer procedure random(restart);
      Boolean restart;
      begin
         own integer state;
         if restart then
            begin
               state := 1;
               random := 1
            end
         else
            begin
               state := (25173 * state + 13849) % 65536;
               random := state
            end
      end;

   Boolean procedure less(x, y);
      integer x, y;
      begin
         less := x < y
      end;

   Boolean procedure modorder(x, y);
      integer x, y;
      begin
         modorder := ((x % 100) < (y % 100)) |
                     (((x % 100) = (y % 100)) & (x > y))
      end;

   procedure sort(a, n, before);
      value n;
      integer n;
      integer array a;
      Boolean procedure before;
      begin
         integer i, j, t;
         for i := 1 step 1 until n - 1 do
            for j := 1 step 1 until n - i do
               if before(a[j], a[j + 1]) then
                  begin
                     t := a[j];
                     a[j] := a[j + 1];
                     a[j + 1] := t
                  end
      end;

   dummy := random(true);

   for i := 1 step 1 until 20 do
      a[i] := random(false);

   sort(a, 20, less);

   for i := 1 step 1 until 20 do
      begin
         outinteger(1, a[i]);
         outstring(1, "\n")
      end;

   sort(a, 20, modorder);

   for i := 1 step 1 until 20 do
      begin
         outinteger(1, a[i]);
         outstring(1, "\n")
      end
end
```

Program output:

```
0 
0 
0 
0 
0 
0 
0 
0 
0 
0 
0 
0 
0 
0 
0 
0 
0 
0 
0 
0 
0 
0 
0 
0 
0 
0 
0 
0 
0 
0 
[... 40 lines in all, cut]
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
```algol
begin
   integer array a[1:20];
   integer dummy, i;

   integer procedure random(restart);
      Boolean restart;
      begin
         own integer state;
         if restart then
            begin
               state := 1;
               random := 1
            end
         else
            begin
               state := (25173 * state + 13849) % 65536;
               random := state
            end
      end;

   Boolean procedure less(x, y);
      integer x, y;
      begin
         less := x < y
      end;

   Boolean procedure modorder(x, y);
      integer x, y;
      begin
         modorder := ((x % 100) < (y % 100)) |
                     (((x % 100) = (y % 100)) & (x > y))
      end;

   procedure sort(a, n, before);
      value n;
      integer n;
      integer array a;
      Boolean procedure before;
      begin
         integer i, j, t;
         for i := 1 step 1 until n - 1 do
            for j := 1 step 1 until n - i do
               if before(a[j], a[j + 1]) then
                  begin
                     t := a[j];
                     a[j] := a[j + 1];
                     a[j + 1] := t
                  end
      end;

   dummy := random(true);

   for i := 1 step 1 until 20 do
      a[i] := random(false);

   sort(a, 20, less);

   for i := 1 step 1 until 20 do
      begin
         outinteger(1, a[i]);
         outstring(1, "\n")
      end;

   sort(a, 20, modorder);

   for i := 1 step 1 until 20 do
      begin
         outinteger(1, a[i]);
         outstring(1, "\n")
      end
end
```
````

</details>
