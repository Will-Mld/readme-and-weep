# T3 N-queens × qwen4 in Tarn

[Report](../../../README.md) · [Task](../README.md) · [Model](../../models/qwen4-tarn.md) · [Log](log.txt) · [Prompts](prompts/)

**Verdict: With caveat: about 1 in 2 with a compiler** (one answer 0/3 · compiler tool 2/4)

## Results per condition

| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |
|---|---|---|---|---|---|---|
| C-Tarn `C_tarn` | the Tarn report + Tarn notes (ALGOL 60 in disguise), one answer | 0/3 |  | no program 3 | 23.6 min | [C_tarn.txt](prompts/C_tarn.txt) |
| F-Tarn `F_tarn` | the Tarn report + notes + the tool | 2/4 |  | rejected by MARST 2 | 32.8 min | [F_tarn.txt](prompts/F_tarn.txt) |

## Best program

From [F_tarn-s01](attempts/F_tarn-s01.md): correct (the first correct, not hard-coded program by the ranking: least help (condition order A…F), fewest tool calls, shortest). File: [best.tarn](best.tarn)

*What it is:* 21 lines, 1 procedure; recursive Place; Boolean arrays.

*Automatic checks:* none found by the automatic checks.

```tarn
ova kam n, cnt, c;
hep gos used[1:10], d1[1:20], d2[1:20];
mib Place(row); kam row;
ova kam cc;
zu row>n ba cnt:=cnt+1 ko
tiv cc:=1 nep 1 lum n ra zu !used[cc] & !d1[cc+row] & !d2[row-cc+10] ba ova
  used[cc]:=jiv; d1[cc+row]:=jiv; d2[row-cc+10]:=jiv;
  Place(row+1);
  used[cc]:=kuz; d1[cc+row]:=kuz; d2[row-cc+10]:=kuz
eki
eki;
tiv c:=1 nep 1 lum 10 ra used[c]:=kuz;
tiv c:=1 nep 1 lum 20 ra d1[c]:=kuz;
tiv c:=1 nep 1 lum 20 ra d2[c]:=kuz;
tiv n:=1 nep 1 lum 10 ra ova
  cnt:=0;
  Place(1);
  emitn(1,n); emitn(1,cnt); emits(1,"\n")
eki
eki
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

**Reviewed:** [best.tarn](best.tarn) from condition F-Tarn (the Tarn report and notes plus the compiler tool),
sample 1, after 7 tool calls and 17 minutes. qwen4 passed T3 in Tarn in 2 of 4 tool sessions and 0 of 3
one-answer attempts (plain ALGOL with the tool: 9 of 10).

*Tarn → ALGOL:* `ova`/`eki` begin/end · `kam` integer · `hep` Boolean · `gos` array · `mib` procedure ·
`zu … ba … ko` if … then … else · `tiv … nep … lum … ra` for … step … until … do · `jiv`/`kuz` true/false ·
`!` not · `&` and · `emitn`/`emits` outinteger/outstring.

**Verdict:** correct. It is the classic backtracking solution with three Boolean arrays (columns and the two
diagonals), the same design as the reference and as plain qwen4.

**How it works.**
- **`hep gos used[1:10], d1[1:20], d2[1:20]`** (line 2): Boolean arrays for "column taken" and the two diagonal
  directions.
- **`mib Place(row)`** (lines 3–11): if `row > n`, all queens are placed and `cnt` goes up. Otherwise it tries
  each column `cc`. If the column and both diagonals are free, it marks them, recurses with `Place(row+1)`,
  and unmarks them.
- **The diagonal indices** `cc+row` (2…20) and `row-cc+10` (1…19) stay inside the arrays for every n ≤ 10.
- **The arrays are cleared once** (lines 12–14), before the loop over n. That is enough, because backtracking
  unmarks everything it marked.
- **The output** is n and the count on each line, as the task asks.

**What a reviewer would flag.**
1. **`row` is passed by name.** `mib Place(row); kam row;` has no `yor row`. The actual parameter is the
   expression `row+1`, so each use of `row` re-evaluates the caller's expression, which in turn refers to the
   caller's own name parameter: a chain as deep as the recursion. The result is correct and the cost is small
   at depth 10, but `yor row;` is what an ALGOL programmer would write. It is exactly the kind of
   call-by-name cost the language is known for.
2. **Fixed sizes.** The bounds 10 and 20, and the offset `+10`, tie the arrays to n ≤ 10. That fits the task
   but would break silently for larger boards.
3. **`&` evaluates all its operands** (ALGOL has no short-circuit). That is harmless here, because every index
   is always in range.

**How it got there.** Calls 1–6 all failed to compile: `else` used as an expression operand, a missing `eki`
(twice), a missing `;` after the procedure declaration (twice), and `end` as an expression operand. The model
went round between bracket and semicolon errors in the procedure declaration until call 7 compiled. Call 7
printed the right counts, and that program was handed in.

**The other pass (sample 2,** [attempt page](attempts/F_tarn-s02.md)) has a nice ALGOL touch, the multiple
assignment `col[k] := d1[r+k] := d2[r-k+n] := jiv`. Its reset loop clears the wrong elements, though
(`d1[j+n]`, `d2[2*n]`). It passes only because the arrays start out false, which ALGOL 60 does not promise.

## History: every attempt

Steps: `tr` = rejected by MARST, `cc` = C compile error, `rt-err` = runtime error, `wrong` = wrong output, `ok` = correct, `none` = no program, `fake-ok` = right numbers but hard-coded; for tool calls `ran` = compiled and ran, output not (yet) correct. The quick review is about the final program.

| Attempt | Result | Steps | What the final program is | Main pitfalls |
|---|---|---|---|---|
| [C_tarn-s01](attempts/C_tarn-s01.md) | no program | final none | no program | no program in the reply: the token budget ran out while the model was still reasoning |
| [C_tarn-s02](attempts/C_tarn-s02.md) | no program | final none | no program | no program in the reply: the token budget ran out while the model was still reasoning |
| [C_tarn-s03](attempts/C_tarn-s03.md) | no program | final none | no program | no program in the reply: the token budget ran out while the model was still reasoning |
| [F_tarn-s01](attempts/F_tarn-s01.md) | correct | tr×6 → ok → final ok | 21 lines, 1 procedure; recursive Place; Boolean arrays | none found by the automatic checks |
| [F_tarn-s02](attempts/F_tarn-s02.md) | correct | tr×6 → ran → ok → final ok | 23 lines, 1 procedure; no recursive procedure; Boolean arrays | none found by the automatic checks |
| [F_tarn-s03](attempts/F_tarn-s03.md) | rejected by MARST | timeout×2 → ran×2 → tr → timeout → tr×2 → timeout×3 → ran → tr×2 → ran → final tr | 29 lines, 0 procedures; no recursive procedure | 1 MARST error; syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:28: error: missing 'end' bracket`) |
| [F_tarn-s04](attempts/F_tarn-s04.md) | rejected by MARST | tr×14 → ran → final tr | 26 lines, 0 procedures; no recursive procedure | 3 MARST errors; identifiers used without a declaration in scope (`prog.alg:25: error: identifier 'LM' not declared (see line 11)`); syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:24: error: missing semicolon, 'else', or 'end' after statement`) |
