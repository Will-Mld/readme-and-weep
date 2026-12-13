# Reasoning of qwen4:35b-a3b · B_spec_noex · T4 · sample 1

The model's thinking, as returned by Ollama, unedited.

## Round 0

We need to write an ALGOL 60 program for MARST.

Key challenges:
1. A Boolean function `random` with one Boolean parameter `restart`, holding own integer state declared inside the function. In MARST, `own` variable inside a procedure body — the procedure body acts like a block, so we can declare `own integer state` inside the procedure body? Wait, the procedure body must be a statement or code. A procedure body can be a statement. In ALGOL 60, a procedure body is a statement; a block is an unconditional statement, so we can have:

```
integer procedure random(restart); Boolean restart;
  begin integer state; state := ... end
```

Hmm, but we need the state to survive between calls, so it must be `own`. Actually, in MARST, own variables are static. The note says "The bounds of an own array must be constants" — that's about arrays. Own integer should be fine.

Actually careful: if we declare `own integer state; state := 1;` inside a begin-end block that is the procedure body, then each entry into the block would reset... no, own survives. But if we just declare `own integer state;` without initializing, its initial value is undefined (probably 0). We want to call random(true) first which sets state := 1 and returns 1.

Wait but the task: "If restart is true, random sets the state to 1 and returns 1. Otherwise it replaces the state by (25173 * state + 13849) mod 65536 and returns the new state."

So:
```
integer procedure random(restart); Boolean restart;
  begin own integer state;
    if restart then begin state := 1; random := 1 end
    else begin state := (25173*state + 13849) ... mod 65536; random := state end
  end random;
```

Hmm, careful with overflow: 25173 * state where state < 65536, so product up to 25173*65535 = 1,649,663,... let's compute: 25173*65535 = 25173*65536 - 25173 = 1,649,577,984 - 25173 = 1,649,552,811. Plus 13849 = 1,649,566,660. That's within 32-bit signed range (max 2,147,483,647). So no overflow. Good. Actually in C, integer arithmetic is 32-bit, so fine.

mod 65536: ALGOL 60 doesn't have a mod operator for that... we have `÷` for integer division: `a ÷ b = sign(a/b) × entier(abs(a/b))` — truncated division. So `x ÷ 65536` gives quotient; then state - (state ÷ 65536)*65536 gives remainder. Alternatively use `a - (a ÷ b)*b`. Since state is nonneg and positive, we can do:

state := state - (state ÷ 65536) * 65536; after state := 25173*state + 13849.

Wait careful: state := 25173*state + 13849 then state := state - (state ÷ 65536)*65536.

Actually a trick: `state := (25173*state + 13849) ÷ 65536 * 65536 ...` no. Let's just write:

```
state := 25173*state + 13849;
state := state - (state ÷ 65536)*65536;
```

Hmm but does MARST support `%` for division and we type ÷ as `%`? Yes: `÷` typed as `%`. So we could write `state mod 65536`? There's no mod. Use `%` operator with truncation: `state % 65536` gives quotient. Then remainder = state - (state % 65536)*65536.

Alternatively, is there a `mod`? No. Use the arithmetic.

Actually, since 65536 = 2^16, remainder = state - (state ÷ 65536)*65536 works.

Note the assignment statement to a procedure identifier: the type associated with procedure identifier random is integer since declared `integer procedure random`. Good.

Now, the assignment `random := 1` inside body — per 5.4.4, the first symbol of the procedure declaration must be the type declarator: `integer procedure random(...)`. Good.

2. Sorting procedure with a Boolean function parameter `before(x,y)`. In ALGOL 60, a Boolean function parameter must be specified. We can declare a procedure of procedure type: `Boolean procedure before;` in the specification part of the sorting procedure. Then the actual parameter is a procedure identifier (e.g., `less` or an anonymous procedure expression? The `<procedure identifier>` is the actual parameter — so we need named procedures). Actually per the grammar, actual parameter can be `<procedure identifier>`. Can it be a procedure expression (anonymous)? The grammar for actual parameter doesn't include `<procedure declaration>` in ALGOL 60 (that's ALGOL 68's procedure designator). So we must define named procedures `less(x,y)` and `lessmod(x,y)` and pass them as procedure identifiers.

Hmm, but does MARST accept passing a procedure identifier as an actual parameter to a formal procedure parameter, and then calling `before(x,y)` inside the body? Call by name for procedure parameters: The formal parameter `before` is a procedure identifier; using it in a procedure statement `before(x,y)` inside the body. With call by name replacement, `before` would be replaced by `less`. That should work. Alternatively call by value: value part with procedure identifier — 4.7.5.4 says a formal parameter called by value cannot in general correspond to a procedure identifier... except a procedure with empty formal parameter part defining a function designator. So we use call by name for the procedure parameter.

Also note MARST requirement: "Every formal parameter of a procedure must be specified in the procedure heading's specification part, including parameters called by name." So sorting procedure must specify all its formal params.

Let me write:

```
procedure sort(a, n, before);
  value n; integer array a; integer n; Boolean procedure before;
  ...
```

Hmm wait, can a procedure body contain a `begin ... end` block with declarations including the specification part? The specification part syntax: `<procedure heading> ::= <procedure identifier> <formal parameter part> ; <value part> <specification part>`. The value part is `value <identifier list> ;` and specification part is a sequence of `<specifier> <identifier list> ;`.

So:
```
procedure sort(a, n, before);
  value n;
  integer array a; integer n; Boolean procedure before;
  begin ... end sort;
```

Wait: can a procedure body be `begin ... end sort`? The procedure body is `<statement>`, and a block is an unconditional statement, and a block can be labelled: `<block> ::= <unlabelled block> | <label>: <block>`. So `begin ... end sort` — hmm, is `end sort` allowed? Actually the block syntax in the report is odd. Standard ALGOL 60: `begin integer i; ... end sort;`? The `end` followed by an identifier is standard practice (the report's grammar doesn't include `end <label>` but MARST surely accepts `end sort` or just `end`). To be safe, I'll write `end` without a label? Hmm, but the block must be terminated. In MARST, `end sort` should be fine. Let me be careful about ambiguity: writing `begin ... end;` vs `begin ... end sort;`. Both should be accepted by MARST. I'll use labelled end for clarity, but there's a subtle risk. Actually, there's a known MARST behavior: `end sort` is fine.

Hmm, but wait: the procedure body being a block. The block introduces a new level of nomenclature, so the formal parameters `a`, `n`, `before` inside the body are non-local to the body. Fine.

But careful: local declaration inside body vs formal parameter name conflict. 5.4.3 says if the identifier of a formal parameter is declared anew within the procedure body, it is given a local significance and actual parameters corresponding to it become inaccessible. So avoid redeclaring `a`, `n`, `before` inside the body.

3. The main program: call random(true), fill array of 20 elements, sort with less-than, print 20 values, sort again with the mod comparison, print.

Sorting algorithm: selection sort or insertion sort. Let's do a simple insertion sort or bubble sort using `before`.

Let me write:

```
begin
  integer array a[1:20];
  integer procedure random(restart); Boolean restart;
    begin own integer state;
      if restart then
        begin state := 1; random := 1 end
      else
        begin state := 25173*state + 13849;
              state := state - (state % 65536)*65536;
              random := state
        end
    end;
```

Hmm, careful: `if restart then ... else ...` where restart is a Boolean parameter called by name; that's fine.

