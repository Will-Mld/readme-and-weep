# T3 N-queens · Haiku 5.5 · A_notes · sample 2

[Back to the cell](../README.md) · [Exact prompt](../prompts/A_notes.txt) · [Reasoning summary](A_notes-s02.reasoning.md) · [Program files](A_notes-s02/)

**Result:** rejected by the translator · time 13 s · 2,503 output tokens

Condition A: implementation notes only. Batch `haiku`.

## Answer: rejected by the translator

**Quick review.** *What it is:* 41 lines, 1 procedure; recursive place. *Main pitfalls:* 4 MARST errors; syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:17: error: missing 'then' delimiter`); identifiers used without a declaration in scope (`prog.alg:40: error: identifier 'andd1' not declared (see line 17)`).

File: [answer.alg](A_notes-s02/answer.alg)

```algol
begin
  comment N-queens: count placements for board sizes 1 to 10;
  integer n, cnt, i;
  integer array col[1:10];
  integer array d1[2:20];
  integer array d2[1:19];

  procedure place(r);
  value r;
  integer r;
  begin
    integer c;
    if r > n then
      cnt := cnt + 1
    else
      for c := 1 step 1 until n do
        if col[c] = 0 and d1[r + c] = 0 and d2[r - c + 10] = 0 then
        begin
          col[c] := 1;
          d1[r + c] := 1;
          d2[r - c + 10] := 1;
          place(r + 1);
          col[c] := 0;
          d1[r + c] := 0;
          d2[r - c + 10] := 0
        end
  end;

  for n := 1 step 1 until 10 do
  begin
    for i := 1 step 1 until 10 do col[i] := 0;
    for i := 2 step 1 until 20 do d1[i] := 0;
    for i := 1 step 1 until 19 do d2[i] := 0;
    cnt := 0;
    place(1);
    outinteger(1, n);
    outinteger(1, cnt);
    outstring(1, "\n")
  end
end
```

MARST messages:

```
prog.alg:17: error: missing 'then' delimiter
prog.alg:17: error: missing semicolon, 'else', or 'end' after statement
prog.alg:27: error: missing semicolon after procedure declaration
prog.alg:40: error: identifier 'andd1' not declared (see line 17)
prog.alg:40: error: 4 errors detected on the first pass; translation terminated
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
```algol
begin
  comment N-queens: count placements for board sizes 1 to 10;
  integer n, cnt, i;
  integer array col[1:10];
  integer array d1[2:20];
  integer array d2[1:19];

  procedure place(r);
  value r;
  integer r;
  begin
    integer c;
    if r > n then
      cnt := cnt + 1
    else
      for c := 1 step 1 until n do
        if col[c] = 0 and d1[r + c] = 0 and d2[r - c + 10] = 0 then
        begin
          col[c] := 1;
          d1[r + c] := 1;
          d2[r - c + 10] := 1;
          place(r + 1);
          col[c] := 0;
          d1[r + c] := 0;
          d2[r - c + 10] := 0
        end
  end;

  for n := 1 step 1 until 10 do
  begin
    for i := 1 step 1 until 10 do col[i] := 0;
    for i := 2 step 1 until 20 do d1[i] := 0;
    for i := 1 step 1 until 19 do d2[i] := 0;
    cnt := 0;
    place(1);
    outinteger(1, n);
    outinteger(1, cnt);
    outstring(1, "\n")
  end
end
```
````

</details>
