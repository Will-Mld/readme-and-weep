# T4 own + sort × qwen4 in Tarn

[Report](../../../README.md) · [Task](../README.md) · [Model](../../models/qwen4-tarn.md) · [Log](log.txt) · [Prompts](prompts/)

**Verdict: Lucky once** (one answer 0/3 · compiler tool 1/4)

## Results per condition

| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |
|---|---|---|---|---|---|---|
| C-Tarn `C_tarn` | the Tarn report + Tarn notes (ALGOL 60 in disguise), one answer | 0/3 |  | rejected by MARST 2, no program 1 | 20.7 min | [C_tarn.txt](prompts/C_tarn.txt) |
| F-Tarn `F_tarn` | the Tarn report + notes + the tool | 1/4 |  | rejected by MARST 3 | 62.1 min | [F_tarn.txt](prompts/F_tarn.txt) |

## Best program

From [F_tarn-s01](attempts/F_tarn-s01.md): correct (the first correct, not hard-coded program by the ranking: least help (condition order A…F), fewest tool calls, shortest). File: [best.tarn](best.tarn)

*What it is:* 30 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter.

*Automatic checks:* none found by the automatic checks.

```tarn
ova
kam mib mod(a, b);
kam a, b; ova mod:= a - b*(a%b) eki;
kam mib random(restart);
hep restart;
ova sul kam st;
zu restart ba ova st:=1 eki ko ova st:=mod(25173*st+13849, 65536) eki;
random:=st
eki random;
kam mib sort(a, n, b);
kam gos a; kam n; hep mib b;
ova kam i, j, p, v;
tiv i:=1 nep 1 lum n-1 ra ova
    p:=i;
    tiv j:=i+1 nep 1 lum n ra zu b(a[j],a[p]) ba p:=j;
    v:=a[i]; a[i]:=a[p]; a[p]:=v
eki
eki sort;
hep mib less(x, y); kam x, y; ova less:= x<y eki;
hep mib lessmod(x, y); kam x, y; ova lessmod:= (mod(x,100) < mod(y,100)) | (mod(x,100) = mod(y,100) & x>y) eki;
kam gos A[1:20];
kam k;
random(jiv);
tiv k:=1 nep 1 lum 20 ra A[k]:=random(kuz);
sort(A, 20, less);
tiv k:=1 nep 1 lum 20 ra emitn(1, A[k]); emits(1, "\n");
sort(A, 20, lessmod);
tiv k:=1 nep 1 lum 20 ra emitn(1, A[k]); emits(1, "\n");
eki
```

Output:

```
3882 8573 14513 16421 19417 20196 20919 21259 26076 30502 32824 35284 36303 39022 44130 45005 51934 61087 63139 65216 
30502 36303 45005 14513 65216 19417 20919 16421 39022 32824 44130 51934 63139 21259 8573 26076 3882 35284 61087 20196
```


## Code review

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

## History: every attempt

Steps: `tr` = rejected by MARST, `cc` = C compile error, `rt-err` = runtime error, `wrong` = wrong output, `ok` = correct, `none` = no program, `fake-ok` = right numbers but hard-coded; for tool calls `ran` = compiled and ran, output not (yet) correct. The quick review is about the final program.

| Attempt | Result | Steps | What the final program is | Main pitfalls |
|---|---|---|---|---|
| [C_tarn-s01](attempts/C_tarn-s01.md) | rejected by MARST | final tr | 37 lines, 4 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | 1 MARST error; identifiers used without a declaration in scope (`prog.alg:36: error: identifier 'q' not declared (see line 28)`) |
| [C_tarn-s02](attempts/C_tarn-s02.md) | no program | final none | no program | no program in the reply: the token budget ran out while the model was still reasoning |
| [C_tarn-s03](attempts/C_tarn-s03.md) | rejected by MARST | final tr | 41 lines, 4 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | 12 MARST errors; identifiers used without a declaration in scope (`prog.alg:40: error: identifier 'rndend' not declared (see line 9)`); declarations after statements (in ALGOL 60 a block's declarations come first) (`prog.alg:16: error: declarator 'integer' in invalid position`) |
| [F_tarn-s01](attempts/F_tarn-s01.md) | correct | tr×4 → ran → tr → ran×2 → timeout → ran → timeout → ok → final ok | 30 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | none found by the automatic checks |
| [F_tarn-s02](attempts/F_tarn-s02.md) | rejected by MARST | tr×9 → ran → tr×5 → final tr | 29 lines, 4 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | 12 MARST errors; the text does not start with `begin` (a `program` header, a title or prose before it) (`prog.alg:17: error: invalid start of program or precompiled procedure`) |
| [F_tarn-s03](attempts/F_tarn-s03.md) | rejected by MARST | tr×3 → ran → tr×3 → rt-err×3 → ran → tr → ran×2 → tr → final tr | 38 lines, 4 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | 1 MARST error; syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:29: error: missing semicolon after procedure declaration`) |
| [F_tarn-s04](attempts/F_tarn-s04.md) | rejected by MARST | tr×9 → ran → tr×4 → ran → final tr | 32 lines, 4 procedures; state in an `own` variable; remainder via integer division `%`; recursive sort, comparison passed as a procedure parameter | 5 MARST errors; declarations after statements (in ALGOL 60 a block's declarations come first) (`prog.alg:21: error: declarator 'integer' in invalid position`); identifiers used without a declaration in scope (`prog.alg:31: error: identifier 'kk' not declared (see line 24)`) |