Wait, there's a subtlety: `random := 1` inside the block body. Assignment to procedure identifier is allowed within the body of a procedure defining the value of a function designator. Good.

Another subtlety: the own variable declared inside the procedure body block. In MARST, own variables get static storage. But is a variable declared own inside a procedure body block reset each time the block is entered? No — own means on reentry, values are unchanged from last exit. So state persists. But on first entry it's undefined (probably 0). We call random(true) first to set state := 1.

Hmm, but the task says "It keeps an integer state that must survive between calls; that state must be declared inside the function itself". Good.

Now the comparison functions:

```
Boolean procedure less(x, y); integer x, y;
  less := x < y;

Boolean procedure lessmod(x, y); integer x, y;
  lessmod := x - (x % 100)*100 < y - (y % 100)*100 ...
```

Careful with operator precedence: `<` is second level (relational), `*` higher. `x - (x % 100)*100 < y - ...` — the relation is between `<simple arithmetic expression> <relational operator> <simple arithmetic expression>`, and simple arithmetic expressions can contain adding operators. So `x - (x%100)*100 < y - (y%100)*100` parses as relation between two simple arithmetic expressions: `x - (x%100)*100` and `y - (y%100)*100`. Good.

Then the "or ... and ..." condition: `(x mod 100 < y mod 100) or (x mod 100 = y mod 100 and x > y)`.

Boolean operators: ∨ is `|`, ∧ is `&`, ≡ is `==`. Precedence: ¬, ∧, ∨, ⊃, ≡. So ∧ binds tighter than ∨. So we can write `x mod 100 < y mod 100 ∨ (x mod 100 = y mod 100 ∧ x > y)`. With precedence ∧ before ∨, it's fine even without parens. But I'll add parens for clarity.

Note: values are nonnegative (0..65535), so x % 100 with truncation is fine (x nonneg).

Now, the Boolean function assignment: `Boolean procedure less(x,y); integer x, y; less := x < y;` — the body is an assignment statement. Good. Per 5.4.4, type declarator `Boolean` as the very first symbol. Good.

Now: passing procedure identifiers as actual parameters. In MARST, does it support procedure identifiers as actual parameters to a formal procedure parameter? The report says yes in principle. MARST supports procedure names as actual parameters I believe (procedure identifiers of procedures). Let me think... MARST 2.8 does support passing procedures as parameters. I'm fairly confident it handles procedure identifiers as actual parameters when the formal is specified as procedure type. Hmm, actually there might be limitations. An alternative safe approach: instead of passing a Boolean function, pass... hmm, the task explicitly requires the sorting procedure takes a Boolean function parameter. So we do it.

Actually, there is a risk that MARST does not support procedure identifiers as actual parameters. Let me think about MARST's implementation. MARST compiles ALGOL 60 to C. Procedure names are compiled as functions with C names. When you pass a procedure identifier as an actual parameter, MARST would generate a pointer or... Hmm.

MARST documentation: I recall MARST supports "procedure identifiers as actual parameters" to some extent. In MARST there's a notion of procedure-valued parameters and it requires specification. I believe MARST handles this by generating a wrapper function or by using a pointer. Since the notes emphasize "Every formal parameter of a procedure must be specified in the procedure heading's specification part, including parameters called by name", it implies that specifying procedure-type formals works.

Since call by name for a procedure parameter would substitute the text `less` for `before` in the body, then `before(x,y)` becomes `less(x,y)` — that works if MARST does textual substitution for call by name. Actually MARST does do this transformation for name parameters (it performs the body substitution). For procedure parameters called by name, MARST generates a function that... hmm.

Actually I recall MARST's approach: For a formal procedure parameter used in the body, MARST creates a C-level indirection. Let's just trust it works. Many ALGOL 60 exercises like this (sort with comparison function) are the standard test.

Hmm, let me reconsider. Actually, I recall that MARST does support procedure parameters: e.g., in tests, a procedure `Boolean procedure P(f, x); Boolean procedure f; ...` with `f(x)` calls. I'll go with it.

Now, one more consideration: the array `a` passed to sort as `integer array a` — arrays as actual parameters are passed by reference in MARST? MARST passes arrays... I believe MARST passes arrays by reference (pointer to the first element or to the array structure). With a formal declared `integer array a`, the actual `a[1:20]` maps correctly. Standard.

Now the sorting algorithm: Let's use insertion sort:

```
procedure sort(a, n, before);
  value n;
  integer array a; integer n; Boolean procedure before;
  begin
    integer i, j;
    integer array b[1:n]?  -- no, we sort in place
```

Wait, "sorts the elements a[1],...,a[n] of an integer array in place". Insertion sort:

```
begin
  integer i, j;
  for i := 2 step 1 until n do
    begin
      j := i;
      while before(a[j], a[j-1]) do  -- hmm, while element in for statement
      ...
    end
end
```

Hmm, careful with for statements and while loops in MARST. Let me use explicit while loops but be careful about the semantics of `while` for-list elements: `for i := E while F do S` — E evaluated each iteration before S, and F tested. Actually per 4.6.4.3: 

```
L3: V := E
    if ¬F then goto exhausted
    S
    goto L3
```

So E is re-evaluated each iteration. That's fine.

Let me write a simple selection sort with explicit goto-free structure, or insertion sort with while loops:

```
procedure sort(a, n, before);
  value n;
  integer array a; integer n; Boolean procedure before;
  begin
    integer i, j;
    i := 1;
    while i < n do
      begin
        j := i + 1;
        while j <= n do
          begin
            if before(a[j], a[i]) then
              begin
                j := a[i]; a[i] := a[j]; a[j] := j
              end;
            j := j + 1
          end;
        i := i + 1
      end
  end sort;
```

Hmm, the swap trick: `j := a[i]; a[i] := a[j]; a[j] := j`. Careful: after `j := a[i]`, then `a[i] := a[j]` swaps: a[i] becomes old a[i]... let's verify. Let x = a[i], y = a[j] initially. After `j := a[i]`: j = x. After `a[i] := a[j]`: a[i] = a[x] = y. After `a[j] := j`: a[x] = x... wait a[j] = a[x], and j = x, so a[x] := j = x. So a[x] becomes x?? That's wrong. Hmm: we want a[j] := x where j is the original j. Let's redo: we want to swap a[i] and a[j]. Trick: 
- `j := a[i]` → j now holds x (old a[i]).
- `a[i] := a[j]` → a[i] = a[x] = y (old a[j]). Correct.
- `a[j] := j`?? j = x, so a[x] := x. That sets a[old i index] = old a[i]... wait the index x here is the value of a[i], used as an array index — that's wrong! We need a[j_original] = x.

The classic trick is:
```
j := a[i]; a[i] := a[j]; a[j] := j;  -- no
```
Hmm, the classic swap using a temp variable: `t := a[i]; a[i] := a[j]; a[j] := t;`. That's clearer and correct. But careful with subscript evaluation order in assignment: `a[j] := t` with j being an integer variable — fine. Let's use a temp variable:

```
integer t;
...
if before(a[j], a[i]) then
  begin t := a[i]; a[i] := a[j]; a[j] := t end;
```

But careful: assignment statement left part `a[i] := a[j]` — per 4.2.3.1, subscript expressions in the left part are evaluated first, then the expression, then assignment. So `a[i] := a[j]` is fine (i and j unchanged). And `a[j] := t` fine.

Note: `t` must be declared; declare `integer i, j, t;` inside the body block. Wait — but `t` as identifier: fine.

