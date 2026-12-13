# T4 own + sort · qwen4:35b-a3b · E_agent_notes · sample 6

[Back to the cell](../README.md) · [Exact prompt](../prompts/E_agent_notes.txt) · [Model's reasoning](E_agent_notes-s06.reasoning.md) · [Program files](E_agent_notes-s06/)

**Result:** correct · time 12.8 min · 10,546 output tokens · 9 tool calls · last test run was correct

Condition E: notes + a compile_and_run tool (up to 15 calls). Run `agent1`, seed 6017.

## The conversation

The first message is the prompt (linked above). Every program the model sent to the tool is shown with a quick review, followed by what the tool answered (exactly what the model saw).

## Tool call 1: rejected by MARST

**Quick review.** *What it is:* 44 lines, 5 procedures; state in an `own` variable; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* 23 MARST errors; identifiers used without a declaration in scope (`prog.alg:43: error: identifier 'state' not declared (see line 7)`); syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:5: error: missing simple variable identifier`); declarations after statements (in ALGOL 60 a block's declarations come first) (`prog.alg:15: error: declarator 'Boolean' in invalid position`); text after an `end` is silently a comment up to the next `;`, `end` or `else` (the classic ALGOL 60 trap); borrowed from other languages: Pascal `end.`, `mod` / `div` operators.

File: [call01.alg](E_agent_notes-s06/call01.alg)

```algol
begin
  integer procedure random(restart);
    boolean restart;
    begin
      integer own state;
      if restart then
        begin state := 1; random := 1 end
      else
        begin state := (25173 * state + 13849) mod 65536; random := state end
    end;

  boolean procedure lt(x, y); x, y;
    begin lt := x < y end;

  boolean procedure ml(x, y); x, y;
    begin ml := (x mod 100) < (y mod 100)
             | ((x mod 100) = (y mod 100) & x > y) end;

  procedure sort(a, n, before);
    array a; integer n; boolean procedure before;
    begin
      integer i, j, t;
      for i := 1 step 1 until n - 1 do
        for j := 1 step 1 until n - i do
          if before(a[j+1], a[j]) then
            begin t := a[j]; a[j] := a[j+1]; a[j+1] := t end
    end;

  begin
    integer procedure random2; random2 := 0;
    integer array a[1:20];
    integer i;
    random(true);
    for i := 1 step 1 until 20 do
      a[i] := random(false);
    sort(a, 20, lt);
    for i := 1 step 1 until 20 do
      begin outinteger(1, a[i]); outstring(1, "\n") end;
    sort(a, 20, ml);
    for i := 1 step 1 until 20 do
      begin outinteger(1, a[i]); outstring(1, "\n") end
  end
end.
```

MARST messages:

```
prog.alg:5: error: missing simple variable identifier
prog.alg:5: error: missing semicolon after type declaration
prog.alg:9: error: missing semicolon, 'else', or 'end' after statement
prog.alg:12: error: formal parameter 'x' not specified
prog.alg:12: error: formal parameter 'y' not specified
prog.alg:12: error: specification part of procedure 'lt' incomplete
prog.alg:12: error: invalid use of identifier 'x'
prog.alg:15: error: declarator 'Boolean' in invalid position
prog.alg:15: error: invalid use of identifier 'x'
prog.alg:19: error: declarator 'procedure' in invalid position
prog.alg:20: error: declarator 'array' in invalid position
prog.alg:20: error: declarator 'integer' in invalid position
prog.alg:20: error: declarator 'Boolean' in invalid position
prog.alg:43: warning: comment sequence following 'end' contains delimiter(s)
prog.alg:43: warning: comment sequence following 'end' terminated by eof
prog.alg:43: error: identifier 'state' not declared (see line 7)
prog.alg:43: error: identifier 'x' not declared (see line 13)
prog.alg:43: error: identifier 'y' not declared (see line 13)
prog.alg:43: error: identifier 'ml' not declared (see line 16)
prog.alg:43: error: identifier 'xmod100' not declared (see line 16)
prog.alg:43: error: identifier 'ymod100' not declared (see line 16)
prog.alg:43: error: identifier 'n' not declared (see line 23)
prog.alg:43: error: identifier 'before' not declared (see line 25)
prog.alg:43: error: identifier 'a' not declared (see line 25)
prog.alg:43: error: identifier 'sort' not declared (see line 36)
[... 26 lines in all, cut]
```


**Tool answered:**

```
MARST rejected the program:
prog.alg:5: error: missing simple variable identifier
prog.alg:5: error: missing semicolon after type declaration
prog.alg:9: error: missing semicolon, 'else', or 'end' after statement
prog.alg:12: error: formal parameter 'x' not specified
prog.alg:12: error: formal parameter 'y' not specified
prog.alg:12: error: specification part of procedure 'lt' incomplete
prog.alg:12: error: invalid use of identifier 'x'
prog.alg:15: error: declarator 'Boolean' in invalid position
prog.alg:15: error: invalid use of identifier 'x'
prog.alg:19: error: declarator 'procedure' in invalid position
prog.alg:20: error: declarator 'array' in invalid position
prog.alg:20: error: declarator 'integer' in invalid position
prog.alg:20: error: declarator 'Boolean' in invalid position
prog.alg:43: warning: comment sequence following 'end' contains delimiter(s)
prog.alg:43: warning: comment sequence following 'end' terminated by eof
prog.alg:43: error: identifier 'state' not declared (see line 7)
prog.alg:43: error: identifier 'x' not declared (see line 13)
prog.alg:43: error: identifier 'y' not declared (see line 13)
prog.alg:43: error: identifier 'ml' not declared (see line 16)
prog.alg:43: error: identifier 'xmod100' not declared (see line 16)
prog.alg:43: error: identifier 'ymod100' not declared (see line 16)
prog.alg:43: error: identifier 'n' not declared (see line 23)
prog.alg:43: error: identifier 'before' not declared (see line 25)
prog.alg:43: error: identifier 'a' not declared (see line 25)
prog.alg:43: error: identifier 'sort' not declared (see line 36)
prog.alg:43: error: 23 errors detected on the first pass; translation terminated
```


**Model:**

> The parser wants explicit types for all formals and a different position for `own`. Let me adjust:

## Tool call 2: rejected by MARST

**Quick review.** *What it is:* 43 lines, 4 procedures; state in an `own` variable; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* 3 MARST errors; identifiers used without a declaration in scope (`prog.alg:42: error: identifier 'xmod100' not declared (see line 16)`); syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:9: error: missing semicolon, 'else', or 'end' after statement`); borrowed from other languages: `mod` / `div` operators.

