# T3 N-queens · Haiku 5.5 · A_notes · sample 1

[Back to the cell](../README.md) · [Exact prompt](../prompts/A_notes.txt) · [Reasoning summary](A_notes-s01.reasoning.md) · [Program files](A_notes-s01/)

**Result:** rejected by the translator · time 13 s · 1,877 output tokens

Condition A: implementation notes only. Batch `haiku`.

## Answer: rejected by the translator

**Quick review.** *What it is:* 43 lines, 2 procedures; recursive place. *Main pitfalls:* 2 MARST errors; syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:13: error: invalid use of relational operator`); identifiers used without a declaration in scope (`prog.alg:42: error: identifier 'corabs' not declared (see line 13)`).

File: [answer.alg](A_notes-s01/answer.alg)

```algol
begin
  integer n, count;
  integer array col[1:10];

  Boolean procedure safe(r, c);
    value r, c;
    integer r, c;
  begin
    integer i;
    Boolean ok;
    ok := true;
    for i := 1 step 1 until r - 1 do
      if col[i] = c or abs(col[i] - c) = r - i then
        ok := false;
    safe := ok
  end;

  procedure place(row, size);
    value row, size;
    integer row, size;
  begin
    integer c;
    if row > size then
      count := count + 1
    else
      for c := 1 step 1 until size do
        if safe(row, c) then
        begin
          col[row] := c;
          place(row + 1, size)
        end
  end;

  for n := 1 step 1 until 10 do
  begin
    count := 0;
    place(1, n);
    outinteger(1, n);
    outinteger(1, count);
    outstring(1, "\n")
  end
end
```

MARST messages:

```
prog.alg:13: error: invalid use of relational operator
prog.alg:42: error: identifier 'corabs' not declared (see line 13)
prog.alg:42: error: 2 errors detected on the first pass; translation terminated
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
```algol
begin
  integer n, count;
  integer array col[1:10];

  Boolean procedure safe(r, c);
    value r, c;
    integer r, c;
  begin
    integer i;
    Boolean ok;
    ok := true;
    for i := 1 step 1 until r - 1 do
      if col[i] = c or abs(col[i] - c) = r - i then
        ok := false;
    safe := ok
  end;

  procedure place(row, size);
    value row, size;
    integer row, size;
  begin
    integer c;
    if row > size then
      count := count + 1
    else
      for c := 1 step 1 until size do
        if safe(row, c) then
        begin
          col[row] := c;
          place(row + 1, size)
        end
  end;

  for n := 1 step 1 until 10 do
  begin
    count := 0;
    place(1, n);
    outinteger(1, n);
    outinteger(1, count);
    outstring(1, "\n")
  end
end
```
````

</details>
