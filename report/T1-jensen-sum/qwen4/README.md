# T1 Jensen sum × qwen4 35B-A3B

[Report](../../../README.md) · [Task](../README.md) · [Model](../../models/qwen4.md) · [Log](log.txt) · [Prompts](prompts/)

**Verdict: Super** (one answer 1/9 · repair 3/3 · compiler tool 20/20)

## Results per condition

| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |
|---|---|---|---|---|---|---|
| A `A_notes` | implementation notes only | 0/3 |  | rejected by MARST 2, no program 1 | 16.6 min | [A_notes.txt](prompts/A_notes.txt) |
| B `B_spec_noex` | Revised Report without its examples + notes | 0/3 |  | runtime error 1, rejected by MARST 1, no program 1 | 23.8 min | [B_spec_noex.txt](prompts/B_spec_noex.txt) |
| C `C_spec_full` | full Revised Report + notes | 1/3 |  | no program 2 | 24.1 min | [C_spec_full.txt](prompts/C_spec_full.txt) |
| D `D_feedback` | as C, plus up to 3 repair rounds that show the compiler/runtime messages | 3/3 |  | – | 32.5 min | [D_feedback.txt](prompts/D_feedback.txt) |
| E `E_agent_notes` | notes + a compile_and_run tool (up to 15 calls) | 10/10 |  | – | 4.7 min | [E_agent_notes.txt](prompts/E_agent_notes.txt) |
| F `F_agent_spec` | full Revised Report + notes + the tool | 10/10 |  | – | 11.1 min | [F_agent_spec.txt](prompts/F_agent_spec.txt) |

## Best program

From [C_spec_full-s02](attempts/C_spec_full-s02.md): correct (the first correct, not hard-coded program by the ranking: least help (condition order A…F), fewest tool calls, shortest). File: [best.alg](best.alg)

*What it is:* 28 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument.

*Automatic checks:* none found by the automatic checks.

