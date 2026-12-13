# T1 Jensen sum × gpt-oss 20B

[Report](../../../README.md) · [Task](../README.md) · [Model](../../models/gpt-oss.md) · [Log](log.txt) · [Prompts](prompts/)

**Verdict: Complete failure** (one answer 0/9 · repair 0/3 · compiler tool 0/4)

## Results per condition

| Condition | What the model got | Correct | Hard-coded | Other outcomes | Median time | Prompt |
|---|---|---|---|---|---|---|
| A `A_notes` | implementation notes only | 0/3 |  | rejected by MARST 3 | 3.6 min | [A_notes.txt](prompts/A_notes.txt) |
| B `B_spec_noex` | Revised Report without its examples + notes | 0/3 |  | rejected by MARST 3 | 8.6 min | [B_spec_noex.txt](prompts/B_spec_noex.txt) |
| C `C_spec_full` | full Revised Report + notes | 0/3 |  | rejected by MARST 3 | 13.2 min | [C_spec_full.txt](prompts/C_spec_full.txt) |
| D `D_feedback` | as C, plus up to 3 repair rounds that show the compiler/runtime messages | 0/3 |  | rejected by MARST 3 | 21.7 min | [D_feedback.txt](prompts/D_feedback.txt) |
| E `E_agent_notes` | notes + a compile_and_run tool (up to 15 calls) | 0/2 |  | rejected by MARST 2 | 11.2 min | [E_agent_notes.txt](prompts/E_agent_notes.txt) |
| F `F_agent_spec` | full Revised Report + notes + the tool | 0/2 |  | rejected by MARST 2 | 44.3 min | [F_agent_spec.txt](prompts/F_agent_spec.txt) |

## Best program

From [C_spec_full-s02](attempts/C_spec_full-s02.md): rejected by MARST (no correct program; this is the closest miss (ranked by how far it got: wrong output, then runtime error, then compile errors, fewest errors first)). File: [best.alg](best.alg)

