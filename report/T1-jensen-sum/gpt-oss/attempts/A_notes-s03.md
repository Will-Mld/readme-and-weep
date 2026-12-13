# T1 Jensen sum · gpt-oss:latest · A_notes · sample 3

[Back to the cell](../README.md) · [Exact prompt](../prompts/A_notes.txt) · [Model's reasoning](A_notes-s03.reasoning.md) · [Program files](A_notes-s03/)

**Result:** rejected by MARST · time 4.7 min · 8,660 output tokens · done_reason stop

Condition A: implementation notes only. Run `pilot1`, seed 3017.

## Answer: rejected by MARST

**Quick review.** *What it is:* 79 lines, 1 procedure; no generic summation by name detected. *Main pitfalls:* 83 MARST errors; characters MARST does not accept (e.g. `_` in names, `{ }`) (`prog.alg:25: error: invalid character '_'`); syntax: delimiters missing or misplaced (`;`, `then`, `do`, brackets) (`prog.alg:5: error: invalid use of delimiter '('`); identifiers used without a declaration in scope (`prog.alg:78: error: identifier 's' not declared (see line 18)`); text after an `end` is silently a comment up to the next `;`, `end` or `else` (the classic ALGOL 60 trap); borrowed from other languages: Pascal `var` declarations, Pascal typed parameters `(x: integer)`, Pascal result type `): integer;`, Pascal comments `{ }` / `(* *)`.

File: [answer.alg](A_notes-s03/answer.alg)

```algol
begin
  own integer array a[1:3,1:4];
  own integer array b[1:4,1:3];
  integer i,j;
  (* fill arrays *)
  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
      a[i,j] := i + j;
  for i := 1 step 1 until 4 do
    for j := 1 step 1 until 3 do
      b[i,j] := i - j;

  (* summation procedure *)
  procedure sum(low, high: integer; f: integer -> real; var total: real);
    integer k;
    real s;
  begin
    s := 0.0;
    for k := low step 1 until high do
      s := s + f(k);
    total := s
  end;

  (* summand procedures *)
  procedure f_i_square(i: integer) : real;
  begin
    f_i_square := real(i*i)
  end;

  procedure f_reciprocal(k: integer) : real;
  begin
    f_reciprocal := 1.0 / real(k)
  end;

  (* inner summand for double sum *)
  procedure f_inner(i: integer) : real;
    real inner_total;
    procedure f_j(j: integer) : real;
    begin
      f_j := real(a[i,j]) * real(b[j,i])
    end;
  begin
    sum(1,4,f_j,inner_total);
    f_inner := inner_total
  end;

  (* summand for fourth result *)
  procedure f_t(n: integer) : real;
  begin
    f_t := 1.0 / (real(n) * real(n+1))
  end;

  real sum_res;
  integer int_res;

  (* 1. sum i*i 1..10 *)
  sum(1,10,f_i_square,sum_res);
  int_res := integer(sum_res);
  outinteger(1,int_res);
  outstring(1,"\n");

  (* 2. sum 1/k 1..100 *)
  sum(1,100,f_reciprocal,sum_res);
  outreal(1,sum_res);
  outstring(1,"\n");

  (* 3. double sum *)
  sum(1,3,f_inner,sum_res);
  outreal(1,sum_res);
  outstring(1,"\n");

  (* 4. sum 1/(n*(n+1)) 1..50 *)
  sum(1,50,f_t,sum_res);
  outreal(1,sum_res);
  outstring(1,"\n");

  stop
end.
```

MARST messages:

```
prog.alg:5: error: invalid use of delimiter '('
prog.alg:13: error: invalid use of delimiter '('
prog.alg:14: error: declarator 'integer' in invalid position
prog.alg:14: error: declarator 'real' in invalid position
prog.alg:15: error: declarator 'integer' in invalid position
prog.alg:16: error: declarator 'real' in invalid position
prog.alg:24: error: invalid use of delimiter '('
prog.alg:25: error: invalid character '_'
prog.alg:25: error: invalid character '_'
prog.alg:27: error: invalid character '_'
prog.alg:27: error: invalid character '_'
prog.alg:27: error: invalid use of delimiter 'real' as expression operand
prog.alg:27: error: missing semicolon, 'else', or 'end' after statement
prog.alg:30: error: declarator 'procedure' in invalid position
prog.alg:30: error: invalid character '_'
prog.alg:32: error: invalid character '_'
prog.alg:32: error: invalid use of delimiter 'real' as expression operand
prog.alg:32: error: missing semicolon, 'else', or 'end' after statement
prog.alg:35: error: invalid use of delimiter '('
prog.alg:36: error: invalid character '_'
prog.alg:37: error: declarator 'real' in invalid position
prog.alg:37: error: invalid character '_'
prog.alg:38: error: declarator 'procedure' in invalid position
prog.alg:38: error: invalid character '_'
prog.alg:40: error: invalid character '_'
[... 86 lines in all, cut]
```


<details><summary>The model's whole reply (text around the code)</summary>

````markdown
```algol
begin
  own integer array a[1:3,1:4];
  own integer array b[1:4,1:3];
  integer i,j;
  (* fill arrays *)
  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do
      a[i,j] := i + j;
  for i := 1 step 1 until 4 do
    for j := 1 step 1 until 3 do
      b[i,j] := i - j;

  (* summation procedure *)
  procedure sum(low, high: integer; f: integer -> real; var total: real);
    integer k;
    real s;
  begin
    s := 0.0;
    for k := low step 1 until high do
      s := s + f(k);
    total := s
  end;

  (* summand procedures *)
  procedure f_i_square(i: integer) : real;
  begin
    f_i_square := real(i*i)
  end;

  procedure f_reciprocal(k: integer) : real;
  begin
    f_reciprocal := 1.0 / real(k)
  end;

  (* inner summand for double sum *)
  procedure f_inner(i: integer) : real;
    real inner_total;
    procedure f_j(j: integer) : real;
    begin
      f_j := real(a[i,j]) * real(b[j,i])
    end;
  begin
    sum(1,4,f_j,inner_total);
    f_inner := inner_total
  end;

  (* summand for fourth result *)
  procedure f_t(n: integer) : real;
  begin
    f_t := 1.0 / (real(n) * real(n+1))
  end;

  real sum_res;
  integer int_res;

  (* 1. sum i*i 1..10 *)
  sum(1,10,f_i_square,sum_res);
  int_res := integer(sum_res);
  outinteger(1,int_res);
  outstring(1,"\n");

  (* 2. sum 1/k 1..100 *)
  sum(1,100,f_reciprocal,sum_res);
  outreal(1,sum_res);
  outstring(1,"\n");

  (* 3. double sum *)
  sum(1,3,f_inner,sum_res);
  outreal(1,sum_res);
  outstring(1,"\n");

  (* 4. sum 1/(n*(n+1)) 1..50 *)
  sum(1,50,f_t,sum_res);
  outreal(1,sum_res);
  outstring(1,"\n");

  stop
end.
```
````

</details>
