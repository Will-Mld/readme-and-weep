**In short:** writes Pascal with ALGOL keywords, and doesn't learn its way out of it. 3 correct programs out of 64.

- **Notes only (A):** the programs are Pascal in disguise: `end.` at the end, `var` declarations, typed parameters
  `(x: integer)`, `for i := 1 to n`, `mod`. 0 of 12 compile.
- **With the report (B, C):** the accent drops from 3.7 to about 1 foreign construct per program, but it still
  averages more than 20 MARST errors per program. The usual ones are declarations after statements, parameters
  without specifications, a title or `program` line before `begin`, and underscores in names.
- **With the compiler tool (E, F):** in E it used all 15 calls in every attempt, mostly probing syntax it had
  invented. Once (F, T1) it had a correct program in its last test, then "polished" it into one that no longer
  compiled.
- **Its correct programs:**
  - T4 in B, one answer: `own` state, a procedure parameter, and modulo by integer division, all right;
  - T3 in D, after one repair;
  - T3 in F.
