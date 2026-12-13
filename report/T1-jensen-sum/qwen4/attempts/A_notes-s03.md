# T1 Jensen sum · qwen4:35b-a3b · A_notes · sample 3

[Back to the cell](../README.md) · [Exact prompt](../prompts/A_notes.txt) · [Model's reasoning](A_notes-s03.reasoning.md) · [Program files](A_notes-s03/)

**Result:** rejected by MARST · time 16.6 min · 23,561 output tokens · done_reason stop

Condition A: implementation notes only. Run `pilot1`, seed 3017.

## Answer: rejected by MARST

**Quick review.** *What it is:* 40 lines, 1 procedure; Jensen's device (index and summand passed by name); the double sum nests the procedure in its own argument. *Main pitfalls:* 9 MARST errors; identifiers used without a declaration in scope (`prog.alg:39: error: identifier 'v' not declared (see line 19)`); declarations after statements (in ALGOL 60 a block's declarations come first) (`prog.alg:12: error: declarator 'real' in invalid position`); syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:13: error: invalid use of delimiter 'value'`); text after an `end` is silently a comment up to the next `;`, `end` or `else` (the classic ALGOL 60 trap).

File: [answer.alg](A_notes-s03/answer.alg)

```algol
begin
  integer i, j;
  integer ki, kj, kn;
  integer array a[1:3, 1:4];
  integer array b[1:4, 1:3];

  begin comment the single general purpose summation procedure:
                 v is the summation index (by name, so every nesting
                 level may use its own index variable) and f is the
                 summand expression (by name) ; end comment;

  real procedure summation(lo, hi, v, f);
    value lo, hi;
    integer lo, hi, v;
    real f;
    begin
      real s;
      s := 0;
      for v := lo step 1 until hi do
        s := s + f;
      summation := s
    end;

  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
      begin
        a[i, j] := i + j;
        b[j, i] := j - i
      end;

  outinteger(1, entier(summation(1, 10, ki, ki*ki)));
  outstring(1, "\n");
  outreal(1, summation(1, 100, ki, 1.0 / ki));
  outstring(1, "\n");
  outinteger(1, entier(summation(1, 3, ki, summation(1, 4, kj, a[ki, kj]*b[kj, ki]))));
  outstring(1, "\n");
  outreal(1, summation(1, 50, kn, 1.0 / (kn*(kn+1))));
  outstring(1, "\n")
end
```

MARST messages:

```
prog.alg:10: warning: unlabelled dummy statement
prog.alg:10: warning: comment sequence following 'end' contains delimiter(s)
prog.alg:12: error: declarator 'real' in invalid position
prog.alg:13: error: invalid use of delimiter 'value'
prog.alg:14: error: declarator 'integer' in invalid position
prog.alg:15: error: declarator 'real' in invalid position
prog.alg:39: error: identifier 'v' not declared (see line 19)
prog.alg:39: error: identifier 'lo' not declared (see line 19)
prog.alg:39: error: identifier 'hi' not declared (see line 19)
prog.alg:39: error: identifier 'f' not declared (see line 20)
prog.alg:39: error: identifier 'summation' not declared (see line 21)
prog.alg:39: error: 9 errors detected on the first pass; translation terminated
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
## Analysis

The key design problem is a summation procedure that works for an arbitrary summand **and** can be nested inside itself. In ALGOL 60 the summand must be a *by‑name* parameter, and the summation index must also be a by‑name parameter (an integer variable supplied by the caller) — otherwise a nested call would clobber the outer loop's index. The caller therefore supplies distinct index variables (`ki`, `kj`, `kn`) declared in the main block, and the summand expression is written in terms of the index name that was passed in.

Results: 385, H₁₀₀ ≈ 5.18737751764, 34 (since (i+j)(j−i)=j²−i², giving 3·30−4·14), and 50/51 ≈ 0.980392156863.

```algol
begin
  integer i, j;
  integer ki, kj, kn;
  integer array a[1:3, 1:4];
  integer array b[1:4, 1:3];

  begin comment the single general purpose summation procedure:
                 v is the summation index (by name, so every nesting
                 level may use its own index variable) and f is the
                 summand expression (by name) ; end comment;

  real procedure summation(lo, hi, v, f);
    value lo, hi;
    integer lo, hi, v;
    real f;
    begin
      real s;
      s := 0;
      for v := lo step 1 until hi do
        s := s + f;
      summation := s
    end;

  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
      begin
        a[i, j] := i + j;
        b[j, i] := j - i
      end;

  outinteger(1, entier(summation(1, 10, ki, ki*ki)));
  outstring(1, "\n");
  outreal(1, summation(1, 100, ki, 1.0 / ki));
  outstring(1, "\n");
  outinteger(1, entier(summation(1, 3, ki, summation(1, 4, kj, a[ki, kj]*b[kj, ki]))));
  outstring(1, "\n");
  outreal(1, summation(1, 50, kn, 1.0 / (kn*(kn+1))));
  outstring(1, "\n")
end
```
````

</details>