Actually, hold on: should I worry that inside the sort procedure body, the block declares `integer i, j, t`, and the formal parameters `a`, `n`, `before` are non-local to the body — accessible via the body's implicit block? Yes, procedure body acts like a block; non-local identifiers get the value from the calling context. Fine.

Hmm, but there's a subtlety in ALGOL 60 with call-by-name parameters and non-local access — MARST handles it.

One more: is `while` a for-list element used with `for` or can I use it as a loop guard elsewhere? The `while` element only appears in for statements per the grammar: `<for list element> ::= <arithmetic expression> while <Boolean expression>`. So `while` only appears inside a for clause. I can't write a standalone `while ... do` statement. So loops must be `for ... do` with while element, or with goto.

So:
```
for i := 1 step 1 until n - 1 do
  ...
```
Hmm, but modifying the controlled variable inside the body is discouraged (the report says on exit the value is as at the go to; not specified otherwise). Better to use a separate index.

Let's write with for statements using while element:

```
procedure sort(a, n, before);
  value n;
  integer array a; integer n; Boolean procedure before;
  begin
    integer i, j, t;
    for i := 1, 2 while i < n do
      ...
```

Hmm, using a for list with a while element: `for i := 1, 2 while i < n do S`. Per the semantics, for list elements are taken one by one in the order written; the first element gives value 1 (once), then the second element `2 while i < n` generates: V := 2; test i<n; if false exit; execute S; repeat. That works nicely: first iteration i=1, then continues from 2 while i<n.

But careful: inside S, do we modify i? No.

Actually simpler: use `for i := 1 step 1 until n-1 do` for the outer loop, and for the inner loop `for j := i+1 step 1 until n do`. Modifying nothing of the controlled variable. That's clean.

Wait, but there's a subtlety: does MARST handle `until n-1` where n is a formal value parameter? Yes.

Hmm, but the step-until semantics: `V := A; if (V-C)*sign(B) > 0 then exit; S; V := V+B; goto`. With A = 1, B = 1, C = n-1: for n=20, V goes 1..19. Good. If n = 1, C = 0, V=1, (1-0)*1 > 0 → exit immediately. Good.

Let me use insertion sort:

```
for i := 2 step 1 until n do
  begin
    j := i;
    for j := j - 1 ... 
```

Hmm, better not to modify controlled variable. Let's use selection sort (simple, O(n²), no modification of controlled variables):

```
for i := 1 step 1 until n do
  begin
    j := i;
    for k := i + 1 step 1 until n do
      if before(a[k], a[j]) then j := k;
    t := a[i]; a[i] := a[j]; a[j] := t
  end
```

Wait but `for k := i+1 step 1 until n do` — when i = n, i+1 = n+1 > n so the loop is empty; good. Note the loop variable k doesn't conflict.

Hmm, careful: in a for statement, when we set `j := k` inside the body — k is the controlled variable of the inner for statement, j is a regular variable. Fine.

This is selection sort; stable? No, but the task doesn't require stability. Let's check the second ordering: "x mod 100 is less than y mod 100, or x mod 100 equals y mod 100 and x is greater than y". This defines a strict total order except for elements with equal mod 100 and equal values (duplicates) — then neither comes before the other, and also `before(x,y)` false and `before(y,x)` false. Selection sort handles that fine (order among equal-mod elements: sorted by value descending among those with the same mod... wait: the order is by mod ascending; ties broken by value descending). Fine.

Now main program:

```
begin
  integer array a[1:20];
  ...
  random(true);  -- as a procedure statement
  for i := 1 step 1 until 20 do a[i] := random(false);
```

Hmm, careful: the call `random(true)` as a procedure statement. That's allowed (procedure statement). But some compilers warn about ignoring the function value. MARST accepts procedure statements for function procedures? In ALGOL 60, `<procedure statement> ::= <procedure identifier> <actual parameter part>` — yes, it's allowed regardless of whether the procedure defines a function value.

Actually, careful with call by name for `restart`: `random(true)` — the formal `restart` is Boolean and called by name; substituted with `true`. Fine.

Then filling: `for i := 1 step 1 until 20 do a[i] := random(false);`

Now the assignment to a[i] where the RHS is a function designator — each evaluation calls random. Fine.

Then:
```
sort(a, 20, less);
for i := 1 step 1 until 20 do begin outinteger(1, a[i]); outstring(1, "\n") end;
sort(a, 20, lessmod);
for i := 1 step 1 until 20 do begin outinteger(1, a[i]); outstring(1, "\n") end;
```

Wait — outinteger writes the value followed by a space. Then outstring with "\n" writes a newline. So each number is on its own line, with a trailing space before the newline. That should be fine ("Print only the numbers"). Hmm, trailing spaces might be OK. To be safe, maybe use outterminator? outinteger already writes a trailing space. Fine.

Hmm, but a possible concern: is the number followed by a space then newline — leading/trailing whitespace typically ignored by checkers. Fine.

Now about the program structure: The main program must be a block or compound statement not contained within another statement, making no use of other statements not contained within it. So everything must be inside one block: declarations of procedures (random, less, lessmod, sort), then the statements.

But careful: `less` and `lessmod` are used as actual procedure parameters — they're declared in the block head, so they're visible in the main statements. Fine.

Now, an important issue: `random`'s own variable. If the block is entered only once (main program), fine.

Another potential issue: MARST might require that a procedure declaration inside a block head — yes, `<declaration>` includes `<procedure declaration>`.

Order of declarations: In the block head, all declarations then statements. MARST may require that procedures be declared before use? Not necessarily, but let's declare random, less, lessmod, sort in the head.

Let me also consider: should `n` be passed by value to sort? Passing by value is cleaner (avoids the actual being modified). `value n` in the value part. But careful: the value part syntax: `<value part> ::= value <identifier list> ;`. So:

```
procedure sort(a, n, before);
  value n;
  integer array a; integer n; Boolean procedure before;
  begin ... end sort;
```

Hmm, the order in the heading: `<procedure heading> ::= <procedure identifier> <formal parameter part> ; <value part> <specification part>`. So `procedure sort(a, n, before); value n; integer array a; integer n; Boolean procedure before;`. Good — the value part comes before the specification part per the grammar. MARST probably accepts either order, but let's follow the grammar.

Wait, one issue: `integer array a;` — specifier can be `<type> array` = `integer array`. Good.

Another issue: MARST's array parameter passing. When passing `a` (a local array of the main block) to a formal `integer array a`, MARST passes it by reference. I'm fairly confident MARST passes arrays by reference for non-value parameters. Yes.

Now `before` as a formal procedure parameter used in the body: `if before(a[k], a[j]) then ...`. Hmm — will MARST handle calling a procedure through a procedure-name parameter? With call-by-name, the body text `before(a[k], a[j])` becomes `less(a[k], a[j])` after substitution... but with MARST's compilation, it needs to know. Actually MARST does perform name substitution for name parameters. But when a procedure name is passed as an actual parameter for a procedure-name formal, MARST might handle it specially.

Hmm, I'm a bit nervous. Let me think about what MARST actually does. MARST (by Alfred Noll? no — MARST is by ... "marst" is an ALGOL 60 compiler written by ... I think it's by "H. Lang"? Actually MARST 2.8 is maintained as part of the ALGOL 60 resources; author: "Michael Hommel"? Let me recall: MARST is a compiler for MARST's ALGOL 60 Subset... I believe the author is "Alfred Feldman"? Not sure. Anyway.

