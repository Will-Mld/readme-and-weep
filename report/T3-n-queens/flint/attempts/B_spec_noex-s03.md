# T3 N-queens · flint-1.1 · B_spec_noex · sample 3

[Back to the cell](../README.md) · [Exact prompt](../prompts/B_spec_noex.txt) · [Model's reasoning](B_spec_noex-s03.reasoning.md) · [Program files](B_spec_noex-s03/)

**Result:** rejected by MARST · time 6.9 min · 16,669 output tokens · done_reason stop

Condition B: Revised Report without its examples + notes. Run `pilot1`, seed 3017.

## Answer: rejected by MARST

**Quick review.** *What it is:* 61 lines, 4 procedures; no recursive procedure. *Main pitfalls:* 25 MARST errors; identifiers used without a declaration in scope (`prog.alg:60: error: identifier 'c' not declared (see line 13)`); characters MARST does not accept (e.g. `_` in names, `{ }`) (`prog.alg:5: error: invalid character '_'`); the text does not start with `begin` (a `program` header, a title or prose before it) (`prog.alg:27: error: invalid start of program or precompiled procedure`); borrowed from other languages: underscores in identifiers.

File: [answer.alg](B_spec_noex-s03/answer.alg)

```algol
begin
  integer N, cnt, r, c, i, n;
  Boolean bad;
  array col[1:10];
  procedure try_row;
    begin
      if r > N then cnt := cnt + 1;
      else begin c := 1; try_col; end;
    end;
  end;
  procedure try_col;
    begin
      if c <= N then begin
        i := 1;
        bad := false;
        check;
        if !bad then begin
          col[r] := c;
          r := r + 1;
          try_row;
          r := r - 1;
        end;
        c := c + 1;
        try_col;
      end;
    end;
  end;
  procedure check;
    begin
      if i >= r then bad := false;
      else begin
        if col[i] = c then bad := true;
        else begin
          if abs(r-i) = abs(c-col[i]) then bad := true;
          else begin
            i := i + 1;
            check;
          end;
        end;
      end;
    end;
  end;
  procedure doN;
    begin
      if n <= 10 then begin
        N := n;
        cnt := 0;
        r := 1;
        try_row;
        outinteger(1, n);
        outinteger(1, cnt);
        outstring(1, "\n");
        n := n + 1;
        doN;
      end;
    end;
  end;
  n := 1;
  doN;
end
```

MARST messages:

```
prog.alg:5: error: invalid character '_'
prog.alg:8: warning: unlabelled dummy statement
prog.alg:8: error: invalid use of delimiter 'else' outside if statement
prog.alg:8: error: invalid character '_'
prog.alg:8: warning: unlabelled dummy statement
prog.alg:9: warning: unlabelled dummy statement
prog.alg:10: warning: unlabelled dummy statement
prog.alg:11: warning: semicolon found after program
prog.alg:11: error: invalid character '_'
prog.alg:20: error: invalid character '_'
prog.alg:22: warning: unlabelled dummy statement
prog.alg:24: error: invalid character '_'
prog.alg:25: warning: unlabelled dummy statement
prog.alg:26: warning: unlabelled dummy statement
prog.alg:27: error: invalid start of program or precompiled procedure
prog.alg:31: warning: unlabelled dummy statement
prog.alg:31: error: invalid use of delimiter 'else' outside if statement
prog.alg:33: warning: unlabelled dummy statement
prog.alg:33: error: invalid use of delimiter 'else' outside if statement
prog.alg:35: warning: unlabelled dummy statement
prog.alg:35: error: invalid use of delimiter 'else' outside if statement
prog.alg:38: warning: unlabelled dummy statement
prog.alg:39: warning: unlabelled dummy statement
prog.alg:40: warning: unlabelled dummy statement
prog.alg:41: warning: unlabelled dummy statement
[... 43 lines in all, cut]
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
```algol
begin
  integer N, cnt, r, c, i, n;
  Boolean bad;
  array col[1:10];
  procedure try_row;
    begin
      if r > N then cnt := cnt + 1;
      else begin c := 1; try_col; end;
    end;
  end;
  procedure try_col;
    begin
      if c <= N then begin
        i := 1;
        bad := false;
        check;
        if !bad then begin
          col[r] := c;
          r := r + 1;
          try_row;
          r := r - 1;
        end;
        c := c + 1;
        try_col;
      end;
    end;
  end;
  procedure check;
    begin
      if i >= r then bad := false;
      else begin
        if col[i] = c then bad := true;
        else begin
          if abs(r-i) = abs(c-col[i]) then bad := true;
          else begin
            i := i + 1;
            check;
          end;
        end;
      end;
    end;
  end;
  procedure doN;
    begin
      if n <= 10 then begin
        N := n;
        cnt := 0;
        r := 1;
        try_row;
        outinteger(1, n);
        outinteger(1, cnt);
        outstring(1, "\n");
        n := n + 1;
        doN;
      end;
    end;
  end;
  n := 1;
  doN;
end
```
````

</details>
