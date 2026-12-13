# T3 N-queens · qwen4:35b-a3b · A_notes · sample 1

[Back to the cell](../README.md) · [Exact prompt](../prompts/A_notes.txt) · [Model's reasoning](A_notes-s01.reasoning.md) · [Program files](A_notes-s01/)

**Result:** correct · time 8.0 min · 11,385 output tokens · done_reason stop

Condition A: implementation notes only. Run `pilot1`, seed 1017.

## Answer: correct

**Quick review.** *What it is:* 47 lines, 1 procedure; recursive solve; Boolean arrays. *Main pitfalls:* text after an `end` is silently a comment up to the next `;`, `end` or `else` (the classic ALGOL 60 trap); borrowed from other languages: Pascal `end.`.

File: [answer.alg](A_notes-s01/answer.alg)

```algol
comment Counts, for every n = 1, 2, ..., 10, the number of placements of n non-attacking queens on an n x n board, using recursive backtracking;
begin
  Boolean array dc[1:20];
  Boolean array dp[1:20];
  Boolean array dm[1:20];
  integer n, i;

  integer procedure solve(row);
    value row;
    integer row;
  begin
    integer t, c;
    t := 0;
    if row > n then
      t := 1
    else
      begin
        for c := 1 step 1 until n do
          if (!dc[c]) & (!dp[row + c]) & (!dm[row - c + 10]) then
            begin
              dc[c] := true;
              dp[row + c] := true;
              dm[row - c + 10] := true;
              t := t + solve(row + 1);
              dc[c] := false;
              dp[row + c] := false;
              dm[row - c + 10] := false
            end
      end;
    solve := t
  end;

  for i := 1 step 1 until 20 do
    begin
      dc[i] := false;
      dp[i] := false;
      dm[i] := false
    end;

  for n := 1 step 1 until 10 do
    begin
      outinteger(1, n);
      outinteger(1, solve(1));
      outstring(1, "\n")
    end
end.
```

MARST messages:

```
prog.alg:1: warning: no symbols preceding delimiter 'comment'
prog.alg:46: warning: comment sequence following 'end' contains delimiter(s)
prog.alg:46: warning: comment sequence following 'end' terminated by eof
```


Program output:

```
1 1 
2 0 
3 0 
4 2 
5 10 
6 4 
7 40 
8 92 
9 352 
10 724
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
## Approach

The board state is kept in three global Boolean arrays (used column, "＋" diagonal `row+col`, "－" diagonal `row-col+10`). A recursive integer function `solve(row)` tries every column in the current row; if the square is free it marks the column and both diagonals, recurses to the next row and then unmarks them. When `row > n` a complete solution has been found, so it returns 1. Since the flags are always restored, one initial clearing suffices.

```algol
comment Counts, for every n = 1, 2, ..., 10, the number of placements of n non-attacking queens on an n x n board, using recursive backtracking;
begin
  Boolean array dc[1:20];
  Boolean array dp[1:20];
  Boolean array dm[1:20];
  integer n, i;

  integer procedure solve(row);
    value row;
    integer row;
  begin
    integer t, c;
    t := 0;
    if row > n then
      t := 1
    else
      begin
        for c := 1 step 1 until n do
          if (!dc[c]) & (!dp[row + c]) & (!dm[row - c + 10]) then
            begin
              dc[c] := true;
              dp[row + c] := true;
              dm[row - c + 10] := true;
              t := t + solve(row + 1);
              dc[c] := false;
              dp[row + c] := false;
              dm[row - c + 10] := false
            end
      end;
    solve := t
  end;

  for i := 1 step 1 until 20 do
    begin
      dc[i] := false;
      dp[i] := false;
      dm[i] := false
    end;

  for n := 1 step 1 until 10 do
    begin
      outinteger(1, n);
      outinteger(1, solve(1));
      outstring(1, "\n")
    end
end.
```

Output lines are `1 1`, `2 0`, `3 0`, `4 2`, `5 10`, `6 4`, `7 40`, `8 92`, `9 352`, `10 724`.
````

</details>
