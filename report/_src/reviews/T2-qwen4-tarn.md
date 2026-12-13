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
