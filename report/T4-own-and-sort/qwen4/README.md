# T4 own + sort × qwen4 35B-A3B

[Report](../../../README.md) · [Task](../README.md) · [Model](../../models/qwen4.md) · [Log](log.txt) · [Prompts](prompts/)

**Verdict: Super** (one answer 3/9 · repair 2/3 · compiler tool 17/20)

## Results per condition

| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |
|---|---|---|---|---|---|---|
| A `A_notes` | implementation notes only | 2/3 |  | rejected by MARST 1 | 13.2 min | [A_notes.txt](prompts/A_notes.txt) |
| B `B_spec_noex` | Revised Report without its examples + notes | 1/3 |  | wrong output 2 | 11.3 min | [B_spec_noex.txt](prompts/B_spec_noex.txt) |
| C `C_spec_full` | full Revised Report + notes | 0/3 |  | rejected by MARST 1, wrong output 1, no program 1 | 15.1 min | [C_spec_full.txt](prompts/C_spec_full.txt) |
| D `D_feedback` | as C, plus up to 3 repair rounds that show the compiler/runtime messages | 2/3 |  | rejected by MARST 1 | 34.0 min | [D_feedback.txt](prompts/D_feedback.txt) |
| E `E_agent_notes` | notes + a compile_and_run tool (up to 15 calls) | 9/10 |  | rejected by MARST 1 | 12.2 min | [E_agent_notes.txt](prompts/E_agent_notes.txt) |
| F `F_agent_spec` | full Revised Report + notes + the tool | 8/10 |  | runtime error 1, wrong output 1 | 21.1 min | [F_agent_spec.txt](prompts/F_agent_spec.txt) |

## Best program

From [A_notes-s02](attempts/A_notes-s02.md): correct (the first correct, not hard-coded program by the ranking: least help (condition order A…F), fewest tool calls, shortest). File: [best.alg](best.alg)

*What it is:* 81 lines, 5 procedures; state in an `own` variable; loop-based sort, comparison passed as a procedure parameter.

*Automatic checks:* none found by the automatic checks.

```algol
begin
  integer array a[1:20];
  integer i;

  integer procedure imod(x, m);
    value x, m;
    integer x, m;
    begin
      real rx;
      real rm;
      rx := x;
      rm := m;
      imod := x - m * entier(rx / rm)
    end;

  integer procedure random(restart);
    value restart;
    Boolean restart;
    begin
      own integer s;
      if restart then
        s := 1
      else
        s := imod(25173 * s + 13849, 65536);
      random := s
    end;

  Boolean procedure less(x, y);
    value x, y;
    integer x, y;
    begin
      less := x < y
    end;

  Boolean procedure modless(x, y);
    value x, y;
    integer x, y;
    begin
      integer rx;
      integer ry;
      rx := imod(x, 100);
      ry := imod(y, 100);
      modless := (rx < ry) | ((rx = ry) & (x > y))
    end;

  procedure sortit(n, arr, before);
    value n;
    integer n;
    integer array arr;
    Boolean procedure before;
    begin
      integer p;
      integer q;
      integer t;
      for p := 1 step 1 until n - 1 do
        for q := n step -1 until p + 1 do
          if before(arr[q], arr[q-1]) then
            begin
              t := arr[q];
              arr[q] := arr[q-1];
              arr[q-1] := t
            end
    end;

  random(true);
  for i := 1 step 1 until 20 do
    a[i] := random(false);
  sortit(20, a, less);
  for i := 1 step 1 until 20 do
    begin
      outinteger(1, a[i]);
      outstring(1, "\n")
    end;
  sortit(20, a, modless);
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
[... 40 lines in all, cut]
```


## Code review

**Reviewed:** [best.alg](best.alg) from condition A (**implementation notes only**, one answer), sample 2.
qwen4 passed T4 in 3 of 9 one-answer attempts and 17 of 20 with the tool.

**Verdict:** correct and cleanly structured. It uses `own`, a procedure parameter and Boolean expressions
idiomatically. Its modulo is a roundabout workaround through real arithmetic, although integer division was
available.

