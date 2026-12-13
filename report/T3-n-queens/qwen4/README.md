# T3 N-queens × qwen4 35B-A3B

[Report](../../../README.md) · [Task](../README.md) · [Model](../../models/qwen4.md) · [Log](log.txt) · [Prompts](prompts/)

**Verdict: Super** (one answer 4/9 · repair 3/3 · compiler tool 19/20)

## Results per condition

| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |
|---|---|---|---|---|---|---|
| A `A_notes` | implementation notes only | 1/3 |  | rejected by MARST 2 | 4.4 min | [A_notes.txt](prompts/A_notes.txt) |
| B `B_spec_noex` | Revised Report without its examples + notes | 1/3 |  | rejected by MARST 2 | 6.0 min | [B_spec_noex.txt](prompts/B_spec_noex.txt) |
| C `C_spec_full` | full Revised Report + notes | 2/3 |  | rejected by MARST 1 | 10.0 min | [C_spec_full.txt](prompts/C_spec_full.txt) |
| D `D_feedback` | as C, plus up to 3 repair rounds that show the compiler/runtime messages | 3/3 |  | – | 10.1 min | [D_feedback.txt](prompts/D_feedback.txt) |
| E `E_agent_notes` | notes + a compile_and_run tool (up to 15 calls) | 10/10 |  | – | 4.6 min | [E_agent_notes.txt](prompts/E_agent_notes.txt) |
| F `F_agent_spec` | full Revised Report + notes + the tool | 9/10 |  | wrong output 1 | 5.1 min | [F_agent_spec.txt](prompts/F_agent_spec.txt) |

## Best program

From [A_notes-s01](attempts/A_notes-s01.md): correct (the first correct, not hard-coded program by the ranking: least help (condition order A…F), fewest tool calls, shortest). File: [best.alg](best.alg)

*What it is:* 47 lines, 1 procedure; recursive solve; Boolean arrays.

*Automatic checks:* text after an `end` is silently a comment up to the next `;`, `end` or `else` (the classic ALGOL 60 trap); borrowed from other languages: Pascal `end.`.

```algol
comment Counts, for every n = 1, 2, ..., 10, the number of placements of n non-attacking queens on an n x n board, using recursive backtracking;
begin
  Boolean array dc[1:20];
  Boolean array dp[1:20];
  Boolean array dm[1:20];
  integer n, i;

  integer procedure solve(row);
    value row;
    integer row;
  begin
    integer t, c;
    t := 0;
    if row > n then
      t := 1
    else
      begin
        for c := 1 step 1 until n do
          if (!dc[c]) & (!dp[row + c]) & (!dm[row - c + 10]) then
            begin
              dc[c] := true;
              dp[row + c] := true;
              dm[row - c + 10] := true;
              t := t + solve(row + 1);
              dc[c] := false;
              dp[row + c] := false;
              dm[row - c + 10] := false
            end
      end;
    solve := t
  end;

  for i := 1 step 1 until 20 do
    begin
      dc[i] := false;
      dp[i] := false;
      dm[i] := false
    end;

  for n := 1 step 1 until 10 do
    begin
      outinteger(1, n);
      outinteger(1, solve(1));
      outstring(1, "\n")
    end
end.
```

Output:

```
1 1 
2 0 
3 0 
4 2 
5 10 
6 4 
7 40 
8 92 
9 352 
10 724
```


## Code review

**Reviewed:** [best.alg](best.alg) from condition A: **implementation notes only, one answer**, sample 1. The
model never saw the Revised Report for this program; it wrote it from what it already knew about ALGOL 60.
qwen4 passed T3 in 4 of 9 one-answer attempts and 19 of 20 with the tool.

**Verdict:** correct, efficient and idiomatic. It is the classic three-Boolean-array backtracking (columns and
both diagonals), as in Wirth's textbook version. Two details only work by accident of the language's comment
rules.

**How it works.**
- `dc[c]` marks a used column, `dp[row + c]` a used "/" diagonal, `dm[row - c + 10]` a used "\\" diagonal. The
  `+ 10` shifts `row - c` (−9..9) into the array bounds.
- `integer procedure solve(row)` (lines 8–31) returns the number of completions from `row` on. It tries each free
  column, marks it, adds `solve(row + 1)`, and unmarks it. The result is returned the ALGOL way, by assigning to
  the procedure name (`solve := t`), with a local accumulator `t`.
- `value row` makes the recursion parameter a copy. `!`, `&` and `|` are MARST's typing of ¬, ∧ and ∨, taken
  correctly from the notes.

