# T4 own + sort × Opus 5.5

[Report](../../README.md) · [Task](../README.md) · [Model](../../models/opus-5.5.md) · [Log](log.txt) · [Prompts](prompts/)

**All correct** (A 3/3 · B 3/3 · C 3/3 · D 3/3 · E 10/10 · F 10/10)

## Results per condition

| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |
|---|---|---|---|---|---|---|
| A `A_notes` | implementation notes only | 3/3 |  | – | 13 s | [A_notes.txt](prompts/A_notes.txt) |
| B `B_spec_noex` | Revised Report without its examples + notes | 3/3 |  | – | 14 s | [B_spec_noex.txt](prompts/B_spec_noex.txt) |
| C `C_spec_full` | full Revised Report + notes | 3/3 |  | – | 14 s | [C_spec_full.txt](prompts/C_spec_full.txt) |
| D `D_feedback` | as C, plus up to 3 repair rounds that show the compiler/runtime messages | 3/3 |  | – | 12 s | [D_feedback.txt](prompts/D_feedback.txt) |
| E `E_agent_notes` | notes + a compile_and_run tool (up to 15 calls) | 10/10 |  | – | 15 s | [E_agent_notes.txt](prompts/E_agent_notes.txt) |
| F `F_agent_spec` | full Revised Report + notes + the tool | 10/10 |  | – | 16 s | [F_agent_spec.txt](prompts/F_agent_spec.txt) |

## Best program

