# T4 own + sort · gpt-oss:latest · B_spec_noex · sample 3

[Back to the cell](../README.md) · [Exact prompt](../prompts/B_spec_noex.txt) · [Model's reasoning](B_spec_noex-s03.reasoning.md) · [Program files](B_spec_noex-s03/)

**Result:** rejected by MARST · time 9.8 min · 15,013 output tokens · done_reason stop

Condition B: Revised Report without its examples + notes. Run `pilot1`, seed 3017.

## Answer: rejected by MARST

**Quick review.** *What it is:* 73 lines, 4 procedures; state in an `own` variable; loop-based sort, comparison passed as a procedure parameter. *Main pitfalls:* 36 MARST errors; identifiers used without a declaration in scope (`prog.alg:72: error: identifier 'restart' not declared (see line 7)`); declarations after statements (in ALGOL 60 a block's declarations come first) (`prog.alg:5: error: declarator 'own' in invalid position`); characters MARST does not accept (e.g. `_` in names, `{ }`) (`prog.alg:15: error: invalid character '�'`); text after an `end` is silently a comment up to the next `;`, `end` or `else` (the classic ALGOL 60 trap); borrowed from other languages: `end if` / `end for` closers.

File: [answer.alg](B_spec_noex-s03/answer.alg)

```algol
begin
  integer procedure random(restart);
    value restart;
    Boolean restart;
    own integer state;
  begin
    if restart then
      begin
        state := 1;
        random := 1
      end
    else
      begin
        state := 25173 * state + 13849;
        state := state - 65536 * (state ÷ 65536);
        random := state
      end
  end

  Boolean procedure less(x, y);
    value x, y; Integer x, y;
  begin
    less := x < y
  end

  Boolean procedure modsort(x, y);
    value x, y; Integer x, y;
    integer rx, ry;
  begin
    rx := x - 100 * (x ÷ 100);
    ry := y - 100 * (y ÷ 100);
    if rx < ry then
      modsort := true
    else if rx > ry then
      modsort := false
    else
      modsort := x > y
  end

  procedure sort(a, n, before);
    integer array a; Integer n; Boolean procedure before;
    integer i, j, t;
  begin
    for i := 1 step 1 until n-1 do
      for j := i+1 step 1 until n do
        if before(a[j], a[i]) then
          begin
            t := a[i];
            a[i] := a[j];
            a[j] := t
          end
  end

  integer array a[1:20];
  integer n, i;

  n := 20;
  call random(true);
  for i := 1 step 1 until n do
    a[i] := random(false);
  call sort(a, n, less);
  for i := 1 step 1 until n do
    begin
      outinteger(1, a[i]); outterminator(1)
    end
  call sort(a, n, modsort);
  for i := 1 step 1 until n do
    begin
      outinteger(1, a[i]); outterminator(1)
    end
  stop
end
```

MARST messages:

```
prog.alg:5: error: declarator 'own' in invalid position
prog.alg:15: error: invalid character '�'
prog.alg:15: error: invalid character '�'
prog.alg:20: warning: comment sequence following 'end' contains delimiter(s)
prog.alg:21: error: invalid use of delimiter 'value'
prog.alg:21: error: invalid use of identifier 'Integerx'
prog.alg:26: warning: comment sequence following 'end' contains delimiter(s)
prog.alg:27: error: invalid use of delimiter 'value'
prog.alg:27: error: invalid use of identifier 'Integerx'
prog.alg:28: error: declarator 'integer' in invalid position
prog.alg:30: error: invalid character '�'
prog.alg:30: error: invalid character '�'
prog.alg:31: error: invalid character '�'
prog.alg:31: error: invalid character '�'
prog.alg:40: warning: comment sequence following 'end' contains delimiter(s)
prog.alg:41: error: declarator 'integer' in invalid position
prog.alg:41: error: declarator 'Boolean' in invalid position
prog.alg:42: error: declarator 'integer' in invalid position
prog.alg:54: warning: comment sequence following 'end' contains delimiter(s)
prog.alg:55: error: declarator 'integer' in invalid position
prog.alg:66: warning: comment sequence following 'end' contains delimiter(s)
prog.alg:72: error: identifier 'restart' not declared (see line 7)
prog.alg:72: error: identifier 'state' not declared (see line 9)
prog.alg:72: error: identifier 'state65536' not declared (see line 15)
prog.alg:72: error: identifier 'less' not declared (see line 23)
[... 42 lines in all, cut]
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
```algol
begin
  integer procedure random(restart);
    value restart;
    Boolean restart;
    own integer state;
  begin
    if restart then
      begin
        state := 1;
        random := 1
      end
    else
      begin
        state := 25173 * state + 13849;
        state := state - 65536 * (state ÷ 65536);
        random := state
      end
  end

  Boolean procedure less(x, y);
    value x, y; Integer x, y;
  begin
    less := x < y
  end

  Boolean procedure modsort(x, y);
    value x, y; Integer x, y;
    integer rx, ry;
  begin
    rx := x - 100 * (x ÷ 100);
    ry := y - 100 * (y ÷ 100);
    if rx < ry then
      modsort := true
    else if rx > ry then
      modsort := false
    else
      modsort := x > y
  end

  procedure sort(a, n, before);
    integer array a; Integer n; Boolean procedure before;
    integer i, j, t;
  begin
    for i := 1 step 1 until n-1 do
      for j := i+1 step 1 until n do
        if before(a[j], a[i]) then
          begin
            t := a[i];
            a[i] := a[j];
            a[j] := t
          end
  end

  integer array a[1:20];
  integer n, i;

  n := 20;
  call random(true);
  for i := 1 step 1 until n do
    a[i] := random(false);
  call sort(a, n, less);
  for i := 1 step 1 until n do
    begin
      outinteger(1, a[i]); outterminator(1)
    end
  call sort(a, n, modsort);
  for i := 1 step 1 until n do
    begin
      outinteger(1, a[i]); outterminator(1)
    end
  stop
end
```
````

</details>