*What it is:* 75 lines, 5 procedures; summand passed as a procedure parameter (works, but not Jensen's device).

*Automatic checks:* 4 MARST errors; procedure heading: formal parameters, `value` part and specifications do not agree (`prog.alg:17: error: identifier 'sq' missing from formal parameter list`); text after an `end` is silently a comment up to the next `;`, `end` or `else` (the classic ALGOL 60 trap); borrowed from other languages: Pascal `end.`.

```algol
begin
   integer array a[1:3,1:4];
   integer array b[1:4,1:3];
   real s1, s2, total, s4, inner;
   integer i, j;

   procedure sum(low, high, sumproc, res);
      integer low, high;
      real procedure sumproc;
      real res;
   begin
      res := 0;
      for i := low step 1 until high do
         res := res + sumproc(i);
   end;

   procedure sq(i); value sq;
      integer i;
      real sq;
   begin
      sq := i * i;
   end;

   procedure recip(k); value recip;
      integer k;
      real recip;
   begin
      recip := 1.0 / k;
   end;

   procedure innerSum(j); value innerSum;
      integer j;
      real innerSum;
   begin
      innerSum := a[i,j] * b[j,i];
   end;

   procedure term(n); value term;
      integer n;
      real term;
   begin
      term := 1.0 / (n * (n + 1));
   end;

   for i := 1 step 1 until 3 do
      for j := 1 step 1 until 4 do
         a[i,j] := i + j;

   for j := 1 step 1 until 4 do
      for i := 1 step 1 until 3 do
         b[j,i] := j - i;

   sum(1,10,sq,s1);
   sum(1,100,recip,s2);

   total := 0;
   for i := 1 step 1 until 3 do
      begin
         inner := 0;
         sum(1,4,innerSum,inner);
         total := total + inner;
      end;

   sum(1,50,term,s4);

   outinteger(1,s1);
   outstring(1,"\n");
   outreal(1,s2);
   outstring(1,"\n");
   outinteger(1,total);
   outstring(1,"\n");
   outreal(1,s4);
   outstring(1,"\n");
end.
```

## Code review

No correct program, so there is no full review. The automatic checks above say what went wrong with the closest miss, and every attempt below has a quick review.

## History: every attempt

Steps: `tr` = rejected by MARST, `cc` = C compile error, `rt-err` = runtime error, `wrong` = wrong output, `ok` = correct, `none` = no program, `fake-ok` = right numbers but hard-coded; for tool calls `ran` = compiled and ran, output not (yet) correct. The quick review is about the final program.

| Attempt | Result | Steps | What the final program is | Main pitfalls |
|---|---|---|---|---|
| [A_notes-s01](attempts/A_notes-s01.md) | rejected by MARST | tr | 80 lines, 0 procedures; no generic summation by name detected | 87 MARST errors; syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:2: error: invalid use of identifier 'varresult1'`); the text does not start with `begin` (a `program` header, a title or prose before it) (`prog.alg:21: error: invalid start of program or precompiled procedure`) |
| [A_notes-s02](attempts/A_notes-s02.md) | rejected by MARST | tr | 88 lines, 9 procedures; no generic summation by name detected | 48 MARST errors; the text does not start with `begin` (a `program` header, a title or prose before it) (`prog.alg:64: error: invalid start of program or precompiled procedure`); syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:4: error: missing semicolon after type declaration`) |
| [A_notes-s03](attempts/A_notes-s03.md) | rejected by MARST | tr | 79 lines, 1 procedure; no generic summation by name detected | 83 MARST errors; characters MARST does not accept (e.g. `_` in names, `{ }`) (`prog.alg:25: error: invalid character '_'`); syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:5: error: invalid use of delimiter '('`) |
| [B_spec_noex-s01](attempts/B_spec_noex-s01.md) | rejected by MARST | tr | 47 lines, 1 procedure; no generic summation by name detected | 34 MARST errors; the text does not start with `begin` (a `program` header, a title or prose before it) (`prog.alg:27: error: invalid start of program or precompiled procedure`); syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:5: error: missing semicolon after type declaration`) |
| [B_spec_noex-s02](attempts/B_spec_noex-s02.md) | rejected by MARST | tr | 64 lines, 6 procedures; no generic summation by name detected | 38 MARST errors; the text does not start with `begin` (a `program` header, a title or prose before it) (`prog.alg:3: error: invalid start of program or precompiled procedure`); characters MARST does not accept (e.g. `_` in names, `{ }`) (`prog.alg:28: error: invalid character '_'`) |
| [B_spec_noex-s03](attempts/B_spec_noex-s03.md) | rejected by MARST | tr | 84 lines, 7 procedures; no generic summation by name detected | 31 MARST errors; characters MARST does not accept (e.g. `_` in names, `{ }`) (`prog.alg:2: error: invalid character '_'`); identifiers used without a declaration in scope (`prog.alg:83: error: identifier 'a' not declared (see line 50)`) |
| [C_spec_full-s01](attempts/C_spec_full-s01.md) | rejected by MARST | tr | 76 lines, 6 procedures; no generic summation by name detected | 85 MARST errors; characters MARST does not accept (e.g. `_` in names, `{ }`) (`prog.alg:4: error: invalid character '_'`); identifiers used without a declaration in scope (`prog.alg:75: error: identifier 'realproceduresumproc' not declared (see line 7)`) |
| [C_spec_full-s02](attempts/C_spec_full-s02.md) | rejected by MARST | tr | 75 lines, 5 procedures; summand passed as a procedure parameter (works, but not Jensen's device) | 4 MARST errors; procedure heading: formal parameters, `value` part and specifications do not agree (`prog.alg:17: error: identifier 'sq' missing from formal parameter list`); text after an `end` is silently a comment up to the next `;`, `end` or `else` (the classic ALGOL 60 trap) |
| [C_spec_full-s03](attempts/C_spec_full-s03.md) | rejected by MARST | tr | 75 lines, 1 procedure; no generic summation by name detected | 26 MARST errors; syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:2: error: missing procedure identifier after 'procedure'; dummy identifier 'p_2' used`); procedure heading: formal parameters, `value` part and specifications do not agree (`prog.alg:3: error: identifier 'low' missing from formal parameter list`) |
| [D_feedback-s01](attempts/D_feedback-s01.md) | rejected by MARST | tr×4 | 70 lines, 6 procedures; summand passed as a procedure parameter (works, but not Jensen's device) | 67 MARST errors; characters MARST does not accept (e.g. `_` in names, `{ }`) (`prog.alg:4: error: invalid character '_'`); procedure heading: formal parameters, `value` part and specifications do not agree (`prog.alg:8: error: specification part precedes value part`) |
| [D_feedback-s02](attempts/D_feedback-s02.md) | rejected by MARST | tr×4 | 73 lines, 6 procedures; summand passed as a procedure parameter (works, but not Jensen's device) | 14 MARST errors; procedure heading: formal parameters, `value` part and specifications do not agree (`prog.alg:25: error: identifier 'sq' missing from formal parameter list`); type or kind mismatch between actual and formal parameter, or in an assignment (`prog.alg:7: error: invalid call by value of switch, procedure, or string 'f'`) |
| [D_feedback-s03](attempts/D_feedback-s03.md) | rejected by MARST | tr×4 | 73 lines, 5 procedures; no generic summation by name detected | 21 MARST errors; identifiers used without a declaration in scope (`prog.alg:72: error: identifier 'realproceduresummand' not declared (see line 10)`); characters MARST does not accept (e.g. `_` in names, `{ }`) (`prog.alg:4: error: invalid character '_'`) |
| [E_agent_notes-s01](attempts/E_agent_notes-s01.md) | rejected by MARST | tr×9 → ran → tr×4 → ran → final tr | 74 lines, 5 procedures; no generic summation by name detected | 52 MARST errors; the text does not start with `begin` (a `program` header, a title or prose before it) (`prog.alg:16: error: invalid start of program or precompiled procedure`); number syntax (exponent written `e`, or `.5` style constants) (`prog.alg:20: error: real constant '1.' incomplete`) |
| [E_agent_notes-s02](attempts/E_agent_notes-s02.md) | rejected by MARST | ran → tr×8 → ran → tr → ran → tr×3 → final tr | 107 lines, 5 procedures; no generic summation by name detected | 76 MARST errors; characters MARST does not accept (e.g. `_` in names, `{ }`) (`prog.alg:3: error: invalid character '_'`); identifiers used without a declaration in scope (`prog.alg:106: error: identifier 'i' not declared (see line 10)`) |
| [F_agent_spec-s01](attempts/F_agent_spec-s01.md) | rejected by MARST | tr×5 → ran → tr×4 → ran → tr×3 → ok → final tr | 72 lines, 5 procedures; summand passed as a procedure parameter (works, but not Jensen's device) | 28 MARST errors; syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:6: error: invalid use of delimiter '!'`); identifiers used without a declaration in scope (`prog.alg:71: error: identifier 'lower' not declared (see line 23)`) |
| [F_agent_spec-s02](attempts/F_agent_spec-s02.md) | rejected by MARST | tr×15 → final tr | 62 lines, 7 procedures; no generic summation by name detected | 45 MARST errors; the text does not start with `begin` (a `program` header, a title or prose before it) (`prog.alg:15: error: invalid start of program or precompiled procedure`); procedure heading: formal parameters, `value` part and specifications do not agree (`prog.alg:7: error: formal parameter 'lower' not specified`) |
