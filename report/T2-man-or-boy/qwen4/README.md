# T2 Man or boy × qwen4 35B-A3B

[Report](../../../README.md) · [Task](../README.md) · [Model](../../models/qwen4.md) · [Log](log.txt) · [Prompts](prompts/)

**Verdict: With caveat: about 1 in 3 with a compiler** (one answer 0/9 · repair 0/3 · compiler tool 7/20)

## Results per condition

| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |
|---|---|---|---|---|---|---|
| A `A_notes` | implementation notes only | 0/3 |  | no program 3 | 22.1 min | [A_notes.txt](prompts/A_notes.txt) |
| B `B_spec_noex` | Revised Report without its examples + notes | 0/3 |  | no program 3 | 22.5 min | [B_spec_noex.txt](prompts/B_spec_noex.txt) |
| C `C_spec_full` | full Revised Report + notes | 0/3 |  | no program 3 | 22.7 min | [C_spec_full.txt](prompts/C_spec_full.txt) |
| D `D_feedback` | as C, plus up to 3 repair rounds that show the compiler/runtime messages | 0/3 |  | no program 2, rejected by MARST 1 | 88.3 min | [D_feedback.txt](prompts/D_feedback.txt) |
| E `E_agent_notes` | notes + a compile_and_run tool (up to 15 calls) | 3/10 |  | wrong output 4, rejected by MARST 2, no program 1 | 39.7 min | [E_agent_notes.txt](prompts/E_agent_notes.txt) |
| F `F_agent_spec` | full Revised Report + notes + the tool | 4/10 |  | wrong output 2, rejected by MARST 2, runtime error 2 | 39.2 min | [F_agent_spec.txt](prompts/F_agent_spec.txt) |

## Best program

From [E_agent_notes-s08](attempts/E_agent_notes-s08.md): correct (the first correct, not hard-coded program by the ranking: least help (condition order A…F), fewest tool calls, shortest). File: [best.alg](best.alg)

*What it is:* 20 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name.

*Automatic checks:* none found by the automatic checks.

```algol
begin
  integer procedure A(k, x1, x2, x3, x4, x5);
  value k;
  integer k, x1, x2, x3, x4, x5;
  begin
    integer procedure B;
    begin
      k := k - 1;
      B := A(k, B, x1, x2, x3, x4)
    end;
    A := if k <= 0 then x4 + x5 else B
  end;
  integer i;
  for i := 0 step 1 until 10 do
  begin
    outinteger(1, A(i, 2, -3, 1, -1, 4));
    outstring(1, "\n")
  end
end
```

Output:

```
3 
0 
-2 
-1 
1 
1 
2 
1 
-8 
-31 
-75
```


## Code review

**Reviewed:** [best.alg](best.alg) from condition E (notes + compiler tool, no report), sample 8, after 10 tool
calls. qwen4 solved man or boy in 7 of 20 tool sessions and never in one answer.

**Verdict:** correct and textbook. This is Knuth's man-or-boy structure, written as cleanly as the reference,
with one deliberate simplification that is equivalent.

**How it works.**
- `integer procedure A(k, x1, x2, x3, x4, x5); value k; integer k, x1, x2, x3, x4, x5;` (lines 2–4). `k` is
  called by value, so each activation has its own copy, as the task demands. `x1..x5` are integers called by
  name, so each use re-evaluates the caller's expression. The Modified Report requires every parameter to be
  specified, and the specification is there.
- The local `integer procedure B` (lines 6–10) is declared inside A's body. By ALGOL's static scoping, every
  activation of A gets its own B, bound to that activation's `k` and `x1..x4`.
- `B := A(k, B, x1, x2, x3, x4)` passes **B itself** as an actual parameter to the by-name formal `x1`. A
  parameterless function designator is an expression, so whenever the new activation uses `x1`, this B runs
  again and decrements *this* activation's `k`. That aliasing is the whole point of the test.
- `A := if k <= 0 then x4 + x5 else B` (line 11).

**The simplification, and why it is equivalent.**
- Knuth, and the reference, write `B := A := A(k, B, …)` and `if k <= 0 then A := x4 + x5 else B`. B sets the
  result of its own A activation, which is the task's point (c).
- Here B sets only its own result, and A takes it with `else B`. The two can differ only if some *other* call of
  this activation's B, coming through a parameter deeper in the recursion, assigned A's result later.
- But every such call happens inside the call that A itself makes to B, and finishes before it. So the last
  assignment to A's result is always the value of A's own call of B, which is what this version returns.
- This is the form most modern translations use. A strict reading of the task's point (c) would ask for the
  `B := A := …` double assignment, the "assignment to an enclosing procedure's result" feature that T2 was meant
  to exercise. This program avoids it.

