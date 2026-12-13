# T3 N-queens × gpt-oss 20B

[Report](../../../README.md) · [Task](../README.md) · [Model](../../models/gpt-oss.md) · [Log](log.txt) · [Prompts](prompts/)

**Verdict: Rarely** (one answer 0/9 · repair 1/3 · compiler tool 1/4)

## Results per condition

| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |
|---|---|---|---|---|---|---|
| A `A_notes` | implementation notes only | 0/3 |  | rejected by MARST 3 | 6.5 min | [A_notes.txt](prompts/A_notes.txt) |
| B `B_spec_noex` | Revised Report without its examples + notes | 0/3 |  | rejected by MARST 3 | 6.1 min | [B_spec_noex.txt](prompts/B_spec_noex.txt) |
| C `C_spec_full` | full Revised Report + notes | 0/3 |  | rejected by MARST 3 | 5.8 min | [C_spec_full.txt](prompts/C_spec_full.txt) |
| D `D_feedback` | as C, plus up to 3 repair rounds that show the compiler/runtime messages | 1/3 |  | rejected by MARST 1, wrong output 1 | 14.8 min | [D_feedback.txt](prompts/D_feedback.txt) |
| E `E_agent_notes` | notes + a compile_and_run tool (up to 15 calls) | 0/2 |  | rejected by MARST 2 | 10.4 min | [E_agent_notes.txt](prompts/E_agent_notes.txt) |
| F `F_agent_spec` | full Revised Report + notes + the tool | 1/2 |  | rejected by MARST 1 | 10.7 min | [F_agent_spec.txt](prompts/F_agent_spec.txt) |

## Best program

From [D_feedback-s02](attempts/D_feedback-s02.md): correct (the first correct, not hard-coded program by the ranking: least help (condition order A…F), fewest tool calls, shortest). File: [best.alg](best.alg)

*What it is:* 44 lines, 1 procedure; recursive countSolutions.

*Automatic checks:* none found by the automatic checks.

