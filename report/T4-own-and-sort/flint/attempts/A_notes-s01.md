# T4 own + sort · flint-1.1 · A_notes · sample 1

[Back to the cell](../README.md) · [Exact prompt](../prompts/A_notes.txt) · [Model's reasoning](A_notes-s01.reasoning.md) · [Program files](A_notes-s01/)

**Result:** rejected by MARST · time 5.7 min · 16,275 output tokens · done_reason stop

Condition A: implementation notes only. Run `pilot1`, seed 1017.

## Answer: rejected by MARST

**Quick review.** *What it is:* 74 lines, 1 procedure; state in an `own` variable; no sort with a comparison parameter detected. *Main pitfalls:* 56 MARST errors; the text does not start with `begin` (a `program` header, a title or prose before it) (`prog.alg:1: error: invalid start of program or precompiled procedure`); identifiers used without a declaration in scope (`prog.alg:73: error: identifier 'restart' not declared (see line 6)`); syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:10: error: invalid use of delimiter 'else' outside if statement`); text after an `end` is silently a comment up to the next `;`, `end` or `else` (the classic ALGOL 60 trap); borrowed from other languages: `end if` / `end for` closers, a `while` statement (ALGOL 60 only has `for … while …`), `mod` / `div` operators.

File: [answer.alg](A_notes-s01/answer.alg)

```algol
integer order;

integer function random(Boolean restart);
  own integer state;
  begin
    if restart then
      state := 1;
      random := 1
    else
      state := (25173 * state + 13849) mod 65536;
      random := state
    end
  end
end

Boolean function before(x, y);
  begin
    if order = 0 then
      before := x < y
    else
      before := (x mod 100 < y mod 100) | ((x mod 100 == y mod 100) & (x > y))
    end
  end
end

procedure sort(array a, integer n);
  integer i;
  integer j;
  integer t;
  begin
    i := n;
    while i > 1 do
      j := 1;
      while j < i do
        if before(a[j+1], a[j]) then
          t := a[j];
          a[j] := a[j+1];
          a[j+1] := t;
        end;
        j := j + 1;
      end;
      i := i - 1;
    end
  end
end

begin
  integer i;
  integer x;
  integer a[1:20];
  order := 0;
  x := random(true);
  i := 1;
  while i <= 20 do
    a[i] := random(false);
    i := i + 1;
  end;
  sort(a, 20);
  i := 1;
  while i <= 20 do
    outinteger(1, a[i]);
    outstring(1, "\n");
    i := i + 1;
  end;
  order := 1;
  sort(a, 20);
  i := 1;
  while i <= 20 do
    outinteger(1, a[i]);
    outstring(1, "\n");
    i := i + 1;
  end;
end
```

MARST messages:

```
prog.alg:1: error: invalid start of program or precompiled procedure
prog.alg:3: error: invalid start of program or precompiled procedure
prog.alg:4: error: invalid start of program or precompiled procedure
prog.alg:10: error: invalid use of delimiter 'else' outside if statement
prog.alg:10: error: missing semicolon, 'else', or 'end' after statement
prog.alg:14: error: equal number of 'begin' and 'end' brackets found
prog.alg:16: warning: comment sequence following 'end' contains delimiter(s)
prog.alg:18: error: only one program allowed
prog.alg:18: error: identifier 'main_program' multiply declared (see line 5)
prog.alg:24: error: equal number of 'begin' and 'end' brackets found
prog.alg:26: warning: comment sequence following 'end' contains delimiter(s)
prog.alg:27: error: invalid start of program or precompiled procedure
prog.alg:28: error: invalid start of program or precompiled procedure
prog.alg:29: error: invalid start of program or precompiled procedure
prog.alg:31: error: only one program allowed
prog.alg:31: error: identifier 'main_program' multiply declared (see line 5)
prog.alg:32: error: invalid use of delimiter 'while'
prog.alg:34: error: invalid use of delimiter 'while'
prog.alg:39: warning: unlabelled dummy statement
prog.alg:40: warning: semicolon found after program
prog.alg:40: error: invalid start of program or precompiled procedure
prog.alg:41: error: invalid start of program or precompiled procedure
prog.alg:42: error: invalid start of program or precompiled procedure
prog.alg:44: error: invalid start of program or precompiled procedure
prog.alg:47: warning: comment sequence following 'end' contains delimiter(s)
[... 62 lines in all, cut]
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
```algol
integer order;

integer function random(Boolean restart);
  own integer state;
  begin
    if restart then
      state := 1;
      random := 1
    else
      state := (25173 * state + 13849) mod 65536;
      random := state
    end
  end
end

Boolean function before(x, y);
  begin
    if order = 0 then
      before := x < y
    else
      before := (x mod 100 < y mod 100) | ((x mod 100 == y mod 100) & (x > y))
    end
  end
end

procedure sort(array a, integer n);
  integer i;
  integer j;
  integer t;
  begin
    i := n;
    while i > 1 do
      j := 1;
      while j < i do
        if before(a[j+1], a[j]) then
          t := a[j];
          a[j] := a[j+1];
          a[j+1] := t;
        end;
        j := j + 1;
      end;
      i := i - 1;
    end
  end
end

begin
  integer i;
  integer x;
  integer a[1:20];
  order := 0;
  x := random(true);
  i := 1;
  while i <= 20 do
    a[i] := random(false);
    i := i + 1;
  end;
  sort(a, 20);
  i := 1;
  while i <= 20 do
    outinteger(1, a[i]);
    outstring(1, "\n");
    i := i + 1;
  end;
  order := 1;
  sort(a, 20);
  i := 1;
  while i <= 20 do
    outinteger(1, a[i]);
    outstring(1, "\n");
    i := i + 1;
  end;
end
```
````

</details>
