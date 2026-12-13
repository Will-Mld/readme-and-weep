**Reviewed:** [best.tarn](best.tarn) from condition F-Tarn (the Tarn report and notes plus the compiler tool),
sample 1, after 12 tool calls and 33 minutes. It is the only correct T4 in Tarn: 1 of 4 tool sessions, 0 of 3
one-answer attempts (plain ALGOL with the tool: 17 of 20).

*Tarn → ALGOL:* `ova`/`eki` begin/end · `kam` integer · `hep` Boolean · `gos` array · `mib` procedure ·
`sul` own · `zu … ba … ko` if … then … else · `tiv … nep … lum … ra` for … step … until … do ·
`jiv`/`kuz` true/false · `%` ÷ (integer division) · `|` or · `&` and · `emitn` outinteger.

**Verdict:** the numbers are right and the program uses all three features the task is about: `own` state
inside the function, the comparison passed as a procedure, and modulo built from integer division. One
deviation: the output is not one number per line.

**How it works.**
- **`mod(a, b)`** (lines 2–3) is `a - b*(a%b)`: modulo from integer division, which truncates toward zero.
  Negative `a` would give a negative result, but that never happens here.
- **`random(restart)`** (lines 4–9) keeps **`sul kam st`** (own integer) inside its own block, as required. On
  restart it sets `st := 1`; otherwise `st := mod(25173*st+13849, 65536)`. Then `random := st`.
- **`sort(a, n, b)`** (lines 10–18) is a selection sort with the comparison as a Boolean procedure parameter
  (`hep mib b`). For each position it finds the element that must come first among the rest and swaps it in.
- **`less` and `lessmod`** (lines 19–20) are single Boolean expressions. `&` binds tighter than `|`, so
  `lessmod` reads exactly as the task's wording.

**What a reviewer would flag.**
1. **All 20 numbers on one line.** In `tiv k:=1 nep 1 lum 20 ra emitn(1, A[k]); emits(1, "\n");` (lines 26
   and 28) the loop controls only `emitn`; the newline is printed once, after the loop. The task says one
   number per line. The checker compares only the numbers, so this counted as correct; a strict reader would
   reject it. The fix is `ra ova emitn(1, A[k]); emits(1, "\n") eki`.
2. **Selection sort is not stable.** That doesn't matter here: the second order breaks ties (`x > y`) and the
   values are distinct.
3. **A stray `;` before the final `eki`** (line 28) adds an empty statement. Harmless.

**How it got there: the clearest case in the experiment of learning from the compiler.**
- **Calls 1–2:** "declarator 'own' in invalid position". `sul kam st;` came straight after the parameter
  specification. The model fixed it by opening a block (`ova sul kam st; …`), since declarations belong at the
  start of a block. Call 1 also had the bold keyword markup copied from the report (`**eki`).
- **Calls 3–4:** the comparison parameter was specified wrongly, until it became `hep mib b`.
- **Call 5 compiled and printed 40 zeros.** The model had written the generator as `(25173*st+13849)%65536`,
  reading `%` as C's remainder. In this implementation `%` is ÷, integer division (the notes say so), so the
  state became 0 and stayed there.
- **Calls 7–8 were small probe programs:** `random` on its own, then `%` itself: 17 % 5, 65535 % 7, 1 % 2,
  3 % 3, 100 % 30 and 30 % 100. The output `3 … 9362 0 1 3 0` showed it was integer division.
- **Call 10** built `mod(a,b) = a - b*(a%b)`, tested it (including `mod(-17, 5) = -2`), and the generator now
  printed the right sequence (39022, 61087, 20196, …).
- **Call 12:** the full program, correct; it was handed in.

In plain ALGOL, qwen4 had the opposite reaction to the same doubt: in one answer, unable to test, it avoided
`%` and built its modulo out of real arithmetic (see the [plain-ALGOL review](../qwen4/README.md)).

The insertion sort in call 5 had a latent bug: `dap j>=1 & b(a[j],v)` evaluates `a[0]` once `j` reaches 0,
because `&` evaluates both sides. The all-zero data never got that far. The final selection sort does not have
the problem.
