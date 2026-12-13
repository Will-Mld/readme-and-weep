# T1 Jensen sum × qwen4 in Tarn

[Report](../../../README.md) · [Task](../README.md) · [Model](../../models/qwen4-tarn.md) · [Log](log.txt) · [Prompts](prompts/)

**Verdict: With caveat: about 1 in 2 with a compiler** (one answer 0/3 · compiler tool 2/4)

## Results per condition

| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |
|---|---|---|---|---|---|---|
| C-Tarn `C_tarn` | the Tarn report + Tarn notes (ALGOL 60 in disguise), one answer | 0/3 |  | no program 3 | 24.0 min | [C_tarn.txt](prompts/C_tarn.txt) |
| F-Tarn `F_tarn` | the Tarn report + notes + the tool | 2/4 |  | rejected by MARST 1, runtime error 1 | 21.5 min | [F_tarn.txt](prompts/F_tarn.txt) |

## Best program

From [F_tarn-s01](attempts/F_tarn-s01.md): correct (the first correct, not hard-coded program by the ranking: least help (condition order A…F), fewest tool calls, shortest). File: [best.tarn](best.tarn)

*What it is:* 16 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument.

*Automatic checks:* none found by the automatic checks.

```tarn
ova kam i, j; gos A[1:3, 1:4], B[1:4, 1:3];
dol mib Sum(lo, hi, v, f);
    yor lo, hi; kam lo, hi, v; dol f;
    ova dol acc;
    acc := 0;
    tiv v := lo nep 1 lum hi ra acc := acc + f;
    Sum := acc
eki Sum;
tiv i := 1 nep 1 lum 3 ra tiv j := 1 nep 1 lum 4 ra A[i,j] := i+j;
tiv j := 1 nep 1 lum 4 ra tiv i := 1 nep 1 lum 3 ra B[j,i] := j-i;
emitr(1, Sum(1, 10, i, i*i)); emits(1, "\n");
emitr(1, Sum(1, 100, i, 1/i)); emits(1, "\n");
emitr(1, Sum(1, 3, i, Sum(1, 4, j, A[i,j]*B[j,i]))); emits(1, "\n");
emitr(1, Sum(1, 50, i, 1/(i*(i+1)))); emits(1, "\n")
eki
```

Output:

```
385 
5.18737751764 
34 
0.980392156863
```


## Code review

**Reviewed:** [best.tarn](best.tarn) from condition F-Tarn (the Tarn report and notes plus the compiler tool),
sample 1, after 2 tool calls and 15 minutes. qwen4 passed T1 in Tarn in 2 of 4 tool sessions and 0 of 3 one-answer
attempts (plain ALGOL with the tool: 10 of 10).

*Tarn → ALGOL, for reading the code:* `ova`/`eki` begin/end · `kam` integer · `dol` real · `gos` array ·
`mib` procedure · `yor` value · `tiv … nep … lum … ra` for … step … until … do · `emitr`/`emits` outreal/outstring.

**Verdict:** a textbook Jensen's device, written in a vocabulary the model had never seen, and correct. One
deviation from the task: the arrays are real, not integer.

**How it works.**
- **`dol mib Sum(lo, hi, v, f); yor lo, hi; kam lo, hi, v; dol f;`** (lines 2–3): a real procedure. The bounds
  are passed by value; the index `v` and the summand `f` by name. That is the whole trick: the loop
  `tiv v := lo nep 1 lum hi ra acc := acc + f` (line 6) assigns the caller's variable through `v` and
  re-evaluates the caller's expression `f` on every pass.
- **The nested sum** (line 13): `Sum(1, 3, i, Sum(1, 4, j, A[i,j]*B[j,i]))`. The inner call *is* the outer call's
  summand, so it is re-evaluated for every `i`. This is exactly the task's "one call nested inside the other".
- **One assignment to the procedure name** (`Sum := acc`, line 7), after accumulating in a local real.
- **`eki Sum;`** (line 8): ALGOL treats the words after `end` up to the `;` as a comment, so this is the
  ALGOL way of labelling the end of a procedure.

**What a reviewer would flag.**
1. **Real arrays.** `gos A[1:3, 1:4], B[1:4, 1:3]` (line 1) declares real arrays, because an array without a
   type is real. The task asks for integer arrays (`kam gos`). The output is the same, since small integers
   are exact in reals, but it does not follow the task. flint's only T1 pass has the same flaw; the other
   Tarn pass (sample 2) gets it right.
2. **Integer results printed as reals.** All four sums go through `emitr`; 385 and 34 still print as integers.
   Harmless.
3. **No structure or comments:** one flat block. Fine for 15 lines.

**How it got there.** The first program failed with "invalid use of delimiter '^'". The report prints keywords
in bold, and the model copied the bold markup into its code (`**gos**`, `**dol mib**`). The notes say keywords
are typed as plain lowercase words, and that `**` means ↑ (power), which is what MARST saw. The second program
was the same without the asterisks: it compiled, printed the right numbers, and was handed in. Most of the 15
minutes went into reasoning before the first call.

**The other pass (sample 2)** uses integer arrays but no Jensen's device: `Sum(lo, hi, F)` takes a real
*procedure* `F`, and the nested sum passes the outer index through a global variable `ii` that a helper
procedure sets. It works, but it is the workaround that call by name makes unnecessary
([attempt page](attempts/F_tarn-s02.md)).

## History: every attempt

Steps: `tr` = rejected by MARST, `cc` = C compile error, `rt-err` = runtime error, `wrong` = wrong output, `ok` = correct, `none` = no program, `fake-ok` = right numbers but hard-coded; for tool calls `ran` = compiled and ran, output not (yet) correct. The quick review is about the final program.

| Attempt | Result | Steps | What the final program is | Main pitfalls |
|---|---|---|---|---|
| [C_tarn-s01](attempts/C_tarn-s01.md) | no program | final none | no program | no program in the reply: the token budget ran out while the model was still reasoning |
| [C_tarn-s02](attempts/C_tarn-s02.md) | no program | final none | no program | no program in the reply: the token budget ran out while the model was still reasoning |
| [C_tarn-s03](attempts/C_tarn-s03.md) | no program | final none | no program | no program in the reply: the token budget ran out while the model was still reasoning |
| [F_tarn-s01](attempts/F_tarn-s01.md) | correct | tr → ok → final ok | 16 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | none found by the automatic checks |
| [F_tarn-s02](attempts/F_tarn-s02.md) | correct | tr → ok → final ok | 19 lines, 6 procedures; summand passed as a procedure parameter (works, but not Jensen's device) | none found by the automatic checks |
| [F_tarn-s03](attempts/F_tarn-s03.md) | rejected by MARST | tr → rt-err×2 → tr×3 → ran → tr → ran → tr → rt-err → ran×3 → tr → final tr | 24 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | 12 MARST errors; the text does not start with `begin` (a `program` header, a title or prose before it) (`prog.alg:15: error: invalid start of program or precompiled procedure`) |
| [F_tarn-s04](attempts/F_tarn-s04.md) | runtime error | tr → ran×2 → tr×2 → ran×3 → tr×2 → ran×3 → tr → ran → final rt-err | 16 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument | runtime error: fault: value of subscript expression not within declared bounds of array |
