# Reasoning of qwen4:35b-a3b · A_notes · T4 · sample 1

The model's thinking, as returned by Ollama, unedited.

## Round 0

We need to write ALGOL 60 code that works with MARST 2.8.

Key concerns:
1. An integer function with a state that survives across calls — must be declared inside the function itself: use `own integer state`. In ALGOL 60, `own` variables in a procedure body: the declaration must be in the block. Actually we need `own integer s;` declared inside the function body. MARST requires all formal parameters be specified in the procedure heading's specification part — including name parameters. Hmm, "Every formal parameter of a procedure must be specified in the procedure heading's specification part, including parameters called by name." That means for a procedure with a name parameter, we must have a `boolean procedure` specification inside the heading. Let's be careful.

For the sorting procedure, we need the Boolean function `before` as a parameter. In ALGOL 60, we can pass a procedure name as an actual parameter for a name parameter. The formal parameter declaration in the body: `Boolean procedure before; value ...` Actually name parameters aren't value. So:

```
procedure sort(a, n, before);
  value n;
  integer array a; integer n;
  Boolean procedure before;
begin
  ...
end sort;
```

Wait, `integer array a` — should we specify bounds? We can leave bounds unspecified so the array is passed with actual bounds. Actually in ALGOL 60, an array parameter's bounds are taken from actual parameters if not given. MARST should handle that. Let's specify `integer array a;` with no bounds — hmm, some implementations require bounds. Safer: `integer array a[1:n];` but n is a value parameter... In the declaration part, referencing n in bounds is allowed only if n is a value parameter? Actually in the standard, bounds in parameter declarations must be expressions that can reference other parameters? The Revised Report says: the bounds of array parameters may be given in terms of other parameters. Hmm, that's iffy. Let's just leave bounds out: `integer array a;`. That's legal ALGOL 60 (unspecified bounds take actual bounds).

Actually, careful: MARST generates C; likely it handles unspecified bounds by pointer arithmetic. Let's just use `integer array a;` — I think MARST supports that. Hmm, risk. Alternatively, declare the array in main as `array a[1:20]` and in the procedure use `integer array a;`. I'll try that.

Alternatively we could avoid passing arrays and use a global... no, keep it simple.

Also `n` as a value parameter — `value n` in the specification part.

The random function: 

```
integer procedure random(restart);
  Boolean restart;
begin
  own integer s;
  ...
end random;
```

Wait — "If restart is true, random sets the state to 1 and returns 1." Hmm. So with restart true: state := 1, return 1. Otherwise state := (25173*state + 13849) mod 65536, return state.

But wait — main calls random(true) once, then fills the array with the next 20 values from random(false). So after restart, the first random(false) gives 25173*1+13849 = 39022. Then next.

Now the mod: 25173 * state could overflow 32-bit integer? 25173 * 65535 = 1,649,713,  let's compute: 25173*65536 = 1,649,737,728; minus 25173 → 1,649,712,555. Plus 13849 = 1,649,726,404. That's less than 2,147,483,647 (maxint). OK so no overflow. Good, 25173*state fits in 32 bits. So we can compute `state := (25173*state + 13849) mod 65536`? Does ALGOL 60 have `mod`? No! ALGOL 60 has no `mod` operator. Hmm. The report has no division operator per se. The implementation notes say `÷` typed as `%`. There's no `mod` in ALGOL 60.

So how do we compute mod 65536? Options: use `a - (a ÷ 65536) * 65536` where ÷ is integer division for integer operands (ALGOL: for integer operands / is integer division truncating toward zero? In ALGOL 60, `a / b` with integer operands is integer division). Yes, in ALGOL 60, division of two integers yields the integer quotient (truncation, though sign rules: the report says the value is implementation-dependent for negative? Actually ALGOL 60 defines `a1 / a2` for integers as the integer quotient; for negative numbers, sign rules unspecified... In practice MARST will use C integer division which truncates toward zero).

Since our state is always non-negative and positive, we can do:

`state := state_new - (state_new ÷ 65536) * 65536;`

But careful with overflow of the intermediate: 25173*state+13849 ≤ 1,649,726,404 < maxint 2,147,483,647. OK fine.

Alternatively use `entier`? Not needed.

But hmm, does MARST support `/` on integers giving integer division? In ALGOL 60 the quotient of two integers... In MARST-generated C, integer division in C is truncating. So it works. But there's a subtlety: MARST might convert to real division? The report says: "if the type is integer, the value of the quotient is the integer quotient". Yes, in the Revised Report, `a1 / a2` where both are integer gives an integer value. Actually let me recall: In ALGOL 60, the quotient `a1 / a2` — the value is of the same type as the operands? The report says for real operands real, for integer operands the quotient is an integer. Yes.

To be safe against overflow, we could reduce. 25173*state where state < 65536: max is 25173*65535 = 1,649,713,  let me recompute: 25173 * 65535 = 25173*65536 - 25173 = 1,649,737,728 - 25173 = 1,649,712,555. Plus 13849 = 1,649,726,404 < 2,147,483,647. Fine.

Also note the comparison in main: "x mod 100 is less than y mod 100, or ...". We need to compute x mod 100 in ALGOL 60 without a mod operator. Write a function or inline expression.

We need to write the comparison function `before` for the second ordering. We can define two Boolean procedures in the main program (as local procedures) and pass them as name parameters.

Now careful: passing a procedure as an actual parameter to a formal name parameter. In ALGOL 60 that's a "procedure name" parameter. Then inside sort we call `before(x,y)`. Fine.

But MARST's requirement: "Every formal parameter of a procedure must be specified in the procedure heading's specification part, including parameters called by name." Hmm, this means the heading must contain a specification part that specifies all parameters. So we write:

```
procedure sort(a, n, before);
  value n;
  integer array a; integer n; Boolean procedure before;
begin ... end sort;
```

Hmm, is `value n; integer n;` order OK? Order doesn't matter.

Wait, there's a subtlety: for a name parameter of a procedure type, in ALGOL 60 the specification is `Boolean procedure before;`. Some implementations require also `value`? No.

Another concern: MARST might require the actual parameter for a procedure name to be a procedure identifier. We define `less` and `order2` as Boolean procedures inside main. They're actual parameters. Fine.

Potential issue: The name parameter procedure must be called with `before(x, y)` where x, y are integers.

Let me think about whether MARST supports name (procedure) parameters well. It should since it translates to C with function pointers presumably. Alternatively, to reduce risk, we could avoid name parameters entirely... but the task requires the sorting procedure to take the order as a parameter. Let's do it properly.

Now let's think about the array parameter passing. `integer array a;` without bounds — in the sort procedure, we index a[1]..a[n]. If the actual array is declared `array a[1:20]`, then it works. But do we need `integer array a` or `array a`? Since the actual is an integer array, use `integer array a`. Hmm, MARST — for array parameters, C generates something. If bounds are omitted in the formal, the actual bounds are used. That's standard ALGOL 60 behavior. Should be fine. But to be extra safe, maybe declare the actual array with bounds 1:20 and in the formal use `integer array a[1:]`? Hmm, that's odd. Let's just omit bounds — most implementations support it. Actually, there is risk that MARST requires bounds. Let me think: MARST is a real implementation by ... hmm. The task states notes: "The bounds of an own array must be constants." implying own arrays. Nothing about parameter array bounds. Omitting bounds for parameters is standard and should be supported.