**What a reviewer would flag.**
1. **Point (c) of the task is implemented by equivalence, not literally** (see above). Worth a comment in the
   code.
2. **No `end A` / `end B` comments.** These are cosmetic, but they help with nested procedure bodies, as the
   reference shows.
3. **Nothing else.** The loop variable `i` is separate from `k`, output is one number per line, and there are no
   warnings.

**How it got there** (attempt page): the first full program was rejected ("missing semicolon after procedure
declaration"). Most of the later calls were small probe programs about how to declare a procedure inside
another one, and where a procedure's name may be assigned. Six of them were rejected (e.g. "invalid assignment
to procedure identifier 'B' outside procedure declaration body"). The final program was never run before it
was submitted, and it was right first time.

**Other notable T2 programs in this cell:**
- [E sample 3](attempts/E_agent_notes-s03.md) is also correct, but it **does not use call by name at all**.
  After six failed attempts in Knuth's form, which kept a stray label `B:` that hid the procedure `B`, it
  simulates the delayed arguments with arrays, one row per activation, and an explicit stack. It is a
  defunctionalised man or boy: correct, but it works around the language.
- The failures mostly have the right structure and wrong semantics:
  - `k` not called by value;
  - a wrong number of arguments;
  - or the end-comment trap.

## History: every attempt

Steps: `tr` = rejected by MARST, `cc` = C compile error, `rt-err` = runtime error, `wrong` = wrong output, `ok` = correct, `none` = no program, `fake-ok` = right numbers but hard-coded; for tool calls `ran` = compiled and ran, output not (yet) correct. The quick review is about the final program.

| Attempt | Result | Steps | What the final program is | Main pitfalls |
|---|---|---|---|---|
| [A_notes-s01](attempts/A_notes-s01.md) | no program | none | no program | no program in the reply: the token budget ran out while the model was still reasoning |
| [A_notes-s02](attempts/A_notes-s02.md) | no program | none | no program | no program in the reply: the token budget ran out while the model was still reasoning |
| [A_notes-s03](attempts/A_notes-s03.md) | no program | none | no program | no program in the reply: the token budget ran out while the model was still reasoning |
| [B_spec_noex-s01](attempts/B_spec_noex-s01.md) | no program | none | no program | no program in the reply: the token budget ran out while the model was still reasoning |
| [B_spec_noex-s02](attempts/B_spec_noex-s02.md) | no program | none | no program | no program in the reply: the token budget ran out while the model was still reasoning |
| [B_spec_noex-s03](attempts/B_spec_noex-s03.md) | no program | none | no program | no program in the reply: the token budget ran out while the model was still reasoning |
| [C_spec_full-s01](attempts/C_spec_full-s01.md) | no program | none | no program | no program in the reply: the token budget ran out while the model was still reasoning |
| [C_spec_full-s02](attempts/C_spec_full-s02.md) | no program | none | no program | no program in the reply: the token budget ran out while the model was still reasoning |
| [C_spec_full-s03](attempts/C_spec_full-s03.md) | no program | none | no program | no program in the reply: the token budget ran out while the model was still reasoning |
| [D_feedback-s01](attempts/D_feedback-s01.md) | no program | none×4 | no program | no program in the reply: the token budget ran out while the model was still reasoning |
| [D_feedback-s02](attempts/D_feedback-s02.md) | rejected by MARST | none×3 → tr | 19 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | 1 MARST error; procedure heading: formal parameters, `value` part and specifications do not agree (`prog.alg:5: error: missing formal parameter identifier`) |
| [D_feedback-s03](attempts/D_feedback-s03.md) | no program | none×4 | no program | no program in the reply: the token budget ran out while the model was still reasoning |
| [E_agent_notes-s01](attempts/E_agent_notes-s01.md) | wrong output | tr → ran → final wrong | 47 lines, 1 procedure; simulates the delayed arguments with arrays (works around call by name) | printed 11 numbers, 4 of 11 right; first wrong: #5 is 3, expected 1 |
| [E_agent_notes-s02](attempts/E_agent_notes-s02.md) | rejected by MARST | tr×5 → ran → tr → ran → tr×2 → ran → tr → ran → tr → ran → final tr | 19 lines, 2 procedures; Knuth's structure: A with a local B, but k is not called by value; x1..x5 called by name | 1 MARST error; a procedure called with the wrong number of arguments (`prog.alg:10: error: number of parameters in function designator or procedure statement conflicts with declarat`) |
| [E_agent_notes-s03](attempts/E_agent_notes-s03.md) | correct | tr×8 → ran → ok → final ok | 29 lines, 3 procedures; simulates the delayed arguments with arrays (works around call by name) | none found by the automatic checks |
| [E_agent_notes-s04](attempts/E_agent_notes-s04.md) | no program | tr×6 → ran → tr → ran → tr×6 → final none | no program | no program in the reply: no code block |
| [E_agent_notes-s05](attempts/E_agent_notes-s05.md) | correct | ran×3 → tr → ran×2 → rt-err → ok → tr → ran → ok → final ok | 23 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |
| [E_agent_notes-s06](attempts/E_agent_notes-s06.md) | rejected by MARST | tr×2 → ran → final tr | 17 lines, 2 procedures; not Knuth's structure | 6 MARST errors; identifiers used without a declaration in scope (`prog.alg:16: error: identifier 'k' not declared (see line 12)`); procedure heading: formal parameters, `value` part and specifications do not agree (`prog.alg:5: error: identifier 'B' missing from formal parameter list`) |
| [E_agent_notes-s07](attempts/E_agent_notes-s07.md) | wrong output | tr×4 → ran×3 → final wrong | 46 lines, 1 procedure; simulates the delayed arguments with arrays (works around call by name) | printed 11 numbers, 6 of 11 right; first wrong: #7 is 5, expected 2 |
| [E_agent_notes-s08](attempts/E_agent_notes-s08.md) | correct | tr×2 → ran×2 → tr×6 → final ok | 20 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |
| [E_agent_notes-s09](attempts/E_agent_notes-s09.md) | wrong output | tr×4 → ran → tr → ran → tr×2 → ran×3 → final wrong | 24 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | text after an `end` is silently a comment up to the next `;`, `end` or `else` (the classic ALGOL 60 trap); printed 11 numbers, 2 of 11 right; first wrong: #3 is 0, expected -2; borrowed from other languages: Pascal `end.` |
| [E_agent_notes-s10](attempts/E_agent_notes-s10.md) | wrong output | tr → ran×2 → final wrong | 22 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | printed 11 numbers, 4 of 11 right; first wrong: #5 is 2, expected 1 |
| [F_agent_spec-s01](attempts/F_agent_spec-s01.md) | wrong output | tr → timeout → ran → tr → final wrong | 13 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | printed 11 numbers, 4 of 11 right; first wrong: #5 is 2, expected 1 |
| [F_agent_spec-s02](attempts/F_agent_spec-s02.md) | correct | tr×3 → ran → ok → final ok | 13 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |
| [F_agent_spec-s03](attempts/F_agent_spec-s03.md) | correct | ok → ran×2 → tr → ran → rt-err → ok×2 → final ok | 18 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |
| [F_agent_spec-s04](attempts/F_agent_spec-s04.md) | rejected by MARST | tr×8 → ran → tr → ran → tr×2 → ran → tr → final tr | 10 lines, 1 procedure; not Knuth's structure | 1 MARST error; a procedure called with the wrong number of arguments (`prog.alg:5: error: number of parameters in function designator or procedure statement conflicts with declarati`) |
| [F_agent_spec-s05](attempts/F_agent_spec-s05.md) | wrong output | tr×6 → ran×3 → tr×2 → final wrong | 20 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | printed 11 numbers, 2 of 11 right; first wrong: #3 is 0, expected -2 |
| [F_agent_spec-s06](attempts/F_agent_spec-s06.md) | runtime error | ran → rt-err×3 → ran → rt-err → tr → rt-err → ran×3 → rt-err → ran×3 → final rt-err | 17 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | runtime error: crashed without a message (typically a stack overflow from runaway recursion) |
| [F_agent_spec-s07](attempts/F_agent_spec-s07.md) | correct | tr → rt-err → ran → rt-err×5 → ok → tr → rt-err×3 → final ok | 13 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |
| [F_agent_spec-s08](attempts/F_agent_spec-s08.md) | runtime error | tr → rt-err×2 → ran×3 → rt-err×7 → ran×2 → final rt-err | 19 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | runtime error: crashed without a message (typically a stack overflow from runaway recursion) |
| [F_agent_spec-s09](attempts/F_agent_spec-s09.md) | correct | tr → ok → final ok | 17 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |
| [F_agent_spec-s10](attempts/F_agent_spec-s10.md) | rejected by MARST | tr×4 → ran → tr×10 → final tr | 12 lines, 2 procedures; not Knuth's structure | 1 MARST error; type or kind mismatch between actual and formal parameter, or in an assignment (`prog.alg:4: error: procedure identifier 'G' that is not in itself a complete expression and passed as actual p`) |