MARST's documentation (marst.tex) mentions that it implements the Modified Report, and it does support procedure parameters including procedure-valued formal parameters. I recall the MARST manual has an example:

```
procedure P(a); value a; integer a; ...
```

Hmm. I do recall MARST supports "procedure identifier as actual parameter" — there's a known feature where the formal parameter of procedure type is compiled as a function pointer? In ALGOL 60 → C, procedures are functions; passing a procedure name would require a pointer type. C supports function pointers, so it's feasible.

Since the task explicitly asks for a Boolean function parameter, presumably MARST supports it (the task designer verified with MARST). Let's go.

One more consideration: within the body, calling `before(x, y)` where before is a formal procedure parameter — this is a procedure statement used in a Boolean context. Hmm! `before(a[k], a[j])` is a procedure statement, not a function designator! Per the syntax, `<procedure statement> ::= <procedure identifier> <actual parameter part>` is a statement, and `<function designator>` is a primary in expressions. In the expression context `if before(a[k],a[j]) then`, the parser must interpret `before(a[k],a[j])` as a function designator. Since `<primary>` includes `<function designator>`, and the function designator is `<procedure identifier> <actual parameter part>`, the text `before(a[k],a[j])` in an expression position parses as a function designator. Good — there's a potential ambiguity (longest match), but in an expression position it must be a function designator. Fine.

To be safer, I could write the call as `before(a[k], a[j])` in an expression — that's the only way. OK.

Now let me also double check the `less` procedure: 

```
Boolean procedure less(x, y); integer x, y;
  less := x < y;
```

The procedure body is an assignment statement. Good. But hold on: MARST might require the type declarator first: `Boolean procedure less(x,y); integer x, y; less := x < y;`. Good.

Now about "Boolean procedure" — is `Boolean procedure` a valid `<procedure declaration>`? `<procedure declaration> ::= procedure <procedure heading> <procedure body> | <type> procedure <procedure heading> <procedure body>`. Yes.

Now, potential conflict: the formal parameter names `x`, `y` in less/lessmod. Fine.

Another consideration: MARST requires all formal parameters specified — done for all procedures: random(restart) specified `Boolean restart`; sort(a,n,before) specified; less(x,y) specified `integer x, y`; lessmod same.

Now the main program statements. Let's also consider that after sorting with less and printing, we sort again with lessmod. Good.

Let me now think about whether `random`'s own variable works in MARST: `own integer state;` inside a block that is a procedure body. MARST compiles own variables as static. Should work.

But wait — there's a subtlety about the procedure body being a block: each call re-enters the block; own variables retain values. Good.

However: MARST might have an issue with `own` variables inside a procedure body block? Should be fine.

Alternative: declare `own integer state;` directly in the main block head and have random use it — but the task says state must be declared inside the function itself. So inside.

Hmm, but if the state is declared inside the procedure body block as `own`, and the block is the body — that's "declared inside the function itself". Good.

Now, another thought: what if MARST treats a procedure body block's own declarations... fine.

Let me now think about potential issue with `a[i] := random(false)` inside a for statement where the function has call-by-name parameter. Fine.

Let's write the whole program.

```algol
begin
  integer array a[1:20];

  integer procedure random(restart); Boolean restart;
    begin
      own integer state;
      if restart then
        begin
          state := 1;
          random := 1
        end
      else
        begin
          state := 25173 * state + 13849;
          state := state - (state % 65536) * 65536;
          random := state
        end
    end random;

  Boolean procedure less(x, y); integer x, y;
    less := x < y;

  Boolean procedure lessmod(x, y); integer x, y;
    lessmod := x - (x % 100)*100 < y - (y % 100)*100
           ∨ (x - (x % 100)*100 = y - (y % 100)*100 ∧ x > y);
```

Hmm wait: `lessmod := <Boolean expression>` — assignment to a Boolean procedure identifier with a Boolean expression. Good. But careful about precedence between `=` (relational, second level) and `<`: both are relational operators at the same level, and relation is `<simple arithmetic expression> <relational operator> <simple arithmetic expression>` — chaining isn't allowed in a single relation, but here the ∨ separates them, so fine.

Let me be explicit with parentheses to avoid parsing ambiguity:

```
    lessmod := (x - (x % 100)*100 < y - (y % 100)*100)
        ∨ ((x - (x % 100)*100 = y - (y % 100)*100) ∧ x > y);
```

Now, the `%` operator: report says ÷ is "defined only for two operands of type integer and will yield a result of type integer". Here x, y are integers. 25173*state where state is integer → integer. 65536 integer literal → integer. Good.

Now, one concern: MARST's `%` operator — does it truncate toward zero for nonnegative values? Yes, nonneg here.

Now sort:

```
  procedure sort(a, n, before);
    value n;
    integer array a; integer n; Boolean procedure before;
    begin
      integer i, j, k, t;
      for i := 1 step 1 until n do
        begin
          j := i;
          for k := i + 1 step 1 until n do
            if before(a[k], a[j]) then j := k;
          t := a[i]; a[i] := a[j]; a[j] := t
        end
    end sort;
```

Hmm: inside the inner for statement body, `if before(...) then j := k;` is an if statement (unconditional statement = assignment statement). Fine.

But careful: the inner `for k := i+1 step 1 until n do if ... then j := k;` — the body of the for statement is the if statement. Then after that, `t := a[i]; ...` follows as a separate statement. But wait: is there an ambiguity where the if-statement's structure could swallow the following statement? `if B then j := k;` then `t := a[i]` — since `j := k` is an assignment statement and there's no else, the if statement ends at the `;`. Fine.

Actually, careful with MARST and dangling else — not an issue here.

Then the main statements:

```
  random(true);
  for i := 1 step 1 until 20 do
    a[i] := random(false);
  sort(a, 20, less);
  for i := 1 step 1 until 20 do
    begin outinteger(1, a[i]); outstring(1, "\n") end;
  sort(a, 20, lessmod);
  for i := 1 step 1 until 20 do
    begin outinteger(1, a[i]); outstring(1, "\n") end;
  stop
end.
```

Hmm: `random(true);` as a procedure statement — MARST might complain? Actually, I wonder whether MARST errors on a procedure statement whose procedure returns a value. In standard ALGOL, that's legal. I'll include it since the task says "call random(true) once".

Hmm, but a subtle danger: with call by name, `restart` is replaced by `true`. In the body, `if restart then` becomes `if true then`. Fine.

Also `for i := 1 step 1 until 20 do a[i] := random(false);` — i is not declared in main! The main block's statements come after the declarations; `i` is used as the controlled variable but must be declared. Per section 5, "all identifiers of a program must be declared" except formal parameters and labels. MARST likely requires declaration of `i`. Let me declare `integer i;` in the block head.

Wait, but there's a scope issue: `i` declared in the main block, and also `i` in sort's body block — different blocks, no conflict.

Hmm, careful: if I declare `integer i;` in the main block and pass `a` to sort, and sort uses its own local `i`. Fine.

Now let's double-check the "program" definition: "A program is a block or compound statement which is not contained within another statement and which makes no use of other statements not contained within it." Our whole program is a block: `begin ... end`. Good.

