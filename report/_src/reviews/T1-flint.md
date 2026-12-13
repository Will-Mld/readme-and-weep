**Reviewed:** [best.alg](best.alg) from condition F (full report + compiler tool), sample 1. This is flint's
only correct program in the whole experiment (1 of 64 attempts, not counting hard-coded ones). It took 11 tool
calls (compile errors, a runtime error and wrong outputs along the way); the attempt page shows each step.

**Verdict:** correct, and a genuine Jensen's device. It deviates from the task in one point, and its output
conversion is fragile.

**How it works.**
- `SUM(L, U, x, f)` has `value L, U`, so the bounds are copied once, which is the idiomatic choice. `x` (integer)
  and `f` (real) are called by name.
- `for x := L step 1 until U do s := s + f` is Jensen's device.
- Each sum uses its own index variable (`k`, `i`, `j`, `n`). The double sum nests `SUM` in its own argument
  (line 24) with distinct indices `i` and `j`, which is correct.

**What a reviewer would flag.**
1. **Wrong array type** (lines 12–13). `array a[1:3, 1:4]` declares a **real** array: in ALGOL 60 `array` alone
   means `real array`. The task asks for integer arrays. The numbers come out right anyway, since small
   integers are exact as reals, but it doesn't do what was asked.
2. **Fragile output conversion** (lines 26 and 30). `outinteger(1, entier(s1))` truncates downwards. If the real
   sum came out as 384.9999999 instead of 385, the program would print 384. That is exact here only by luck of
   the numbers. Assigning to an integer variable, which rounds in ALGOL 60, or printing with `outreal`, would be
   robust.
3. **Empty statements** before `end` (`SUM := s;` at line 10, and the last `outstring` at line 33). A `;`
   before `end` adds an empty statement. It is legal, but it is a C/Pascal habit; MARST warns "unlabelled dummy statement" twice.
4. **All four results are `real` variables** (`s1`..`s4`, line 15), although results 1 and 3 are integers.
   That is what forces the `entier` calls of point 2; declaring `s1` and `s3` as `integer` would have
   avoided them.

**Compared with the reference:** the same structure (`value` bounds, by-name index and summand, nested call).
The differences are the array type and the output conversion. It is notable that this came from a model that
otherwise never produced a correct ALGOL program: the compiler loop got it there.