From [A_notes-s01](attempts/A_notes-s01.md): correct (the first correct program by the original report's ranking: least help, fewest tool calls, shortest). File: [best.alg](best.alg)

*What it is:* 79 lines, 6 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter.

*Automatic checks:* borrowed from other languages: `print`/`writeln` calls.

```algol
begin
  integer procedure random(restart);
    value restart; Boolean restart;
  begin
    own integer state;
    integer t;
    if restart then
      state := 1
    else
    begin
      t := 25173 * state + 13849;
      state := t - (t % 65536) * 65536
    end;
    random := state
  end random;

  procedure sort(a, n, before);
    value n; integer n; integer array a;
    Boolean procedure before;
  begin
    integer i, j, key;
    for i := 2 step 1 until n do
    begin
      key := a[i];
      j := i - 1;
shift:
      if j >= 1 then
      begin
        if before(key, a[j]) then
        begin
          a[j + 1] := a[j];
          j := j - 1;
          goto shift
        end
      end;
      a[j + 1] := key
    end
  end sort;

  integer procedure mod100(x);
    value x; integer x;
    mod100 := x - (x % 100) * 100;

  Boolean procedure less(x, y);
    value x, y; integer x, y;
    less := x < y;

  Boolean procedure lastdigits(x, y);
    value x, y; integer x, y;
  begin
    integer p, q;
    p := mod100(x);
    q := mod100(y);
    lastdigits := (p < q) | ((p = q) & (x > y))
  end lastdigits;

  procedure print(a, n);
    value n; integer n; integer array a;
  begin
    integer i;
    for i := 1 step 1 until n do
    begin
      outinteger(1, a[i]);
      outstring(1, "\n")
    end
  end print;

  integer array v[1:20];
  integer k, dummy;

  dummy := random(true);
  for k := 1 step 1 until 20 do
    v[k] := random(false);
  sort(v, 20, less);
  print(v, 20);
  sort(v, 20, lastdigits);
  print(v, 20)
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
| [A_notes-s01](attempts/A_notes-s01.md) | correct | ok | 79 lines, 6 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | borrowed from other languages: `print`/`writeln` calls |  |
| [A_notes-s02](attempts/A_notes-s02.md) | correct | ok | 89 lines, 6 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | borrowed from other languages: `print`/`writeln` calls |  |
| [A_notes-s03](attempts/A_notes-s03.md) | correct | ok | 85 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | borrowed from other languages: `print`/`writeln` calls |  |
| [B_spec_noex-s01](attempts/B_spec_noex-s01.md) | correct | ok | 82 lines, 4 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | none found by the automatic checks |  |
| [B_spec_noex-s02](attempts/B_spec_noex-s02.md) | correct | ok | 85 lines, 6 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | borrowed from other languages: `print`/`writeln` calls |  |
| [B_spec_noex-s03](attempts/B_spec_noex-s03.md) | correct | ok | 93 lines, 6 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | borrowed from other languages: `print`/`writeln` calls |  |
| [C_spec_full-s01](attempts/C_spec_full-s01.md) | correct | ok | 89 lines, 6 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | borrowed from other languages: `print`/`writeln` calls |  |
| [C_spec_full-s02](attempts/C_spec_full-s02.md) | correct | ok | 81 lines, 6 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | borrowed from other languages: `print`/`writeln` calls |  |
| [C_spec_full-s03](attempts/C_spec_full-s03.md) | correct | ok | 85 lines, 6 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | borrowed from other languages: `print`/`writeln` calls |  |
| [D_feedback-s01](attempts/D_feedback-s01.md) | correct | ok | 81 lines, 6 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | borrowed from other languages: `print`/`writeln` calls |  |
| [D_feedback-s02](attempts/D_feedback-s02.md) | correct | ok | 85 lines, 6 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | borrowed from other languages: `print`/`writeln` calls |  |
| [D_feedback-s03](attempts/D_feedback-s03.md) | correct | ok | 71 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | borrowed from other languages: `print`/`writeln` calls |  |
| [E_agent_notes-s01](attempts/E_agent_notes-s01.md) | correct | ok → final ok | 73 lines, 6 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | borrowed from other languages: `print`/`writeln` calls |  |
| [E_agent_notes-s02](attempts/E_agent_notes-s02.md) | correct | ok → final ok | 72 lines, 6 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | none found by the automatic checks |  |
| [E_agent_notes-s03](attempts/E_agent_notes-s03.md) | correct | ok → final ok | 71 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | borrowed from other languages: `print`/`writeln` calls |  |
| [E_agent_notes-s04](attempts/E_agent_notes-s04.md) | correct | ok → final ok | 78 lines, 6 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | borrowed from other languages: `print`/`writeln` calls |  |
| [E_agent_notes-s05](attempts/E_agent_notes-s05.md) | correct | ok → final ok | 72 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | borrowed from other languages: `print`/`writeln` calls |  |
| [E_agent_notes-s06](attempts/E_agent_notes-s06.md) | correct | ok → final ok | 73 lines, 6 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | borrowed from other languages: `print`/`writeln` calls |  |
| [E_agent_notes-s07](attempts/E_agent_notes-s07.md) | correct | ok → final ok | 71 lines, 6 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | none found by the automatic checks |  |
| [E_agent_notes-s08](attempts/E_agent_notes-s08.md) | correct | ok → final ok | 73 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | borrowed from other languages: `print`/`writeln` calls |  |
| [E_agent_notes-s09](attempts/E_agent_notes-s09.md) | correct | ok → final ok | 72 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | none found by the automatic checks |  |
| [E_agent_notes-s10](attempts/E_agent_notes-s10.md) | correct | ok → final ok | 72 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | borrowed from other languages: `print`/`writeln` calls |  |
| [F_agent_spec-s01](attempts/F_agent_spec-s01.md) | correct | ok → final ok | 72 lines, 6 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | borrowed from other languages: `print`/`writeln` calls |  |
| [F_agent_spec-s02](attempts/F_agent_spec-s02.md) | correct | ok → final ok | 76 lines, 6 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | none found by the automatic checks |  |
| [F_agent_spec-s03](attempts/F_agent_spec-s03.md) | correct | ok → final ok | 76 lines, 6 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | none found by the automatic checks |  |
| [F_agent_spec-s04](attempts/F_agent_spec-s04.md) | correct | ok → final ok | 74 lines, 6 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | borrowed from other languages: `print`/`writeln` calls |  |
| [F_agent_spec-s05](attempts/F_agent_spec-s05.md) | correct | ok → final ok | 71 lines, 6 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | none found by the automatic checks |  |
| [F_agent_spec-s06](attempts/F_agent_spec-s06.md) | correct | ok → final ok | 72 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | borrowed from other languages: `print`/`writeln` calls |  |
| [F_agent_spec-s07](attempts/F_agent_spec-s07.md) | correct | ok → final ok | 75 lines, 6 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | borrowed from other languages: `print`/`writeln` calls |  |
| [F_agent_spec-s08](attempts/F_agent_spec-s08.md) | correct | ok → final ok | 75 lines, 6 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | none found by the automatic checks |  |
| [F_agent_spec-s09](attempts/F_agent_spec-s09.md) | correct | ok → final ok | 72 lines, 6 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | borrowed from other languages: `print`/`writeln` calls |  |
| [F_agent_spec-s10](attempts/F_agent_spec-s10.md) | correct | ok → final ok | 75 lines, 6 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | borrowed from other languages: `print`/`writeln` calls |  |