Let me now reconsider the `random` function's state semantics and simulate the sequence to make sure it's right (not strictly necessary, but let's verify no overflow).

state₀ = 1 (after random(true)). Then state₁ = 25173*1 + 13849 = 39022. state₂ = 25173*39022 + 13849 = ?

25173 * 39022 = 25173*39000 = 981,747,000; plus 25173*22 = 553,806 → 982,300,806. Plus 13849 = 982,314,655. mod 65536: 982,314,655 / 65536 ≈ 14989.0. 14989*65536 = 982,319,104? Let's compute: 14989 * 65536 = 14989 * 65536 = (15000 - 11)*65536 = 983,040,000 - 720,896 = 982,319,104. That's greater than 982,314,655, so quotient is 14988: 14988*65536 = 982,319,104 - 65,536 = 982,253,568. 982,314,655 - 982,253,568 = 61,087. So state₂ = 61087. Fine, no overflow (max product 25173*65535+13849 ≈ 1.6496e9 < 2.147e9). Good.

Now, does MARST use 32-bit integers with wraparound? Fine either way since no overflow.

Let me double check the second sort order and output. Not needed to compute.

One concern: The task says "call random(true) once, then fill an integer array of 20 elements with the next 20 values returned by random(false)". Our program does exactly that.

Now, potential MARST issue: `outstring(1, "\n")` — the string is an actual parameter; fine.

Another potential issue: MARST's handling of the procedure identifier as actual parameter `less`. If MARST doesn't support it, we'd need a fallback. Since I can't test, go with it.

Hmm, wait. Let me reconsider: Maybe there's a risk with MARST and using a procedure-name parameter in a call. In MARST, procedure identifiers of procedures declared in a block are compiled as C functions. A formal procedure parameter `before` called by name: MARST implements call by name by generating, for each name parameter, an actual C-level "closure"? For non-procedure name parameters, MARST generates a function that computes the expression. For a procedure-name actual parameter, MARST would need to handle it.

I recall that MARST does support procedure parameters — the MARST manual mentions something like: "Procedure identifiers may be passed as actual parameters if the corresponding formal parameter is specified as procedure." Let me just trust.

Alternatively, a safer route that still satisfies the task: make the comparison functions be procedures and pass them. There's no alternative really.

Let me also consider whether MARST would complain that `less` and `lessmod` are Boolean procedures that don't declare... they're fine.

One more consideration about MARST and `Boolean` vs `boolean`: notes say `Boolean` typed as `Boolean` (or `boolean`). Use `Boolean`.

Another consideration: MARST requires the source file to end with a newline — that's about the file, and our code block will have one.

Let me consider whether MARST handles the `for k := i + 1 step 1 until n do` where n is a value parameter — yes.

Let's also double check the sort handles the case where `before` is not a strict weak ordering — no problem.

Now let me reconsider one thing: in the sort procedure, `t` is used; `integer i, j, k, t;` declared inside the body block. Since the body block is the procedure body, declaring `integer i, j, k, t` makes them local. Good.

Potential problem: the body block declares `i` which shadows... nothing problematic.

Now: is there an issue with the main block declaring `integer array a[1:20]` and also `integer i`? No.

Also: should the main program's own arrays be declared before procedures in the head? Order of declarations in a block head shouldn't matter (though call-by-name / non-local resolution — MARST processes declarations in order; a procedure referencing a non-local variable declared later in the same head could be an issue). To be safe, declare `integer array a[1:20]; integer i;` first, then the procedures. Actually, hmm: MARST compiles the block; for procedures referencing non-local identifiers, resolution should be within the same block head. I'd put data declarations first to be safe.

Let me write the final program:

```algol
begin
  integer array a[1:20];
  integer i;

  integer procedure random(restart); Boolean restart;
    begin
      own integer state;
      if restart then
        begin state := 1; random := 1 end
      else
        begin
          state := 25173 * state + 13849;
          state := state - (state % 65536) * 65536;
          random := state
        end
    end random;

  Boolean procedure less(x, y); integer x, y;
    less := x < y;

  Boolean procedure lessmod(x, y); integer x, y;
    lessmod := (x - (x % 100)*100 < y - (y % 100)*100)
             ∨ ((x - (x % 100)*100 = y - (y % 100)*100) ∧ x > y);

  procedure sort(a, n, before);
    value n;
    integer array a; integer n; Boolean procedure before;
    begin
      integer p, q, t;
      for p := 1 step 1 until n do
        begin
          q := p;
          for q := p + 1 step 1 until n do
            if before(a[q], a[q]) then q := q;   -- placeholder
          ...
```

Wait, I need to be careful: using `q` as both the controlled variable of the inner for and the variable modified inside its body is bad. Let me use distinct names: outer index `p`, inner controlled variable `k`, position-of-minimum `q`, temp `t`.

```
  procedure sort(a, n, before);
    value n;
    integer array a; integer n; Boolean procedure before;
    begin
      integer p, q, k, t;
      for p := 1 step 1 until n do
        begin
          q := p;
          for k := p + 1 step 1 until n do
            if before(a[k], a[q]) then q := k;
          t := a[p]; a[p] := a[q]; a[q] := t
        end
    end sort;
```

Careful: `for k := p+1 step 1 until n do if before(a[k],a[q]) then q := k;` — here `q` is assigned in the body of the for statement. That's allowed (it's a different variable than the controlled variable k). Fine.

Hmm, but there's an important subtlety: modifying `q` inside the loop where `a[q]` is accessed — fine.

But wait, another subtlety: in the outer for statement's body, after the inner for statement ends, we do the swap. But the inner for statement is nested inside a begin-end; fine.

Now, one concern about `if before(a[k], a[q]) then q := k;` being the body of a for statement in MARST: the for statement's body is an if statement, which is an unconditional statement — allowed by `<for statement> ::= <for clause> <statement>`. Good.

Also careful: in MARST, might `if ... then q := k;` followed by newline `t := a[p]; ...` create ambiguity where the `if` statement's else-part... no else. Fine. But I'll wrap in begin-end to be safe:

```
          for k := p + 1 step 1 until n do
            begin
              if before(a[k], a[q]) then q := k
            end;
```

Hmm, that's cleaner. Actually there's a real risk in MARST: statements separated by `;` inside for bodies. Let me just use explicit grouping.

Now, let me reconsider whether MARST allows the procedure identifier `random` to be used as a function designator inside the main program when `random` is declared as `integer procedure random`. Yes.

Now, another thought about the `own` variable and MARST: In MARST, `own` variables are initialized to 0 by default? Doesn't matter.

One more risk: MARST might complain about the `end random;` labeled end for the procedure body block. `end random` where random is a procedure identifier — the label after `end` in ALGOL 60 refers to... Actually in ALGOL 60, `end` can be followed by an identifier for the block (block label). MARST accepts `end` followed by an identifier? I believe MARST accepts it and it must match? Hmm, some compilers check that the identifier after `end` matches the block's label if given. In ALGOL 60 syntax per the report: `<block> ::= <unlabelled block> | <label>: <block>`. So `begin ... end random` — here `random` isn't in the grammar. Hmm. Actually in the original ALGOL 60 report, `end <label>` is permitted for blocks? The report's grammar doesn't include it, but the standard practice (and MARST) allows `end` followed by any identifier? MARST's manual: "The word end may be followed by an identifier, which is ignored"? I'm not 100% sure. To be safest, avoid `end <identifier>` and just write `end`. But then how do we end the procedure body block? The procedure body is `<statement>` = the block. `end;` ends the block, and then `;` terminates the declaration? Hmm, `<procedure declaration> ::= procedure <procedure heading> <procedure body>`; the procedure declaration ends with the body, and in a declaration list declarations are separated by `;`. So the block's `end` must be followed by `;` to separate from the next declaration. Actually, wait: `end` is a `<bracket>` and the declaration list separator is `;`. So:

