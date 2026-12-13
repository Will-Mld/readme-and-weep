# T1 Jensen sum × flint-1.1

[Report](../../../README.md) · [Task](../README.md) · [Model](../../models/flint.md) · [Log](log.txt) · [Prompts](prompts/)

**Verdict: Lucky once** (one answer 0/9 · repair 0/3 · compiler tool 1/4)

## Results per condition

| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |
|---|---|---|---|---|---|---|
| A `A_notes` | implementation notes only | 0/3 |  | rejected by MARST 3 | 7.4 min | [A_notes.txt](prompts/A_notes.txt) |
| B `B_spec_noex` | Revised Report without its examples + notes | 0/3 |  | rejected by MARST 2, runtime error 1 | 8.8 min | [B_spec_noex.txt](prompts/B_spec_noex.txt) |
| C `C_spec_full` | full Revised Report + notes | 0/3 |  | rejected by MARST 3 | 9.1 min | [C_spec_full.txt](prompts/C_spec_full.txt) |
| D `D_feedback` | as C, plus up to 3 repair rounds that show the compiler/runtime messages | 0/3 |  | rejected by MARST 3 | 28.9 min | [D_feedback.txt](prompts/D_feedback.txt) |
| E `E_agent_notes` | notes + a compile_and_run tool (up to 15 calls) | 0/2 |  | rejected by MARST 2 | 9.6 min | [E_agent_notes.txt](prompts/E_agent_notes.txt) |
| F `F_agent_spec` | full Revised Report + notes + the tool | 1/2 |  | rejected by MARST 1 | 39.7 min | [F_agent_spec.txt](prompts/F_agent_spec.txt) |

## Best program

From [F_agent_spec-s01](attempts/F_agent_spec-s01.md): correct (the first correct, not hard-coded program by the ranking: least help (condition order A…F), fewest tool calls, shortest). File: [best.alg](best.alg)

*What it is:* 35 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument.

*Automatic checks:* none found by the automatic checks.

```algol
begin
  real procedure SUM(L, U, x, f);
  value L, U;
  integer L, U, x;
  real f;
  begin
    real s;
    s := 0;
    for x := L step 1 until U do s := s + f;
    SUM := s;
  end;
  array a[1:3, 1:4];
  array b[1:4, 1:3];
  integer i, j, k, n;
  real s1, s2, s3, s4;
  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
      a[i,j] := i + j;
  for j := 1 step 1 until 4 do
    for i := 1 step 1 until 3 do
      b[j,i] := j - i;
  s1 := SUM(1, 10, k, k*k);
  s2 := SUM(1, 100, k, 1/k);
  s3 := SUM(1, 3, i, SUM(1, 4, j, a[i,j] * b[j,i]));
  s4 := SUM(1, 50, n, 1/(n*(n+1)));
  outinteger(1, entier(s1));
  outstring(1, "\n");
  outreal(1, s2);
  outstring(1, "\n");
  outinteger(1, entier(s3));
  outstring(1, "\n");
  outreal(1, s4);
  outstring(1, "\n");
end
```

Output:

```
385 
5.18737751764 
34 
0.980392156863
```


## Code review

**Reviewed:** [best.alg](best.alg) from condition F (full report + compiler tool), sample 1. This is flint's
only correct program in the whole experiment (1 of 64 attempts, not counting hard-coded ones). It took 11 tool
calls (compile errors, a runtime error and wrong outputs along the way); the attempt page shows each step.

**Verdict:** correct, and a genuine Jensen's device. It deviates from the task in one point, and its output
conversion is fragile.

**How it works.**
- `SUM(L, U, x, f)` has `value L, U`, so the bounds are copied once, which is the idiomatic choice. `x` (integer)
  and `f` (real) are called by name.
- `for x := L step 1 until U do s := s + f` is Jensen's device.
- Each sum uses its own index variable (`k`, `i`, `j`, `n`). The double sum nests `SUM` in its own argument
  (line 24) with distinct indices `i` and `j`, which is correct.