File: [call02.alg](E_agent_notes-s06/call02.alg)

```algol
begin
  integer procedure random(restart);
    boolean restart;
    begin
      own integer state;
      if restart then
        begin state := 1; random := 1 end
      else
        begin state := (25173 * state + 13849) mod 65536; random := state end
    end;

  boolean procedure lt(x, y); integer x, y;
    begin lt := x < y end;

  boolean procedure ml(x, y); integer x, y;
    begin ml := (x mod 100) < (y mod 100)
             | ((x mod 100) = (y mod 100) & x > y) end;

  procedure sort(a, n, before);
    array a; integer n; boolean procedure before;
    begin
      integer i, j, t;
      for i := 1 step 1 until n - 1 do
        for j := 1 step 1 until n - i do
          if before(a[j+1], a[j]) then
            begin t := a[j]; a[j] := a[j+1]; a[j+1] := t end
    end;

  begin
    integer array a[1:20];
    integer i;
    random(true);
    for i := 1 step 1 until 20 do
      a[i] := random(false);
    sort(a, 20, lt);
    for i := 1 step 1 until 20 do
      begin outinteger(1, a[i]); outstring(1, "\n") end;
    sort(a, 20, ml);
    for i := 1 step 1 until 20 do
      begin outinteger(1, a[i]); outstring(1, "\n") end
  end
end
```

MARST messages:

```
prog.alg:9: error: missing semicolon, 'else', or 'end' after statement
prog.alg:42: error: identifier 'xmod100' not declared (see line 16)
prog.alg:42: error: identifier 'ymod100' not declared (see line 16)
prog.alg:42: error: 3 errors detected on the first pass; translation terminated
```


**Tool answered:**

```
MARST rejected the program:
prog.alg:9: error: missing semicolon, 'else', or 'end' after statement
prog.alg:42: error: identifier 'xmod100' not declared (see line 16)
prog.alg:42: error: identifier 'ymod100' not declared (see line 16)
prog.alg:42: error: 3 errors detected on the first pass; translation terminated
```


**Model:**

> Let me isolate the problem with a small test:

## Tool call 3: ran, output not correct

**Quick review.** *What it is:* 18 lines, 1 procedure; state in an `own` variable; no sort with a comparison parameter detected. *Main pitfalls:* printed 3 numbers, 0 of 40 right; first wrong: #1 is 1, expected 3882.

File: [call03.alg](E_agent_notes-s06/call03.alg)

```algol
begin
  integer procedure random(restart);
    boolean restart;
    begin
      own integer state;
      if restart then
        begin state := 1 end
      else
        begin state := 2 end;
      random := state
    end;
  begin
    outinteger(1, random(true));
    outinteger(1, random(false));
    outinteger(1, random(false))
  end
end
```

Program output:

```
1 2 2
```


**Tool answered:**

```
The program compiled and ran.
Standard output:
1 2 2
```


**Model:**

> The structure works in isolation. Let me retry the full program:

## Tool call 4: rejected by MARST

**Quick review.** *What it is:* 44 lines, 4 procedures; state in an `own` variable; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* 3 MARST errors; identifiers used without a declaration in scope (`prog.alg:43: error: identifier 'xmod100' not declared (see line 17)`); syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:9: error: missing semicolon, 'else', or 'end' after statement`); borrowed from other languages: `mod` / `div` operators.

File: [call04.alg](E_agent_notes-s06/call04.alg)

```algol
begin
  integer procedure random(restart);
    boolean restart;
    begin
      own integer state;
      if restart then
        state := 1
      else
        state := (25173 * state + 13849) mod 65536;
      random := state
    end;

  boolean procedure lt(x, y); integer x, y;
    begin lt := x < y end;

  boolean procedure ml(x, y); integer x, y;
    begin ml := (x mod 100) < (y mod 100)
             | ((x mod 100) = (y mod 100) & x > y) end;

  procedure sort(a, n, before);
    array a; integer n; boolean procedure before;
    begin
      integer i, j, t;
      for i := 1 step 1 until n - 1 do
        for j := 1 step 1 until n - i do
          if before(a[j+1], a[j]) then
            begin t := a[j]; a[j] := a[j+1]; a[j+1] := t end
    end;

  begin
    integer array a[1:20];
    integer i;
    random(true);
    for i := 1 step 1 until 20 do
      a[i] := random(false);
    sort(a, 20, lt);
    for i := 1 step 1 until 20 do
      begin outinteger(1, a[i]); outstring(1, "\n") end;
    sort(a, 20, ml);
    for i := 1 step 1 until 20 do
      begin outinteger(1, a[i]); outstring(1, "\n") end
  end
end
```

MARST messages:

```
prog.alg:9: error: missing semicolon, 'else', or 'end' after statement
prog.alg:43: error: identifier 'xmod100' not declared (see line 17)
prog.alg:43: error: identifier 'ymod100' not declared (see line 17)
prog.alg:43: error: 3 errors detected on the first pass; translation terminated
```


**Tool answered:**

```
MARST rejected the program:
prog.alg:9: error: missing semicolon, 'else', or 'end' after statement
prog.alg:43: error: identifier 'xmod100' not declared (see line 17)
prog.alg:43: error: identifier 'ymod100' not declared (see line 17)
prog.alg:43: error: 3 errors detected on the first pass; translation terminated
```


**Model:**

> It seems `mod` isn't accepted — maybe I need `%` (the ÷ symbol). Let me test:

## Tool call 5: ran, output not correct

**Quick review.** *What it is:* 8 lines, 1 procedure; no `own` variable (the state lives outside the function, which the task forbids); remainder via integer division `%`; no sort with a comparison parameter detected. *Main pitfalls:* printed 1 numbers, 0 of 40 right; first wrong: #1 is 123, expected 3882.

File: [call05.alg](E_agent_notes-s06/call05.alg)

```algol
begin
  integer procedure f(x); integer x;
    f := x % 100;
  begin
    outinteger(1, f(12345))
  end
