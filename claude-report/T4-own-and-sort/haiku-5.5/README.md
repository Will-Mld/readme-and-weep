# T4 own + sort × Haiku 5.5

[Report](../../README.md) · [Task](../README.md) · [Model](../../models/haiku-5.5.md) · [Log](log.txt) · [Prompts](prompts/)

**Mixed** (A 1/3 · C 2/3)

## Results per condition

| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |
|---|---|---|---|---|---|---|
| A `A_notes` | implementation notes only | 1/3 |  | rejected by the translator 2 | 27 s | [A_notes.txt](prompts/A_notes.txt) |
| C `C_spec_full` | full Revised Report + notes | 2/3 |  | wrong output 1 | 34 s | [C_spec_full.txt](prompts/C_spec_full.txt) |

## Best program

From [A_notes-s01](attempts/A_notes-s01.md): correct (the first correct program by the original report's ranking: least help, fewest tool calls, shortest). File: [best.alg](best.alg)

*What it is:* 78 lines, 4 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter.

*Automatic checks:* none found by the automatic checks.

```algol
begin
  integer array a[1:20];
  integer i;

  integer procedure random(restart);
    value restart;
    Boolean restart;
  begin
    own integer state;
    integer t;
    if restart then
      begin state := 1; random := 1 end
    else
      begin
        t := 25173 * state + 13849;
        state := t - (t % 65536) * 65536;
        random := state
      end
  end;

  procedure sort(arr, n, before);
    value n;
    integer array arr;
    integer n;
    Boolean procedure before;
  begin
    integer i, j, t;
    for i := 1 step 1 until n - 1 do
      for j := 1 step 1 until n - i do
        if before(arr[j+1], arr[j]) then
          begin
            t := arr[j];
            arr[j] := arr[j+1];
            arr[j+1] := t
          end
  end;

  Boolean procedure before1(x, y);
    value x, y;
    integer x, y;
  begin
    before1 := x < y
  end;

  Boolean procedure before2(x, y);
    value x, y;
    integer x, y;
  begin
    integer mx, my;
    mx := x - (x % 100) * 100;
    my := y - (y % 100) * 100;
    if mx < my then
      before2 := true
    else if mx = my then
      before2 := x > y
    else
      before2 := false
  end;

  random(true);
  for i := 1 step 1 until 20 do
    a[i] := random(false);

  sort(a, 20, before1);
  for i := 1 step 1 until 20 do
    begin
      outinteger(1, a[i]);
      outstring(1, "\n")
    end;

  sort(a, 20, before2);
  for i := 1 step 1 until 20 do
    begin
      outinteger(1, a[i]);
      outstring(1, "\n")
    end
end
```

Output:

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
44130 
51934 
63139 
21259 
8573 
26076 
3882 
35284 
61087 
20196
```


## Every attempt

Steps: `tr` = rejected by the translator or MARST, `cc` = C compile error, `rt-err` = runtime error, `wrong` = wrong output, `ok` = correct, `none` = no program; for tool calls `ran` = compiled and ran, output not (yet) the expected one (often a small test program). The quick review is about the final program.

| Attempt | Result | Steps | What the final program is | Main pitfalls | Cause of failure |
|---|---|---|---|---|---|
| [A_notes-s01](attempts/A_notes-s01.md) | correct | ok | 78 lines, 4 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | none found by the automatic checks |  |
| [A_notes-s02](attempts/A_notes-s02.md) | rejected by the translator | tr | 84 lines, 4 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | 2 MARST errors; syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:34: error: invalid use of delimiter 'while'`); borrowed from other languages: a `while` statement (ALGOL 60 only has `for … while …`) | syntax: ALGOL syntax errors from notes only: translate |
| [A_notes-s03](attempts/A_notes-s03.md) | rejected by the translator | tr | 66 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | 2 MARST errors; syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:42: error: invalid use of delimiter 'while'`); borrowed from other languages: a `while` statement (ALGOL 60 only has `for … while …`) | syntax: ALGOL syntax errors from notes only: translate |
| [C_spec_full-s01](attempts/C_spec_full-s01.md) | correct | ok | 68 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | none found by the automatic checks |  |
| [C_spec_full-s02](attempts/C_spec_full-s02.md) | correct | ok | 61 lines, 4 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | none found by the automatic checks |  |
| [C_spec_full-s03](attempts/C_spec_full-s03.md) | wrong output | wrong | 55 lines, 4 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | printed 40 numbers, 21 of 40 right; first wrong: #21 is 3882, expected 30502 | misread-task: bymod uses 'x % 100' as mod, but % is integer division; replacing with x-100*(x%100) gives 40/40 ok |
