**In short:** already knows ALGOL 60; with a compiler it is good at it. 8 of 36 correct in one answer, 63 of 80
with the tool.

- **Prior knowledge:** with only the notes (A) it writes Jensen's device, `own` state, `value` parts and Boolean
  arrays unprompted, and passes 3 of 12. The report doesn't raise that (C: 3 of 12).
- **Its main one-answer failure is running out of budget.** It reasons at length (the "high" reasoning level by
  default) and on man or boy always uses the whole 32k tokens tracing calls by hand, without writing a program.
- **With the tool:** typically 7 calls and 10–14 minutes per task. It writes small probe programs to settle
  questions about the language (for example, how a procedure is declared inside another one), then the real program.
  Notes only (E, 32/40) works as well as the full report (F, 31/40).
- **Habits:** `end.` at the end of the program (Pascal, in 108 of 687 programs). It compiles only because text
  after `end` is a comment. It also sometimes uses `mod`, which ALGOL 60 doesn't have.
- **Runs on this laptop at 65k context** with 76% of the model on the CPU; still the fastest per task here,
  thanks to 3B active parameters.