Alternatively, we could pass n and use a 1-based array, and just do `integer array a;`. I'll go with omitting bounds.

Hmm, another approach avoiding array parameter: declare the array in main and make the sort procedure take just n and before... but the array must be accessible. In ALGOL 60, procedures declared inside main can access main's variables if declared... no, non-local references require the variable be declared outside. Actually in ALGOL 60, a procedure declared in the main program can reference variables of the main program directly (block structure, lexical scope). But then the array wouldn't be a parameter. The task says "Write a sorting procedure that sorts the elements a[1], ..., a[n] of an integer array in place. The order is given to the sorting procedure as a parameter: a Boolean function before(x, y)". It implies the array is a parameter too presumably. Let's pass the array as a parameter — more general and matches the spirit.

Now the printing: `outinteger(1, a[i])` writes value followed by a space. But we need one per line. So we need to print a newline. Hmm: outinteger writes value followed by a space. There's no way to print an integer followed by newline except outstring(1, "\n"). So:

```
for i := 1 step 1 until n do
  begin outinteger(1, a[i]); outstring(1, "\n") end
```

That gives "value \n" per line — a trailing space on each line. The task says print only the numbers, no other text. A trailing space is probably acceptable (that's how MARST behaves). Hmm, maybe we should avoid extra spaces. We can't control outinteger's trailing space. Presumably the expected output has trailing spaces then newline. Fine.

Now, about the second sort ordering: "x mod 100 is less than y mod 100, or x mod 100 equals y mod 100 and x is greater than y". So it's a stable-ish comparison for ties? Actually for ties in mod 100 it orders by x descending; for equal x (identical values) it returns false both ways, which is fine.

Let me now compute the sequence to verify the output (not strictly needed, but good to double-check my understanding and maybe verify the sort logic). Actually we don't need to output the numbers ourselves, just the program. But let me sanity check the LCG.

state0 = 1 (after restart). Then:
s1 = 25173*1 + 13849 = 39022; mod 65536 = 39022.
s2 = 25173*39022 + 13849 = ?

25173*39022 = 25173*39000 + 25173*22 = 981,747,000 + 553,806 = 982,300,806. +13849 = 982,314,655. mod 65536: 65536*14990 = 982,  65536*14990 = 65536*15000 - 65536*10 = 983,040,000 - 655,360 = 982,384,640. That's bigger than 982,314,655. So try 14989: 982,384,640 - 65,536 = 982,319,104. Still bigger. 14988: 982,319,104 - 65,536 = 982,253,568. Less than 982,314,655. So quotient 14988, remainder = 982,314,655 - 982,253,568 = 61,087. So s2 = 61087. Not needed for the answer though.

We just need to write the program. But the output ordering matters for correctness only in the sense that the program computes it. Fine.

Now, one important consideration: `own integer s;` inside the integer procedure — will MARST handle own in a function body? Own variables in ALGOL 60 are declared in a block's declaration part. `own integer s;` should work; own variables are initialized to 0 by default (own variables are initially... In ALGOL 60, own variables not explicitly given initial values have their "default" value: integer → 0? The report says own variables are given their default initial values (0 for integer, 0.0 for real, false for Boolean) — actually the Revised Report says own variables have unspecified initial values but implementations typically zero them. MARST presumably zeroes them (C static initialization). Since we always call random(true) first which sets state := 1, the initial value doesn't matter.

Hmm wait — careful with own and the `restart` semantics: own integer state declared inside the function body. But is the function body a block that gets entered each call, with own variable persisting? Yes.

Now, is `own` allowed inside a procedure body's declaration part in MARST? Should be.

Another thing: the note "Every formal parameter of a procedure must be specified in the procedure heading's specification part" — so for random, `Boolean restart;` must be in the specification part. Yes.

Should random's parameter be by value? Boolean parameter passed by value would be fine; name not needed. Let's write:

```
integer procedure random(restart);
  value restart;
  Boolean restart;
begin
  own integer state;
  if restart then
    begin state := 1; random := 1 end
  else
    begin ... end
end random;
```

Hmm, function assignment: in ALGOL 60, the value of a function is assigned to the procedure identifier within its body. So `random := 1`.

But careful: since we use `own integer state` and the function name is `random` — no conflict.

Wait, potential problem: inside random, the identifier `random` refers to the function itself; assignment `random := ...` is the value assignment. Fine.

But also: MARST might complain about recursion? No.

Now let's think about whether MARST supports `own` in a function. Presumably yes.

Alternative safer approach for state: use a global `own integer state` in the main program? No — the task explicitly requires the state declared inside the function.

Now the sorting algorithm: implement selection sort or bubble sort with n up to 20. Let's do a simple insertion sort or bubble sort:

```
procedure sort(a, n, before);
  value n;
  integer array a; integer n; Boolean procedure before;
begin
  integer i, j;
  for i := 2 step 1 until n do
    begin
      j := i;
      while before(a[j], a[j-1]) do   -- hmm careful: need to compare with strict ordering
      ...
    end
end sort;
```

Insertion sort: for i := 2 until n: j := i; while j > 1 and before(a[j], a[j-1]) do begin swap; j := j-1 end.

Swap needs a temp: integer t; t := a[j]; a[j] := a[j-1]; a[j-1] := t.

That's fine. Let me write it carefully:

```
for i := 2 step 1 until n do
  begin
    j := i;
    while j > 1 do
      if before(a[j], a[j-1]) then
        begin t := a[j]; a[j] := a[j-1]; a[j-1] := t; j := j - 1 end
      else go to out;  -- exit while
  out:
  end
```

Using go to with label. Labels must be identifiers. That works. But cleaner: use a while with a compound condition — ALGOL 60 has no && operator for short-circuit... Actually ∧ is a Boolean connective but not short-circuit guaranteed? In ALGOL 60, `p ∧ q` — evaluation order/short-circuit is not guaranteed by the standard (implementation-dependent). Since before() has no side effects, it doesn't matter: `while j > 1 ∧ before(a[j], a[j-1]) do` is safe because before has no side effects and j>1 check is needed to prevent accessing a[0]. Hmm — but if evaluated in either order, both operands are evaluated, and a[j] with j possibly 0 would be evaluated. a[0] — if the array is declared a[1:20], accessing a[0] is out of bounds. In MARST, arrays are probably translated to C arrays with offset, so a[0] would read a valid but wrong memory location (the preceding array or padding). It wouldn't crash typically but is undefined-ish. Better to avoid: use the go-to structure, or restructure the loop:

```
for i := 2 step 1 until n do
  begin
    j := i;
    while j > 1 do
      begin
        if before(a[j], a[j-1]) then
          begin t := a[j]; a[j] := a[j-1]; a[j-1] := t; j := j - 1 end
        else j := 1  -- hmm, that terminates the loop since condition j>1 fails
      end
  end
```

Wait: setting j := 1 to exit the while loop — but then the while condition j > 1 is false, loop exits. But j is reassigned in the outer for loop each iteration anyway. That works cleanly, no go to needed. Nice trick but a bit hacky. Let's use a cleaner structure:

```
integer i, j, t;
for i := 2 step 1 until n do
  begin
    j := i;
    while j > 1 do
      if before(a[j], a[j-1]) then
        begin t := a[j]; a[j] := a[j-1]; a[j-1] := t; j := j - 1 end
      else j := 1
  end
```

Hmm, `while ... do if ... then ... else j := 1` — the while body is the if-statement. Fine. But this is confusing. Alternative: use a Boolean variable `swapped`:

```
Boolean more;
...
j := i;
more := j > 1 ∧ before(a[j], a[j-1]);  -- still evaluates both
```

Let's use the go to approach, which is clearest and standard:

```
procedure sort(a, n, before);
  value n;
  integer array a; integer n; Boolean procedure before;
begin
  integer i, j, t;
top:
  ...
```

Actually let me write insertion sort with a label:

```
begin
  integer i, j, t;
  for i := 2 step 1 until n do
    begin
      j := i;
    inner:
      if j <= 1 then go to outer;
      if before(a[j], a[j-1]) then
        begin t := a[j]; a[j] := a[j-1]; a[j-1] := t; j := j - 1 end;
      go to inner;
    outer:
    end
end sort;
```

Hmm, labels inside a for body: the for statement's body is a statement; labels declared inside the begin...end are local to that block. Wait, the label must be declared in the block where used — it's declared implicitly by first appearance in the block. `outer:` label at the end of the begin...end block — that's the body of the for statement, which is a compound statement, not a block with its own declaration part. Labels in a compound statement belong to the enclosing block (main? no, the procedure body block). Hmm, careful: labels used inside the body of sort belong to the block of sort's body. That's fine — a label declared in the body of sort can be jumped to within sort. There's a subtlety: a label of an enclosing block referenced inside a for statement body... no, both `inner` and `outer` are used in the same block (sort's body block), so fine.

Actually there's another subtlety: in ALGOL 60, if a block has a label L declared in it, and also a procedure with parameter named L... not an issue.

Hmm, but wait: a potential problem with `for i := 2 step 1 until n` and jumping out of the loop with go to — jumping out of a for statement is fine in ALGOL 60 (though the loop variable is restored... Actually jumping out of a for loop means the variable retains the value it had; since we reinitialize j := i each outer iteration, no issue).

Simplify: avoid go to entirely with the j := 1 trick or by using a Boolean flag. I think I'll use a clean approach:

```
for i := 2 step 1 until n do
  begin
    j := i;
    while j > 1 do
      begin
        if before(a[j], a[j-1]) then
          begin
            t := a[j]; a[j] := a[j-1]; a[j-1] := t;
            j := j - 1
          end
        else
          j := 1
      end
  end
```

Wait, but if j := 1 exits the loop and the outer for continues — correct behavior. Yes.

Hmm, but there's a subtle issue: setting j:=1 when the element is in place — but what if before(a[j], a[j-1]) is false but elements equal? Fine, insertion sort is stable-ish anyway; irrelevant for output.

Actually let me reconsider: maybe use bubble sort which is dead simple:

```
for i := 1 step 1 until n - 1 do
  for j := 1 step 1 until n - i do
    if before(a[j+1], a[j]) then
      begin t := a[j]; a[j] := a[j+1]; a[j+1] := t end
```

This is simplest, no go to, no flags. Bubble sort for 20 elements is trivial. Let's use that. n-1 when n = 20 → 19. Fine. What if n = 0? Not our case.

Now the comparison procedures in main:

```
Boolean procedure less(x, y);
  value x, y;
  integer x, y;
  less := x < y;   -- hmm, function name assignment
end less;
```

Careful: in ALGOL 60, assigning to the procedure identifier `less` inside `less` — that's the function value. Fine. But there's a catch: the actual parameter for a name parameter must be a procedure identifier or a procedure designator. Passing `less` (a Boolean procedure) works.

Hmm, one catch: MARST requires all formal parameters specified in the heading's specification part. For less: `value x, y; integer x, y;` — fine.

Now: passing a procedure as an actual parameter to a formal name parameter in ALGOL 60: the syntax is just the identifier in the actual parameter list. Yes.

Now, there's a concern about whether MARST handles procedure name parameters correctly with `Boolean procedure before;` in the specification part. It should.

Now, main program structure:

```
begin
  integer array a[1:20];
  integer procedure ... -- can we declare procedures with bodies in main's declaration part? yes.
```

Order of declarations: In ALGOL 60, all declarations must precede statements in a block. Procedures can reference each other; forward referencing is allowed in ALGOL 60 (procedures declared in the same block can be called before their text? Actually ALGOL 60 permits forward references to procedures declared in the same block since the whole declaration part is processed... Hmm, actually in ALGOL 60, the body of a procedure declared in a block can reference other identifiers declared later in the same block? The standard's scope rules: an identifier's scope begins at its declaration... For recursion and forward references, ALGOL 60 technically allows a procedure to reference a variable declared later in the block? I believe the standard says the scope of an identifier is the block in which it's declared, and there's no requirement of textual order. Many implementations accept forward references. But to be safe, declare in a sensible order: random, less, order2, sort, then main statements. sort references `before` which is a formal parameter, so no textual issue.

Let's write:

```
begin
  integer array a[1:20];

  integer procedure random(restart);
    value restart;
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
        state := state * 25173 + 13849;   -- hmm need mod
        ...
      end
  end random;
  ...
```

Wait: careful about `random := ...` inside the procedure named random when we also have `state`. Fine.

But here's a subtle issue: the parameter `restart` is Boolean and passed by value. Since it's a Boolean parameter, calling random(true) — fine.

Let me write the mod computation. In the else branch:

```
integer t;   -- declare in body
t := state * 25173 + 13849;
state := t - (t / 65536) * 65536;
random := state;
```

Hmm, is `t` declared inside the function body? Yes: `integer t;` in the body's declaration part. But careful — own state and integer t both declared. Fine.

Actually, does MARST support integer division `/` returning integer? Let me double check the ALGOL 60 semantics: In the Revised Report, section on arithmetic expressions: the value of `a1 / a2` — "if the type of a1 and a2 is integer, then the value is the integer quotient". Hmm, actually the report says: "the value of the quotient is ... " Let me recall the actual text of 6.1 "Arithmetic expressions": "If the values of the operands are real, the value is real; if integer..." Hmm. The report says for `a1 / a2`: "the value is real if ... " Hmm, I need to be careful. In ALGOL 60, the arithmetic operators `+ - / ×` applied to integers: The Revised Report, 6.1: "The value of the quotient a1/a2 is ... " I recall that ALGOL 60 requires that `/` on integers gives an integer result, but actually the report says the type of an arithmetic expression is determined by the types of its operands, and for integer operands the operators `+`, `-`, `×` give integer results but `/`... Let me think about the actual text:

Revised Report 6.1: "In the expression a1 / a2 ... " Hmm. I recall the report explicitly states: "the value of a1/a2 ... if the type of the operands is integer, then the result is the integer quotient" — Actually I'm fairly confident ALGOL 60 defines integer division for `/` when both operands are integer, and it's implementation-dependent whether it truncates or floors when negative (the report says: "the quotient is defined only when a2 ≠ 0; the value is... " ). In any case MARST generates C and integer/integer in C truncates toward zero. Since t ≥ 0, no ambiguity.

Hmm, but there's a risk that MARST's C translation converts integer operands to real for division (if it implements ALGOL's `/` as real division when types are... no). Let me consider avoiding the risk by using `entier`? `entier(x)` gives the integer part of a real x. So: state := t - entier(t / 65536) * 65536? If t/65536 is real division (double), then t up to 1.65e9 is exactly representable in double. entier gives the floor → integer. Then t - that*65536 works. But if integer division is used, `t / 65536` is an integer and entier(integer) is... entier expects a real operand; passing an integer would be a type error in MARST? Possibly it auto-converts. Hmm.

Safer approach: avoid division entirely. Alternative: reduce state modulo 65536 by repeated subtraction — too slow-ish but fine (20 iterations, each subtracting 65536 up to 25000 times → 500k iterations, fine actually). But ugly.

Better: use a different formulation. We can compute the mod using a "while state >= 65536 do state := state - 65536" loop? That'd be at most 25173 iterations per call → 20 calls → 500k iterations. Trivial for a computer. But inelegant.

Hmm, actually I think integer division in MARST works fine as C integer division. Let me think about what MARST generates. MARST is a real ALGOL 60 to C translator. It likely translates `/` with a helper that does integer division when operands are integer. In ALGOL 60 the semantics for integer operands: the result type is integer, and the value is the integer quotient. I'm fairly confident. Actually let me recall the Revised Report text 6.1.1: "the values of the operands... " Hmm.

Let me look at this from a different angle: ALGOL 60 programs commonly use `i / j` for integer division (e.g., `a[i / 10]`). The report explicitly addresses this in 6.1: "If the type of the expression a1 / a2 is integer, then... " I'm confident integer division is defined: "the value of a1/a2 for integer operands is the integer quotient (truncated)". Actually the report says (6.1): "In the case of the quotient of two integers, the value is ... the largest integer q such that ..." Hmm.

To be maximally safe, I could implement mod without `/` using a helper: a function that computes remainder via repeated subtraction is safe but slow. Or use a clever bit trick? No bit ops in ALGOL 60.

Alternative: use integer division but guard. Hmm.

Actually, another safe option: compute using real arithmetic: 
```
real r;
r := t;
r := r / 65536;
r := (r - entier(r)) * 65536;  -- careful: this loses precision? t/65536 as double: t < 2^31, so t/65536 has at most 31-16 = 15 fractional bits; double has 53 bits mantissa, so exact. Then r - entier(r) exact, times 65536 gives exact integer as real. Then assign to integer state: conversion real→integer truncates. Exact value, fine.
```
This uses real division only, which is unambiguous. But it relies on entier working on reals (standard). And relies on the conversion real→integer truncating (ALGOL: conversion from real to integer takes the integer part, i.e., truncation toward zero — defined in the report as "the integer part"). Fine.

Hmm, but this is more convoluted. Let me just use integer division `t / 65536` and trust MARST. Actually, let me hedge differently: I can write the mod using a helper function `mod`-like that uses integer division, but if integer division in MARST produced a real result, then the assignment `state := t - (t/65536)*65536` would be assigning a real expression to an integer variable — MARST might complain about type mismatch (real to integer assignment requires explicit conversion in strict ALGOL; MARST might allow it with implicit truncation or error).

Let me think about what's most likely. I recall reading about MARST: it's by ... "MARST 2.8" — this appears in the context of the ALGOL 60 "Rosetta"? Hmm. GNU MARST — there's a project "marst" (MARST = Multiplying ALGOL 60 to ...?). I believe MARST translates integer/integer to C integer division correctly since ALGOL semantics require integer type for integer operands. In the ALGOL 60 report, section 6.1: "the type of the value is integer if the types of a1 and a2 are integer". And then the value is the integer quotient. I'm fairly confident.

Actually, hold on. There's a subtlety in ALGOL 60: the report says the value of `a1/a2` where both are integer... Let me recall section 6.1 exactly:

"6.1 Arithmetic expressions: ... The value of the quotient a1 ÷ a2 is defined only when a2 ≠ 0. ... If the type of the quotient is required to be integer, ..." 

I recall that in ALGOL 60, `/` between two integers gives an integer value (the "integer quotient"). Yes, I'm confident enough. Many ALGOL 60 programs used this.

To hedge further, I can write the mod computation in a way that works under both interpretations! For example:

```
state := t - (t / 65536) * 65536;
```
If `/` is integer division → integer result → fine.
If `/` is real division → t/65536 is a real, times 65536 gives real ≈ t (with rounding), t - that = ... would be a real close to t mod 65536 but with possible rounding errors. Assigning to integer state truncates → could be off by one due to rounding. Risky but probably right since values are exact in double? t up to 1.65e9, t/65536 exact in double (division by power of 2 is exact), then multiplying by 65536 gives back exactly t, so t - t = 0! That would be wrong (gives 0). So the hedge fails.

OK, just commit to integer division semantics. That's the standard ALGOL 60 behavior.

Alternatively, avoid division altogether with a helper using repeated subtraction... Actually, here's a cleaner alternative that avoids division: note that the LCG mod 65536 can be computed via a different route? state := (25173*state + 13849) mod 65536. Without division we can't easily do mod. We could do:

```
integer procedure mod100(v); ...
```

Hmm. Alternatively, note 65536 = 2^16, and we could use... no bit operations.

Hmm, what about using `entier` with real division:
```
state := t - entier(t / 65536) * 65536;
```
If `/` is integer division, `t / 65536` is an integer; entier of an integer — MARST might type-error (entier expects real). Would MARST implicitly convert integer to real? In ALGOL, argument passing with type mismatch (integer actual to real formal) is allowed by value conversion? In ALGOL 60, actual parameters are converted to the type of the corresponding formal parameter... The report says the value is "made to conform" to the type of the formal parameter? Actually for value parameters of real type, an integer actual would be converted. So entier(integer) would work if MARST converts. And if `/` is real, then t/65536 is real, entier works, and t - entier*65536 is integer. This form works under both interpretations! Because entier forces truncation to integer regardless.

So `state := t - entier(t / 65536) * 65536;` is robust. But if MARST errors on entier with an integer argument... Hmm. In ALGOL 60, the standard function `entier(x)` requires x real; passing an integer actual to a real formal parameter is allowed (implicit conversion). MARST probably handles it (it might require explicit type conformance and error). Risky in a different way.

Let me just go with plain integer division: `state := t - (t / 65536) * 65536;`. This is the natural, standard ALGOL 60 way. I'm confident MARST implements ALGOL 60 integer division correctly since it's core to the language.

Hmm, but wait. Actually, is it? Let me think about MARST's design goals: it's designed for the "ALGOL 60 Rosetta" experiments? Actually I recall a GitHub repo "algol60" or the "ALGOL 60 compiler MARST" by... Possibly by "Godmar Back"? Hmm. I'll trust standard semantics.

Let me also double-check: does the report even define integer division? Let me recall Report §6.1 more carefully. I'm now fairly sure: In the Revised Report, section 6.1 states:

"The value of the expression a1 / a2 ... " and there's a note in the "Arithmetic expressions" section: "the integer quotient". Hmm, I recall §6.1: "if the values of a1 and a2 are integers, then the value of a1/a2 is the integer obtained by..." 

Actually here's the thing I definitely remember: ALGOL 60's `/` with integer operands performs integer division (truncating). This was standard practice. E.g., computing `i / 10` in ALGOL 60 for digit extraction. Yes.

Also, `x mod 100` in the second comparison: we need x mod 100 for possibly negative? Our values are all non-negative (LCG mod 65536 gives 0..65535, so non-negative). So x mod 100 with truncating division is fine.

So define:

```
Boolean procedure less(x, y);
  value x, y; integer x, y;
begin less := x < y end;

Boolean procedure lessmod(x, y);
  value x, y; integer x, y;
  integer p, q;
begin
  p := x - (x / 100) * 100;
  q := y - (y / 100) * 100;
  lessmod := p < q ∨ (p = q ∧ x > y)
end lessmod;
```

Hmm, careful: within `lessmod`, using the identifier `lessmod := ...`. Fine.

Note: `∨` typed as `|`, `∧` as `&`, `=` for equality of integers is `=`. Wait — the report uses `=` for equality in Boolean expressions and `≡` for Boolean equivalence. So `p = q` is fine as integer equality.

Now: should I worry about MARST requiring the function-name assignment inside these small functions? Fine.

Also potential naming issue: an identifier named `less`... no conflict.

Now the main statements:

```
begin
  integer array a[1:20];
  ... declarations ...
  integer i;
  random(true);   -- hmm, calling a function as a statement?
```

In ALGOL 60, a function procedure call can appear as a statement (the value is discarded). Is that legal? In ALGOL 60, a function designator is an expression, and a statement must be... Actually ALGOL 60 allows a function designator as a statement? The grammar: `<statement> ::= ... | <function designator> ...`? Hmm. In ALGOL 60, the report's grammar for statements includes `<procedure statement>`? Let me think: ALGOL 60 has "procedure statements" (call by name of a non-parameter procedure) written as just the procedure identifier. For a function procedure, you can write the function designator as a statement? The Revised Report's syntax: statement ::= goto | if | for | while | begin | assignment | procedure statement | label | empty. And procedure statement is defined as "<procedure identifier> | <procedure statement prefix> (<actual parameter list>)" restricted to procedures whose value type is... Hmm.

I believe ALGOL 60 does allow calling a function procedure as a statement in some implementations, but it's questionable. Safest: assign the result to a dummy variable:

```
i := random(true);
```

That's clean. Or use a `dummy` integer variable. Let's do `i := random(true);` where i is declared in main.

Then:

```
for i := 1 step 1 until 20 do
  a[i] := random(false);
```

Hmm, wait: `random(false)` — passing `false` as a Boolean actual. Fine.

Then:
```
sort(a, 20, less);
for i := 1 step 1 until 20 do begin outinteger(1, a[i]); outstring(1, "\n") end;
sort(a, 20, lessmod);
for i := 1 step 1 until 20 do begin outinteger(1, a[i]); outstring(1, "\n") end;
```

Hmm, careful: passing `less` (a procedure declared in main's declaration part) as an actual name parameter to `sort` — fine.

One concern: passing the array `a` declared as `array a[1:20]` to a formal `integer array a` with unspecified bounds. Should be fine.

Another concern: n as value parameter passed as 20.

Now, about the second sort: since the array is already sorted by less, sorting again with lessmod will re-sort it. Correct.

Wait — is the second ordering a valid strict weak ordering? lessmod(x,y) = (x mod 100 < y mod 100) or (x mod 100 = y mod 100 and x > y). This is a strict total order except for equal values (both directions false). It's a valid strict weak ordering (it's essentially ordering by (x mod 100, -x)). Insertion/bubble sort works.

Now let me consider: should the sort procedure be declared as a procedure with the array parameter typed `integer array a` — and do I need to worry about MARST requiring bounds for array parameters? Let me think about how MARST handles unspecified bounds in array parameters. In C translation, an array parameter with unspecified bounds would be a pointer plus bounds. This is standard ALGOL 60 functionality ("the bounds of an array parameter are those of the actual parameter if not specified"). MARST surely supports it since it's a core feature. But to be extra safe, I could specify bounds in the formal: `integer array a[1:n]`? Hmm, that requires n to be a value parameter used in bounds — actually, is that legal? In ALGOL 60, the declaration of a formal array parameter with bounds referring to another parameter: The report §5.2.3? I recall the report explicitly allows the bounds of array parameters to be expressions involving other formal parameters... Actually the report says in 5.2.1 or so: "the bounds of an array may be given in terms of..." Hmm, I'm not sure. Many implementations allow it. But omitting bounds is definitely legal and simpler. I'll omit.

Hmm, but let's reconsider: maybe safest is to give explicit bounds `integer array a[1:20]`? But that would hard-code 20 in the sort procedure, which is against the spirit ("sorts the elements a[1],...,a[n]"). The task says the sorting procedure sorts a[1]..a[n]. Using n as the bound expression would be nice: `integer array a[1:n];` with `integer n;` and `value n`. Hmm, is referring to a value parameter in bounds legal? In ALGOL 60, the declaration part of a block can reference other identifiers of the block; for a formal parameter used as a bound of a formal array — the actual bound evaluation happens at the call... This gets murky. Some implementations do it. Let me not risk it; omit bounds. That's unambiguous and standard.

Now let me also consider the possibility that MARST is strict about "Every formal parameter must be specified in the procedure heading's specification part" — meaning for sort, I must have `integer array a; integer n; Boolean procedure before;` all present. Yes, I have them.

One more consideration: MARST's requirement that a formal name parameter of procedure type be declared as `Boolean procedure before;` — some implementations need `Boolean procedure before;` exactly. Fine.

Let me also think about whether MARST supports the `mod`-free approach... yes.

Now, one more consideration about the own variable in the function: is there any issue with MARST and `own` in a procedure used before its first activation? own variables are initialized to 0 (or default). Since we call random(true) first, state becomes 1. Fine.

Another potential issue: `own integer state;` — but there's also the parameter `restart`; no conflict.

Let me now write the full program:

```algol
begin
  integer array a[1:20];

  integer procedure random(restart);
    value restart;
    Boolean restart;
  begin
    own integer state;
    integer t;
    if restart then
      begin
        state := 1;
        random := 1
      end
    else
      begin
        t := state * 25173 + 13849;
        state := t - (t / 65536) * 65536;
        random := state
      end
  end random;
  ...
```

Hmm wait: declaring `integer t;` after `own integer state;` in the declaration part — order fine.

Hmm, but careful: in ALGOL 60, can we declare both own and non-own variables? Yes.

Wait, another issue: within random, `t` is declared; but also the function name `random`. And there's a possible clash: if MARST treats the function's own variable... fine.

Let me now think about whether the `if restart then ... else ...` structure with the function value assignment is fine. Yes.

Now, about `t / 65536`: 65536 is an integer constant (within 32-bit). Fine.

Hmm, potential overflow concern in `state * 25173`: state < 65536 after the first update, so max product 25173*65535 = 1,649,712,555 < 2^31-1 = 2,147,483,647. Good. But what if MARST evaluates `state * 25173 + 13849` with intermediates? Same. Fine.

Actually, hmm: what if MARST's integer arithmetic uses `int` (32-bit) — yes, 32-bit per notes. Fine.

Now writing the final program:

```algol
begin
  integer array a[1:20];
  integer i;

  integer procedure random(restart);
  begin
    value restart;
    Boolean restart;
    own integer state;
    integer t;
    if restart then
      begin state := 1; random := 1 end
    else
      begin
        t := state * 25173 + 13849;
        state := t - (t / 65536) * 65536;
        random := state
      end
  end random;

  Boolean procedure less(x, y);
  begin
    value x, y;
    integer x, y;
    less := x < y
  end less;

  Boolean procedure lessmod(x, y);
  begin
    value x, y;
    integer x, y;
    integer p, q;
    p := x - (x / 100) * 100;
    q := y - (y / 100) * 100;
    lessmod := (p < q) | ((p = q) & (x > y))
  end lessmod;

  procedure sort(arr, n, before);
  begin
    value n;
    integer array arr;
    integer n;
    Boolean procedure before;
    integer i, j, t;
    for i := 1 step 1 until n - 1 do
      for j := 1 step 1 until n - i do
        if before(arr[j+1], arr[j]) then
          begin
            t := arr[j];
            arr[j] := arr[j+1];
            arr[j+1] := t
          end
  end sort;

  i := random(true);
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
    end
end.
```

Wait — I used `arr` as the formal parameter name to avoid shadowing issues with the global `a`. But in ALGOL 60, a formal parameter named the same as an outer variable is fine (inner shadows). Using a different name is safer/clearer. But hold on: is it a problem that the procedure is named `sort` and there's also... no.

Hmm, but note that I wrote the body as `begin value restart; Boolean restart; ... end random;` — putting the specification part inside the body instead of after the heading. In ALGOL 60, the specification part may appear either in the procedure heading (after the parameter list, inside the same "procedure statement"?) Actually the syntax is:

```
procedure identifier (parameter list); 
  <procedure body part>
```
where the procedure body part may begin with a specification part followed by the statement part, OR the specification part can be part of the heading:
```
procedure p(x); value x; integer x; begin ... end
```
Hmm. In ALGOL 60, the formal parameter declarations are part of the declaration: `procedure p; <body part>` where body part = specification part ; statement part, or statement part alone. Actually the standard grammar:

```
<procedure declaration> ::= <procedure heading> <procedure body>
<procedure heading> ::= <procedure part> | procedure <identifier> [<program part>] ... 
```

Let me recall properly. Revised Report §5.2.1: "procedure declaration ::= procedure declaration prefix procedure body". And:

"procedure specification part" can appear in the body part: 
```
procedure p(x); value x; integer x; S
```
Hmm, in ALGOL 60 the general form is:

```
procedure <identifier>; <procedure body>
```
where procedure body ::= <procedure specification part> ; <statement part> | <statement part> | <compound statement tail>

And there's the alternative form:
```
procedure <identifier> (<parameter cl>); <formal parameter declaration>; ...
```

The common style (used in the report's examples) is:

```
procedure P(x, y); value x; integer x, y;
  begin ... end P;
```

Here `value x; integer x, y;` is the procedure body's specification part (a declaration part). This is legal ALGOL 60. But my style of writing it inside `begin ... end` is also legal: the declaration part of the block contains the formal parameter declarations. Both work. Which is safer with MARST? 

The implementation note says: "Every formal parameter of a procedure must be specified in the procedure heading's specification part". Hmm, "procedure heading's specification part". In the Revised Report, the "procedure heading" includes the specification part when written as:

```
procedure p(x); value x; integer x;
```
Wait, in the Revised Report syntax (Fig 2), I believe:
```
<procedure declaration> ::= <procedure heading> <procedure body>
```
Hmm no. Let me just recall the actual grammar from the Revised Report:

5.2.1: "procedure declaration" — actually the relevant section is 5.2.1 "Procedure and switch declarations"? Let me recall the grammar in the appendix... 

The Revised Report grammar (Fig. 1 in the appendix? or §5):
```
<block> ::= <block head> <declarations> <statement part> <block tail>
<block head> ::= <block label> | empty
<declarations> ::= <declaration> | <declaration> ; <declarations> | empty
<type declaration>...
```
And for procedures:
```
<procedure declaration> ::= <procedure heading> <procedure body>  -- hmm
```

Honestly, the widely accepted syntax is:

```
procedure P(x);
  value x; integer x;
  <statement part>
```
or
```
procedure P(x); value x; integer x; <statement>
```
Both are the same thing: after the heading `procedure P(x);` comes the procedure body, which may start with a declaration part.

Hmm, but actually there is a distinction in ALGOL 60 between a "procedure heading" which ends with a specification part and a body. In the Revised Report, §5.2.3?? I'm confident that writing:

```
procedure sort(arr, n, before);
  value n; integer array arr; integer n; Boolean procedure before;
begin
  ...
end sort;
```
is standard and legal (the declaration part follows the heading). This is exactly how it's written in the report's examples. Let me use that style, which matches the note's phrasing about "procedure heading's specification part".

So:

```
integer procedure random(restart);
  value restart; Boolean restart;
begin
  own integer state;
  integer t;
  ...
end random;
```

Hmm, one thing: is `own integer state;` allowed to follow `Boolean restart;` in the declaration part? Order in a declaration part doesn't matter, except that a formal parameter must be declared... yes fine.

Hmm, careful: there might be an issue with the declaration part order when a formal parameter is declared with bounds referencing another formal parameter — not our case.

Now, another consideration: MARST requires the procedure to be "called by name" parameters specified. In sort's declaration part I specify `Boolean procedure before;` — good.

Another thought: might MARST complain that the procedure `less` and `lessmod` are declared but... they're used as actual parameters. Fine.

Potential issue: In ALGOL 60, can a Boolean procedure be used as an actual parameter for a formal name parameter of procedure type? Yes.

Now let's double check the output format: `outinteger(1, a[i])` writes the value followed by a space; then outstring(1, "\n") writes newline. So each line is "39022 \n". The expected output presumably has trailing spaces. Acceptable.

Hmm, could we suppress the trailing space? outterminator writes a space — no help. There's no way to write an integer without the trailing space. So the expected output likely includes trailing spaces. Fine.

Now, one more check on `t := state * 25173 + 13849;` — should I worry that `state` is own and MARST initializes own variables to 0? Doesn't matter.

Let me trace the expected output to be thorough (to make sure the program is what's expected, though I can't verify MARST behavior anyway). Let me compute the 20 values of the LCG:

state_0 = 1 (restart)
s1 = 25173*1 + 13849 = 39022 → mod 65536 = 39022
s2: 25173*39022 + 13849 = 982,314,655 (computed earlier) → mod 65536.
Let me recompute 25173*39022: 25173 * 39022 = 25173*39000 = 981,747,000; 25173*22 = 553,806; total 982,300,806. +13,849 = 982,314,655.
982,314,655 mod 65536: 982,314,655 / 65536 ≈ 14989.05. 65536*14989 = ?
65536*14989 = 65536*15000 - 65536*11 = 983,040,000 - 720,896 = 982,319,104. That's > 982,314,655. So quotient is 14988: 982,319,104 - 65,536 = 982,253,568. Remainder = 982,314,655 - 982,253,568 = 61,087. So s2 = 61087.

Not needed. I won't compute all 20 — the program does it.

Actually, let me double check one thing: the task says "call random(true) once, then fill an integer array of 20 elements with the next 20 values returned by random(false)". Our program does that.

Now let me reconsider the printing loop for the second sort and whether "print the 20 values" order matches.

Let me also double-check that the second comparison function using `x mod 100` — our values are in [0, 65535], non-negative, so `(x / 100) * 100` truncating gives correct floor. Good.

Now, one more consideration about `lessmod` returning a Boolean: `lessmod := (p < q) | ((p = q) & (x > y))`. Precedence: in ALGOL 60, `∨` and `∧` — is ∧ higher precedence than ∨? In ALGOL 60, the Boolean connectives have no precedence relative to each other? Actually the Revised Report: "the connectives ∧ and ∨ ... " I believe ALGOL 60 requires parentheses or defines precedence. Hmm. In ALGOL 60, I'm not sure there's a defined precedence between ∧ and ∨ — actually, the report says in 5.6.2? Let's just use explicit parentheses everywhere, as I did. `(p < q) | ((p = q) & (x > y))`. Good — fully parenthesized.

Hmm, but do I need parentheses around `(p < q)`? Not necessary but harmless. Actually in ALGOL 60, relational operators can be chained: `p < q = ...` would be ambiguous. Parenthesizing is safe.

One thing to check: `p = q` where p, q are integers — `=` is the equality relation. Fine.

Now, potential MARST quibble: is `|` a valid Boolean connective symbol per the notes? Yes: ∨ → `|`, ∧ → `&`.

Now let me reconsider whether MARST allows an array with specified bounds `integer array a[1:20]` in main. Yes.

Also: should the main program's array be declared before the procedures? Declaration order in a block doesn't matter for legality in ALGOL 60 (identifiers are visible throughout the block). Fine.

One more risk: MARST might require that the procedure name for a name parameter... no.

Another risk: passing a procedure identifier as an actual parameter when the formal is a procedure name — the actual must be a procedure identifier or designator of matching type. `less` is `Boolean procedure` — matches.

Now, let me reconsider the "value n" for sort and the for loop `for i := 1 step 1 until n - 1 do`. If n were 1 or 0, the loop wouldn't execute. n=20, fine.

Let me consider using `integer procedure random` where the body contains `own integer state`. Is there an issue that MARST might not support `own` in a function's declaration part? The notes mention "The bounds of an own array must be constants" implying own arrays are supported, so own scalars definitely are.

Another consideration: MARST might warn/error if a function procedure is called as a statement — we avoid that by assigning.

Let me also double check: "random(false)" — passing a Boolean constant. Fine.

Now, what about the possibility that MARST treats undeclared `outinteger` etc. — they're standard procedures available without declaration. Channel 1 = standard output. Good.

Let me write the final program neatly with proper formatting. Also ensure the file ends with a newline.

Final check on syntax details:

1. `integer procedure random(restart);` then declaration part `value restart; Boolean restart;` — hmm, in ALGOL 60 the order in the declaration part: `value restart;` is a specification part that refers to restart, which must be declared. Does the order matter? In ALGOL 60, `value restart;` must appear... The report requires that a value declaration precede? Hmm: "the value declaration must precede the type declaration of the parameter"? I don't think the report requires an order, but many implementations require that the value declaration come before... Actually there's a known restriction in ALGOL 60: "the formal parameter must be declared before it appears in a value declaration"? To be safe, order as: `Boolean restart; value restart;`? Hmm, in the report's examples, I recall:

```
procedure P(x); value x; integer x;
```
Hmm, that's the typical style in the report? Let me think of the report's example: 

In the Revised Report, §5.5.3 examples? I recall things like:
```
procedure Max(a,b); value a,b; real a,b; ...
```
Hmm, actually the classic ordering in ALGOL 60 texts is: `value a, b; integer a, b;` hmm. Both orders appear in literature. In practice, order doesn't matter for most compilers. Since the value declaration is just a specification, and the type declaration of the parameter is in the same declaration part, most compilers handle either order.

To minimize risk, I'll put type declarations first, then value declarations? Hmm, or follow the most common convention. Let me think about which is more likely to be accepted by a strict compiler. A strict compiler processing declarations sequentially: when it sees `value restart;` it must know that restart is a parameter — it could require the parameter to already be declared. Whereas if it sees `Boolean restart;` first, then `value restart;` works in both interpretations. So type declaration first is safer? But hmm, actually there's the opposite concern: some compilers require `value` to precede all parameter declarations? I don't think so.

Hmm, wait. Actually there might be a subtlety: in ALGOL 60, `value restart;` where restart is a formal parameter — the report says the value declaration must be within the same block. I'll write:

```
integer procedure random(restart);
  Boolean restart;
  value restart;
```

Hmm, but hold on — is that ordering weird-looking? Let me look at actual ALGOL 60 code conventions. From communications of the ACM, e.g.:

```
procedure innerprod(a,b,n); value n; array a,b; integer n;
```
This has `value n; array a,b; integer n;` — value first! Both orders appear. I think order truly doesn't matter for any reasonable implementation. I'll use the common style with value first: `value restart; Boolean restart;`. Hmm, but I earlier argued type-first is safer for a strict sequential parser. 

Let me think about MARST specifically. MARST translates to C. For value parameters, it generates C by-value parameters; for name parameters, it may generate pointers. It probably parses the specification part and builds a symbol table. It might complain "value parameter not declared" only if a value declaration references an undeclared identifier — which would be true in both orders if the identifier is never declared. So order shouldn't matter.

I'll go with the report-typical style: put the value declaration first, then type declarations. Actually hmm, one more thought: in the ALGOL 60 report, section 5.5.3 (value declarations), there's a note: "the value declaration must be given before... " no. OK, either is fine. I'll use:

```
integer procedure random(restart);
  value restart;
  Boolean restart;
```

Hmm, wait. There's actually one ALGOL 60 rule I vaguely recall: "a value declaration must not follow a statement in the declaration part" — trivially satisfied.

OK let me finalize. Also, should I add `value` to sort's `n`? Yes: `value n;`.

Let me write the final code:

```algol
begin
  integer array a[1:20];
  integer i;

  integer procedure random(restart);
    value restart;
    Boolean restart;
  begin
    own integer state;
    integer prod;
    if restart then
      begin
        state := 1;
        random := 1
      end
    else
      begin
        prod := state * 25173 + 13849;
        state := prod - (prod / 65536) * 65536;
        random := state
      end
  end random;

  Boolean procedure less(x, y);
    value x, y;
    integer x, y;
  begin
    less := x < y
  end less;

  Boolean procedure lessmod(x, y);
    value x, y;
    integer x, y;
    integer px, py;
  begin
    px := x - (x / 100) * 100;
    py := y - (y / 100) * 100;
    lessmod := (px < py) | ((px = py) & (x > y))
  end lessmod;

  procedure sort(arr, n, before);
    value n;
    integer array arr;
    integer n;
    Boolean procedure before;
  begin
    integer i, j, t;
    for i := 1 step 1 until n - 1 do
      for j := 1 step 1 until n - i do
        if before(arr[j + 1], arr[j]) then
          begin
            t := arr[j];
            arr[j] := arr[j + 1];
            arr[j + 1] := t
          end
  end sort;

  i := random(true);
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
    end
end.
```

Wait, there's a name-collision risk in `sort`: I declare a local `integer i, j, t;` and also a formal parameter `before`. No collision. But the outer block has `i` — the inner block's `i` shadows it. In ALGOL 60, this is legal (a block's declaration of i makes references inside that block to the local i). Hmm, actually careful: in ALGOL 60, if a block declares an identifier that is also declared in an enclosing block, references within the inner block refer to the innermost. Yes, standard. But there's a subtlety in ALGOL 60: a procedure that is called by name and references... not relevant.

However, hmm — there's one classic ALGOL 60 gotcha: shadowing an enclosing block's variable is fine, but the reverse (a procedure using a non-local variable that is later shadowed) can cause issues. Not here.

Another gotcha: `arr` as a formal parameter name — the actual is `a`. Fine.

Also: does MARST allow an array formal parameter without bounds? Let me hedge: what if MARST requires bounds for array parameters? Then compilation fails. Alternatively, I could avoid the array parameter risk by declaring bounds explicitly using n... which has its own risk. Hmm.

Let me think about whether unspecified array parameter bounds is a core ALGOL 60 feature that any conforming implementation must support. Yes: Revised Report §5.2.3: "the bounds of the array are those of the corresponding actual parameter if the declaration is 'array a;'". Actually the report says (5.2.3?): "If the array parameter declaration omits the bounds, the bounds are those of the actual parameter." This is standard. MARST implements ALGOL 60 faithfully enough to include this. I'm confident.

Hmm, but there's a subtlety: with unspecified bounds, the formal array's index origin matches the actual's. Our actual is a[1:20], and we index arr[1..20]. Good.

Now, one more thought about `outinteger(1, a[i])`: is `a[i]` a valid integer expression? Yes.

Another consideration: the notes say "outreal(channel, x)" etc. Our channel usage: channel 1 for output. Good.

Should I worry that MARST requires the standard procedures to be called with exactly these signatures? `outinteger(channel, i)` — yes.

Let me reconsider: is `i := random(true);` correct given random's return type integer and i integer? Yes.

Hmm, also: is the identifier `random` used as both procedure name and... In main, `random(true)` and `random(false)` are function designators. Fine.

One more potential problem: MARST might complain about the function procedure being called with a Boolean value where the parameter is by value — fine.

Let's double-check the potential issue with `state * 25173` overflow once more considering that MARST might compute integer arithmetic in 32-bit signed: max 2,147,483,647. Max product: state max is 65535 → 25173 * 65535 = ?

25173 * 65535 = 25173 * 65536 - 25173 = 1,649,737,728 - 25,173 = 1,649,712,555. Plus 13,849 = 1,649,726,404 ≤ 2,147,483,647. 

Now let me also think: could MARST's integer type be `long` (64-bit)? Notes say 32-bit integers. Fine either way.

Let me now verify a couple of the values by computing the full sequence, just to be sure about what the output will look like (and to double check the second sort ordering makes sense). Actually the answer only needs the program. But let me compute anyway for a sanity check of the "mod" logic — not needed for the answer. Skip.

Hmm, wait. One more important consideration regarding the second sort and `lessmod`: is the comparison "x mod 100 < y mod 100, or (x mod 100 = y mod 100 and x > y)" — with x > y for ties. For equal x and y values, both lessmod(x,y) and lessmod(y,x) are false, so no swap happens; fine.

Now, let me reconsider the requirement "Print the 40 numbers in this order, one per line." Our program prints 20 then 20. Good.

One more consideration: should the second sort be applied to the already-sorted array (the task says "sort the same array again with the comparison..."). Yes, we do that in place.

Let me also think about whether MARST might have an issue with the `for` loop variable `i` in main being also used as the loop control while we call functions that... no.

I think we should also consider: does MARST support the `end random` labeled ends? Yes.

One more: The notes say labels must be identifiers — we use no labels. Good.

Final formatting concern: In ALGOL 60, the specification part must precede the statement part in a block's declaration. In sort's body I wrote:

```
  begin
    integer i, j, t;
    for ...
  end sort;
```

Good.

In less's body: `begin less := x < y end less;` — fine.

In lessmod's body: declarations then statements. Fine.

Let me reconsider whether `Boolean procedure before;` as a formal parameter declaration is proper syntax. In ALGOL 60, to declare a formal parameter that is a procedure: `Boolean procedure before;` — yes, that declares that the formal parameter `before` is a Boolean-valued procedure name. Alternatively `procedure before;` for an integer-valued one. Good.

Hmm, one thought: should the formal be declared as `Boolean procedure before;` — but MARST might require the type to be written as `boolean`? The notes say Boolean is typed `Boolean` (or `boolean`). Fine.

I'm fairly confident. Let me write the final answer with a bit of comment? The task says print only the numbers, no other text — comments in the source are fine, but let's keep the source clean (maybe a few comments; they don't affect output). I'll add minimal comments or none. I'll add none to be safe about comment syntax (`comment` followed by arbitrary text until `comment` — MARST should handle it, but why risk it).

One more consideration: the file must end with a newline — I'll ensure that.

Actually, hold on. Let me reconsider the `own` state and the requirement "that state must survive between calls; that state must be declared inside the function itself". Our own variable does that. But there's a subtlety with `own` in ALGOL 60: own variables are only initialized once, and their values persist across calls. Yes.

But wait: could MARST implement own variables in a function as static storage — yes.

Another subtle point: if MARST generates a C function for random and the own variable is a static local, all good.

Let me reconsider the possibility that MARST requires all procedure calls to have declared procedures... fine.

Now let me think about whether there might be an issue with the fact that I named a formal parameter `n` and there's also a global... no global n.

Also, potential conflict: `less` as identifier and MARST reserving... no.

Final answer below. Let me write it out carefully.

Actually, one more consideration about printing: maybe it's better to use `outstring(1, "\n")` — the notes say inside strings C-style escape sequences are used: `\n` (new line). So `"\n"` works. Good.

Alternatively use `outterminator`? No, that's a space.

Let me finalize.

Actually, let me reconsider one risk more carefully: passing a *procedure name* as an actual parameter in ALGOL 60 to a name parameter. MARST must support this since the task explicitly requires it (the task wouldn't be solvable otherwise, presumably). Good.

Let me also think: could there be an issue where MARST requires the actual parameter for a name parameter of procedure type to be a procedure *identifier* — we pass `less`, an identifier. Good.

Double-check `sort(a, 20, less)`: actual parameters: array a (by name), 20 (by value since `value n`), and `less` (name). Good.

Write final.

One last thought on the mod: maybe safer to write `state := prod - (prod / 65536) * 65536` — but what if MARST's integer division by a positive constant... fine.

Alternatively, I could avoid relying on integer division semantics for the mod by using a helper that repeatedly subtracts. Let me weigh: if MARST's `/` on two integers yields a real result (i.e., MARST implements ALGOL's `/` as always real division?) — that would be non-conforming. The Revised Report clearly defines that the type of an arithmetic expression with integer operands is integer for +, -, ×, and for / ... Let me actually recall the report text 6.1:

"6.1 Arithmetic expressions: ... the value of the expression is: ... a1 + a2, a1 - a2, a1 × a2, a1 / a2 ... If the values of a1 and a2 are integers, then ... the value of a1/a2 is the integer quotient..." 

I'm now recalling: In the Revised Report, §6.1: "In the expressions a1/a2 and a1 × a2 ... it is required that the values be integers if the operands are integers." Something like: "The value of the quotient is only defined when a2 ≠ 0" and "if the type of a1 and a2 is integer, the value of a1/a2 is the integer quotient". Also the report notes that the quotient of integers is implementation-dependent in sign for negative operands? Hmm, actually I recall the report says: "the value of a1/a2 for integer operands is the integer q such that ..." Anyway, our operands are non-negative so truncation = floor. Good.

Finalize.

Also, I want to double check the ALGOL 60 for-loop syntax: `for i := 1 step 1 until n - 1 do`. Hmm, the syntax is `for i := list element` where list element is `i := 1 step 1 until n-1`. Actually the standard form is `for i := 1 step 1 until n-1 do`. The report's syntax for a for clause: `<for list element> ::= <for variable> := <arithmetic expression> [step <unsigned> ...]`. Note: the step clause's expression in the report must be... The Revised Report says "step <arithmetic expression> until <arithmetic expression>" but historically the report requires the step to be... no, it allows arbitrary arithmetic expressions. `1` is fine.

Nested for loops in sort: 
```
for i := 1 step 1 until n - 1 do
  for j := 1 step 1 until n - i do
    if ... then begin ... end
```
Fine.

Final answer.
