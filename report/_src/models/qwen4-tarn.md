**In short:** the same qwen4, with ALGOL 60 disguised as "Tarn" (every keyword and I/O name renamed, and the
report scrubbed of its history and every "ALGOL"). It tests whether the model learns from the text or recalls
ALGOL.

- **It recalls.** In 8 of 12 one-answer reasoning traces it identifies the language ("Tarn — an ALGOL 60 report
  variant", "standard ALGOL 60 name substitution"), and it makes up a history for it.
- **It writes Tarn, not ALGOL.** No ALGOL keyword leaked into its programs.
- **The translation costs it.** One answer (C-Tarn): 0 of 12, with 10 replies out of budget (plain ALGOL: 3 of
  12, 6 out of budget).
- **With the tool (F-Tarn):** 6 of 16 (T1 2, T2 1, T3 2, T4 1 of 4), against 31 of 40 in plain ALGOL.
  - **The failures are syntax:** none of the 10 failed sessions ever printed the right numbers, and all used
    the 15 calls. The passes stopped after 2–12 calls.
  - **One pass is man or boy,** in Knuth's original form.
  - **The T4 pass found out by testing** that `%` is integer division, not modulo, and built its own `mod`.