**How it works.**
- **`imod(x, m)`** (lines 5–14) computes `x - m * entier(x / m)` by converting to `real`. That gives the
  mathematical modulo (non-negative for m > 0, even for negative x), and is exact here: MARST's reals are C
  doubles, exact for integers below 2⁵³.
- **`random(restart)`** (lines 16–26) keeps `own integer s` inside the function, as required. It updates
  `s := imod(25173 * s + 13849, 65536)` and assigns `random := s` once, after the `if`. That is tidier than
  gpt-oss's version.
- **`less`** and **`modless`** are single Boolean expressions: `less := x < y`, and
  `modless := (rx < ry) | ((rx = ry) & (x > y))`. This is exactly the task's wording, and idiomatic.
- **`sortit(n, arr, before)`** (lines 46–63) is a bubble sort that bubbles the smallest element down from the
  end (`q` from n down to p + 1). It swaps only when `before(arr[q], arr[q-1])`, which keeps it stable. The
  comparison is a `Boolean procedure` parameter.

**What a reviewer would flag.**
1. **The modulo detour.** The notes say ÷ is typed `%`, so `x - m * (x % m)` would do it in integer arithmetic,
   as gpt-oss and the reference do. The real-number version is correct here, but it converts twice per call and
   depends on doubles being exact. The reasoning shows why: the model was unsure whether MARST's `/` and `%`
   divide as integers or as reals ("Unclear. Let's just use a helper approach avoiding ambiguity"), so it built
   a helper that is right either way. In ALGOL 60, `/` always gives a real and ÷ an integer. This program was
   written without the report, but the notes it had list `%` as the typing of ÷.
2. **Separate declarations per line** (`real rx; real rm;`, `integer p; integer q; integer t;`). These are
   verbose; `integer p, q, t;` is usual.
3. **The parameter order `(n, arr, before)`** differs from the task's "a[1], …, a[n]" phrasing. That is
   harmless.
4. **No `end` comments** on the procedure bodies. With five procedures, `end random;` and so on would help the
   reader.

**Compared with the reference:** the same design, with own state, a comparison parameter and stable exchange
sorting. The reference uses insertion sort with a labelled `go to`; this one uses a bubble sort with only `for`
loops. That is more readable and the same complexity. The main difference is the modulo.

## History: every attempt

Steps: `tr` = rejected by MARST, `cc` = C compile error, `rt-err` = runtime error, `wrong` = wrong output, `ok` = correct, `none` = no program, `fake-ok` = right numbers but hard-coded; for tool calls `ran` = compiled and ran, output not (yet) correct. The quick review is about the final program.