```algol
begin
    integer n;
    integer solutions;
    integer array positions[1:10];

    procedure countSolutions(boardSize, col);
        value boardSize, col;
        integer boardSize, col;
    begin
        integer i, j;
        Boolean safe;
        if col > boardSize then
            begin
                solutions := solutions + 1
            end
        else
            begin
                for i := 1 step 1 until boardSize do
                    begin
                        positions[col] := i;
                        safe := true;
                        for j := 1 step 1 until col-1 do
                            begin
                                if (positions[j] = positions[col]) |
                                   (positions[j] - positions[col] = j - col) |
                                   (positions[j] - positions[col] = col - j) then
                                    safe := false
                            end;
                        if safe then
                            countSolutions(boardSize, col + 1)
                    end
            end
    end;

    for n := 1 step 1 until 10 do
        begin
            solutions := 0;
            countSolutions(n, 1);
            outinteger(1, n);
            outinteger(1, solutions);
            outstring(1, "\n")
        end
end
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

**Reviewed:** [best.alg](best.alg) from condition D (full report + repair rounds), sample 2, correct after one
repair. gpt-oss's other correct T3 program is in F (with the tool), sample 2.

**Verdict:** correct, a plain backtracking solution. It uses few of the ALGOL features the task invites
(Boolean arrays, bounds computed at run time), and the code is written the way one would in Pascal or C.

**How it got there.** The first answer was refused by MARST because of `for positions[col] := 1 step 1 until
boardSize do`. That is a subscripted variable used as the loop variable. The **Revised Report's grammar allows
it** (`for <variable> :=`, and a variable may be subscripted), but MARST, following the later Modified Report,
does not. The implementation notes didn't mention it. The model read the error, introduced a simple loop
variable `i`, assigned `positions[col] := i` inside the loop, and renamed the inner loop variable to `j`. That is
a minimal, correct repair.

**How it works.**
- `positions[c]` is the row of the queen in column `c`; columns are filled from left to right.
- `countSolutions(boardSize, col)` (lines 6–33) tries every row `i` for column `col`. It checks the earlier
  columns for the same row or a shared diagonal (lines 24–26), and recurses on `col + 1`. A full board increments
  the global `solutions`.
- `value boardSize, col` makes both parameters copies, which is right for a recursive procedure.

**What a reviewer would flag.**
1. **No early exit from the safety check** (lines 22–28). The `for j` loop keeps going after `safe := false`.
   That is correct but does needless work. ALGOL 60 has no `break`; a `go to` to a label after the loop would
   stop it.
2. **The result is a global side effect.** `solutions` is a global counter reset by the main loop. An `integer
   procedure` returning the count, as qwen4 wrote, would be cleaner and re-entrant.
3. **Fixed array size** `positions[1:10]`. It works for n ≤ 10 only. The task hints at arrays with computed
   bounds, as in the reference (`Boolean array col[1:n]` inside a block that is entered once per n).
4. **The `boardSize` parameter is passed through every call** although it never changes. Declaring the procedure
   inside a block where `n` is known would remove it.
5. **Redundant `begin … end`** around single statements (lines 13–15, 23–28): a style point.

**Compared with the reference:** the reference uses three Boolean arrays (column, two diagonals) with bounds
computed from `n`, for O(1) checks, and a procedure declared inside the per-n block. This program is the
straightforward O(n) check per placement with global state. It is correct and readable, but not idiomatic
ALGOL.

## History: every attempt

Steps: `tr` = rejected by MARST, `cc` = C compile error, `rt-err` = runtime error, `wrong` = wrong output, `ok` = correct, `none` = no program, `fake-ok` = right numbers but hard-coded; for tool calls `ran` = compiled and ran, output not (yet) correct. The quick review is about the final program.

| Attempt | Result | Steps | What the final program is | Main pitfalls |
|---|---|---|---|---|
| [A_notes-s01](attempts/A_notes-s01.md) | rejected by MARST | tr | 48 lines, 1 procedure; no recursive procedure | 27 MARST errors; the text does not start with `begin` (a `program` header, a title or prose before it) (`prog.alg:3: error: invalid start of program or precompiled procedure`); identifiers used without a declaration in scope (`prog.alg:47: error: identifier 'varcount' not declared (see line 9)`) |
| [A_notes-s02](attempts/A_notes-s02.md) | rejected by MARST | tr | 48 lines, 0 procedures; no recursive procedure | 19 MARST errors; syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:3: error: missing array identifier`); identifiers used without a declaration in scope (`prog.alg:47: error: identifier 'colUsed' not declared (see line 15)`) |
| [A_notes-s03](attempts/A_notes-s03.md) | rejected by MARST | tr | 41 lines, 2 procedures; recursive place | 53 MARST errors; syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:3: error: missing right parenthesis after formal parameter list`); characters MARST does not accept (e.g. `_` in names, `{ }`) (`prog.alg:5: error: invalid character '_'`) |
| [B_spec_noex-s01](attempts/B_spec_noex-s01.md) | rejected by MARST | tr | 47 lines, 1 procedure; recursive solve | 6 MARST errors; syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:3: error: missing semicolon after type declaration`); number syntax (exponent written `e`, or `.5` style constants) (`prog.alg:3: error: real constant '1.' incomplete`) |
| [B_spec_noex-s02](attempts/B_spec_noex-s02.md) | rejected by MARST | tr | 41 lines, 1 procedure; recursive place | 10 MARST errors; procedure heading: formal parameters, `value` part and specifications do not agree (`prog.alg:6: error: identifier 'c' missing from formal parameter list`); syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:3: error: missing semicolon after type declaration`) |
| [B_spec_noex-s03](attempts/B_spec_noex-s03.md) | rejected by MARST | tr | 45 lines, 2 procedures; recursive backtrack; Boolean arrays | 27 MARST errors; the text does not start with `begin` (a `program` header, a title or prose before it) (`prog.alg:31: error: invalid start of program or precompiled procedure`); syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:7: error: missing right parenthesis after formal parameter list`) |
| [C_spec_full-s01](attempts/C_spec_full-s01.md) | rejected by MARST | tr | 38 lines, 2 procedures; recursive solve | 20 MARST errors; identifiers used without a declaration in scope (`prog.alg:37: error: identifier 'row' not declared (see line 9)`); procedure heading: formal parameters, `value` part and specifications do not agree (`prog.alg:6: error: identifier 'isSafe' missing from formal parameter list`) |
| [C_spec_full-s02](attempts/C_spec_full-s02.md) | rejected by MARST | tr | 41 lines, 1 procedure; recursive countSolutions | 6 MARST errors; syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:17: error: missing ':=' after controlled variable identifier`); a subscripted variable as the `for` loop variable (the Revised Report allows it, MARST does not) (`prog.alg:17: error: subscripted controlled variable not allowed`) |
| [C_spec_full-s03](attempts/C_spec_full-s03.md) | rejected by MARST | tr | 50 lines, 2 procedures; no recursive procedure | 31 MARST errors; the text does not start with `begin` (a `program` header, a title or prose before it) (`prog.alg:14: error: invalid start of program or precompiled procedure`); syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:3: error: missing semicolon after array declaration`) |
| [D_feedback-s01](attempts/D_feedback-s01.md) | rejected by MARST | tr×4 | 48 lines, 2 procedures; recursive solve | 1 MARST error; syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:17: error: missing semicolon after procedure declaration`); text after an `end` is silently a comment up to the next `;`, `end` or `else` (the classic ALGOL 60 trap) |
| [D_feedback-s02](attempts/D_feedback-s02.md) | correct | tr → ok | 44 lines, 1 procedure; recursive countSolutions | none found by the automatic checks |
| [D_feedback-s03](attempts/D_feedback-s03.md) | wrong output | tr×3 → wrong | 63 lines, 3 procedures; recursive backtrack; array bounds computed at run time | text after an `end` is silently a comment up to the next `;`, `end` or `else` (the classic ALGOL 60 trap); printed 20 numbers, 12 of 20 right; first wrong: #2 is 0, expected 1; borrowed from other languages: Pascal `end.` |
| [E_agent_notes-s01](attempts/E_agent_notes-s01.md) | rejected by MARST | tr×4 → ran → tr×10 → final tr | 47 lines, 1 procedure; recursive backtrack | 33 MARST errors; the text does not start with `begin` (a `program` header, a title or prose before it) (`prog.alg:3: error: invalid start of program or precompiled procedure`); identifiers used without a declaration in scope (`prog.alg:46: error: identifier 'row' not declared (see line 9)`) |
| [E_agent_notes-s02](attempts/E_agent_notes-s02.md) | rejected by MARST | tr → ran → tr×13 → final tr | 56 lines, 3 procedures; no recursive procedure | 43 MARST errors; syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:3: error: missing semicolon after type declaration`); the text does not start with `begin` (a `program` header, a title or prose before it) (`prog.alg:35: error: invalid start of program or precompiled procedure`) |
| [F_agent_spec-s01](attempts/F_agent_spec-s01.md) | rejected by MARST | tr×7 → ran×3 → tr×5 → final tr | 67 lines, 2 procedures; recursive place | 24 MARST errors; identifiers used without a declaration in scope (`prog.alg:66: error: identifier 'attacked' not declared (see line 16)`); syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:2: error: invalid use of delimiter '/'`) |
| [F_agent_spec-s02](attempts/F_agent_spec-s02.md) | correct | tr×2 → ran → tr×4 → ok → final ok | 48 lines, 2 procedures; recursive backtrack | none found by the automatic checks |
