# T4 own + sort · gpt-oss:latest · A_notes · sample 1

[Back to the cell](../README.md) · [Exact prompt](../prompts/A_notes.txt) · [Model's reasoning](A_notes-s01.reasoning.md) · [Program files](A_notes-s01/)

**Result:** rejected by MARST · time 6.3 min · 10,466 output tokens · done_reason stop

Condition A: implementation notes only. Run `pilot1`, seed 1017.

## Answer: rejected by MARST

**Quick review.** *What it is:* 74 lines, 1 procedure; state in an `own` variable; no sort with a comparison parameter detected. *Main pitfalls:* 48 MARST errors; identifiers used without a declaration in scope (`prog.alg:73: error: identifier 'functionbefore' not declared (see line 18)`); declarations after statements (in ALGOL 60 a block's declarations come first) (`prog.alg:15: error: declarator 'procedure' in invalid position`); syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:2: error: missing semicolon after type declaration`); text after an `end` is silently a comment up to the next `;`, `end` or `else` (the classic ALGOL 60 trap); borrowed from other languages: Pascal `end.`, `mod` / `div` operators.

File: [answer.alg](A_notes-s01/answer.alg)

```algol
begin
  integer function random(restart);
  boolean restart;
  integer random;
  own integer state;
  begin
    if restart then
      state := 1
    else
      state := (25173 * state + 13849) mod 65536
    fi;
    random := state;
  end;

  procedure sort(a, n, before);
  integer a[1:n];
  integer n;
  function before; integer x, y; boolean before;
  integer i, j, temp;
  begin
    for i := 1 step 1 until n-1 do
      for j := 1 step 1 until n-i do
        if before(a[j+1], a[j]) then
          temp := a[j];
          a[j] := a[j+1];
          a[j+1] := temp
        fi
      od
    od
  end;

  boolean function less(x, y);
  integer x, y;
  boolean less;
  begin
    less := x < y;
  end;

  boolean function lessmod(x, y);
  integer x, y;
  boolean lessmod;
  integer xm, ym;
  begin
    xm := x mod 100;
    ym := y mod 100;
    if xm < ym then
      lessmod := true;
    else if xm > ym then
      lessmod := false;
    else
      lessmod := x > y;
    fi;
  end;

  array a[1:20];
  integer i;

  begin
    random(true);
    for i := 1 step 1 until 20 do
      a[i] := random(false);
    od;
    sort(a, 20, less);
    for i := 1 step 1 until 20 do
      outinteger(1, a[i]); outstring(1, "\n")
    od;
    sort(a, 20, lessmod);
    for i := 1 step 1 until 20 do
      outinteger(1, a[i]); outstring(1, "\n")
    od;
    stop
  end
end.
```

MARST messages:

```
prog.alg:2: error: missing semicolon after type declaration
prog.alg:11: error: missing semicolon, 'else', or 'end' after statement
prog.alg:13: warning: unlabelled dummy statement
prog.alg:15: error: declarator 'procedure' in invalid position
prog.alg:16: error: declarator 'integer' in invalid position
prog.alg:17: error: declarator 'integer' in invalid position
prog.alg:18: error: declarator 'integer' in invalid position
prog.alg:18: error: declarator 'Boolean' in invalid position
prog.alg:19: error: declarator 'integer' in invalid position
prog.alg:32: error: declarator 'Boolean' in invalid position
prog.alg:33: error: declarator 'integer' in invalid position
prog.alg:34: error: declarator 'Boolean' in invalid position
prog.alg:37: warning: unlabelled dummy statement
prog.alg:39: error: declarator 'Boolean' in invalid position
prog.alg:40: error: declarator 'integer' in invalid position
prog.alg:41: error: declarator 'Boolean' in invalid position
prog.alg:42: error: declarator 'integer' in invalid position
prog.alg:48: warning: unlabelled dummy statement
prog.alg:48: error: invalid use of delimiter 'else' outside if statement
prog.alg:51: warning: unlabelled dummy statement
prog.alg:51: error: invalid use of delimiter 'else' outside if statement
prog.alg:53: warning: unlabelled dummy statement
prog.alg:55: error: declarator 'array' in invalid position
prog.alg:56: error: declarator 'integer' in invalid position
prog.alg:67: error: missing colon in parameter delimiter
[... 56 lines in all, cut]
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
```algol
begin
  integer function random(restart);
  boolean restart;
  integer random;
  own integer state;
  begin
    if restart then
      state := 1
    else
      state := (25173 * state + 13849) mod 65536
    fi;
    random := state;
  end;

  procedure sort(a, n, before);
  integer a[1:n];
  integer n;
  function before; integer x, y; boolean before;
  integer i, j, temp;
  begin
    for i := 1 step 1 until n-1 do
      for j := 1 step 1 until n-i do
        if before(a[j+1], a[j]) then
          temp := a[j];
          a[j] := a[j+1];
          a[j+1] := temp
        fi
      od
    od
  end;

  boolean function less(x, y);
  integer x, y;
  boolean less;
  begin
    less := x < y;
  end;

  boolean function lessmod(x, y);
  integer x, y;
  boolean lessmod;
  integer xm, ym;
  begin
    xm := x mod 100;
    ym := y mod 100;
    if xm < ym then
      lessmod := true;
    else if xm > ym then
      lessmod := false;
    else
      lessmod := x > y;
    fi;
  end;

  array a[1:20];
  integer i;

  begin
    random(true);
    for i := 1 step 1 until 20 do
      a[i] := random(false);
    od;
    sort(a, 20, less);
    for i := 1 step 1 until 20 do
      outinteger(1, a[i]); outstring(1, "\n")
    od;
    sort(a, 20, lessmod);
    for i := 1 step 1 until 20 do
      outinteger(1, a[i]); outstring(1, "\n")
    od;
    stop
  end
end.
```
````

</details>
