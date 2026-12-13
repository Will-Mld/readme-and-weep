# T3 N-queens · flint-1.1 · A_notes · sample 3

[Back to the cell](../README.md) · [Exact prompt](../prompts/A_notes.txt) · [Model's reasoning](A_notes-s03.reasoning.md) · [Program files](A_notes-s03/)

**Result:** rejected by MARST · time 7.7 min · 21,915 output tokens · done_reason stop

Condition A: implementation notes only. Run `pilot1`, seed 3017.

## Answer: rejected by MARST

**Quick review.** *What it is:* 40 lines, 2 procedures; no recursive procedure. *Main pitfalls:* 24 MARST errors; the text does not start with `begin` (a `program` header, a title or prose before it) (`prog.alg:2: error: invalid start of program or precompiled procedure`); identifiers used without a declaration in scope (`prog.alg:39: error: identifier 'n' not declared (see line 8)`); procedure heading: formal parameters, `value` part and specifications do not agree (`prog.alg:8: error: formal parameter 'r' not specified`); text after an `end` is silently a comment up to the next `;`, `end` or `else` (the classic ALGOL 60 trap); borrowed from other languages: Pascal `for … to …` loops, `end if` / `end for` closers.

File: [answer.alg](A_notes-s03/answer.alg)

```algol
program queens;
  integer n, count;
  integer colUsed[1:10];
  integer diag1[1:20];
  integer diag2[1:20];

  procedure search(r);
    if r > n then
      count := count + 1
    else
      tryRow(r, 1)
  end

  procedure tryRow(r, c);
    if (colUsed[c] = 0) & (diag1[r - c + n] = 0) & (diag2[r + c] = 0) then
      begin
        colUsed[c] := 1;
        diag1[r - c + n] := 1;
        diag2[r + c] := 1;
        search(r + 1);
        colUsed[c] := 0;
        diag1[r - c + n] := 0;
        diag2[r + c] := 0;
      end
    if c < n then
      tryRow(r, c + 1)
  end

  begin
    for n := 1 to 10 do
      begin
        count := 0;
        search(1);
        outinteger(1, n);
        outinteger(1, count);
        outstring(1, "\n");
      end
  end
end
```

MARST messages:

```
prog.alg:2: error: invalid start of program or precompiled procedure
prog.alg:2: error: invalid start of program or precompiled procedure
prog.alg:3: error: invalid start of program or precompiled procedure
prog.alg:4: error: invalid start of program or precompiled procedure
prog.alg:5: error: invalid start of program or precompiled procedure
prog.alg:8: error: formal parameter 'r' not specified
prog.alg:8: error: specification part of procedure 'search' incomplete
prog.alg:14: error: missing semicolon after procedure declaration
prog.alg:14: warning: comment sequence following 'end' contains delimiter(s)
prog.alg:15: error: invalid start of program or precompiled procedure
prog.alg:18: error: invalid start of program or precompiled procedure
prog.alg:19: error: invalid start of program or precompiled procedure
prog.alg:20: error: invalid start of program or precompiled procedure
prog.alg:21: error: invalid start of program or precompiled procedure
prog.alg:22: error: invalid start of program or precompiled procedure
prog.alg:23: error: invalid start of program or precompiled procedure
prog.alg:25: error: invalid start of program or precompiled procedure
prog.alg:25: warning: comment sequence following 'end' contains delimiter(s)
prog.alg:29: warning: comment sequence following 'end' contains delimiter(s)
prog.alg:33: error: invalid start of program or precompiled procedure
prog.alg:34: error: invalid start of program or precompiled procedure
prog.alg:35: error: invalid start of program or precompiled procedure
prog.alg:36: error: invalid start of program or precompiled procedure
prog.alg:38: error: invalid start of program or precompiled procedure
prog.alg:39: error: identifier 'n' not declared (see line 8)
[... 28 lines in all, cut]
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
```algol
program queens;
  integer n, count;
  integer colUsed[1:10];
  integer diag1[1:20];
  integer diag2[1:20];

  procedure search(r);
    if r > n then
      count := count + 1
    else
      tryRow(r, 1)
  end

  procedure tryRow(r, c);
    if (colUsed[c] = 0) & (diag1[r - c + n] = 0) & (diag2[r + c] = 0) then
      begin
        colUsed[c] := 1;
        diag1[r - c + n] := 1;
        diag2[r + c] := 1;
        search(r + 1);
        colUsed[c] := 0;
        diag1[r - c + n] := 0;
        diag2[r + c] := 0;
      end
    if c < n then
      tryRow(r, c + 1)
  end

  begin
    for n := 1 to 10 do
      begin
        count := 0;
        search(1);
        outinteger(1, n);
        outinteger(1, count);
        outstring(1, "\n");
      end
  end
end
```
````

</details>