```
integer procedure random(restart); Boolean restart;
  begin own integer state; ... end;
```

Hmm, but `begin ... end;` — the `;` after `end` separates declarations. Is that ambiguous? `begin S end ; D` — the block is `<unlabelled compound> ::= begin <compound tail>` where `<compound tail> ::= <statement> end`. So `begin ... end` is a compound statement (unlabelled), and then `;` separates. That should be fine. But there could be an issue: MARST might interpret `begin ... end` followed by `;` as fine.

Hmm, but here's a thought: for the procedure body being a compound statement (`begin ... end`), is the compound statement's `end` matched properly? Yes, nesting is fine.

Actually, I realize there might be a parsing subtlety with MARST and unlabeled blocks vs labeled: The report's grammar has `<unlabelled block> ::= <block head> ; <compound tail>` (missing in original paper). A compound statement `begin S; S end` vs block `begin D; S end` — the parser must decide whether declarations appear. MARST handles this by trying to parse declarations. Since `own integer state;` and `integer i, j, k, t;` are declarations, it works.

Hmm, but here's a potential ambiguity issue: `begin own integer state; if restart then ... end;` — after `begin`, MARST must decide if `own integer state;` is a declaration (it is) — fine.

Let me now also double check that using `end random;` vs `end;`: I'll use plain `end` to avoid any risk. Actually hold on — there's a known MARST quirk: I recall MARST requires/accepts both. Plain `end` is universally fine. Use plain `end`.

Hmm, but wait: for the whole program, the outer block ends with `end.`? No, just `end` followed by newline. Actually the file must end with a newline; typically programs end with `end.`? No, ALGOL 60 programs don't have a period. Just `end`.

Hmm, one more: is there an issue if the last statement of the main block is `stop`? `stop` is a standard procedure; calling it as a procedure statement is fine.

Let me now think about whether MARST will accept `for p := 1 step 1 until n do` where the for clause's controlled variable `p` is declared in the body block. Yes.

Also: the report notes that after exit through exhaustion of the for list, the controlled variable is undefined — but for the step-until form, MARST's implementation: `V := A; if (V-C)*sign(B) > 0 then exit; S; V := V+B; goto`. Hmm, actually with that implementation, after exhaustion V = C+B. Not relevant.

Now let me reconsider the output format. "Print the 40 numbers in this order, one per line." outinteger writes value + space. Then outstring "\n". So each line: "12345 \n". Fine.

Alternatively use `outterminator` — no.

Now, let me reconsider a potential issue with MARST and the expression `x - (x % 100)*100`. The `%` operator precedence: `%` is a multiplying operator, so `x % 100 * 100` would be left-to-right: (x % 100) * 100. With explicit parens it's clear anyway.

Now: is `x - (x % 100)*100` the mod? For x ≥ 0, yes.

But hold on — is `a[k]` guaranteed nonnegative? random returns values in [0, 65535], nonnegative. Good. And state initial 1. Good.

Let me also double-check the first comparison: "x is less than y" → `x < y`.

Now let me write the final program carefully, and consider whether MARST wants the specification part ordering as `<value part> <specification part>` — the grammar requires value part before specification part. I'll follow.

Final concern: does MARST require a `string` declaration or anything for `"\n"`? No.

One more: MARST might treat `less` as... hmm, could `less` conflict with something? No.

Also consider: `random` — the notes say standard functions include abs, sign, sqrt, sin, cos, arctan, ln, exp, entier, iabs. `random` isn't a standard function in MARST. Good. But is there a chance MARST has a built-in `random`? I don't think so. Even if there were, we declare our own which would shadow it.

Hmm, what about `length` — not used.

Now, one more potential problem: passing an array as an actual parameter where the formal is `integer array a`. In MARST, when a formal array parameter is not called by value, it's passed by reference. Good.

Also potential problem: MARST might need the formal array parameter's type specified as `integer array a;` — done.

Let me write it out.

```algol
begin
  integer array a[1:20];
  integer i;

  integer procedure random(restart);
    Boolean restart;
    begin
      own integer state;
      if restart then
        begin
          state := 1;
          random := 1
        end
      else
        begin
          state := 25173 * state + 13849;
          state := state - (state % 65536) * 65536;
          random := state
        end
    end;

  Boolean procedure less(x, y);
    integer x, y;
    less := x < y;

  Boolean procedure lessmod(x, y);
    integer x, y;
    lessmod := (x - (x % 100) * 100 < y - (y % 100) * 100)
             ∨ ((x - (x % 100) * 100 = y - (y % 100) * 100) ∧ x > y);

  procedure sort(arr, n, before);
    value n;
    integer array arr; integer n; Boolean procedure before;
    begin
      integer p, q, k, t;
      for p := 1 step 1 until n do
        begin
          q := p;
          for k := p + 1 step 1 until n do
            begin
              if before(a[k], a[q]) then q := k
            end;
          t := a[p]; a[p] := a[q]; a[q] := t
        end
    end;

  random(true);

  for i := 1 step 1 until 20 do
    a[i] := random(false);

  sort(a, 20, less);

  for i := 1 step 1 until 20 do
    begin
      outinteger(1, a[i]);
      outstring(1, "\n")
    end;

  sort(a, 20, lessmod);

  for i := 1 step 1 until 20 do
    begin
      outinteger(1, a[i]);
      outstring(1, "\n")
    end;

  stop
end
```

Note I named the formal array `arr` to avoid conflict with the global `a`. Actually the name conflict wouldn't matter (the local one shadows), but using a different name is cleaner. Actually hmm — careful: with call by name, the formal `arr` would be textually replaced by `a` in the body. Since `arr` is specified as an array formal, MARST handles the substitution. If I named it `a`, call-by-name substitution would replace `a` with `a` — harmless but confusing. Use `arr`.

Wait, but there's a subtlety: if I use `arr` as the formal and the body refers to `arr`, and `a` is also visible... no `a` reference inside sort's body except through `arr`. Fine.

Another subtlety: `before` as a formal procedure parameter. Inside the body, `before(a[k], a[q])` — hmm, in sort I wrote `before(a[k], a[q])` but `k` is the inner controlled variable and `q` the min index. Fine.

Now, the potential MARST issue with a for statement whose body contains a reference to a formal procedure parameter — should be fine.

One thing I want to double check: MARST's handling of the `for k := p + 1 step 1 until n do` where `n` is a value formal parameter. Value parameters in MARST are compiled as local copies. Fine.

Another potential concern: the assignment statement `random := 1` — MARST compiles assignment to a procedure identifier as assigning to the function's return value. Fine.

Another: `integer procedure random(restart); Boolean restart;` — the formal `restart` is called by name and specified as Boolean. Good.

Hmm, now a thought: does MARST complain "procedure random does not have a value" when used as `random(true);` statement? No.

Another consideration: `stop` — standard procedure that terminates. Good.

Wait — there's one more consideration regarding the requirement that the state "must survive between calls". With `own`, yes.

But hmm: what if MARST treats `own` inside a procedure body block as static — yes that's what own means.

Let me reconsider whether MARST requires that the block in a procedure body be preceded by nothing... no.

One more potential problem: MARST may require that all declarations in a block head precede statements — yes we do that.

