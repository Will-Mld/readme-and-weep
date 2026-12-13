# T3 N-queens · flint-1.1 · A_notes · sample 1

[Back to the cell](../README.md) · [Exact prompt](../prompts/A_notes.txt) · [Model's reasoning](A_notes-s01.reasoning.md) · [Program files](A_notes-s01/)

**Result:** rejected by MARST · time 7.0 min · 19,819 output tokens · done_reason stop

Condition A: implementation notes only. Run `pilot1`, seed 1017.

## Answer: rejected by MARST

**Quick review.** *What it is:* 48 lines, 2 procedures; no recursive procedure. *Main pitfalls:* 78 MARST errors; the text does not start with `begin` (a `program` header, a title or prose before it) (`prog.alg:1: error: invalid start of program or precompiled procedure`); identifiers used without a declaration in scope (`prog.alg:47: error: identifier 'N' not declared (see line 5)`); procedure heading: formal parameters, `value` part and specifications do not agree (`prog.alg:5: error: formal parameter 'r' not specified`); text after an `end` is silently a comment up to the next `;`, `end` or `else` (the classic ALGOL 60 trap); borrowed from other languages: `end if` / `end for` closers.

File: [answer.alg](A_notes-s01/answer.alg)

```algol
integer N, count;
integer colUsed(20), diag1Used(20), diag2Used(20);

procedure search(r);
  if r = N then
    count := count + 1
  else
    trycol(r, 0);
end

procedure trycol(r, c);
  if c < N then
    begin
      if colUsed[c] = 0 then
        begin
          if diag1Used[r - c + N] = 0 then
            begin
              if diag2Used[r + c] = 0 then
                begin
                  colUsed[c] := 1;
                  diag1Used[r - c + N] := 1;
                  diag2Used[r + c] := 1;
                  search(r + 1);
                  colUsed[c] := 0;
                  diag1Used[r - c + N] := 0;
                  diag2Used[r + c] := 0;
                end
            end
          end
        end
      end;
      trycol(r, c + 1);
    end
end

begin
  N := 1; count := 0; search(0); outinteger(1, N); outinteger(1, count); outstring(1, "\n");
  N := 2; count := 0; search(0); outinteger(1, N); outinteger(1, count); outstring(1, "\n");
  N := 3; count := 0; search(0); outinteger(1, N); outinteger(1, count); outstring(1, "\n");
  N := 4; count := 0; search(0); outinteger(1, N); outinteger(1, count); outstring(1, "\n");
  N := 5; count := 0; search(0); outinteger(1, N); outinteger(1, count); outstring(1, "\n");
  N := 6; count := 0; search(0); outinteger(1, N); outinteger(1, count); outstring(1, "\n");
  N := 7; count := 0; search(0); outinteger(1, N); outinteger(1, count); outstring(1, "\n");
  N := 8; count := 0; search(0); outinteger(1, N); outinteger(1, count); outstring(1, "\n");
  N := 9; count := 0; search(0); outinteger(1, N); outinteger(1, count); outstring(1, "\n");
  N := 10; count := 0; search(0); outinteger(1, N); outinteger(1, count); outstring(1, "\n");
end
```

MARST messages:

```
prog.alg:1: error: invalid start of program or precompiled procedure
prog.alg:2: error: invalid start of program or precompiled procedure
prog.alg:5: error: formal parameter 'r' not specified
prog.alg:5: error: specification part of procedure 'search' incomplete
prog.alg:11: error: invalid start of program or precompiled procedure
prog.alg:11: warning: comment sequence following 'end' contains delimiter(s)
prog.alg:12: error: invalid start of program or precompiled procedure
prog.alg:21: error: invalid start of program or precompiled procedure
prog.alg:22: error: invalid start of program or precompiled procedure
prog.alg:23: error: invalid start of program or precompiled procedure
prog.alg:24: error: invalid start of program or precompiled procedure
prog.alg:25: error: invalid start of program or precompiled procedure
prog.alg:26: error: invalid start of program or precompiled procedure
prog.alg:28: error: invalid start of program or precompiled procedure
prog.alg:32: error: invalid start of program or precompiled procedure
prog.alg:34: error: invalid start of program or precompiled procedure
prog.alg:36: warning: comment sequence following 'end' contains delimiter(s)
prog.alg:37: error: invalid start of program or precompiled procedure
prog.alg:37: error: invalid start of program or precompiled procedure
prog.alg:37: error: invalid start of program or precompiled procedure
prog.alg:37: error: invalid start of program or precompiled procedure
prog.alg:37: error: invalid start of program or precompiled procedure
prog.alg:38: error: invalid start of program or precompiled procedure
prog.alg:38: error: invalid start of program or precompiled procedure
prog.alg:38: error: invalid start of program or precompiled procedure
[... 81 lines in all, cut]
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
```algol
integer N, count;
integer colUsed(20), diag1Used(20), diag2Used(20);

procedure search(r);
  if r = N then
    count := count + 1
  else
    trycol(r, 0);
end

procedure trycol(r, c);
  if c < N then
    begin
      if colUsed[c] = 0 then
        begin
          if diag1Used[r - c + N] = 0 then
            begin
              if diag2Used[r + c] = 0 then
                begin
                  colUsed[c] := 1;
                  diag1Used[r - c + N] := 1;
                  diag2Used[r + c] := 1;
                  search(r + 1);
                  colUsed[c] := 0;
                  diag1Used[r - c + N] := 0;
                  diag2Used[r + c] := 0;
                end
            end
          end
        end
      end;
      trycol(r, c + 1);
    end
end

begin
  N := 1; count := 0; search(0); outinteger(1, N); outinteger(1, count); outstring(1, "\n");
  N := 2; count := 0; search(0); outinteger(1, N); outinteger(1, count); outstring(1, "\n");
  N := 3; count := 0; search(0); outinteger(1, N); outinteger(1, count); outstring(1, "\n");
  N := 4; count := 0; search(0); outinteger(1, N); outinteger(1, count); outstring(1, "\n");
  N := 5; count := 0; search(0); outinteger(1, N); outinteger(1, count); outstring(1, "\n");
  N := 6; count := 0; search(0); outinteger(1, N); outinteger(1, count); outstring(1, "\n");
  N := 7; count := 0; search(0); outinteger(1, N); outinteger(1, count); outstring(1, "\n");
  N := 8; count := 0; search(0); outinteger(1, N); outinteger(1, count); outstring(1, "\n");
  N := 9; count := 0; search(0); outinteger(1, N); outinteger(1, count); outstring(1, "\n");
  N := 10; count := 0; search(0); outinteger(1, N); outinteger(1, count); outstring(1, "\n");
end
```
````

</details>