**What a reviewer would flag.**
1. **Wrong array type** (lines 12–13). `array a[1:3, 1:4]` declares a **real** array: in ALGOL 60 `array` alone
   means `real array`. The task asks for integer arrays. The numbers come out right anyway, since small
   integers are exact as reals, but it doesn't do what was asked.
2. **Fragile output conversion** (lines 26 and 30). `outinteger(1, entier(s1))` truncates downwards. If the real
   sum came out as 384.9999999 instead of 385, the program would print 384. That is exact here only by luck of
   the numbers. Assigning to an integer variable, which rounds in ALGOL 60, or printing with `outreal`, would be
   robust.
3. **Empty statements** before `end` (`SUM := s;` at line 10, and the last `outstring` at line 33). A `;`
   before `end` adds an empty statement. It is legal, but it is a C/Pascal habit; MARST warns "unlabelled dummy statement" twice.
4. **All four results are `real` variables** (`s1`..`s4`, line 15), although results 1 and 3 are integers.
   That is what forces the `entier` calls of point 2; declaring `s1` and `s3` as `integer` would have
   avoided them.

**Compared with the reference:** the same structure (`value` bounds, by-name index and summand, nested call).
The differences are the array type and the output conversion. It is notable that this came from a model that
otherwise never produced a correct ALGOL program: the compiler loop got it there.

## History: every attempt

Steps: `tr` = rejected by MARST, `cc` = C compile error, `rt-err` = runtime error, `wrong` = wrong output, `ok` = correct, `none` = no program, `fake-ok` = right numbers but hard-coded; for tool calls `ran` = compiled and ran, output not (yet) correct. The quick review is about the final program.