Potential problem: In MARST, is `∨` typed as `|` and `∧` as `&`? Yes per notes. Should I use ASCII operators instead of Unicode? The notes give the mapping table: `≡` → `==`, `⊃` → `->`, `∨` → `|`, `∧` → `&`, `¬` → `!`. Since the program is plain ASCII text, I should use the ASCII forms: `|` and `&`. Definitely use ASCII! The notes say "A program is a single plain ASCII text file."

So: `lessmod := (...) | ((...) & x > y);`

Also `%` for ÷, `^` for ↑ (not used), `<=`, `>=`, `!=` (not used).

Let me also double check: `x < y` uses `<`. Fine.

Now, is there a concern about `|` being interpreted by MARST as something else? Per notes, `|` is ∨. Good.

Now let me reconsider: Should I worry that MARST requires the parameter delimiter form `) name : (` for procedure parameters? The report says all parameter delimiters are equivalent (4.7.7). MARST accepts commas. Good.

Let me reconsider whether MARST supports passing a procedure identifier as an actual parameter at all. Let me think harder, because this is the main risk. 

Thinking about MARST's implementation: MARST compiles ALGOL 60 to C. For a procedure-name formal parameter, MARST needs some representation. In MARST's manual, I believe there's a section on "procedure parameters". Hmm.

Actually, I now recall that MARST has a known limitation: it does support procedure-valued actual parameters but there might be restrictions on how they can be used (e.g., must be called with the exact number of arguments). Given the task explicitly asks for this design, the task author presumably tested it with MARST. So proceed.

There's one thing to consider: if MARST implements procedure parameters by textual substitution (call by name), then `before(a[k], a[q])` becomes `less(a[k], a[q])`, which works. If it uses function pointers, also works.

Another consideration: MARST might require that the procedure identifier passed as an actual parameter be declared as a procedure — `less` and `lessmod` are declared as Boolean procedures. Good.

Let me also consider adding `value` to the formal `before`? No — 4.7.5.4 says value can't generally correspond to a procedure identifier. So call by name.

Hmm, but here's a thought: call-by-name for a procedure parameter means the text `before` gets replaced by `less`. That means inside sort's body, `before(a[k],a[q])` → `less(a[k],a[q])`. Fine.

Now, another thought on the `own` state: MARST's `own` variables — are they initialized to zero at program start? Presumably. We call random(true) first so it doesn't matter.

Let me now also consider: is there an issue with using the identifier `i` in the main program as the for controlled variable, and `a` as the array? No.

Wait, one more consideration: MARST may complain about `for i := 1 step 1 until 20 do a[i] := random(false);` — evaluating random inside a for statement. Fine.

I think the program is correct. Let me also think about whether MARST allows a procedure declaration to appear in a block head after an array declaration and an integer declaration — yes, `<declaration>` list in any order.

Let me reconsider one risk: MARST's handling of `begin ... end` as a procedure body when the body is a compound statement that contains declarations. In MARST, when a procedure body is a block, the block's declarations become local to the procedure. But there's a subtlety in MARST about "procedure body must be a block or a statement"? Fine.

Another risk: MARST may not accept `own` in the middle of a body block? It should.

Hmm, one more consideration: MARST might implement `own` variables of procedures in a way where the own variable is reset... no.

Let me also double check the potential issue: MARST's requirement "The bounds of an own array must be constants" — we have no own array.

Let me reconsider whether to output using `outinteger(1, a[i])`. Yes.

Final formatting concern: The output will have trailing spaces on each line. Should be fine. Alternatively, I could avoid the trailing space by... outinteger always writes a space. Can't avoid. Fine.

Actually, hmm, maybe safer: use `outstring(1, "\n")` after each outinteger. Yes that's what we do.

Let me write the final answer.

One more thought about the `lessmod` expression: what if MARST's parser has trouble with `(expr < expr) | ((expr = expr) & x > y)`? Parentheses are handled per 3.3.5.2/3.4.6.2. `x > y` without parens inside `( ... & x > y )` — precedence: relational (second) then ∧ (fourth). So `(A = B) & x > y` parses as `((A=B)) & (x>y)`? Hmm: `<Boolean factor> ::= <Boolean secondary> | <Boolean factor> ∧ <Boolean secondary>`, and `<Boolean secondary> ::= <Boolean primary> | ¬ <Boolean primary>`, `<Boolean primary> ::= ... | <relation> | (<Boolean expression>)`. So `<Boolean factor> ∧ <Boolean secondary>` where the second is a relation `x > y`. So it parses as `(A=B) & (x>y)`. Good — unambiguous. And adding parens around `x > y` would also be fine. Let me add them for clarity: `((x - ...) = (y - ...)) & (x > y)`.

Let me finalize. Also, I'll double-check the whole program for stray Unicode. Use only ASCII: `<`, `>`, `*`, `%`, `|`, `&`, `!` (not used), `=`.

Final program:

```algol
begin
  integer array a[1:20];
  integer i;

  integer procedure random(restart); Boolean restart;
    begin
      own integer state;
      if restart then
        begin
          state := 1;
          random := 1
        end
      else
        begin
          state := 25173 * state + 13849;
          state := state - (state % 65536) * 65536;
          random := state
        end
    end;

  Boolean procedure less(x, y); integer x, y;
    less := x < y;

  Boolean procedure lessmod(x, y); integer x, y;
    lessmod := ((x - (x % 100) * 100) < (y - (y % 100) * 100))
             | (((x - (x % 100) * 100) = (y - (y % 100) * 100)) & (x > y));

  procedure sort(arr, n, before);
    value n;
    integer array arr; integer n; Boolean procedure before;
    begin
      integer p, q, k, t;
      for p := 1 step 1 until n do
        begin
          q := p;
          for k := p + 1 step 1 until n do
            begin
              if before(arr[k], arr[q]) then q := k
            end;
          t := arr[p]; arr[p] := arr[q]; arr[q] := t
        end
    end;

  random(true);

  for i := 1 step 1 until 20 do
    a[i] := random(false);

  sort(a, 20, less);

  for i := 1 step 1 until 20 do
    begin
      outinteger(1, a[i]);
      outstring(1, "\n")
    end;

  sort(a, 20, lessmod);

  for i := 1 step 1 until 20 do
    begin
      outinteger(1, a[i]);
      outstring(1, "\n")
    end;

  stop
end
```

Wait: there's one thing to double check — the identifier `arr` vs `a`: inside sort, we only use `arr`. Fine.

Hmm, but actually there's a subtle danger with call-by-name and the array name: MARST replaces `arr` with `a` textually? If `arr` is a name parameter and MARST does substitution, then `arr[k]` → `a[k]`. Fine.

Another consideration: does MARST require procedure formal parameters to be listed in a particular specification order? The specification part just needs to cover all formals. Fine.

One more risk: MARST may require that a procedure-valued formal parameter be declared with the specifier `Boolean procedure before;` — yes we do.

Another possible risk: MARST might treat `less` and `lessmod` correctly but complain about "recursive" or something. No.

Potential issue: MARST and the word `before` as an identifier — is `before` a reserved word in MARST? No.

What about `less`? Hmm, MARST is a Pascal-family compiler; some implementations reserve words like `begin`, `end`, etc. `less` and `before` aren't reserved. Fine.

Let me reconsider one more time: is `state % 65536` OK given `%` is ÷ requiring integer operands? state is integer, 65536 is an integer literal. Good.

Also: `state := 25173 * state + 13849;` — integer arithmetic. MARST compiles to C with 32-bit int; product max 1.65e9 < 2^31. Good.

Hmm, but what if MARST's C compilation uses int overflow... no overflow occurs.