end
```

Program output:

```
123
```


**Tool answered:**

```
The program compiled and ran.
Standard output:
123
```


**Model:**

> `%` is the remainder operator. Let me rewrite:

## Tool call 6: rejected by MARST

**Quick review.** *What it is:* 44 lines, 4 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* 2 MARST errors; type or kind mismatch between actual and formal parameter, or in an assignment (`prog.alg:36: error: type of array 'a' passed as actual parameter conflicts with type of formal array 'a' as sp`).

File: [call06.alg](E_agent_notes-s06/call06.alg)

```algol
begin
  integer procedure random(restart);
    boolean restart;
    begin
      own integer state;
      if restart then
        state := 1
      else
        state := (25173 * state + 13849) % 65536;
      random := state
    end;

  boolean procedure lt(x, y); integer x, y;
    begin lt := x < y end;

  boolean procedure ml(x, y); integer x, y;
    begin ml := (x % 100) < (y % 100)
             | ((x % 100) = (y % 100) & x > y) end;

  procedure sort(a, n, before);
    array a; integer n; boolean procedure before;
    begin
      integer i, j, t;
      for i := 1 step 1 until n - 1 do
        for j := 1 step 1 until n - i do
          if before(a[j+1], a[j]) then
            begin t := a[j]; a[j] := a[j+1]; a[j+1] := t end
    end;

  begin
    integer array a[1:20];
    integer i;
    random(true);
    for i := 1 step 1 until 20 do
      a[i] := random(false);
    sort(a, 20, lt);
    for i := 1 step 1 until 20 do
      begin outinteger(1, a[i]); outstring(1, "\n") end;
    sort(a, 20, ml);
    for i := 1 step 1 until 20 do
      begin outinteger(1, a[i]); outstring(1, "\n") end
  end
end
```

MARST messages:

```
prog.alg:36: error: type of array 'a' passed as actual parameter conflicts with type of formal array 'a' as specified in declaration of procedure 'sort' beginning at line 20
prog.alg:39: error: type of array 'a' passed as actual parameter conflicts with type of formal array 'a' as specified in declaration of procedure 'sort' beginning at line 20
prog.alg:43: error: 2 errors detected on the second pass; translation terminated
```


**Tool answered:**

```
MARST rejected the program:
prog.alg:36: error: type of array 'a' passed as actual parameter conflicts with type of formal array 'a' as specified in declaration of procedure 'sort' beginning at line 20
prog.alg:39: error: type of array 'a' passed as actual parameter conflicts with type of formal array 'a' as specified in declaration of procedure 'sort' beginning at line 20
prog.alg:43: error: 2 errors detected on the second pass; translation terminated
```


## Tool call 7: ran, output not correct

**Quick review.** *What it is:* 44 lines, 4 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* printed 40 numbers, 0 of 40 right; first wrong: #1 is 0, expected 3882.

File: [call07.alg](E_agent_notes-s06/call07.alg)

```algol
begin
  integer procedure random(restart);
    boolean restart;
    begin
      own integer state;
      if restart then
        state := 1
      else
        state := (25173 * state + 13849) % 65536;
      random := state
    end;

  boolean procedure lt(x, y); integer x, y;
    begin lt := x < y end;

  boolean procedure ml(x, y); integer x, y;
    begin ml := (x % 100) < (y % 100)
             | ((x % 100) = (y % 100) & x > y) end;

  procedure sort(a, n, before);
    integer array a; integer n; boolean procedure before;
    begin
      integer i, j, t;
      for i := 1 step 1 until n - 1 do
        for j := 1 step 1 until n - i do
          if before(a[j+1], a[j]) then
            begin t := a[j]; a[j] := a[j+1]; a[j+1] := t end
    end;

  begin
    integer array a[1:20];
    integer i;
    random(true);
    for i := 1 step 1 until 20 do
      a[i] := random(false);
    sort(a, 20, lt);
    for i := 1 step 1 until 20 do
      begin outinteger(1, a[i]); outstring(1, "\n") end;
    sort(a, 20, ml);
    for i := 1 step 1 until 20 do
      begin outinteger(1, a[i]); outstring(1, "\n") end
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


