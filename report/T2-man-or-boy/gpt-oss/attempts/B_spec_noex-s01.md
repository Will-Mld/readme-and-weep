# T2 Man or boy · gpt-oss:latest · B_spec_noex · sample 1

[Back to the cell](../README.md) · [Exact prompt](../prompts/B_spec_noex.txt) · [Model's reasoning](B_spec_noex-s01.reasoning.md) · [Program files](B_spec_noex-s01/)

**Result:** rejected by MARST · time 16.0 min · 24,143 output tokens · done_reason stop

Condition B: Revised Report without its examples + notes. Run `pilot1`, seed 1017.

## Answer: rejected by MARST

**Quick review.** *What it is:* 56 lines, 7 procedures; Knuth's structure: A with a local B; x1..x5 specified as procedures. *Main pitfalls:* 26 MARST errors; the function result handled wrongly (assignment to the procedure name, or a typeless procedure used as a function) (`prog.alg:6: error: invalid use of typeless procedure identifier 'const2' in left part of assignment statement`); type or kind mismatch between actual and formal parameter, or in an assignment (`prog.alg:7: error: type of identifier 'const2' in left part of assignment statement incompatible with type of `); text after an `end` is silently a comment up to the next `;`, `end` or `else` (the classic ALGOL 60 trap); borrowed from other languages: Pascal `end.`.

File: [answer.alg](B_spec_noex-s01/answer.alg)

```algol
begin
  integer k, result;

  procedure const2;
  begin
    const2 := 2;
  end;

  procedure constm3;
  begin
    constm3 := -3;
  end;

  procedure const1;
  begin
    const1 := 1;
  end;

  procedure constm1;
  begin
    constm1 := -1;
  end;

  procedure const4;
  begin
    const4 := 4;
  end;

  procedure A(k, x1, x2, x3, x4, x5);
    value k;
    integer k;
    procedure x1, x2, x3, x4, x5;
    begin
      if k <= 0 then
        A := x4 + x5
      else
        begin
          procedure B;
          begin
            k := k - 1;
            B := A(k, B, x1, x2, x3, x4);
            A := B
          end;
          B
        end
    end;

  for k := 0 step 1 until 10 do
    begin
      result := A(k, const2, constm3, const1, constm1, const4);
      outinteger(1, result);
      outstring(1, "\n")
    end

end.
```

MARST messages:

```
prog.alg:7: warning: unlabelled dummy statement
prog.alg:12: warning: unlabelled dummy statement
prog.alg:17: warning: unlabelled dummy statement
prog.alg:22: warning: unlabelled dummy statement
prog.alg:27: warning: unlabelled dummy statement
prog.alg:55: warning: comment sequence following 'end' contains delimiter(s)
prog.alg:55: warning: comment sequence following 'end' terminated by eof
prog.alg:6: error: invalid use of typeless procedure identifier 'const2' in left part of assignment statement
prog.alg:7: error: type of identifier 'const2' in left part of assignment statement incompatible with type of assigned expression
prog.alg:11: error: invalid use of typeless procedure identifier 'constm3' in left part of assignment statement
prog.alg:12: error: type of identifier 'constm3' in left part of assignment statement incompatible with type of assigned expression
prog.alg:16: error: invalid use of typeless procedure identifier 'const1' in left part of assignment statement
prog.alg:17: error: type of identifier 'const1' in left part of assignment statement incompatible with type of assigned expression
prog.alg:21: error: invalid use of typeless procedure identifier 'constm1' in left part of assignment statement
prog.alg:22: error: type of identifier 'constm1' in left part of assignment statement incompatible with type of assigned expression
prog.alg:26: error: invalid use of typeless procedure identifier 'const4' in left part of assignment statement
prog.alg:27: error: type of identifier 'const4' in left part of assignment statement incompatible with type of assigned expression
prog.alg:35: error: invalid use of typeless procedure identifier 'A' in left part of assignment statement
prog.alg:35: error: invalid use of typeless procedure 'x4' in function designator
prog.alg:35: error: operand preceding '+' or '-' is not of arithmetic type
prog.alg:37: error: invalid use of typeless procedure 'x5' in function designator
prog.alg:37: error: operand following '+' or '-' is not of arithmetic type
prog.alg:37: error: type of identifier 'A' in left part of assignment statement incompatible with type of assigned expression
prog.alg:41: error: invalid use of typeless procedure identifier 'B' in left part of assignment statement
prog.alg:41: error: invalid use of typeless procedure 'A' in function designator
[... 34 lines in all, cut]
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
```algol
begin
  integer k, result;

  procedure const2;
  begin
    const2 := 2;
  end;

  procedure constm3;
  begin
    constm3 := -3;
  end;

  procedure const1;
  begin
    const1 := 1;
  end;

  procedure constm1;
  begin
    constm1 := -1;
  end;

  procedure const4;
  begin
    const4 := 4;
  end;

  procedure A(k, x1, x2, x3, x4, x5);
    value k;
    integer k;
    procedure x1, x2, x3, x4, x5;
    begin
      if k <= 0 then
        A := x4 + x5
      else
        begin
          procedure B;
          begin
            k := k - 1;
            B := A(k, B, x1, x2, x3, x4);
            A := B
          end;
          B
        end
    end;

  for k := 0 step 1 until 10 do
    begin
      result := A(k, const2, constm3, const1, constm1, const4);
      outinteger(1, result);
      outstring(1, "\n")
    end

end.
```
````

</details>