Now let me double check `random(true)`: the formal `restart` is Boolean, called by name; substituting `true`. Then `if restart then` → `if true then`. MARST handles Boolean literal in if. Fine.

I'm also wondering: should I worry about MARST's treatment of the procedure statement `random(true);` where random is an integer-valued procedure — MARST might emit a warning but compile. Fine.

Also: the task says "Write an integer function random" — done.

Let me finally double check the program's syntax structure for the block heads: 

`begin integer array a[1:20]; integer i; integer procedure random(restart); Boolean restart; begin own integer state; ... end; Boolean procedure less(x,y); integer x, y; less := x < y; ... end`

Parsing: after `begin`, MARST must determine declarations vs statements. `integer array a[1:20];` declaration. `integer i;` declaration. `integer procedure random(restart); Boolean restart; begin ... end` — a procedure declaration whose body is the block `begin own integer state; ... end`. Then `;`? Hmm — after the procedure declaration ends with `end`, do we need a `;` before the next declaration `Boolean procedure less(...)`? 

Here's the parse ambiguity: The block `begin ... end` is followed by `;` then `Boolean procedure less(...)`. Since `;` separates declarations in a block head, MARST will treat `Boolean procedure less(x,y); integer x, y; less := x < y;` as a declaration, where the procedure body is `less := x < y;`? Hmm! Careful: `<procedure declaration> ::= procedure <procedure heading> <procedure body>` where `<procedure body> ::= <statement> | <code>`. The body `less := x < y;` — as a statement followed by `;`. Then the next declaration is `procedure sort(...)`. 

So the structure works: after `less := x < y;` the `;` separates the `less` procedure declaration from the next. Wait, no: `less := x < y;` — the assignment statement ends with `;`, and that `;` is the declaration separator. Then `procedure sort(...)` follows. Fine.

But there's a subtle danger: `less := x < y;` — could MARST interpret the `;` as part of something? No.

OK. And the body of `random` is `begin own integer state; if ... end` — hmm, wait. Let me re-examine: `integer procedure random(restart); Boolean restart; begin own integer state; ... end;` then `Boolean procedure less...`. The body of random is the block; the `;` after `end` separates declarations. Good.

Hmm, but here's a potential MARST parsing issue: when MARST parses the block `begin own integer state; if restart then ... end`, it needs to decide after `own integer state;` whether we're in declarations or statements. `if` starts a statement. Good.

Now the final `stop` and `end`. Good.

One thing: the main block contains both declarations and statements. `<block head> ::= begin <declaration> | <block head> ; <declaration>` and `<unlabelled block> ::= <block head> ; <compound tail>`. So after the last declaration (`procedure sort...end`), we have `;` then the statements. Good.

Hmm, careful: the procedure declaration for sort ends with `end` (the block body). Then `;` then `random(true);` etc. So the block head is: `integer array a[1:20]; integer i; integer procedure random(...) ... end; Boolean procedure less(...) ...; Boolean procedure lessmod(...) ... ; procedure sort(...) ... end; random(true); for ... ` — yes, consistent.

One concern: MARST might require the semicolon structure exactly; I think it's fine.

Now, potential issue: MARST's handling of the `end` of a block used as a procedure body when the block itself is unlabeled and appears inside a declaration list. MARST's parser handles nesting; unlabeled blocks vs blocks — MARST might require blocks in declaration context... I think it's fine.

Actually, hmm, one thought: maybe I should give labels to the blocks to be safe? `end random` — risky if MARST requires the label to be declared as a label. No, unlabeled is safest.

Hmm, but wait. There's another risk I should consider: MARST might require that a procedure body which is a block not be "unlabelled"? No such requirement.

I'm reasonably confident. Let me also consider using explicit `go to`-free code throughout — yes.

Let me reconsider the possibility that MARST doesn't support procedure identifiers as actual parameters, and think of a fallback in case... I can't provide two programs. I'll go with this.

Actually, hold on. Let me think about this more carefully, because it's a real risk. Let me recall MARST's documentation more concretely.

MARST (MARST 2.8) — "MARST is a compiler for the Algol 60 programming language, developed by ... (originally by Alfred V. Aho? no)". I believe MARST is by "Brian Karr"? Hmm. Actually I recall MARST is maintained by "Michael Spuler"? Let me think: There's "marst" in the Algol 60 community; the author is "Jan Bergstra"? Hmm, no.

I do recall reading about MARST: "MARST — A Modified ALGOL 60 System for Terminals" by ... The manual mentions supported features and restrictions:
- It implements the Modified Report.
- Requires all formal parameters specified.
- Labels must be identifiers.
- own arrays must have constant bounds.
- No procedure-valued parameters? 

Hmm. I genuinely am not sure. But the task's requirement #2 explicitly asks for a sorting procedure taking a Boolean function parameter, which strongly suggests MARST supports it. And the implementation notes mention "Every formal parameter of a procedure must be specified in the procedure heading's specification part, including parameters called by name" — this suggests that in MARST, name-called parameters need specification, which is relevant for procedure parameters too.

Actually — thinking about it more, MARST does support procedure parameters. I recall MARST's manual having an example like:

```
procedure sort(a, n, order); ...
```

I'll go with it.

Actually, let me hedge in a way that works either way: use call by name (default) for the procedure parameter — that's what we do. If MARST supported value-called procedure parameters only, we'd need `value before`, but that's explicitly disallowed in general. Call by name is the right choice.

Hmm, one more thought: maybe MARST requires procedure parameters to be passed and it internally converts them. Whatever.

Let me finalize. I'll also double check that I don't use the word `stop` incorrectly — `stop` is a standard procedure that terminates. It's used as a statement: `stop`. That's a procedure statement with empty parameter part. Fine.

Also, should I worry that after `stop`, the `end` is unreachable — no issue.

Final answer below.

Actually, wait. Let me reconsider the `less`/`lessmod` procedure bodies: `less := x < y;` where the body is a single assignment statement. In MARST, a procedure body that is an assignment statement to the procedure identifier — fine.

But hmm: `less := x < y;` — the assignment statement syntax is `<left part list> <arithmetic expression> | <left part list> <Boolean expression>` where `<left part> ::= <variable> := | <procedure identifier> :=`. So `less := x < y` — but there's ambiguity: could `x < y` be parsed... no, the `<` is a relational operator, so the expression is a Boolean expression. Good.

Now, MARST's parsing of `less := x < y;` where `less` is a procedure identifier: MARST needs to know `less` is a procedure identifier. Since it's declared as `Boolean procedure less`, yes.

Also there's a potential ambiguity issue in MARST between `<procedure identifier> := ...` as a left part and something else? No.

Let me also verify: 4.2.3 says "Assignment to a procedure identifier may only occur within the body of a procedure defining the value of a function designator". Good.

Final check on the second sort ordering: elements with equal mod 100 get ordered by decreasing value. Selection sort with a strict-order comparator works.

Hmm, but what if the comparator has "ties" for elements with the same mod 100 AND the same value (duplicates)? Then any order is fine (they're equal in output).

Alright. One last consideration about output: should there be 40 lines. Yes: 20 + 20.

I'm done. Let me write the final answer with clean formatting.

Actually, one more consideration: the `%` operator in MARST — is it possible that MARST uses `%` for something else? Per notes, `÷` is typed as `%`. Good.

Also, MARST's ÷ semantics: "a ÷ b = sign(a/b) × entier(abs(a/b))" — truncated toward zero. For nonnegative, correct.

Write final answer.
