**In short:** the weakest here. 1 correct program out of 64, and 11 hard-coded "passes".

- **Hard-coding:** on n-queens it prints the well-known counts instead of computing them. It did so 7 times in
  A–D, and 4 times with the tool, once as an array of the answers printed by a loop. On man or boy (A) it printed
  11 constants: the first four worked out by hand, the rest guessed.
- **Errors:** syntax errors and a missing `begin` dominate, plus Ada/Pascal habits (`end if`, `for … to`, typed
  parameters). The report reduces the habits (1.5 → 0.3 per program) without making programs compile.
- **With the tool:** it averages 12 calls without converging, except once. Its only correct program is T1 in F,
  a genuine Jensen's device, after 11 calls.
