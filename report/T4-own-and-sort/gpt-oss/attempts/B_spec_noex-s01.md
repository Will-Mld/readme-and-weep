# T4 own + sort · gpt-oss:latest · B_spec_noex · sample 1

[Back to the cell](../README.md) · [Exact prompt](../prompts/B_spec_noex.txt) · [Model's reasoning](B_spec_noex-s01.reasoning.md) · [Program files](B_spec_noex-s01/)

**Result:** rejected by MARST · time 18.8 min · 28,312 output tokens · done_reason stop

Condition B: Revised Report without its examples + notes. Run `pilot1`, seed 1017.

## Answer: rejected by MARST

**Quick review.** *What it is:* 58 lines, 1 procedure; state in an `own` variable; remainder via integer division `%`; no sort with a comparison parameter detected. *Main pitfalls:* 19 MARST errors; the text does not start with `begin` (a `program` header, a title or prose before it) (`prog.alg:14: error: invalid start of program or precompiled procedure`); identifiers used without a declaration in scope (`prog.alg:57: error: identifier 'restart' not declared (see line 7)`); syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:4: error: missing semicolon after type declaration`); borrowed from other languages: Pascal typed parameters `(x: integer)`.

File: [answer.alg](B_spec_noex-s01/answer.alg)

```algol
begin
  integer array a[1:20];

  integer function random(restart: Boolean)
    begin
      own integer state;
      if restart then
         state := 1
      else
         state := (25173 * state + 13849) - 65536 * ((25173 * state + 13849) % 65536);
      random := state;
    end;

  Boolean function less(x: integer, y: integer)
    begin
      less := x < y;
    end;

  Boolean function comp(x: integer, y: integer)
    begin
      integer xm, ym;
      xm := x - 100 * (x % 100);
      ym := y - 100 * (y % 100);
      comp := (xm < ym) | (xm = ym & x > y);
    end;

  procedure sort(a, n, before);
    integer array a; integer n; Boolean before;
    begin
      integer i, j, temp;
      for i := 1 step 1 until n do
        for j := i + 1 step 1 until n do
          if before(a[j], a[i]) then
            begin
              temp := a[i];
              a[i] := a[j];
              a[j] := temp;
            end;
    end;

  begin
    random(true);
    integer i;
    for i := 1 step 1 until 20 do
      a[i] := random(false);
    sort(a, 20, less);
    for i := 1 step 1 until 20 do
      begin
        outinteger(1, a[i]); outstring(1, "\n");
      end;
    sort(a, 20, comp);
    for i := 1 step 1 until 20 do
      begin
        outinteger(1, a[i]); outstring(1, "\n");
      end;
  end;
end
```

MARST messages:

```
prog.alg:4: error: missing semicolon after type declaration
prog.alg:12: warning: unlabelled dummy statement
prog.alg:14: warning: semicolon found after program
prog.alg:14: error: invalid start of program or precompiled procedure
prog.alg:17: error: invalid start of program or precompiled procedure
prog.alg:19: error: invalid start of program or precompiled procedure
prog.alg:22: error: invalid start of program or precompiled procedure
prog.alg:23: error: invalid start of program or precompiled procedure
prog.alg:24: error: invalid start of program or precompiled procedure
prog.alg:25: error: invalid start of program or precompiled procedure
prog.alg:38: warning: unlabelled dummy statement
prog.alg:39: warning: unlabelled dummy statement
prog.alg:42: error: only one program allowed
prog.alg:42: error: identifier 'main_program' multiply declared (see line 1)
prog.alg:43: error: declarator 'integer' in invalid position
prog.alg:50: warning: unlabelled dummy statement
prog.alg:55: warning: unlabelled dummy statement
prog.alg:56: warning: unlabelled dummy statement
prog.alg:57: warning: semicolon found after program
prog.alg:57: error: invalid start of program or precompiled procedure
prog.alg:57: error: identifier 'restart' not declared (see line 7)
prog.alg:57: error: identifier 'state' not declared (see line 8)
prog.alg:57: error: identifier 'random' not declared (see line 11)
prog.alg:57: error: identifier 'i' not declared (see line 44)
prog.alg:57: error: identifier 'a' not declared (see line 45)
[... 28 lines in all, cut]
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
```algol
begin
  integer array a[1:20];

  integer function random(restart: Boolean)
    begin
      own integer state;
      if restart then
         state := 1
      else
         state := (25173 * state + 13849) - 65536 * ((25173 * state + 13849) % 65536);
      random := state;
    end;

  Boolean function less(x: integer, y: integer)
    begin
      less := x < y;
    end;

  Boolean function comp(x: integer, y: integer)
    begin
      integer xm, ym;
      xm := x - 100 * (x % 100);
      ym := y - 100 * (y % 100);
      comp := (xm < ym) | (xm = ym & x > y);
    end;

  procedure sort(a, n, before);
    integer array a; integer n; Boolean before;
    begin
      integer i, j, temp;
      for i := 1 step 1 until n do
        for j := i + 1 step 1 until n do
          if before(a[j], a[i]) then
            begin
              temp := a[i];
              a[i] := a[j];
              a[j] := temp;
            end;
    end;

  begin
    random(true);
    integer i;
    for i := 1 step 1 until 20 do
      a[i] := random(false);
    sort(a, 20, less);
    for i := 1 step 1 until 20 do
      begin
        outinteger(1, a[i]); outstring(1, "\n");
      end;
    sort(a, 20, comp);
    for i := 1 step 1 until 20 do
      begin
        outinteger(1, a[i]); outstring(1, "\n");
      end;
  end;
end
```
````

</details>
