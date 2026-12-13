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