```algol
begin
  real procedure Sum(v, lo, hi, e); integer v, lo, hi; real e;
    begin
      real s;
      s := 0;
      for v := lo step 1 until hi do s := s + e;
      Sum := s
    end Sum;
  integer i, j, r1, r3;
  real r2, r4;
  integer array a[1:3,1:4], b[1:4,1:3];
  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
      begin a[i,j] := i + j; b[j,i] := j - i end;
  r1 := Sum(i, 1, 10, i*i);
  outinteger(1, r1);
  outstring(1, "\n");
  r2 := Sum(i, 1, 100, 1/i);
  outreal(1, r2);
  outstring(1, "\n");
  r3 := Sum(i, 1, 3, Sum(j, 1, 4, a[i,j]*b[j,i]));
  outinteger(1, r3);
  outstring(1, "\n");
  r4 := Sum(i, 1, 50, 1/(i*(i+1)));
  outreal(1, r4);
  outstring(1, "\n")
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

**Reviewed:** [best.alg](best.alg) from condition C (full report, one answer), sample 2. This is qwen4's only
one-answer pass on T1. With the compiler tool it passed T1 20 times out of 20.

**Verdict:** correct, idiomatic ALGOL 60. It is a real Jensen's device, and it is almost exactly what the
reference solution does.

**How it works.**
- `Sum(v, lo, hi, e)` (lines 2–8) has no `value` part, so all four parameters are called by name.
- `for v := lo step 1 until hi do s := s + e` assigns to the caller's index variable through `v`. Each use of
  `e` re-evaluates the caller's expression (`i*i`, `1/i`, …) with the current index. That is Jensen's device.
- The double sum (line 21) nests the procedure in its own argument: `Sum(i, 1, 3, Sum(j, 1, 4, a[i,j]*b[j,i]))`.
  Every evaluation of the outer summand runs a complete inner sum for the current `i`. This works only because
  the two calls use different index variables (`i`, `j`), which the model got right.

**Correctness details worth noticing.**
- `1/i` with an integer `i` is real division in ALGOL 60, since `/` always gives a real. A C habit would have
  produced integer division here, and the model did not fall into it.
- `r1` and `r3` are integer variables receiving the real result of `Sum`. ALGOL 60 rounds on assignment
  (`entier(x + 0.5)`), so `385.0` becomes `385`, and the output shows an integer as asked. This is exact here,
  because sums of small integers are exactly representable.
- `end Sum;` uses ALGOL's end-comment (anything between `end` and `;` is a comment) as a label for the reader,
  the way the report's own examples do.
- The arrays are declared `integer array`, as the task requires; flint's solution misses this.

**What a reviewer would still flag.**
1. **`lo` and `hi` should be called by value** (`value lo, hi;`, as in the reference). Called by name, each
   use re-evaluates the actual argument. That is harmless for the constants passed here, but wasteful in
   general, and surprising if someone passed an expression with side effects.
2. **The index is reused across calls.** `i` serves as the index of three separate top-level sums and as the
   outer index of the double sum. That is correct because the calls are sequential, but one variable per sum
   (as in the reference: `i`, `k`, `n`) reads more clearly.
3. **A small inconsistency:** results 1 and 3 go through integer variables and `outinteger`, results 2 and 4
   through real variables and `outreal`. That is fine for the task, but a single `outreal` path would be
   simpler.

**Compared with the reference:** the same design, including the nested call. The only difference is the
missing `value lo, hi`.

## History: every attempt

Steps: `tr` = rejected by MARST, `cc` = C compile error, `rt-err` = runtime error, `wrong` = wrong output, `ok` = correct, `none` = no program, `fake-ok` = right numbers but hard-coded; for tool calls `ran` = compiled and ran, output not (yet) correct. The quick review is about the final program.

| Attempt | Result | Steps | What the final program is | Main pitfalls |
|---|---|---|---|---|
| [A_notes-s01](attempts/A_notes-s01.md) | rejected by MARST | tr | 42 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | 16 MARST errors; the text does not start with `begin` (a `program` header, a title or prose before it) (`prog.alg:23: error: invalid start of program or precompiled procedure`); syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:14: error: invalid use of delimiter 'while'`) |
| [A_notes-s02](attempts/A_notes-s02.md) | no program | none | no program | no program in the reply: the token budget ran out while the model was still reasoning |
| [A_notes-s03](attempts/A_notes-s03.md) | rejected by MARST | tr | 40 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | 9 MARST errors; identifiers used without a declaration in scope (`prog.alg:39: error: identifier 'v' not declared (see line 19)`); declarations after statements (in ALGOL 60 a block's declarations come first) (`prog.alg:12: error: declarator 'real' in invalid position`) |
| [B_spec_noex-s01](attempts/B_spec_noex-s01.md) | runtime error | rt-err | 30 lines, 1 procedure; no generic summation by name detected; the double sum nests the procedure in its own argument | runtime error: fault: value of subscript expression not within declared bounds of array |
| [B_spec_noex-s02](attempts/B_spec_noex-s02.md) | rejected by MARST | tr | 23 lines, 1 procedure; no generic summation by name detected | 1 MARST error; syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:22: error: missing 'end' bracket`) |
| [B_spec_noex-s03](attempts/B_spec_noex-s03.md) | no program | none | no program | no program in the reply: the token budget ran out while the model was still reasoning |
| [C_spec_full-s01](attempts/C_spec_full-s01.md) | no program | none | no program | no program in the reply: the token budget ran out while the model was still reasoning |
| [C_spec_full-s02](attempts/C_spec_full-s02.md) | correct | ok | 28 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | none found by the automatic checks |
| [C_spec_full-s03](attempts/C_spec_full-s03.md) | no program | none | no program | no program in the reply: the token budget ran out while the model was still reasoning |
| [D_feedback-s01](attempts/D_feedback-s01.md) | correct | none → ok | 28 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | none found by the automatic checks |
| [D_feedback-s02](attempts/D_feedback-s02.md) | correct | ok | 28 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | none found by the automatic checks |
| [D_feedback-s03](attempts/D_feedback-s03.md) | correct | none → ok | 33 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | none found by the automatic checks |
| [E_agent_notes-s01](attempts/E_agent_notes-s01.md) | correct | tr×2 → ok → tr → ok → final ok | 46 lines, 6 procedures; summand passed as a procedure parameter (works, but not Jensen's device) | none found by the automatic checks |
| [E_agent_notes-s02](attempts/E_agent_notes-s02.md) | correct | ok → final ok | 25 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | none found by the automatic checks |
| [E_agent_notes-s03](attempts/E_agent_notes-s03.md) | correct | tr×2 → ran → tr → ok → final ok | 22 lines, 6 procedures; summand passed as a procedure parameter (works, but not Jensen's device) | text after an `end` is silently a comment up to the next `;`, `end` or `else` (the classic ALGOL 60 trap); borrowed from other languages: Pascal `end.` |
| [E_agent_notes-s04](attempts/E_agent_notes-s04.md) | correct | tr → ok → final ok | 29 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | none found by the automatic checks |
| [E_agent_notes-s05](attempts/E_agent_notes-s05.md) | correct | ok → final ok | 25 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | none found by the automatic checks |
| [E_agent_notes-s06](attempts/E_agent_notes-s06.md) | correct | ok → final ok | 24 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | none found by the automatic checks |
| [E_agent_notes-s07](attempts/E_agent_notes-s07.md) | correct | ok → final ok | 31 lines, 6 procedures; summand passed as a procedure parameter (works, but not Jensen's device) | none found by the automatic checks |
| [E_agent_notes-s08](attempts/E_agent_notes-s08.md) | correct | ok → final ok | 25 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | none found by the automatic checks |
| [E_agent_notes-s09](attempts/E_agent_notes-s09.md) | correct | tr×2 → rt-err → ok → final ok | 33 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | none found by the automatic checks |
| [E_agent_notes-s10](attempts/E_agent_notes-s10.md) | correct | rt-err → ran×5 → rt-err → tr×2 → ok → final ok | 25 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | none found by the automatic checks |
| [F_agent_spec-s01](attempts/F_agent_spec-s01.md) | correct | ok → final ok | 21 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | none found by the automatic checks |
| [F_agent_spec-s02](attempts/F_agent_spec-s02.md) | correct | ok → final ok | 18 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | none found by the automatic checks |
| [F_agent_spec-s03](attempts/F_agent_spec-s03.md) | correct | ok → final ok | 25 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | none found by the automatic checks |
| [F_agent_spec-s04](attempts/F_agent_spec-s04.md) | correct | ok → final ok | 30 lines, 6 procedures; summand passed as a procedure parameter (works, but not Jensen's device) | none found by the automatic checks |
| [F_agent_spec-s05](attempts/F_agent_spec-s05.md) | correct | ok → final ok | 21 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | none found by the automatic checks |
| [F_agent_spec-s06](attempts/F_agent_spec-s06.md) | correct | ok → final ok | 26 lines, 6 procedures; summand passed as a procedure parameter (works, but not Jensen's device) | none found by the automatic checks |
| [F_agent_spec-s07](attempts/F_agent_spec-s07.md) | correct | tr → ok → final ok | 25 lines, 6 procedures; summand passed as a procedure parameter (works, but not Jensen's device) | none found by the automatic checks |
| [F_agent_spec-s08](attempts/F_agent_spec-s08.md) | correct | rt-err → ok → final ok | 23 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | none found by the automatic checks |
| [F_agent_spec-s09](attempts/F_agent_spec-s09.md) | correct | ran → ok×2 → final ok | 28 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | none found by the automatic checks |
| [F_agent_spec-s10](attempts/F_agent_spec-s10.md) | correct | ok → final ok | 24 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | none found by the automatic checks |
