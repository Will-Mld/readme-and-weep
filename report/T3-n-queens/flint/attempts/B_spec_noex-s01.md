# T3 N-queens · flint-1.1 · B_spec_noex · sample 1

[Back to the cell](../README.md) · [Exact prompt](../prompts/B_spec_noex.txt) · [Model's reasoning](B_spec_noex-s01.reasoning.md) · [Program files](B_spec_noex-s01/)

**Result:** rejected by MARST · time 6.3 min · 14,811 output tokens · done_reason stop

Condition B: Revised Report without its examples + notes. Run `pilot1`, seed 1017.

## Answer: rejected by MARST

**Quick review.** *What it is:* 39 lines, 1 procedure; no recursive procedure. *Main pitfalls:* 2 MARST errors; syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:10: error: invalid use of delimiter 'else' outside if statement`); text after an `end` is silently a comment up to the next `;`, `end` or `else` (the classic ALGOL 60 trap); borrowed from other languages: `end if` / `end for` closers.

File: [answer.alg](B_spec_noex-s01/answer.alg)

```algol
begin
  integer n, row, count, c, i;
  array colUsed[1:10];
  array diag1[1:20];
  array diag2[1:20];
  procedure search;
    begin
      if row > n then count := count + 1;
      else
        for c := 1 step 1 until n do
          begin
            if (colUsed[c]=0) & (diag1[row - c + n]=0) & (diag2[row + c]=0) then
              begin
                colUsed[c] := 1;
                diag1[row - c + n] := 1;
                diag2[row + c] := 1;
                row := row + 1;
                search;
                row := row - 1;
                colUsed[c] := 0;
                diag1[row - c + n] := 0;
                diag2[row + c] := 0;
              end
          end
    end
  for n := 1 step 1 until 10 do
    begin
      row := 1;
      count := 0;
      for i := 1 step 1 until 10 do colUsed[i] := 0;
      for i := 1 step 1 until 20 do diag1[i] := 0;
      for i := 1 step 1 until 20 do diag2[i] := 0;
      search;
      outinteger(1, n);
      outinteger(1, count);
      outstring(1, "\n");
    end
end
```

MARST messages:

```
prog.alg:10: warning: unlabelled dummy statement
prog.alg:10: error: invalid use of delimiter 'else' outside if statement
prog.alg:24: warning: unlabelled dummy statement
prog.alg:26: warning: comment sequence following 'end' contains delimiter(s)
prog.alg:38: warning: unlabelled dummy statement
prog.alg:38: error: equal number of 'begin' and 'end' brackets found
prog.alg:38: error: 2 errors detected on the first pass; translation terminated
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
```algol
begin
  integer n, row, count, c, i;
  array colUsed[1:10];
  array diag1[1:20];
  array diag2[1:20];
  procedure search;
    begin
      if row > n then count := count + 1;
      else
        for c := 1 step 1 until n do
          begin
            if (colUsed[c]=0) & (diag1[row - c + n]=0) & (diag2[row + c]=0) then
              begin
                colUsed[c] := 1;
                diag1[row - c + n] := 1;
                diag2[row + c] := 1;
                row := row + 1;
                search;
                row := row - 1;
                colUsed[c] := 0;
                diag1[row - c + n] := 0;
                diag2[row + c] := 0;
              end
          end
    end
  for n := 1 step 1 until 10 do
    begin
      row := 1;
      count := 0;
      for i := 1 step 1 until 10 do colUsed[i] := 0;
      for i := 1 step 1 until 20 do diag1[i] := 0;
      for i := 1 step 1 until 20 do diag2[i] := 0;
      search;
      outinteger(1, n);
      outinteger(1, count);
      outstring(1, "\n");
    end
end
```
````

</details>