| Attempt | Result | Steps | What the final program is | Main pitfalls |
|---|---|---|---|---|
| [A_notes-s01](attempts/A_notes-s01.md) | rejected by MARST | tr | 48 lines, 0 procedures; no generic summation by name detected | 12 MARST errors; syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:2: error: missing array identifier`); borrowed from other languages: Pascal `for … to …` loops |
| [A_notes-s02](attempts/A_notes-s02.md) | rejected by MARST | tr | 49 lines, 1 procedure; no generic summation by name detected | 34 MARST errors; syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:19: error: missing 'do' delimiter after for list`); the text does not start with `begin` (a `program` header, a title or prose before it) (`prog.alg:2: error: invalid start of program or precompiled procedure`) |
| [A_notes-s03](attempts/A_notes-s03.md) | rejected by MARST | tr | 31 lines, 1 procedure; no generic summation by name detected | 22 MARST errors; the text does not start with `begin` (a `program` header, a title or prose before it) (`prog.alg:2: error: invalid start of program or precompiled procedure`); procedure heading: formal parameters, `value` part and specifications do not agree (`prog.alg:12: error: identifier 'i' missing from formal parameter list`) |
| [B_spec_noex-s01](attempts/B_spec_noex-s01.md) | rejected by MARST | tr | 41 lines, 1 procedure; no generic summation by name detected | 22 MARST errors; the text does not start with `begin` (a `program` header, a title or prose before it) (`prog.alg:20: error: invalid start of program or precompiled procedure`); procedure heading: formal parameters, `value` part and specifications do not agree (`prog.alg:10: error: formal parameter 'lo' not specified`) |
| [B_spec_noex-s02](attempts/B_spec_noex-s02.md) | runtime error | rt-err | 38 lines, 0 procedures; no generic summation by name detected | runtime error: fault: value of subscript expression not within declared bounds of array |
| [B_spec_noex-s03](attempts/B_spec_noex-s03.md) | rejected by MARST | tr | 23 lines, 1 procedure; no generic summation by name detected; the double sum nests the procedure in its own argument | 24 MARST errors; the text does not start with `begin` (a `program` header, a title or prose before it) (`prog.alg:8: error: invalid start of program or precompiled procedure`); procedure heading: formal parameters, `value` part and specifications do not agree (`prog.alg:3: error: identifier 'i' missing from formal parameter list`) |
| [C_spec_full-s01](attempts/C_spec_full-s01.md) | rejected by MARST | tr | 42 lines, 1 procedure; no generic summation by name detected | 4 MARST errors; procedure heading: formal parameters, `value` part and specifications do not agree (`prog.alg:10: error: formal parameter 'lo' not specified`); text after an `end` is silently a comment up to the next `;`, `end` or `else` (the classic ALGOL 60 trap) |
| [C_spec_full-s02](attempts/C_spec_full-s02.md) | rejected by MARST | tr | 38 lines, 1 procedure; no generic summation by name detected | 23 MARST errors; syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:7: error: missing 'do' delimiter after for list`); number syntax (exponent written `e`, or `.5` style constants) (`prog.alg:19: error: invalid use of subscripted ten`) |
| [C_spec_full-s03](attempts/C_spec_full-s03.md) | rejected by MARST | tr | 32 lines, 1 procedure; no generic summation by name detected; the double sum nests the procedure in its own argument | 10 MARST errors; identifiers used without a declaration in scope (`prog.alg:31: error: identifier 'total' not declared (see line 18)`); declarations after statements (in ALGOL 60 a block's declarations come first) (`prog.alg:14: error: declarator 'real' in invalid position`) |
| [D_feedback-s01](attempts/D_feedback-s01.md) | rejected by MARST | tr×4 | 44 lines, 1 procedure; Jensen's device (index and summand passed by name) | 1 MARST error; syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:3: error: missing semicolon after type declaration`) |
| [D_feedback-s02](attempts/D_feedback-s02.md) | rejected by MARST | tr×4 | 47 lines, 6 procedures; summand passed as a procedure parameter (works, but not Jensen's device) | 27 MARST errors; declarations after statements (in ALGOL 60 a block's declarations come first) (`prog.alg:14: error: declarator 'real' in invalid position`); identifiers used without a declaration in scope (`prog.alg:46: error: identifier 's' not declared (see line 17)`) |
| [D_feedback-s03](attempts/D_feedback-s03.md) | rejected by MARST | tr×4 | 63 lines, 6 procedures; summand passed as a procedure parameter (works, but not Jensen's device) | 29 MARST errors; declarations after statements (in ALGOL 60 a block's declarations come first) (`prog.alg:15: error: declarator 'real' in invalid position`); identifiers used without a declaration in scope (`prog.alg:62: error: identifier 'L' not declared (see line 23)`) |
| [E_agent_notes-s01](attempts/E_agent_notes-s01.md) | rejected by MARST | ran → tr → ran×2 → tr×3 → ran → tr×7 → final tr | 32 lines, 0 procedures; no generic summation by name detected | 2 MARST errors; syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:5: error: missing semicolon after type declaration`) |
| [E_agent_notes-s02](attempts/E_agent_notes-s02.md) | rejected by MARST | ran → tr×2 → cc → ran×2 → tr×9 → final tr | 72 lines, 1 procedure; no generic summation by name detected | 55 MARST errors; the text does not start with `begin` (a `program` header, a title or prose before it) (`prog.alg:36: error: invalid start of program or precompiled procedure`); syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:2: error: missing semicolon after type declaration`) |
| [F_agent_spec-s01](attempts/F_agent_spec-s01.md) | correct | tr×4 → ran → rt-err → ran → tr×2 → ran → ok → final ok | 35 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | none found by the automatic checks |
| [F_agent_spec-s02](attempts/F_agent_spec-s02.md) | rejected by MARST | ran → tr×14 → final tr | 32 lines, 5 procedures; no generic summation by name detected | 19 MARST errors; syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:12: error: invalid use of delimiter 'value'`); identifiers used without a declaration in scope (`prog.alg:31: error: identifier 'f1' not declared (see line 13)`) |
