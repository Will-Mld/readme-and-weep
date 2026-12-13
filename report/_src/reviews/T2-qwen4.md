**Reviewed:** [best.alg](best.alg) from condition E (notes + compiler tool, no report), sample 8, after 10 tool
calls. qwen4 solved man or boy in 7 of 20 tool sessions and never in one answer.

**Verdict:** correct and textbook. This is Knuth's man-or-boy structure, written as cleanly as the reference,
with one deliberate simplification that is equivalent.

**How it works.**
- `integer procedure A(k, x1, x2, x3, x4, x5); value k; integer k, x1, x2, x3, x4, x5;` (lines 2–4). `k` is
  called by value, so each activation has its own copy, as the task demands. `x1..x5` are integers called by
  name, so each use re-evaluates the caller's expression. The Modified Report requires every parameter to be
  specified, and the specification is there.
- The local `integer procedure B` (lines 6–10) is declared inside A's body. By ALGOL's static scoping, every
  activation of A gets its own B, bound to that activation's `k` and `x1..x4`.
- `B := A(k, B, x1, x2, x3, x4)` passes **B itself** as an actual parameter to the by-name formal `x1`. A
  parameterless function designator is an expression, so whenever the new activation uses `x1`, this B runs
  again and decrements *this* activation's `k`. That aliasing is the whole point of the test.
- `A := if k <= 0 then x4 + x5 else B` (line 11).

**The simplification, and why it is equivalent.**
- Knuth, and the reference, write `B := A := A(k, B, …)` and `if k <= 0 then A := x4 + x5 else B`. B sets the
  result of its own A activation, which is the task's point (c).
- Here B sets only its own result, and A takes it with `else B`. The two can differ only if some *other* call of
  this activation's B, coming through a parameter deeper in the recursion, assigned A's result later.
- But every such call happens inside the call that A itself makes to B, and finishes before it. So the last
  assignment to A's result is always the value of A's own call of B, which is what this version returns.
- This is the form most modern translations use. A strict reading of the task's point (c) would ask for the
  `B := A := …` double assignment, the "assignment to an enclosing procedure's result" feature that T2 was meant
  to exercise. This program avoids it.

**What a reviewer would flag.**
1. **Point (c) of the task is implemented by equivalence, not literally** (see above). Worth a comment in the
   code.
2. **No `end A` / `end B` comments.** These are cosmetic, but they help with nested procedure bodies, as the
   reference shows.
3. **Nothing else.** The loop variable `i` is separate from `k`, output is one number per line, and there are no
   warnings.

**How it got there** (attempt page): the first full program was rejected ("missing semicolon after procedure
declaration"). Most of the later calls were small probe programs about how to declare a procedure inside
another one, and where a procedure's name may be assigned. Six of them were rejected (e.g. "invalid assignment
to procedure identifier 'B' outside procedure declaration body"). The final program was never run before it
was submitted, and it was right first time.

**Other notable T2 programs in this cell:**
- [E sample 3](attempts/E_agent_notes-s03.md) is also correct, but it **does not use call by name at all**.
  After six failed attempts in Knuth's form, which kept a stray label `B:` that hid the procedure `B`, it
  simulates the delayed arguments with arrays, one row per activation, and an explicit stack. It is a
  defunctionalised man or boy: correct, but it works around the language.
- The failures mostly have the right structure and wrong semantics:
  - `k` not called by value;
  - a wrong number of arguments;
  - or the end-comment trap.