| Attempt | Result | Steps | What the final program is | Main pitfalls |
|---|---|---|---|---|
| [A_notes-s01](attempts/A_notes-s01.md) | rejected by MARST | tr | 74 lines, 4 procedures; state in an `own` variable; loop-based sort, comparison passed as a procedure parameter | 2 MARST errors; procedure heading: formal parameters, `value` part and specifications do not agree (`prog.alg:34: error: identifier 'px' missing from formal parameter list`); text after an `end` is silently a comment up to the next `;`, `end` or `else` (the classic ALGOL 60 trap) |
| [A_notes-s02](attempts/A_notes-s02.md) | correct | ok | 81 lines, 5 procedures; state in an `own` variable; loop-based sort, comparison passed as a procedure parameter | none found by the automatic checks |
| [A_notes-s03](attempts/A_notes-s03.md) | correct | ok | 85 lines, 5 procedures; state in an `own` variable; loop-based sort, comparison passed as a procedure parameter | none found by the automatic checks |
| [B_spec_noex-s01](attempts/B_spec_noex-s01.md) | correct | ok | 67 lines, 4 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | none found by the automatic checks |
| [B_spec_noex-s02](attempts/B_spec_noex-s02.md) | wrong output | wrong | 52 lines, 4 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | printed 40 numbers, 0 of 40 right; first wrong: #1 is 0, expected 3882 |
| [B_spec_noex-s03](attempts/B_spec_noex-s03.md) | wrong output | wrong | 67 lines, 4 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | printed 40 numbers, 0 of 40 right; first wrong: #1 is 0, expected 3882 |
| [C_spec_full-s01](attempts/C_spec_full-s01.md) | rejected by MARST | tr | 34 lines, 4 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | 4 MARST errors; type or kind mismatch between actual and formal parameter, or in an assignment (`prog.alg:18: error: expression following 'if' is not of Boolean type`); the function result handled wrongly (assignment to the procedure name, or a typeless procedure used as a function) (`prog.alg:18: error: invalid use of typeless procedure 'before' in function designator`) |
| [C_spec_full-s02](attempts/C_spec_full-s02.md) | wrong output | wrong | 72 lines, 4 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | printed 40 numbers, 0 of 40 right; first wrong: #1 is 0, expected 3882 |
| [C_spec_full-s03](attempts/C_spec_full-s03.md) | no program | none | no program | no program in the reply: the token budget ran out while the model was still reasoning |
| [D_feedback-s01](attempts/D_feedback-s01.md) | correct | tr → wrong → tr → ok | 50 lines, 5 procedures; state in an `own` variable; loop-based sort, comparison passed as a procedure parameter | none found by the automatic checks |
| [D_feedback-s02](attempts/D_feedback-s02.md) | rejected by MARST | wrong → tr → wrong → tr | 76 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | 2 MARST errors; characters MARST does not accept (e.g. `_` in names, `{ }`) (`prog.alg:47: error: invalid character '�'`) |
| [D_feedback-s03](attempts/D_feedback-s03.md) | correct | none → tr → ok | 36 lines, 4 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | none found by the automatic checks |
| [E_agent_notes-s01](attempts/E_agent_notes-s01.md) | rejected by MARST | tr×6 → ran×4 → tr → ran×4 → final tr | 72 lines, 5 procedures; state in an `own` variable; loop-based sort, comparison passed as a procedure parameter | 26 MARST errors; identifiers used without a declaration in scope (`prog.alg:71: error: identifier 'restart' not declared (see line 14)`); declarations after statements (in ALGOL 60 a block's declarations come first) (`prog.alg:10: error: declarator 'integer' in invalid position`) |
| [E_agent_notes-s02](attempts/E_agent_notes-s02.md) | correct | tr → ran×2 → tr → ran×2 → tr×2 → ran×5 → ok → final ok | 50 lines, 5 procedures; state in an `own` variable; loop-based sort, comparison passed as a procedure parameter | none found by the automatic checks |
| [E_agent_notes-s03](attempts/E_agent_notes-s03.md) | correct | tr×2 → ran → tr×9 → ran → tr×2 → final ok | 49 lines, 5 procedures; state in an `own` variable; loop-based sort, comparison passed as a procedure parameter | text after an `end` is silently a comment up to the next `;`, `end` or `else` (the classic ALGOL 60 trap); borrowed from other languages: Pascal `end.` |
| [E_agent_notes-s04](attempts/E_agent_notes-s04.md) | correct | ok → final ok | 46 lines, 4 procedures; state in an `own` variable; loop-based sort, comparison passed as a procedure parameter | text after an `end` is silently a comment up to the next `;`, `end` or `else` (the classic ALGOL 60 trap); borrowed from other languages: Pascal `end.` |
| [E_agent_notes-s05](attempts/E_agent_notes-s05.md) | correct | tr×2 → ran×3 → tr → ran×2 → tr×2 → ran → ok → final ok | 53 lines, 4 procedures; state in an `own` variable; loop-based sort, comparison passed as a procedure parameter | none found by the automatic checks |
| [E_agent_notes-s06](attempts/E_agent_notes-s06.md) | correct | tr×2 → ran → tr → ran → tr → ran×2 → ok → final ok | 47 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | none found by the automatic checks |
| [E_agent_notes-s07](attempts/E_agent_notes-s07.md) | correct | tr×3 → ok → final ok | 68 lines, 5 procedures; state in an `own` variable; loop-based sort, comparison passed as a procedure parameter | none found by the automatic checks |
| [E_agent_notes-s08](attempts/E_agent_notes-s08.md) | correct | tr×3 → ran×12 → final ok | 48 lines, 4 procedures; state in an `own` variable; loop-based sort, comparison passed as a procedure parameter | text after an `end` is silently a comment up to the next `;`, `end` or `else` (the classic ALGOL 60 trap); borrowed from other languages: Pascal `end.` |
| [E_agent_notes-s09](attempts/E_agent_notes-s09.md) | correct | ok → final ok | 55 lines, 4 procedures; state in an `own` variable; loop-based sort, comparison passed as a procedure parameter | text after an `end` is silently a comment up to the next `;`, `end` or `else` (the classic ALGOL 60 trap); borrowed from other languages: Pascal `end.` |
| [E_agent_notes-s10](attempts/E_agent_notes-s10.md) | correct | tr×2 → ran×2 → ok → final ok | 53 lines, 4 procedures; state in an `own` variable; loop-based sort, comparison passed as a procedure parameter | text after an `end` is silently a comment up to the next `;`, `end` or `else` (the classic ALGOL 60 trap); borrowed from other languages: Pascal `end.` |
| [F_agent_spec-s01](attempts/F_agent_spec-s01.md) | correct | ran×9 → ok → final ok | 55 lines, 4 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | none found by the automatic checks |
| [F_agent_spec-s02](attempts/F_agent_spec-s02.md) | correct | ok → final ok | 45 lines, 4 procedures; state in an `own` variable; loop-based sort, comparison passed as a procedure parameter | none found by the automatic checks |
| [F_agent_spec-s03](attempts/F_agent_spec-s03.md) | correct | tr → ran×6 → tr×2 → ok → final ok | 47 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | none found by the automatic checks |
| [F_agent_spec-s04](attempts/F_agent_spec-s04.md) | correct | tr×2 → ran×6 → tr → rt-err → ran×2 → rt-err → tr → rt-err → final ok | 58 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; no sort with a comparison parameter detected | text after an `end` is silently a comment up to the next `;`, `end` or `else` (the classic ALGOL 60 trap); borrowed from other languages: Pascal `end.` |
| [F_agent_spec-s05](attempts/F_agent_spec-s05.md) | correct | tr → rt-err → ran×2 → tr → ran → tr → ran → tr → ran×4 → tr → ran → final ok | 45 lines, 4 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | none found by the automatic checks |
| [F_agent_spec-s06](attempts/F_agent_spec-s06.md) | correct | tr×2 → ran×2 → tr×3 → ran×3 → tr → ran×4 → final ok | 44 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | none found by the automatic checks |
| [F_agent_spec-s07](attempts/F_agent_spec-s07.md) | runtime error | tr×2 → ran×9 → tr → ran×3 → final rt-err | 50 lines, 5 procedures; state in an `own` variable; no sort with a comparison parameter detected | runtime error: fault: value of subscript expression not within declared bounds of array |
| [F_agent_spec-s08](attempts/F_agent_spec-s08.md) | wrong output | tr×3 → ran → rt-err → tr×2 → ran×3 → rt-err×2 → ran×3 → final wrong | 32 lines, 4 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | printed 40 numbers, 0 of 40 right; first wrong: #1 is 0, expected 3882 |
| [F_agent_spec-s09](attempts/F_agent_spec-s09.md) | correct | tr → ran×4 → tr → ran → tr → ran → rt-err → ran×2 → ok×2 → final ok | 68 lines, 4 procedures; state in an `own` variable; no sort with a comparison parameter detected | none found by the automatic checks |
| [F_agent_spec-s10](attempts/F_agent_spec-s10.md) | correct | tr → ran×6 → tr → ok → final ok | 44 lines, 4 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | none found by the automatic checks |