**Tool answered:**

```
The program compiled and ran.
Standard output:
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
0 
0 
0 
0 
0 
0 
0 
0 
[... 42 lines in all, cut]
```


**Model:**

> All zeros — something is wrong with the state or fill. Let me debug:

## Tool call 8: ran, output not correct

**Quick review.** *What it is:* 19 lines, 1 procedure; state in an `own` variable; remainder via integer division `%`; no sort with a comparison parameter detected. *Main pitfalls:* printed 4 numbers, 0 of 40 right; first wrong: #1 is 1, expected 3882.

File: [call08.alg](E_agent_notes-s06/call08.alg)

```algol
begin
  integer procedure random(restart);
    boolean restart;
    begin
      own integer state;
      if restart then
        state := 1
      else
        state := (25173 * state + 13849) % 65536;
      random := state
    end;
  begin
    outinteger(1, random(true));
    outinteger(1, random(false));
    outinteger(1, random(false));
    outinteger(1, random(false))
  end
end
```

Program output:

```
1 0 0 0
```


**Tool answered:**

```
The program compiled and ran.
Standard output:
1 0 0 0
```


**Model:**

> `%` is integer division, not remainder. I need to compute remainders manually:

## Tool call 9: ran, output correct

**Quick review.** *What it is:* 47 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* none found by the automatic checks.

File: [call09.alg](E_agent_notes-s06/call09.alg)

```algol
begin
  integer procedure random(restart);
    boolean restart;
    begin
      own integer state;
      if restart then
        state := 1
      else
        state := 25173 * state + 13849 - 65536 * ((25173 * state + 13849) % 65536);
      random := state
    end;

  integer procedure m100(x); integer x;
    m100 := x - 100 * (x % 100);

  boolean procedure lt(x, y); integer x, y;
    begin lt := x < y end;

  boolean procedure ml(x, y); integer x, y;
    begin ml := (m100(x) < m100(y))
             | ((m100(x) = m100(y)) & (x > y)) end;

  procedure sort(a, n, before);
    integer array a; integer n; boolean procedure before;
    begin
      integer i, j, t;
      for i := 1 step 1 until n - 1 do
        for j := 1 step 1 until n - i do
          if before(a[j+1], a[j]) then
            begin t := a[j]; a[j] := a[j+1]; a[j+1] := t end
    end;

  begin
    integer array a[1:20];
    integer i;
    random(true);
    for i := 1 step 1 until 20 do
      a[i] := random(false);
    sort(a, 20, lt);
    for i := 1 step 1 until 20 do
      begin outinteger(1, a[i]); outstring(1, "\n") end;
    sort(a, 20, ml);
    for i := 1 step 1 until 20 do
      begin outinteger(1, a[i]); outstring(1, "\n") end
  end
end
```

Program output:

```
3882 
8573 
14513 
16421 
19417 
20196 
20919 
21259 
26076 
30502 
32824 
35284 
36303 
39022 
44130 
45005 
51934 
61087 
63139 
65216 
30502 
36303 
45005 
14513 
65216 
19417 
20919 
16421 
39022 
32824 
[... 40 lines in all, cut]
```


**Tool answered:**

```
The program compiled and ran.
Standard output:
3882 
8573 
14513 
16421 
19417 
20196 
20919 
21259 
26076 
30502 
32824 
35284 
36303 
39022 
44130 
45005 
51934 
61087 
63139 
65216 
30502 
36303 
45005 
14513 
65216 
19417 
20919 
16421 
39022 
32824 
44130 
51934 
63139 
21259 
8573 
26076 
3882 
35284 
[... 42 lines in all, cut]
```


