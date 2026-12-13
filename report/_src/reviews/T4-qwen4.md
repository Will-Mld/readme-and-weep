**Reviewed:** [best.alg](best.alg) from condition A (**implementation notes only**, one answer), sample 2.
qwen4 passed T4 in 3 of 9 one-answer attempts and 17 of 20 with the tool.

**Verdict:** correct and cleanly structured. It uses `own`, a procedure parameter and Boolean expressions
idiomatically. Its modulo is a roundabout workaround through real arithmetic, although integer division was
available.

**How it works.**
- **`imod(x, m)`** (lines 5–14) computes `x - m * entier(x / m)` by converting to `real`. That gives the
  mathematical modulo (non-negative for m > 0, even for negative x), and is exact here: MARST's reals are C
  doubles, exact for integers below 2⁵³.
- **`random(restart)`** (lines 16–26) keeps `own integer s` inside the function, as required. It updates
  `s := imod(25173 * s + 13849, 65536)` and assigns `random := s` once, after the `if`. That is tidier than
  gpt-oss's version.
- **`less`** and **`modless`** are single Boolean expressions: `less := x < y`, and
  `modless := (rx < ry) | ((rx = ry) & (x > y))`. This is exactly the task's wording, and idiomatic.
- **`sortit(n, arr, before)`** (lines 46–63) is a bubble sort that bubbles the smallest element down from the
  end (`q` from n down to p + 1). It swaps only when `before(arr[q], arr[q-1])`, which keeps it stable. The
  comparison is a `Boolean procedure` parameter.

**What a reviewer would flag.**
1. **The modulo detour.** The notes say ÷ is typed `%`, so `x - m * (x % m)` would do it in integer arithmetic,
   as gpt-oss and the reference do. The real-number version is correct here, but it converts twice per call and
   depends on doubles being exact. The reasoning shows why: the model was unsure whether MARST's `/` and `%`
   divide as integers or as reals ("Unclear. Let's just use a helper approach avoiding ambiguity"), so it built
   a helper that is right either way. In ALGOL 60, `/` always gives a real and ÷ an integer. This program was
   written without the report, but the notes it had list `%` as the typing of ÷.
2. **Separate declarations per line** (`real rx; real rm;`, `integer p; integer q; integer t;`). These are
   verbose; `integer p, q, t;` is usual.
3. **The parameter order `(n, arr, before)`** differs from the task's "a[1], …, a[n]" phrasing. That is
   harmless.
4. **No `end` comments** on the procedure bodies. With five procedures, `end random;` and so on would help the
   reader.

**Compared with the reference:** the same design, with own state, a comparison parameter and stable exchange
sorting. The reference uses insertion sort with a labelled `go to`; this one uses a bubble sort with only `for`
loops. That is more readable and the same complexity. The main difference is the modulo.
