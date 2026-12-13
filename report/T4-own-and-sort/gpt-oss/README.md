# T4 own + sort × gpt-oss 20B

[Report](../../../README.md) · [Task](../README.md) · [Model](../../models/gpt-oss.md) · [Log](log.txt) · [Prompts](prompts/)

**Verdict: Lucky once** (one answer 1/9 · repair 0/3 · compiler tool 0/4)

## Results per condition

| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |
|---|---|---|---|---|---|---|
| A `A_notes` | implementation notes only | 0/3 |  | rejected by MARST 3 | 5.4 min | [A_notes.txt](prompts/A_notes.txt) |
| B `B_spec_noex` | Revised Report without its examples + notes | 1/3 |  | rejected by MARST 2 | 14.8 min | [B_spec_noex.txt](prompts/B_spec_noex.txt) |
| C `C_spec_full` | full Revised Report + notes | 0/3 |  | rejected by MARST 2, no program 1 | 20.0 min | [C_spec_full.txt](prompts/C_spec_full.txt) |
| D `D_feedback` | as C, plus up to 3 repair rounds that show the compiler/runtime messages | 0/3 |  | rejected by MARST 3 | 23.4 min | [D_feedback.txt](prompts/D_feedback.txt) |
| E `E_agent_notes` | notes + a compile_and_run tool (up to 15 calls) | 0/2 |  | rejected by MARST 2 | 11.8 min | [E_agent_notes.txt](prompts/E_agent_notes.txt) |
| F `F_agent_spec` | full Revised Report + notes + the tool | 0/2 |  | rejected by MARST 2 | 21.2 min | [F_agent_spec.txt](prompts/F_agent_spec.txt) |

## Best program

From [B_spec_noex-s02](attempts/B_spec_noex-s02.md): correct (the first correct, not hard-coded program by the ranking: least help (condition order A…F), fewest tool calls, shortest). File: [best.alg](best.alg)

*What it is:* 77 lines, 4 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter.

*Automatic checks:* text after an `end` is silently a comment up to the next `;`, `end` or `else` (the classic ALGOL 60 trap); borrowed from other languages: Pascal `end.`.

```algol
begin
    integer array a[1 : 20];
    integer i;
    integer procedure random(restart);
        value restart;
        Boolean restart;
    begin
        own integer state;
        integer tmp;
        if restart then
            begin
                state := 1;
                random := state
            end
        else
            begin
                tmp := 25173 * state + 13849;
                state := tmp - 65536 * (tmp % 65536);
                random := state
            end
    end;
    Boolean procedure before(x, y);
        value x, y;
        integer x, y;
    begin
        if x < y then
            before := true
        else
            before := false
    end;
    Boolean procedure before2(x, y);
        value x, y;
        integer x, y;
    begin
        integer rx, ry;
        rx := x - 100 * (x % 100);
        ry := y - 100 * (y % 100);
        if rx < ry then
            before2 := true
        else if rx = ry & x > y then
            before2 := true
        else
            before2 := false
    end;
    procedure sort(a, n, before);
        value n;
        integer array a;
        integer n;
        Boolean procedure before;
    begin
        integer i, j, temp;
        for i := 1 step 1 until n-1 do
            for j := 1 step 1 until n-i do
                if before(a[j+1], a[j]) then
                    begin
                        temp := a[j];
                        a[j] := a[j+1];
                        a[j+1] := temp
                    end
    end;
    random(true);
    for i := 1 step 1 until 20 do
        a[i] := random(false);
    sort(a, 20, before);
    for i := 1 step 1 until 20 do
        begin
            outinteger(1, a[i]);
            outstring(1, "\n")
        end;
    sort(a, 20, before2);
    for i := 1 step 1 until 20 do
        begin
            outinteger(1, a[i]);
            outstring(1, "\n")
        end;
end.
```

Output:

```
3882 
8573 
14513 
16421 
19417 
20196 
20919 
21259 
26076 
30502 
32824 
35284 
36303 
39022 
44130 
45005 
51934 
61087 
63139 
65216 
30502 
36303 
45005 
14513 
65216 
[... 40 lines in all, cut]
```


## Code review

**Reviewed:** [best.alg](best.alg) from condition B (report without examples, one answer), sample 2. It is
gpt-oss's only correct one-answer program in the experiment (1 of 36).

**Verdict:** correct. All three ALGOL features the task asks for are there and used properly: `own`, a
procedure parameter, and modulo through integer division. The style is verbose, and it ends Pascal-style.

