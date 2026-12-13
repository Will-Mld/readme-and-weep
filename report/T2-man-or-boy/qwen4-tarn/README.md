# T2 Man or boy × qwen4 in Tarn

[Report](../../../README.md) · [Task](../README.md) · [Model](../../models/qwen4-tarn.md) · [Log](log.txt) · [Prompts](prompts/)

**Verdict: Lucky once** (one answer 0/3 · compiler tool 1/4)

## Results per condition

| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |
|---|---|---|---|---|---|---|
| C-Tarn `C_tarn` | the Tarn report + Tarn notes (ALGOL 60 in disguise), one answer | 0/3 |  | no program 3 | 22.8 min | [C_tarn.txt](prompts/C_tarn.txt) |
| F-Tarn `F_tarn` | the Tarn report + notes + the tool | 1/4 |  | rejected by MARST 3 | 51.5 min | [F_tarn.txt](prompts/F_tarn.txt) |

## Best program

From [F_tarn-s04](attempts/F_tarn-s04.md): correct (the first correct, not hard-coded program by the ranking: least help (condition order A…F), fewest tool calls, shortest). File: [best.tarn](best.tarn)

*What it is:* 12 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name.

*Automatic checks:* none found by the automatic checks.

```tarn
ova kam kk;
kam mib A(k,x1,x2,x3,x4,x5);
yor k;
kam k,x1,x2,x3,x4,x5;
ova kam mib B;
    ova k:=k-1; B:=A(k,B,x1,x2,x3,x4)
eki;
zu k<=0 ba A:=x4+x5 ko A:=B
eki;
tiv kk:=0 nep 1 lum 10 ra ova emitn(1,A(kk,2,-3,1,-1,4)); emits(1,"\n") eki
eki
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

**Reviewed:** [best.tarn](best.tarn) from condition F-Tarn (the Tarn report and notes plus the compiler tool),
sample 4, after 5 tool calls and 41 minutes. It is the only correct man or boy in Tarn: 1 of 4 tool sessions,
0 of 3 one-answer attempts (plain ALGOL with the tool: 7 of 20).

*Tarn → ALGOL:* `ova`/`eki` begin/end · `kam` integer · `mib` procedure · `yor` value ·
`zu … ba … ko` if … then … else · `tiv … nep … lum … ra` for … step … until … do · `emitn` outinteger.

**Verdict:** correct and compact (11 lines). It is Knuth's original structure: five integer parameters passed by
name, `k` by value, and `B` declared inside `A`.

**How it works.**
- **`kam mib A(k,x1,x2,x3,x4,x5); yor k; kam k,x1,x2,x3,x4,x5;`** (lines 2–4): an integer procedure. Only `k`
  is passed by value, so every use of `x1`…`x5` re-evaluates the actual parameter: a constant at the top, or a
  call of some `B` further down.
- **`kam mib B;`** (lines 5–7) is declared inside A's body, so by static scoping it uses the `k` of the
  activation of `A` it belongs to. It decrements that `k`, calls `A(k, B, x1, x2, x3, x4)` passing itself, and
  returns the result.
- **`zu k<=0 ba A:=x4+x5 ko A:=B`** (line 8). The task has `B` set both its own result and A's; here `A`
  takes B's value instead. That is equivalent: the last `B` of an activation to return is the one called on
  this line, so `A` ends with the same value. The [plain-ALGOL review](../qwen4/README.md) explains this in
  more detail.
- **The main loop** (line 10) uses its own variable `kk`, so it cannot clash with A's `k`.

**What a reviewer would flag.**
1. **The departure from the task's wording** (who assigns A's result). It is equivalent, as above, but a
   reviewer checking against the task would have to work that out.
2. **Layout.** A's body opens with `ova` on the same line as B's declaration (line 5), and only B's body is
   indented. That makes it hard to see where A's body starts.
3. **Nothing else.** It prints one number per line and hard-codes nothing.

**How it got there.**
- **Call 1:** 19 errors, starting with "identifier 'x3' not declared".
- **Call 2:** "invalid assignment to procedure identifier 'B' outside procedure declaration body". B's body was
  written without `ova … eki`, so only `k:=k-1` belonged to `B`, and `B:=A(...)` fell outside it. This is a
  classic ALGOL trap: a procedure body is a single statement.
- **Call 3:** a missing `eki`.
- **Calls 4 and 5:** the program above, which printed the right numbers twice; then it was handed in.

The three failed sessions used all 15 calls and got only 0–2 programs past the compiler. Since the model
recognises ALGOL behind Tarn (see [findings](../../findings.md#5-disguised-language-tarn)), this pass shows its
ALGOL knowledge surviving the renaming more than it shows learning from the report.

## History: every attempt

Steps: `tr` = rejected by MARST, `cc` = C compile error, `rt-err` = runtime error, `wrong` = wrong output, `ok` = correct, `none` = no program, `fake-ok` = right numbers but hard-coded; for tool calls `ran` = compiled and ran, output not (yet) correct. The quick review is about the final program.

| Attempt | Result | Steps | What the final program is | Main pitfalls |
|---|---|---|---|---|
| [C_tarn-s01](attempts/C_tarn-s01.md) | no program | final none | no program | no program in the reply: the token budget ran out while the model was still reasoning |
| [C_tarn-s02](attempts/C_tarn-s02.md) | no program | final none | no program | no program in the reply: the token budget ran out while the model was still reasoning |
| [C_tarn-s03](attempts/C_tarn-s03.md) | no program | final none | no program | no program in the reply: the token budget ran out while the model was still reasoning |
| [F_tarn-s01](attempts/F_tarn-s01.md) | rejected by MARST | tr×5 → rt-err → tr×9 → final tr | 8 lines, 2 procedures; Knuth's structure: A with a local B, but k is not called by value; x1..x5 called by name | 1 MARST error; procedure heading: formal parameters, `value` part and specifications do not agree (`prog.alg:3: error: missing formal parameter identifier`) |
| [F_tarn-s02](attempts/F_tarn-s02.md) | rejected by MARST | tr×2 → ran → tr×8 → ran → tr×3 → final tr | 6 lines, 1 procedure; not Knuth's structure | 1 MARST error; syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:5: error: missing 'end' bracket`) |
| [F_tarn-s03](attempts/F_tarn-s03.md) | rejected by MARST | tr×15 → final tr | 11 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | 3 MARST errors; syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:5: error: missing semicolon after procedure declaration`) |
| [F_tarn-s04](attempts/F_tarn-s04.md) | correct | tr×3 → ok×2 → final ok | 12 lines, 2 procedures; Knuth's structure: A with a local B; x1..x5 called by name | none found by the automatic checks |