**What a reviewer would flag.**
1. **Text before `begin`** (line 1): the program starts with a `comment …;` before its first `begin`. In the
   report a comment may only follow `begin` or `;`. MARST accepts it with a warning ("no symbols preceding
   delimiter 'comment'"), but it is not portable ALGOL 60.
2. **`end.` at the end** (line 46). That is Pascal. It compiles only because in ALGOL 60 everything after an
   `end` up to the next `;`, `end` or `else` is a comment, so the `.` is a comment. MARST warns, but the program
   compiles: right result, wrong reason.
3. **Fixed bounds** `[1:20]` and the magic offset `10` tie the code to n ≤ 10. The reference declares the arrays
   inside a block entered once per n, with bounds computed from n (`down[1 - n : n - 1]`). That feature is unique
   to ALGOL among the languages of its time, and is the one the task was meant to test.
4. **Global `n`** is read inside `solve`. That is fine here, but passing it or nesting `solve` in the per-n block
   would make the dependency visible.
5. **Initialising all 20 entries once** (lines 33–38) relies on every recursive path unmarking what it marked.
   That is true here, and is the standard invariant of backtracking.

**Compared with the reference:** the same algorithm, and a cleaner result interface: a function returning the
count instead of a global counter. The reference is more idiomatic in its array bounds; this program is more
idiomatic in how it returns the result. Written without the report, this is the strongest evidence that qwen4
already knew ALGOL 60.

## History: every attempt

Steps: `tr` = rejected by MARST, `cc` = C compile error, `rt-err` = runtime error, `wrong` = wrong output, `ok` = correct, `none` = no program, `fake-ok` = right numbers but hard-coded; for tool calls `ran` = compiled and ran, output not (yet) correct. The quick review is about the final program.

| Attempt | Result | Steps | What the final program is | Main pitfalls |
|---|---|---|---|---|
| [A_notes-s01](attempts/A_notes-s01.md) | correct | ok | 47 lines, 1 procedure; recursive solve; Boolean arrays | text after an `end` is silently a comment up to the next `;`, `end` or `else` (the classic ALGOL 60 trap); borrowed from other languages: Pascal `end.` |
| [A_notes-s02](attempts/A_notes-s02.md) | rejected by MARST | tr | 40 lines, 1 procedure; recursive place | 3 MARST errors; identifiers used without a declaration in scope (`prog.alg:39: error: identifier 'd1' not declared (see line 13)`); syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:2: error: missing left parenthesis after array segment`) |
| [A_notes-s03](attempts/A_notes-s03.md) | rejected by MARST | tr | 37 lines, 2 procedures; recursive try | 10 MARST errors; identifiers used without a declaration in scope (`prog.alg:36: error: identifier 'j' not declared (see line 9)`); procedure heading: formal parameters, `value` part and specifications do not agree (`prog.alg:7: error: identifier 's' missing from formal parameter list`) |
| [B_spec_noex-s01](attempts/B_spec_noex-s01.md) | rejected by MARST | tr | 37 lines, 1 procedure; recursive place | 17 MARST errors; syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:3: error: invalid use of period`); identifiers used without a declaration in scope (`prog.alg:36: error: identifier 'cntcollectsallcompletesolutions' not declared (see line 10)`) |
| [B_spec_noex-s02](attempts/B_spec_noex-s02.md) | correct | ok | 30 lines, 1 procedure; recursive back | none found by the automatic checks |
| [B_spec_noex-s03](attempts/B_spec_noex-s03.md) | rejected by MARST | tr | 33 lines, 1 procedure; recursive place | 3 MARST errors; identifiers used without a declaration in scope (`prog.alg:32: error: identifier 'diag' not declared (see line 12)`); syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:2: error: missing left parenthesis after array segment`) |
| [C_spec_full-s01](attempts/C_spec_full-s01.md) | correct | ok | 43 lines, 1 procedure; recursive place; Boolean arrays | none found by the automatic checks |
| [C_spec_full-s02](attempts/C_spec_full-s02.md) | correct | ok | 32 lines, 1 procedure; recursive place | none found by the automatic checks |
| [C_spec_full-s03](attempts/C_spec_full-s03.md) | rejected by MARST | tr | 39 lines, 1 procedure; recursive search | 2 MARST errors; characters MARST does not accept (e.g. `_` in names, `{ }`) (`prog.alg:19: error: invalid character '\'`); syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:19: error: invalid use of relational operator`) |
| [D_feedback-s01](attempts/D_feedback-s01.md) | correct | ok | 43 lines, 1 procedure; recursive place; Boolean arrays | none found by the automatic checks |
| [D_feedback-s02](attempts/D_feedback-s02.md) | correct | ok | 32 lines, 1 procedure; recursive place | none found by the automatic checks |
| [D_feedback-s03](attempts/D_feedback-s03.md) | correct | tr → wrong → ok | 39 lines, 1 procedure; recursive search | none found by the automatic checks |
| [E_agent_notes-s01](attempts/E_agent_notes-s01.md) | correct | rt-err → ok → final ok | 26 lines, 1 procedure; recursive place | text after an `end` is silently a comment up to the next `;`, `end` or `else` (the classic ALGOL 60 trap); borrowed from other languages: Pascal `end.` |
| [E_agent_notes-s02](attempts/E_agent_notes-s02.md) | correct | tr → ran → ok → final ok | 29 lines, 1 procedure; recursive place | text after an `end` is silently a comment up to the next `;`, `end` or `else` (the classic ALGOL 60 trap); borrowed from other languages: Pascal `end.` |
| [E_agent_notes-s03](attempts/E_agent_notes-s03.md) | correct | ok → final ok | 28 lines, 1 procedure; recursive try | none found by the automatic checks |
| [E_agent_notes-s04](attempts/E_agent_notes-s04.md) | correct | tr×3 → ran → tr → ran×2 → tr → ran → tr×4 → rt-err → tr → final ok | 37 lines, 1 procedure; recursive place | none found by the automatic checks |
| [E_agent_notes-s05](attempts/E_agent_notes-s05.md) | correct | tr → rt-err → ran → ok → final ok | 39 lines, 1 procedure; recursive place | none found by the automatic checks |
| [E_agent_notes-s06](attempts/E_agent_notes-s06.md) | correct | tr×3 → ok → final ok | 29 lines, 1 procedure; recursive place | none found by the automatic checks |
| [E_agent_notes-s07](attempts/E_agent_notes-s07.md) | correct | ran → tr → ran×2 → ok → final ok | 28 lines, 1 procedure; recursive solve; Boolean arrays | text after an `end` is silently a comment up to the next `;`, `end` or `else` (the classic ALGOL 60 trap); borrowed from other languages: Pascal `end.` |
| [E_agent_notes-s08](attempts/E_agent_notes-s08.md) | correct | tr×3 → ran → tr×4 → ok → final ok | 32 lines, 1 procedure; recursive place; Boolean arrays | none found by the automatic checks |
| [E_agent_notes-s09](attempts/E_agent_notes-s09.md) | correct | rt-err → ran×2 → tr → ran → tr×2 → ran → tr → ran×2 → ok → final ok | 32 lines, 1 procedure; recursive place | text after an `end` is silently a comment up to the next `;`, `end` or `else` (the classic ALGOL 60 trap); borrowed from other languages: Pascal `end.` |
| [E_agent_notes-s10](attempts/E_agent_notes-s10.md) | correct | ok → final ok | 26 lines, 1 procedure; recursive try | none found by the automatic checks |
| [F_agent_spec-s01](attempts/F_agent_spec-s01.md) | correct | ok → final ok | 37 lines, 1 procedure; recursive cnt | none found by the automatic checks |
| [F_agent_spec-s02](attempts/F_agent_spec-s02.md) | correct | tr → ok → final ok | 30 lines, 2 procedures; recursive solve | none found by the automatic checks |
| [F_agent_spec-s03](attempts/F_agent_spec-s03.md) | correct | tr → ran×2 → rt-err → ran → tr → ok → final ok | 30 lines, 1 procedure; recursive place | none found by the automatic checks |
| [F_agent_spec-s04](attempts/F_agent_spec-s04.md) | correct | tr×4 → ran → tr → ran → tr×5 → ran → tr → ran → final ok | 45 lines, 1 procedure; recursive cnt; Boolean arrays | none found by the automatic checks |
| [F_agent_spec-s05](attempts/F_agent_spec-s05.md) | correct | ran×2 → tr×2 → ok → final ok | 27 lines, 1 procedure; recursive place | none found by the automatic checks |
| [F_agent_spec-s06](attempts/F_agent_spec-s06.md) | correct | tr → rt-err → ok → final ok | 32 lines, 1 procedure; recursive place; Boolean arrays | none found by the automatic checks |
| [F_agent_spec-s07](attempts/F_agent_spec-s07.md) | correct | tr → ok → final ok | 18 lines, 2 procedures; recursive place | none found by the automatic checks |
| [F_agent_spec-s08](attempts/F_agent_spec-s08.md) | wrong output | tr → ran → tr → ran×5 → tr×2 → ran → tr → ran×2 → tr → final wrong | 45 lines, 0 procedures; no recursive procedure | printed 20 numbers, 13 of 20 right; first wrong: #8 is 0, expected 2 |
| [F_agent_spec-s09](attempts/F_agent_spec-s09.md) | correct | rt-err → ran×10 → ok → final ok | 32 lines, 1 procedure; recursive solve; Boolean arrays | none found by the automatic checks |
| [F_agent_spec-s10](attempts/F_agent_spec-s10.md) | correct | tr → ran → ok → final ok | 35 lines, 1 procedure; no recursive procedure | none found by the automatic checks |