**How it works.**
- **`random(restart)`** (lines 4–21) keeps its state in `own integer state`, declared inside the function as
  required. An `own` variable keeps its value between calls.
  - The update is `tmp := 25173 * state + 13849; state := tmp - 65536 * (tmp % 65536)`. ALGOL 60 has no `mod`.
    `%` is MARST's typing of ÷ (integer division), so this is `tmp mod 65536`, correct for the non-negative
    values here.
  - The largest intermediate, 25173 × 65535 + 13849 ≈ 1.65·10⁹, still fits in a 32-bit integer.
- **`sort(a, n, before)`** (lines 45–60) is a bubble sort over `a[1..n]`. The comparison arrives as
  `Boolean procedure before`, a procedure parameter, and is called as `before(a[j+1], a[j])`. Swapping only
  when strictly "before" keeps it stable.
- **`before2`** implements "x mod 100 < y mod 100, or equal and x > y", with the same `%` trick.

**What a reviewer would flag.**
1. **`if c then before := true else before := false`** (lines 26–29, and the cascade in `before2`). This is the
   classic beginner pattern; `before := x < y` is the idiom (compare qwen4's `less := x < y`). Relations are
   Boolean expressions in ALGOL 60 too.
2. **`end.` at the end** (line 76), preceded by a stray `;` (line 75). As in qwen4's T3 program, the `.` is
   silently an end-comment, and the `;` adds an empty statement. It compiles for the wrong reason.
3. **`random := state` is written in both branches** (lines 13 and 19). One assignment after the `if` would do.
4. **The formal parameter has the same name as a global procedure** (`before`). That is legal, since the formal
   shadows the global inside `sort`, but it is confusing to read, especially as `sort(a, 20, before)` then passes
   the global.
5. **`random(true);` is called as a statement**, discarding the result. ALGOL 60 allows calling a typed
   procedure as a statement, so this is correct, and neater than the reference's `r := random(true)`.

**Compared with the reference:** the same `own` state and the same integer-division modulo. The reference uses an
insertion sort with `go to`, and single Boolean expressions for the comparisons. The structures match; this
version is wordier.

## History: every attempt

Steps: `tr` = rejected by MARST, `cc` = C compile error, `rt-err` = runtime error, `wrong` = wrong output, `ok` = correct, `none` = no program, `fake-ok` = right numbers but hard-coded; for tool calls `ran` = compiled and ran, output not (yet) correct. The quick review is about the final program.

| Attempt | Result | Steps | What the final program is | Main pitfalls |
|---|---|---|---|---|
| [A_notes-s01](attempts/A_notes-s01.md) | rejected by MARST | tr | 74 lines, 1 procedure; state in an `own` variable; no sort with a comparison parameter detected | 48 MARST errors; identifiers used without a declaration in scope (`prog.alg:73: error: identifier 'functionbefore' not declared (see line 18)`); declarations after statements (in ALGOL 60 a block's declarations come first) (`prog.alg:15: error: declarator 'procedure' in invalid position`) |
| [A_notes-s02](attempts/A_notes-s02.md) | rejected by MARST | tr | 59 lines, 0 procedures; no `own` variable (the state lives outside the function, which the task forbids); no sort with a comparison parameter detected | 54 MARST errors; syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:7: error: invalid use of delimiter 'else' outside if statement`); identifiers used without a declaration in scope (`prog.alg:58: error: identifier 'restart' not declared (see line 4)`) |
| [A_notes-s03](attempts/A_notes-s03.md) | rejected by MARST | tr | 72 lines, 1 procedure; no `own` variable (the state lives outside the function, which the task forbids); no sort with a comparison parameter detected | 45 MARST errors; identifiers used without a declaration in scope (`prog.alg:71: error: identifier 'restart' not declared (see line 5)`); procedure heading: formal parameters, `value` part and specifications do not agree (`prog.alg:33: error: missing formal parameter identifier`) |
| [B_spec_noex-s01](attempts/B_spec_noex-s01.md) | rejected by MARST | tr | 58 lines, 1 procedure; state in an `own` variable; remainder via integer division `%`; no sort with a comparison parameter detected | 19 MARST errors; the text does not start with `begin` (a `program` header, a title or prose before it) (`prog.alg:14: error: invalid start of program or precompiled procedure`); identifiers used without a declaration in scope (`prog.alg:57: error: identifier 'restart' not declared (see line 7)`) |
| [B_spec_noex-s02](attempts/B_spec_noex-s02.md) | correct | ok | 77 lines, 4 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | text after an `end` is silently a comment up to the next `;`, `end` or `else` (the classic ALGOL 60 trap); borrowed from other languages: Pascal `end.` |
| [B_spec_noex-s03](attempts/B_spec_noex-s03.md) | rejected by MARST | tr | 73 lines, 4 procedures; state in an `own` variable; loop-based sort, comparison passed as a procedure parameter | 36 MARST errors; identifiers used without a declaration in scope (`prog.alg:72: error: identifier 'restart' not declared (see line 7)`); declarations after statements (in ALGOL 60 a block's declarations come first) (`prog.alg:5: error: declarator 'own' in invalid position`) |
| [C_spec_full-s01](attempts/C_spec_full-s01.md) | rejected by MARST | tr | 66 lines, 4 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | 6 MARST errors; procedure heading: formal parameters, `value` part and specifications do not agree (`prog.alg:4: error: identifier 'random' missing from formal parameter list`) |
| [C_spec_full-s02](attempts/C_spec_full-s02.md) | no program | none | no program | no program in the reply: the token budget ran out while the model was still reasoning |
| [C_spec_full-s03](attempts/C_spec_full-s03.md) | rejected by MARST | tr | 67 lines, 4 procedures; state in an `own` variable; no sort with a comparison parameter detected | 26 MARST errors; identifiers used without a declaration in scope (`prog.alg:66: error: identifier 'temp65536' not declared (see line 14)`); characters MARST does not accept (e.g. `_` in names, `{ }`) (`prog.alg:14: error: invalid character '�'`) |
| [D_feedback-s01](attempts/D_feedback-s01.md) | rejected by MARST | tr×4 | 65 lines, 4 procedures; state in an `own` variable; loop-based sort, comparison passed as a procedure parameter | 9 MARST errors; procedure heading: formal parameters, `value` part and specifications do not agree (`prog.alg:4: error: identifier 'random' missing from formal parameter list`); identifiers used without a declaration in scope (`prog.alg:64: error: identifier 'xmod100' not declared (see line 22)`) |
| [D_feedback-s02](attempts/D_feedback-s02.md) | rejected by MARST | none → tr×3 | 75 lines, 5 procedures; state in an `own` variable; remainder via integer division `%`; no sort with a comparison parameter detected | 26 MARST errors; procedure heading: formal parameters, `value` part and specifications do not agree (`prog.alg:14: error: identifier 'less' missing from formal parameter list`); identifiers used without a declaration in scope (`prog.alg:74: error: identifier 'restart' not declared (see line 5)`) |
| [D_feedback-s03](attempts/D_feedback-s03.md) | rejected by MARST | tr×4 | 90 lines, 4 procedures; state in an `own` variable; loop-based sort, comparison passed as a procedure parameter | 41 MARST errors; identifiers used without a declaration in scope (`prog.alg:89: error: identifier 'restart' not declared (see line 8)`); declarations after statements (in ALGOL 60 a block's declarations come first) (`prog.alg:5: error: declarator 'Boolean' in invalid position`) |
| [E_agent_notes-s01](attempts/E_agent_notes-s01.md) | rejected by MARST | tr×15 → final tr | 58 lines, 3 procedures; state in an `own` variable; no sort with a comparison parameter detected | 59 MARST errors; syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:2: error: missing right parenthesis after formal parameter list`); procedure heading: formal parameters, `value` part and specifications do not agree (`prog.alg:3: error: identifier 'state' missing from formal parameter list`) |
| [E_agent_notes-s02](attempts/E_agent_notes-s02.md) | rejected by MARST | tr×4 → ran×2 → tr×9 → final tr | 77 lines, 1 procedure; state in an `own` variable; no sort with a comparison parameter detected | 42 MARST errors; identifiers used without a declaration in scope (`prog.alg:76: error: identifier 'restart' not declared (see line 7)`); the text does not start with `begin` (a `program` header, a title or prose before it) (`prog.alg:32: error: invalid start of program or precompiled procedure`) |
| [F_agent_spec-s01](attempts/F_agent_spec-s01.md) | rejected by MARST | tr×4 → ran×2 → tr×2 → ran → tr×6 → final tr | 77 lines, 5 procedures; state in an `own` variable; no sort with a comparison parameter detected | 92 MARST errors; characters MARST does not accept (e.g. `_` in names, `{ }`) (`prog.alg:2: error: invalid character '{'`); declarations after statements (in ALGOL 60 a block's declarations come first) (`prog.alg:6: error: declarator 'integer' in invalid position`) |
| [F_agent_spec-s02](attempts/F_agent_spec-s02.md) | rejected by MARST | tr×8 → ran×3 → tr×4 → final tr | 64 lines, 4 procedures; state in an `own` variable; remainder via integer division `%`; loop-based sort, comparison passed as a procedure parameter | 35 MARST errors; declarations after statements (in ALGOL 60 a block's declarations come first) (`prog.alg:5: error: declarator 'own' in invalid position`); identifiers used without a declaration in scope (`prog.alg:63: error: identifier 'restart' not declared (see line 8)`) |
