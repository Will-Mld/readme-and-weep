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