## Final answer: correct

**Quick review.** *What it is:* 47 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* none found by the automatic checks.

File: [final.alg](E_agent_notes-s06/final.alg)

```algol
begin
  integer procedure random(restart);
    boolean restart;
    begin
      own integer state;
      if restart then
        state := 1
      else
        state := 25173 * state + 13849 - 65536 * ((25173 * state + 13849) % 65536);
      random := state
    end;

  integer procedure m100(x); integer x;
    m100 := x - 100 * (x % 100);

  boolean procedure lt(x, y); integer x, y;
    begin lt := x < y end;

  boolean procedure ml(x, y); integer x, y;
    begin ml := (m100(x) < m100(y))
             | ((m100(x) = m100(y)) & (x > y)) end;

  procedure sort(a, n, before);
    integer array a; integer n; boolean procedure before;
    begin
      integer i, j, t;
      for i := 1 step 1 until n - 1 do
        for j := 1 step 1 until n - i do
          if before(a[j+1], a[j]) then
            begin t := a[j]; a[j] := a[j+1]; a[j+1] := t end
    end;

  begin
    integer array a[1:20];
    integer i;
    random(true);
    for i := 1 step 1 until 20 do
      a[i] := random(false);
    sort(a, 20, lt);
    for i := 1 step 1 until 20 do
      begin outinteger(1, a[i]); outstring(1, "\n") end;
    sort(a, 20, ml);
    for i := 1 step 1 until 20 do
      begin outinteger(1, a[i]); outstring(1, "\n") end
  end
end
```

Program output:

```
3882 
8573 
14513 
16421 
19417 
20196 
20919 
21259 
26076 
30502 
32824 
35284 
36303 
39022 
44130 
45005 
51934 
61087 
63139 
65216 
30502 
36303 
45005 
14513 
65216 
19417 
20919 
16421 
39022 
32824 
[... 40 lines in all, cut]
```


<details><summary>The model's whole final reply</summary>

````markdown
The program works correctly. I verified the output: the LCG generates correct values (e.g., first value 25173·1+13849 = 39022, second 61087), the first sort is ascending, and the second sort is correctly ordered by residue mod 100 (which happens to be all distinct here: 2, 3, 5, 13, 16, 17, 19, 21, 22, 24, 30, 34, 39, 59, 73, 76, 82, 84, 87, 96).

Key findings about this implementation:
- `own` must come after the type keyword: `own integer state`
- All formal parameters need explicit type specifications
- `%` is integer division (the ÷ symbol), not a remainder operator — so `mod 65536` and `mod 100` had to be computed as `x - d*(x % d)`
- The array formal parameter needs to be declared `integer array a`

```algol
begin
  integer procedure random(restart);
    boolean restart;
    begin
      own integer state;
      if restart then
        state := 1
      else
        state := 25173 * state + 13849 - 65536 * ((25173 * state + 13849) % 65536);
      random := state
    end;

  integer procedure m100(x); integer x;
    m100 := x - 100 * (x % 100);

  boolean procedure lt(x, y); integer x, y;
    begin lt := x < y end;

  boolean procedure ml(x, y); integer x, y;
    begin ml := (m100(x) < m100(y))
             | ((m100(x) = m100(y)) & (x > y)) end;

  procedure sort(a, n, before);
    integer array a; integer n; boolean procedure before;
    begin
      integer i, j, t;
      for i := 1 step 1 until n - 1 do
        for j := 1 step 1 until n - i do
          if before(a[j+1], a[j]) then
            begin t := a[j]; a[j] := a[j+1]; a[j+1] := t end
    end;

  begin
    integer array a[1:20];
    integer i;
    random(true);
    for i := 1 step 1 until 20 do
      a[i] := random(false);
    sort(a, 20, lt);
    for i := 1 step 1 until 20 do
      begin outinteger(1, a[i]); outstring(1, "\n") end;
    sort(a, 20, ml);
    for i := 1 step 1 until 20 do
      begin outinteger(1, a[i]); outstring(1, "\n") end
  end
end
```
````

</details>
