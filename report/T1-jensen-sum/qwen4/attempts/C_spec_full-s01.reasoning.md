# Reasoning of qwen4:35b-a3b · C_spec_full · T1 · sample 1

The model's thinking, as returned by Ollama, unedited.

## Round 0

We need to write an ALGOL 60 program using MARST.

We need a general-purpose summation procedure that takes a summand expression via call-by-name. But there's a problem: in ALGOL 60, a procedure called by name substitutes text. The summand written as an expression in terms of the index. So we need a procedure like:

```
real procedure sum(f, lo, hi);
  real f; integer lo, hi;
```

Hmm, but the trick: we want the summand to be an expression involving the index. If we use a real procedure parameter `f`, then f is called by name — the actual parameter is an expression, but we need the index to vary. If we declare `real f` as a formal parameter, then f is a variable-like formal parameter; we call f(i) inside? No, f would be a real variable formal parameter... Actually in MARST, a formal parameter declared `real f` in the specification part means f is called by name (a real expression). We could then write inside the procedure `s := s + f` where f is a real expression — but then f is evaluated with the actual expression's own index which is fixed.

Better approach: use a procedure formal parameter that takes the index as an argument. I.e., the summand is written as an expression in terms of the summation index — the classic technique: pass the index expression as a parameter to a real procedure.

Hmm, but the task says "the summand is written as an expression in terms of the summation index". So we need something like:

```
real procedure Sum(m, lo, hi);
  real procedure m; integer lo, hi;
  ...
```

Hmm, but that requires declaring a procedure parameter. In ALGOL 60, a procedure formal parameter is possible with `procedure m`. Then inside the procedure, we'd call `m(i)` — but m has a formal parameter part; calling m(i) would pass i as an actual parameter.

Actually the cleanest: define the summing procedure to take a real procedure parameter of one integer argument:

```
real procedure Sum(m, lo, hi);
  integer lo, hi;
  real procedure m;
  begin real s; integer i; s := 0;
    for i := lo step 1 until hi do s := s + m(i);
    Sum := s
  end Sum
```

But then m must be declared as `real procedure m` in the specification part. But when we call `Sum(i*i, 1, 10)` — the actual parameter `i*i` is not a procedure. So that doesn't work directly.

Alternative classic approach: pass the summand as an expression, with the index being a global/parameterized variable... Hmm.

Actually there's a well-known technique: define the summation procedure so that the summand expression is passed by name, and inside the procedure, the summand expression is evaluated repeatedly with the loop variable bound to different values. But the summand expression must reference a variable in the summing procedure that gets updated. E.g., pass `f` as a real formal parameter, and inside do:

```
for i := lo step 1 until hi do
  begin indexvar := i; s := s + f end
```

But f is a name-substituted expression referencing... hmm, f appears in the expression, and inside the expression there's an identifier that is a variable in the calling block. That won't refer to the summing procedure's index.

Hmm. Wait — but call by name text substitution: if the actual parameter expression is `i*i` where `i` is the loop variable of the calling program's for statement, then... hmm, that would conflict.

Let me think about what MARST actually allows. MARST implements call by name for non-value parameters. The name substitution replaces the formal parameter with the actual parameter text.

A neat approach: Make the summation index a parameter that we shadow. Hmm, tricky.

Alternative approach: use a procedure parameter that itself takes the index. So we need to write, at each call site, an expression in terms of the summation index. We can achieve this via defining a "lambda"-like mechanism. But ALGOL 60 doesn't have that directly... though we can use procedure parameters.

Actually here's a trick that works in ALGOL 60: define the summation procedure as taking a real procedure parameter `f` of type `real procedure`, and then define real procedures at the top level for each summand. But the task says "Write ONE general-purpose summation procedure" and "the summand is written as an expression in terms of the summation index". Using separate named procedures would violate the spirit, but... Hmm.

Hmm, let me reconsider. There's a classic MARST example: The MARST documentation includes an example program. Let me recall. In MARST's documentation there's an example of a summation. Actually, I recall the MARST reference manual has examples like:

```
real procedure Sum(i, lo, hi);
```

Hmm.

Let me think about the call-by-name text substitution more carefully with MARST. MARST implements call by name. If we declare the formal parameter as `real f`, and inside the procedure body we write `s := s + f`, then when the procedure is called as `Sum(i*i, 1, 10)`, the actual parameter is the expression `i*i`, where `i` would need to be an identifier accessible... In MARST, non-local identifiers inside a procedure body refer to the enclosing block's variables. If we pass an expression `i*i` where `i` is an identifier declared in the calling scope... but we want `i` to be bound to the loop variable.

Hmm! Here's the key trick: the summation procedure has an internal loop variable, say `i`. If the calling program does NOT have a variable named `i` in scope, then... no, that doesn't help either because the actual parameter is text substituted.

Wait. Actually here's the real trick used in old ALGOL 60 for "general summation": use a *label* parameter or... Hmm.

Let me reconsider: maybe the intended approach is simpler. The summation procedure takes the summand as a real expression parameter (call by name) AND the index as... no.

OK here's another thought. What about making the summation procedure take a real procedure parameter and defining, in the main block, real procedures whose body is an expression in terms of the index? That's not "an expression" being passed though.

Alternative: A trick where the summand is passed as a string and... no, too complex.

Let me reconsider the problem statement: "Write ONE general-purpose summation procedure, and compute every result below only by calling that same procedure. The summation procedure must work for an arbitrary summand: at each call, the summand is written as an expression in terms of the summation index, and the procedure evaluates it for every value of the index from the lower to the upper bound."

So indeed the summand is written as an expression in terms of the summation index. The natural way: `Sum(expr_in_index, lo, hi)`. For this to work, the expression in terms of the index must refer to an identifier that is the summation index inside the procedure. In ALGOL 60 with call by name, this works if the identifier used in the expression is the name of the procedure's own loop variable, and the calling scope doesn't have that identifier shadowed... but the calling scope must not have `i` declared. Hmm, but then the calling scope can't declare `i`, fine. But wait: the expression `i*i` is written in the main program, and `i` must resolve to the procedure's local loop variable `i`. With call-by-name text substitution, the actual parameter text `i*i` is inserted into the procedure body where `f` appears, and `i` then refers to the procedure's local `i`. That's exactly the trick!

But: does MARST resolve identifiers in the actual parameter expression within the callee's scope? With call by name, the text substitution happens in the callee's body, so `i` would resolve to the callee's local `i`. Hmm, but MARST compiles to C — how does it handle call by name? MARST's implementation of call by name: I believe MARST implements call by name by... Let me recall. MARST 2.8 reference manual says something about parameters. Let me think.

Actually, I recall MARST's manual states: "The mechanism of call by name is implemented by ... " Hmm. In MARST, non-value parameters are implemented as C macros? Or as functions with pointer arguments? Let me think about the actual implementation. MARST is by 't Hooft? No — MARST 2.8 is by... "MARST" = "Marst, an ALGOL 60 compiler". I believe it's by J. E. (Hans) ... Hmm. Actually I think MARST is written by "W. S. ...". Let me not worry.

Given the task explicitly asks for this design, presumably the trick works in MARST: the summand expression, when expanded into the procedure body, refers to the procedure's local loop variable. But careful: what identifier to use? The task's items use `i`, `k`, `n`. We need consistency: the summation procedure's index must have a fixed name, and all summand expressions must use that same name.

Hmm, but item 3 involves a nested call: "the double sum ... with the summation procedure called twice, one call nested inside the other". So the inner call's summand expression is `a[i,j]*b[j,i]` and the outer summand is something involving the inner sum's index... The outer summand would be `Sum(a[i,j]*b[j,i], ...)` where `i` is the inner index? No wait.

Let's set it up: double sum over i=1..3, j=1..4 of a[i,j]*b[j,i]. Nested calls:

result3 = Sum( Sum( a[idx1, idx2]*b[idx2, idx1], ...), ...) — but both indices are different. If both use the same identifier name (the procedure's loop variable), then nested calls with the same loop variable name would break: the inner call would overwrite the outer's loop variable.

Hmm. But actually — with call by name in MARST, how is the local variable of the procedure passed? If the loop variable is a local variable of the procedure and nested calls happen, then the inner call sets its own `i` local, and when it returns, the outer's `i` is... destroyed? With call by name, the actual parameter expression is evaluated repeatedly inside the callee's loop, so `i` inside the inner callee refers to the inner callee's `i`. After the inner returns, the outer's loop variable `i` continues... but if both are the same C variable (procedure local, statically allocated), then after the inner call finishes, `i` = hi of inner, and the outer loop would resume from there. That's broken.

Unless... we can name the loop variable differently in each invocation? No, the procedure has one loop variable.

Hmm, alternative: make the loop variable itself a parameter that's shadowed? No.

Alternative approach: don't rely on the callee's loop variable; instead pass the index as an explicit argument to a real procedure. Then the summand expressions would be like... hmm.

Wait, reconsider. Maybe MARST implements call by name using C function pointers with the actual expression as a thunk that closes over... no, C doesn't have that. MARST translates ALGOL to C. For call by name, a common approach is to generate a C function for the expression? That's hard for arbitrary expressions.

Actually, I recall MARST implements call-by-name by textual/pointer tricks: it may generate for each call-by-name expression a separate C function. Hmm, in the MARST manual there's a section on "the implementation of call by name" possibly. Let me think about what happens with the ALGOL 60 "nested call by name with loop variable" trick in MARST.

Hmm, let me think differently. Since we can't be sure, maybe design a summation procedure that avoids relying on the trick. 

Option: Use the fact that ALGOL 60 allows a procedure to be passed as a procedure parameter, and use call-by-name for the index expression... 

Hmm, let's think about a robust design:

```
real procedure Sum(f, lo, hi);
  real f; integer lo, hi;
  ...
```

with call by name for f: `f` is a real expression. Inside:
```
begin real s; integer i; s := 0;
  for i := lo step 1 until hi do
    begin idx := i; s := s + f end;
  Sum := s
end
```
This requires `f`'s expression to reference `idx`, a local of Sum. Same problem for nested calls, plus needs the caller to write `idx*i*i` referencing Sum's local `idx` — and the caller's block must not have `idx` declared. But nested: inner call's f expression is `a[idx,...]*b[...]` where idx is inner's idx and j is... j is not defined. So the double loop needs two indices, impossible with one loop variable name.

Unless we use a different approach for the nested case: The double sum = sum over i of (sum over j of ...). The outer call: `Sum(f_i, 1, 3)` where f_i involves the inner sum. Hmm, what if the inner sum is computed inside the outer's summand expression? The outer summand expression would be: `Sum(...inner...,1,4)*something`. But the inner needs the outer index i, which is the outer call's loop variable. If the inner call's loop variable is a different C variable, but both are named the same identifier in the source... In MARST, the loop variable `i` is local to the Sum procedure; nested calls of Sum create nested activations of Sum, each with its own C stack frame presumably. If Sum's local `i` is a C local variable in a C function, then recursion gives separate instances. Then the actual parameter expression for the inner call, expanded inside the inner Sum's body, would refer to the inner Sum's `i`. And the actual parameter expression for the outer call, expanded in the outer Sum's body, refers to the outer Sum's `i`. That works IF the identifier resolves to the innermost Sum activation's `i` at the appropriate time — which happens naturally if the actual parameter is textually expanded into the callee body and identifiers resolve lexically to the enclosing (callee) scope.

But there's a catch for the outer call: the outer summand expression, expanded into the outer Sum's body, is `Sum(a[i, ...]...)`. Hmm, but for the double sum:

Sum over i=1..3 and j=1..4 of a[i,j]*b[j,i].

Nested: outer summand = Sum over j of a[i,j]*b[j,i]. But in the source, both i and j would be written as... we can't use the same identifier `i` for both. Unless: the outer call is `Sum(g, 1, 3)` where g is an expression in terms of Sum's loop variable (call it `i`), and g = `Sum(a[i, i]*b[i, i]...)` — no, we need two different indices.

Hmm. But wait: what if we exploit that inside the outer Sum, the identifier `i` refers to the outer loop variable, and inside the inner Sum, the identifier `i` refers to the inner loop variable. But we need both i and j in the innermost expression. The innermost expression is `a[i,j]*b[j,i]` where i is outer index and j is inner index. If we write the inner call's summand as `a[i,j]*b[j,i]`, then both `i` and `j` must be identifiers. `i` would resolve to... the outer Sum's local i (since the innermost expression is expanded into the inner Sum's body, and `i` is not local to the inner Sum unless the inner Sum's loop variable is named `j`). 

So: let the outer Sum's loop variable be named X, and the inner Sum's loop variable be named Y. But it's the same procedure! One identifier can't be both.

Unless... hmm. Unless we do it with two differently-named local variables inside Sum. E.g., inside Sum, declare both `i` and `j` as locals, and the loop variable is... hmm, we could have Sum use a loop variable whose name is a parameter? No.

Alternative: Make the summand expression depend on the procedure's loop variable via a *different* mechanism: pass the index as an explicit argument. I.e., the summand is a real procedure with one integer formal parameter. Then we'd need to write, at each call site, `Sum(term, 1, 10)` where term is... an expression in the index. 

Hmm, hold on. Let's revisit: maybe the intended trick is much simpler and MARST's call-by-name handles the "loop variable" trick, and for the nested double sum, we can use two different loop variable names because... hmm.

Actually wait! Here's an idea: what if the summation procedure's loop variable is a *global* variable, and inside Sum we do the loop over that global variable. Then in the source, the outer summand expression references the global loop variable name, e.g., `i`. But the nested call means both loops use the same global `i` — conflict again.

Alternatively: The summation procedure could have TWO loop variables? Like, the procedure does nested loops? No, it's a single loop.

Hmm, what about: for the double sum, use the outer call's summand to be `Sum(a[i,?]...)`. Hmm.

Let me reconsider: maybe use the trick where the inner call's summand expression references an identifier that resolves to the outer Sum's loop variable, if the inner Sum's loop variable has a different name. But there's only one loop variable name in the procedure.

Unless the procedure declares two locals with the loop variable being one of them, and we exploit ALGOL 60 scoping in a clever way... For example, inside Sum, declare:

```
integer i, j;
```
and the for statement uses variable `i`. Then the outer call: `Sum(f, 1, 3)` where f is an expression containing `i` and `j`? No, `j` is local to Sum, so at the call site, referencing `j` would... hmm, with call by name text substitution into Sum's body, `j` would resolve to Sum's local `j`. But Sum's `j` isn't a loop variable; it's uninitialized garbage. Hmm, but what if inside Sum, we... hmm, actually here's a thought: what if the loop variable IS `j` and we also declare `i` as a local... no wait.

New idea: Have the summation procedure perform the loop with a variable named `i`, and additionally the caller can pass expressions referencing `i`. For the double sum, we need two indices. But maybe we can use the fact that the inner call is nested inside the outer call's summand expression: outer summand expression = (expression involving i) where the inner Sum call is evaluated with its own loop `i` (inner). But we need j = inner index and i = outer index simultaneously in `a[i,j]*b[j,i]`.

What if we swap: the innermost expression uses `i` for the inner index and we handle the outer index differently. Sum_{i=1..3} Sum_{j=1..4} a[i,j]*b[j,i]. Inside the inner Sum, `i` = j (inner index). We need the outer index too. If the outer index were accessible under some name... The outer Sum's loop variable is the same identifier `i`, but shadowed by the inner one. Unless the outer index is captured in a *value* parameter! Like: `Sum(f, lo, hi)` where the outer call passes the index by value... no, the summand expression is what we pass.

Hmm, alternative: What if the summation procedure has TWO loop variables `i` and `j`, and uses... hmm, what if the loop variable name used by the procedure could be controlled by which variable? 

Hmm OK, completely different approach: What if the summation procedure is called as `Sum(expression, lo, hi)` where the expression is a call-by-name real expression evaluated with the loop variable being a *global* variable, and for the nested case we use the fact that we can use two different global variables if the procedure... 

OK here's a cleaner idea: define the summation procedure so that the loop variable is passed by name too! That is:

```
real procedure Sum(f, i, lo, hi);
  real f; integer i, lo, hi;
```

Hmm, no.

Alternative clean idea: use call-by-name where the "expression in terms of the summation index" is provided as a real procedure call, and the index is passed... 

Hmm, let me look at this from a totally different angle. What do real MARST examples look like? I recall the MARST documentation (by "A. J. (Ton) Engeler"? no). Let me think... MARST 2.8 — I believe it's from the book "ALGOL 60 in Practice"? Hmm. Or maybe it's the implementation by "Jan L. A. van de Snepscheut"? Not sure.

Actually I think MARST is by "W. H. J. Feijen"? Hmm. Let me think about "MARST" = "Marstrand"? Or "MARST" by "Andrew Ralston"? Hmm. Actually I believe MARST is by "Peter Marston"? Hmm. Or "MARST: an ALGOL 60 compiler" by... I recall the name "B. A. (Bas) ...". 

OK, forget it. Let's just design something robust that works with plain ALGOL 60 semantics as MARST implements it, being careful about scoping.

Key question: Does MARST implement call by name such that an actual-parameter expression referencing the callee's local identifier works? In strict ALGOL 60 semantics, call by name replaces the formal parameter with the actual parameter expression textually in the body, and identifiers in it would be interpreted in the context of the body (this is what "call by name" text substitution means; the report says "Any formal parameter not quoted in the value list is replaced, throughout the procedure body, by the corresponding actual parameter, after enclosing this latter in parentheses wherever syntactically possible"). So yes — the actual parameter expression is inserted into the procedure body and its identifiers resolve in the body's context. That's the standard ALGOL 60 behavior (though technically the report also says conflicts avoided by renaming, but for our case we want the name substitution to bind to the body's local variable).

Hmm, but MARST compiles to C. If MARST implements call-by-name by textual expansion in the generated C, then identifiers resolve lexically to C locals of the generated procedure. But if MARST is strict about non-local access... Let's think: MARST generates C code; a call-by-name real parameter `f` in procedure Sum: when we call `Sum(i*i, 1, 10)` from the main block, and the generated C for Sum has `f` referenced as... In C, MARST typically passes call-by-name parameters as a function returning the value, or as a pointer to a variable. Hmm.

Actually, I now recall more specifically: MARST's implementation notes might say something about call-by-name. Let me consider: MARST is by "Marcel van Eeken"? Hmm.

I think there's a real MARST by "J. E. L. (Bert) ..." Hmm.

Alternatively, maybe I should recall the MARST reference manual which is included in the MARST distribution: "MARST 2.8 — an ALGOL 60 translator". I have some vague memory of MARST documentation stating: "Call by name is implemented in the obvious way: the actual parameter is evaluated each time the formal parameter is used." And there's a known idiom.

Given the task's phrasing ("the summand is written as an expression in terms of the summation index"), the intended solution surely uses call by name with the index being the procedure's loop variable. And for the double sum, nested calls... Let's think about whether the nested double-sum works with a single loop variable name if we're clever.

Idea: Use the loop variable name `i` inside the procedure. The nested double sum: outer call `Sum(g, 1, 3)` where g = `a[i, j]*b[j, i]`... we need j.

What if inside the summation procedure we declare TWO integer locals: `i` and `j`, and the loop variable is `i`, but we also set `j := i`? Then the inner call's summand expression, expanded into the inner Sum's body, uses `i` (inner loop variable) and `j` (inner Sum's local, which equals the current `i` — same value!). That gives a[i,j]*b[j,i] = a[i,i]*b[i,i]. Not what we want.

Hmm, we need genuinely two different index values. 

What about using the nested call structure differently: 
Sum_{i} (Sum_{j} a[i,j]*b[j,i]).
Outer: i = 1..3. Inner: j = 1..4. Innermost expression needs both.

With one loop variable name in the procedure, we can't have two. BUT: what if we use the outer index in an expression that gets captured before the inner call? E.g., the outer summand expression could be something like:

`(something involving i) * Sum(...)` — no, the whole outer summand is evaluated for each i, and it must include the inner sum.

Alternative: swap nesting order: outer over j=1..4, inner over i=1..3? Same problem.

Alternative: use the fact that a call-by-name expression can contain a *value* parameter capture... no.

Alternative: use two different loop variable names by having the procedure declare `i` as the loop variable and also allow the caller to reference `i`... and for the second index, use a caller-level variable that we set... hmm, but we can't set it per-iteration of the inner loop.

Hmm hold on. What about this: the double sum can be written as a nested call where the inner call's summand expression references the outer index via a *different mechanism*: the inner call's summand is an expression involving `i` — but if `i` is the inner loop variable... 

Trick: Use the loop variable of the procedure named `i`, and in the source, write the innermost expression using `i` for one index and... hmm.

OK alternative approach entirely: pass the index to a real procedure. The summation procedure takes a real procedure parameter `f` with one integer argument. The caller passes a procedure identifier. But then the "summand written as an expression in terms of the summation index" is not satisfied... unless we can create the procedure on the fly. ALGOL 60 can't create procedures on the fly. But wait — a procedure identifier can be passed as an actual parameter, and a procedure declared inside the procedure body is local... Hmm.

Hmm, what if the summation procedure takes the summand as a *string*? No.

OK, what about using the fact that we can pass an expression as a real procedure parameter?? In ALGOL 60, a real procedure formal parameter is a procedure identifier. Hmm.

Let me reconsider. Perhaps the intended solution for the nested double sum uses the procedure's loop variable twice by exploiting that the loop variable is a local of the procedure and the *inner* call creates a new activation. Wait — here's the thing! Consider:

The procedure Sum has local loop variable `i`.
Outer call: `Sum(F, 1, 3)` where F (the summand expression text) is: `a[i, G] * ...` hmm.

What if we use the SAME identifier for both loops but rely on the inner call's activation to shadow the outer? In the innermost expression, we need a[i, j] with i=outer, j=inner. If we write the innermost expression using only `i` (which resolves to innermost active Sum's i = j value), we get a[j,j]. Not right.

But hold on: what if we restructure so that the outer index appears in the *array bounds* or somewhere? Hmm, a[i,j] with i outer, j inner: we need both.

Alternatively — is there a way to get the outer index in the inner Sum's body? Yes! If the outer index is captured in a value parameter of an intermediate procedure... but we only have ONE summation procedure.

Hmm, what about this: exploit the call-by-name mechanism to capture the outer index in a local variable of the inner call. Like, the inner call's summand expression is `a[i, j]*b[j, i]` — no.

Hmm, hmm. Let's think about whether MARST would even allow referencing the callee's local from the caller's expression. In C generation: if the caller writes `Sum(i*i, 1, 10)` and the callee has a local C variable for the loop variable, the expression `i*i` in the caller's scope would be compiled in the caller's context as a C expression referring to the caller's `i` variable — which doesn't exist, causing a compile error, OR MARST might resolve it in the callee's context. This depends on the implementation.

Hmm, this is risky. Let's think about what MARST actually does. I want to recall MARST's design. I believe MARST 2.8 is by "Marston"? Let me think about the actual author: I have a feeling MARST is written by "Jan Bergstra"? Or maybe it's by "A. van Wijngaarden"? no.

Hmm, "MARST" — I'm fairly confident this is a real tool: "MARST: an ALGOL 60 compiler" ... Let me think... Actually! I think MARST is by "Boudewijn H. W. ..."? Hmm.

OK regardless. Let me consider that the task was designed with a specific working solution in mind, and the task author verified it compiles and runs under MARST. The nested double sum requirement strongly suggests the call-by-name text substitution works with the callee's loop variable. But the two-index problem remains.

Hmm wait wait. Let me reconsider the double sum. Sum over i=1..3, j=1..4 of a[i,j]*b[j,i], with a[i,j] = i+j and b[j,i] = j-i.

a[i,j] = i+j where i∈[1,3], j∈[1,4]. b[j,i] = j-i.

Double sum = Σ_{i=1}^{3} Σ_{j=1}^{4} (i+j)(j-i) = Σ_i Σ_j (j²-i²) = Σ_i (Σ_j j² - 4 i²) = Σ_i (30 - 4i²) where Σ_{j=1..4} j² = 30. So = 3*30 - 4*(1+4+9) = 90 - 4*14 = 90-56 = 34.

So result 3 = 34. But we must compute it via nested calls, and it must be an integer or real? "Print the four results in this order, one per line." Results 1 and 3 are integer sums; 2 and 4 are real. Presumably print with outinteger for 1 and 3, outreal for 2 and 4. Hmm, but what does the expected output look like? Let's think: outreal writes up to 12 significant digits followed by a space. The expected output for result 2: 1+1/2+...+1/100 ≈ 5.1873775176... Let's compute: H_100 = 5.187377517639621. And result 4: Σ_{n=1}^{50} 1/(n(n+1)) = 1 - 1/51 = 50/51 = 0.980392156862...

The task says print numbers, one per line. We should use outinteger for integer results and outreal for real results. But actually the summation procedure returns a real. Hmm, for results 1 and 3, should we print as integers? The summation procedure returning real would give 385.0 for result 1 and 34.0 for result 3. Printing with outreal gives "3.85000000000#2"? Hmm, how does MARST's outreal format? "writes the value of the real expression x (up to 12 significant digits), followed by a space". Probably something like C's default or a fixed format. Risky.

Hmm. For integer results, we should probably print with outinteger. That requires converting the real sum to an integer. If the summation procedure returns a real, then we'd need to transfer: `outinteger(1, Sum(...))` — an implicit transfer from real to integer would occur (entier(E+0.5)). That's fine. Or we can make the summation procedure generic in type? ALGOL 60 requires typed procedures. Hmm.

Could we make the summation procedure work for both integer and real? The type of the result depends on the type declarator in the declaration. `real procedure Sum(...)` gives real. If we want integers for some, we'd have two procedures — but the task says ONE summation procedure. So all sums are real (or all integer? No—items 2 and 4 are explicitly "as a real number", implying items 1 and 3 are integer).

Hmm, "the sum of i*i for i from 1 to 10" = 385, an integer. The task says print only the numbers. If we print 385 as a real it might print as "3.85000000000E2" or "385.000000000" etc. The expected output presumably... The task grader probably compares to a reference output. Hmm, we can't know exactly. Let's aim for the most natural: use outinteger for results 1 and 3, outreal for 2 and 4.

But hold on: "compute every result below only by calling that same procedure" — so all four results are computed by the same summation procedure. If it returns real, results 1 and 3 are real values 385.0 and 34.0, and we print them with outinteger to get "385" and "34". That seems cleanest and most likely intended.

Hmm, but maybe MARST's outreal for 385.0 prints "3.85000000000#3"? Then "print only the numbers" would be odd. I'll use outinteger for the integer ones.

Now the main challenge: the design of the summation procedure so that it works for arbitrary summands including nested.

Let me now think really hard about how to write this so it's valid ALGOL 60 per the revised report AND works under MARST.

Approach A: call-by-name with the callee's loop variable.

```
real procedure Sum(f, lo, hi);
  real f; integer lo, hi;
  begin real s; integer i;
    s := 0;
    for i := lo step 1 until hi do s := s + f;
    Sum := s
  end Sum
```

Call sites: `Sum(i*i, 1, 10)` — but `i` must be the loop variable inside Sum. At the call site in the main block, `i` is not declared → it's an undeclared identifier. MARST requires all identifiers declared? The report says "Apart from labels and formal parameters ... all identifiers of a program must be declared." MARST might complain about undeclared identifiers. Hmm. Also, the call by name expansion places `i*i` inside Sum's body where `i` is declared. But MARST's C generation might compile the actual parameter expression in the caller's context (C scoping), producing an error since `i` is not declared there.

Hmm, this is the crux. Let me think about how MARST implements call by name in generated C. If MARST generates C like:

For a procedure with call-by-name real parameter f:
```
double Sum(...) { ... }
```
and call sites pass... In C, you can't pass an unevaluated expression by name without macros or code generation. MARST might generate for each call-by-name actual parameter a separate C function? That requires the expression to be well-formed in the caller's context.

Actually here's a thought: MARST might implement call by name via generating a C function for the expression using the *callee's* environment. Hmm, unlikely — the actual parameter expression appears in the caller's source, and MARST's compiler processes the source statement by statement; when it sees the actual parameter expression, it must generate a C expression for it, resolving identifiers in the caller's scope. So `Sum(i*i, 1, 10)` would fail because `i` isn't declared in the caller's block.

Unless the caller declares its own `i`! But then the call-by-name expansion in the callee would refer to the caller's `i`... and since the caller's `i` is not modified by the callee's loop, the summand would be evaluated with a constant `i`. That breaks the whole scheme.

Hmm! Unless the caller's `i` IS modified. What if the summation procedure's loop variable is not local but rather... hmm.

Approach B: Make the summation index a *global* (non-local) variable, and pass the summand as an expression referencing that global.

```
begin
  integer idx;   -- global loop variable
  real procedure Sum(f, lo, hi);
    real f; integer lo, hi;
    begin real s; s:=0;
      for idx := lo step 1 until hi do s := s + f;
      Sum := s
    end Sum;
  ...
  outinteger(1, Sum(idx*idx, 1, 10));
```

Here `idx` is a variable in the main block, and Sum's loop assigns to the non-local `idx`. Since it's non-local (accessible), the actual parameter `idx*idx` is evaluated in the caller's context each time, reading the caller's `idx`, which the callee updates. This works with call by name as long as non-local access is permitted! In ALGOL 60, non-local variables are accessible inside procedures — yes, per 4.1.3 and 5.4.3 ("Identifiers in the procedure body which are not formal will be either local or non-local to the body depending on whether they are declared within the body or not"). So `idx` inside Sum refers to the main block's `idx` — but wait, inside Sum's body we write `for idx := ...`, and `idx` is non-local, referring to the main block's variable. 

Does MARST support non-local variable access from a procedure body? MARST translates to C; for non-local access it might use... In ALGOL 60 implementations, non-local identifiers are resolved at compile time to the declaring block's variable. MARST likely handles this (it must, since ALGOL 60 requires it and the examples in the report use non-local identifiers, e.g., example 2 uses `comp` as a non-local identifier, and RK1ST uses n, FKT, z as non-local). So yes, MARST supports non-local identifiers.

So Approach B works for the simple cases. Now for the nested double sum: we need two indices. We could declare two globals: `idx1` and `idx2`? But the summation procedure only loops over one variable. Hmm: the nested call structure:

outer: `Sum(g, 1, 3)` where g = expression in `idx1`? But Sum's loop variable is `idx` (a single global). So inner call: `Sum(h, 1, 4)` where h = `a[idx]*b[?]*...`. The inner call modifies `idx`. So after computing the inner sum, `idx` = 4, and the outer loop continues from there. Broken.

Unless we use TWO different globals as loop variables and have the summation procedure loop over... hmm.

OK, what if the summation procedure loops over a local variable, and we pass the index expression by name where the index expression uses the *procedure's own local*? We're back to Approach A's problem.

Hmm, hold on. Let's reconsider: what if the summation procedure has a *nested* loop structure? No.

What if the summation procedure loops over TWO variables?! Like, the for list has two elements: `for i := lo, j := ... ` no.

Hmm, what about this clever approach: make the summation procedure's loop variable a local variable, and have the caller pass an expression that references a *caller-visible* variable which the callee sets each iteration. That's Approach B. For nesting, we need two independent loop variables in two independent scopes. 

Idea: Use TWO different variables in the source for the two loops, and make the summation procedure loop over a variable that's... determined by a formal parameter! 

```
real procedure Sum(f, lo, hi);
  real f; integer lo, hi;
  ... for i := lo step 1 until hi do ...
```

What if instead we make the loop variable itself passed by name and assigned? Like:

```
real procedure Sum(f, lo, hi);
  real f; integer lo, hi;
  begin integer k; real s; s:=0; k:=lo; ...
```
Nope, same.

Hmm, what if the procedure loops using a variable that is BOTH: use a `for` clause with two variables and two ranges? `for i := 1 step 1 until 3, j := 1 step 1 until 4 do ...` — that generates a sequence, not nested.

OK so nesting requires the inner call to be inside the outer's summand expression, and the outer index must be visible. The problem is only that the callee's loop variable shadows the caller's.

Solution: give the two levels different loop variable names, i.e., make the summation procedure's loop variable name a parameter?? Impossible.

Solution 2: Have the summation procedure declare a local loop variable named, say, `idx`, and also use the caller's globals... Hmm.

Solution 3: Restructure so that only one index name is needed at the innermost level. Sum_{i=1..3} Sum_{j=1..4} a[i,j]*b[j,i]. What if we swap the roles: the outer call sums over j (1..4) and the inner over i (1..3)? Still two names.

Solution 4: Use the fact that the innermost expression can reference the outer index via a *value-captured* variable. In ALGOL 60, we can capture the outer index value if... hmm. 

Idea: Make the loop variable of the procedure a *global*, and use TWO globals for the two levels by exploiting that the summation procedure's loop variable could be either, depending on... no.

Solution 5: Make the summation procedure's loop variable local, and have the caller pass the summand as an expression referencing a caller-global variable `x`; then, inside the procedure, in addition to looping over local `i`, do nothing special. But the caller's `x` must be updated per iteration — the procedure can't know about `x`.

Solution 6: Have the summation procedure take TWO parameters for the loop: e.g., the loop variable and the loop range, where the loop variable is passed by name?? In ALGOL 60 you cannot pass a variable by name and assign to it in a way that affects the caller... Actually you CAN! Call by name means the formal parameter is textually replaced. If the callee does `f := something`, and f is a formal parameter called by name whose actual parameter is a variable `idx` (declared in the caller), then the assignment `f := value` inside the callee assigns to the caller's `idx`! Because the name substitution maps f to `idx`.

But ALGOL 60 also has a restriction (4.7.5.2): "A formal parameter which occurs as a left part variable in an assignment statement within the procedure body and which is not called by value can only correspond to an actual parameter which is a variable." So if the callee assigns to f, then f must correspond to a variable actual parameter. And assignment to a formal parameter that is called by name — is it allowed by ALGOL 60? It's the classic "procedure parameter as an out variable" trick. In the report's semantics (text substitution), yes it works: `f := 5` becomes `idx := 5`. Hmm, but MARST may enforce type/specification and might handle it as expected.

Hmm, so here's an idea: make the summation procedure have a formal parameter `k` (the loop variable) that the procedure assigns to in its for statement:

```
real procedure Sum(f, k, lo, hi);
  integer k; real f; integer lo, hi;
  begin real s; s:=0; for k := lo step 1 until hi do s := s + f; Sum := s end Sum;
```
Hmm, but wait, the actual parameter for `k` must be a variable (since we assign to it), and the actual for `f` is an expression referencing that variable. But the two must refer to the same variable at both levels: `f`'s expression references `k`'s variable. So call: `Sum(a[k2,k]*b[k,k2]...)` hmm, we need to name the variable for the inner level, say `j`, and outer `i`:

`Sum( Sum( a[i,j]*b[j,i]???)` — hmm no. Let's write it out:

Level 1 (outer): `Sum(g, i, 1, 3)` where g is the summand expression in terms of `i`, and the loop variable is `i` (a main-block integer).
Level 2 (inner, inside g): `Sum(h, j, 1, 4)` where h is the summand expression in terms of `j` and loop variable `j`.

Then g = the inner call `Sum(a[?, ?]... )`. But g is the summand for the outer sum, and it involves both i and j: `a[i,j]*b[j,i]`. But g itself is the actual parameter for the outer's `f`, and h is the actual for the inner's `f`. The innermost expression is `a[i,j]*b[j,i]` which needs both i and j — available as two distinct main-block variables! 

But careful: with the loop variable passed by name and assigned inside the callee, when the outer call assigns to `i` and the inner call assigns to `j`, both are main-block integers. The innermost expression `a[i,j]*b[j,i]` is evaluated inside the inner call's loop, reading main-block i (fixed by outer loop) and j (inner loop). 

But wait: there's a subtlety with call-by-name ordering: the outer call's loop: `for i := lo step 1 until hi` — assigning to `i` means assigning to the main-block `i`. Then evaluating `f` = `Sum(a[i,j]*b[j,i], j, 1, 4)`, which is a function designator → recursive call to Sum with formal parameters f:=`a[i,j]*b[j,i]`, k:=`j`, lo:=1, hi:=4. Inside, `for k := lo step 1 until hi` assigns to main-block `j`. Then `f` is evaluated: `a[i,j]*b[j,i]` reading current i and j. 

This works! But it requires the summation procedure to have a formal parameter for the loop variable, meaning every call site must pass a variable name for the index. Is that consistent with "the summand is written as an expression in terms of the summation index"? Yes, and we need to also write the index variable. Hmm, but the task says "Write ONE general-purpose summation procedure, and compute every result below only by calling that same procedure. The summation procedure must work for an arbitrary summand: at each call, the summand is written as an expression in terms of the summation index". This is compatible: the summation index is a variable that the caller names.

However, does MARST allow a formal integer parameter that appears as a left part in a `for` clause and in an assignment? The for clause's controlled variable must be a variable; with call-by-name it becomes the caller's variable. Hmm, does MARST accept `for k := ...` where k is a formal parameter? It should, since k is declared integer in the specification part, hence a variable.

But hold on, is this too clever/risky? Let me think about whether MARST would handle it. MARST implements call by name presumably via the ALGOL 60 semantics of text substitution or via C-level pointer/deferred evaluation. If MARST implements call-by-name as a C function pointer/thunk, then `f := value` (assignment to a call-by-name integer parameter) — in C, you can't assign to a thunk. Hmm. But actually, ALGOL 60 semantics for a formal parameter used as a variable requires l-value access. MARST might implement call-by-name by generating the C expression textually (macro-like), in which case assignment works. Or it might use a "reference" mechanism.

Risk assessment: This approach relies on (1) MARST implementing call by name for a real expression parameter as deferred evaluation, (2) allowing assignment to an integer formal parameter, (3) allowing undeclared-free resolution.

Approach B (global loop variable, no index parameter) is much safer for the simple cases but fails for the nested double sum.

Hmm, wait. Let's reconsider the nested double sum with Approach B. Can we do it with a single loop variable?

Sum_{i=1..3} Sum_{j=1..4} a[i,j]*b[j,i] = Sum_{i=1..3} [ (Sum_{j} a[i,j]*b[j,i]) ].

What if the outer call's summand expression is not a plain expression but uses a helper? We only have one summation procedure, but we can use other helper procedures... The task says compute the double sum "with the summation procedure called twice, one call nested inside the other". So the nested structure is required.

With a single global loop variable `k`, we have:
outer: `Sum(f_outer, 1, 3)`, inner: `Sum(f_inner, 1, 4)`. Both loops use `k`. The inner loop sets k = 1..4 and accumulates; after the inner call returns, k = 4. Then the outer loop does k := k + 1 → 5, test fails (until 3) → done. So the outer loop runs only once (i=1 then k becomes 5 > 3 → exit). Actually wait, the step-until test is `(V-C)*sign(B) > 0` → (5-3)*1 > 0 → true → element exhausted. So the outer loop body executes once with k=1. Wrong result.

Unless... we could save/restore? Hmm, in the outer summand expression, we could use a trick: make the outer summand expression capture the outer index in a variable before the inner call... but call-by-name evaluation order: the outer summand f is evaluated as one expression; if f = `expr(k before) * Sum(...)`, we can't evaluate "k before" and keep it.

Hmm, but here's a thought: we could pass the outer index by VALUE to the summation procedure... no, the summation procedure's signature is fixed.

Hmm, what if the summation procedure's loop variable is not a global but the procedure declares TWO loop variables and the for list uses... 

Wait, actually here's another idea for the nested case with a single loop variable name: use the same summation procedure but exploit the fact that the *inner* call's summand can reference the outer loop variable via a different name if the summation procedure declares both `i` and `j` as locals... no, the procedure's loop uses only one.

Hmm, hmm. What if the summation procedure's loop variable is a local variable `i`, and we ALSO declare in the main block a variable named `i`?! Then:
- In the main block, `i` refers to main's `i`.
- Inside the procedure body, `i` refers to the procedure's local `i` (shadowing).
Now the call-by-name actual parameter expressions: they're written in the main block, so they refer to main's `i`. If main's `i` is not modified by the procedure (since the procedure uses its own local `i`), the summand is constant. Unless main's `i` is modified... 

Hmm, what if the procedure ALSO updates the caller's `i`? Like, the procedure's body could have `i := ...` somewhere? That would update the procedure's local `i`, not main's. Unless the procedure uses a non-local variable. Circular.

OK so Approach B (global loop variable) with a single variable is definitely broken for nesting. Let's think about whether we can nest using two different variables in a way that a single-variable loop procedure still works.

What if the two-level loop is done by: outer call sums over the outer index; the outer summand expression contains the inner call; the inner call's summand expression needs both indices. If both indices are the same variable name, we get a[j,j]-type expressions. But what if we choose the variable name cleverly so that the expression still gives the right value? Sum_{i} Sum_{j} a[i,j]*b[j,i] with a[i,j]=i+j, b[j,i]=j-i. If we used one variable: Sum_{k=1}^{3} (stuff) — no, the ranges differ (3 vs 4).

Unless... hmm! What about making the double sum computed as nested calls where the inner call's summand references the outer index via a *different* variable that the outer call set... 

Wait, here's a trick! What if the outer summand expression, before invoking the inner call, sets a global variable to the outer index? Like f_outer = `somefunction(k) * ...`. We could write the outer summand as an expression containing an assignment? ALGOL 60 allows `f := x` as an expression? No, assignment is a statement in ALGOL 60, not an expression. Hmm, but actually the report's syntax: `<assignment statement> ::= <left part list> <arithmetic expression>` — assignment is a statement. So no.

Hmm, but we could use a call-by-name evaluation-order trick: no.

OK so Approach with index-as-parameter (passing the loop variable by name) seems necessary for the nested double sum. Let me double check that this is valid ALGOL 60 and likely to work in MARST.

Actually hold on. Let me reconsider. There's a much more standard way to do a "general summation" in ALGOL 60: pass the summand as a call-by-name expression where the index is the *procedure's* loop variable. This is the classic idiom and appears in the literature. But then nesting is impossible with a single index... unless the callee's loop variable is a local, in which case the caller's expression referencing `i` resolves to the caller's scope. So actually the classic idiom is:

```
real procedure Sum(f, lo, hi); real f; integer lo, hi; ...
```
and calls like `Sum(i*i, 1, 10)` would need `i` to resolve to the callee's local — which standard ALGOL doesn't guarantee (the report says identifiers inserted by name substitution that conflict with body identifiers are renamed! "Possible conflicts between identifiers inserted through this process and other identifiers already present within the procedure body will be avoided by suitable systematic changes of the formal or local identifiers involved."). So the standard approach can't rely on the callee's local name.

Therefore the reliable idiom is: the summation index must be a variable visible in the caller (a global or non-local), and the summand expression references it. Approach B. And for nesting, we need two variables... which requires the loop variable name to vary.

Hmm, so let's reconsider. Is there a legitimate way to nest two calls to the same one-variable summation procedure?

Option: Make the summation procedure's loop variable a *formal parameter* (Approach C). Let's examine whether ALGOL 60 permits assigning to a formal parameter. Section 4.2.3: "Assignment statements serve for assigning the value of an expression to one or several variables or procedure identifiers." Formal parameters are declared via specifications to be of kind integer etc. Section 5.4.5: specifications give kinds and types of formal parameters. Section 4.7.5.2 says a formal parameter which occurs as a left part variable in an assignment statement within the procedure body and which is not called by value can only correspond to an actual parameter which is a variable. This explicitly contemplates formal parameters appearing as left-part variables in assignments inside the body! So yes, assignment to a name-parameter is legitimate ALGOL 60 (and it means the caller's variable gets assigned). 

So Approach C is legitimate per the report: the summation procedure declares an integer formal parameter as its loop variable, and the caller passes a variable for it. The `for k := lo step 1 until hi` clause assigns to k (the caller's variable). 

Then the call sites:
1. `outinteger(1, Sum(i*i, i, 1, 10))` — hmm, but wait: for the simple cases, we need an integer variable `i` in the caller. And in ALGOL 60, actual parameters that are variables for a by-name integer formal — fine.

Hmm, but hold on: does the summation procedure need to accept an integer loop variable while the summand `f` is real? The type of the sum depends: for item 1, sum of i*i is integer 385; but our procedure returns real. Then `Sum(...)` gives a real 385.0; print with outinteger → transfers via entier(E+0.5) → 385. Good.

Now, will MARST accept a formal parameter as the controlled variable of a for clause? The for clause requires `<variable>`. A formal parameter with specification `integer` is a variable. Should be fine.

Hmm, but there's a risk: MARST might implement call-by-name integer parameters as C variables (passed by reference) — then assignment works. Or as text substitution — works. Or it might reject assignment to a formal parameter. I think it'll work.

Hmm, but actually, hold on. Let me reconsider whether there's an even simpler approach for the nested double sum that avoids passing the loop variable by name.

What about making the summation procedure's loop variable a local, and the summand a call-by-name expression that references a *non-local* variable in the caller which the caller declares and which... the procedure updates? The procedure updates its local. Unless the caller's variable is passed... circular again.

Alternatively: What if the summation procedure's loop variable is local `i` and the caller's summand expressions reference... hmm, what if the caller declares the loop variable as a *non-local* accessed by the procedure via a formal parameter? Same as Approach C.

OK here's yet another thought for nesting: two-level nesting where the inner call's summand references the outer index. What if the outer call is `Sum(f, i, 1, 3)` where the loop variable `i` is a caller variable — that's Approach C. Fine, let's go with Approach C.

But wait — there's an issue with Approach C for the simple cases: we need distinct variables for each index? Not necessarily; we can use one global integer variable `i` for all calls, or separate ones. Let's think about item 3: outer uses variable `i`, inner uses variable `j`. Both declared in the main block (or a block). Fine.

Hmm, but hold on: is there an issue with the for-statement's controlled variable being a call-by-name formal parameter in terms of the "value of the controlled variable upon exit"? 4.6.5: "If the exit is due to exhaustion of the for list, the value of the controlled variable is undefined after the exit." Fine, we don't use it after.

Also, hmm: MARST's handling of `for k := lo step 1 until hi do` where k is a formal parameter — should be fine.

Now let me reconsider: maybe simpler and safer to avoid Approach C's weirdness by using a different structure for item 3. Let's see: could we compute the double sum with nested calls where the inner call's summand expression is in terms of a single variable and the outer index enters through... the array bounds?! No. Through the array subscripts? We need both.

Hmm, what about this: since a[i,j] = i+j and b[j,i] = j-i, the double sum = Σ_i Σ_j (i+j)(j-i) = Σ_i Σ_j (j²-i²). Hmm, but the task requires the actual arrays and the actual expression; well, the task says "Fill both arrays first. Then compute the double sum with the summation procedure called twice, one call nested inside the other". So we should use the arrays and nested calls.

Alright. Let me also consider: maybe there's a way to nest using the same loop variable name but making the inner call's range such that the composition works out? Sum_{i=1..3} Sum_{j=1..4} a[i,j]*b[j,i]. If we use one variable k for both levels, we'd compute Σ_{k=1..3} (Σ_{k=1..4} a[k,k]*b[k,k]) = Σ_k a[k,k]*b[k,k] = Σ_{k=1..3} (2k)*(0) = 0. Wrong.

So we need two variables. Approach C it is... 

Hmm, wait. Actually, hold on! Let me reconsider. There's another neat trick: pass the *outer* index by value into the summation procedure? The summation procedure's signature could be `Sum(f, lo, hi)` where the loop variable is a local `i`, and the caller's summand expression references... a caller variable that the caller sets before calling? But the outer loop changes it each iteration.

What if the caller's variable IS the procedure's loop variable via a global: `integer k;` in the main block, and the procedure loops over a *local* variable... no.

Alternatively, what if the summation procedure loops over a global `k` AND the caller can also use a local shadow? No.

OK let's also sanity check Approach C's type/kind rules: formal parameter `k` specified as `integer`, actual parameter is an integer simple variable in the caller. Good.

Now, MARST-specific: "Every formal parameter of a procedure must be specified in the procedure heading's specification part, including parameters called by name." So the heading must specify all: `real procedure Sum(f, k, lo, hi); integer k; real f; integer lo, hi;` Hmm, the specification part syntax: `<specification part> ::= <empty> | <specifier> <identifier list> ; | ...`. So we can write:

```
real procedure Sum(f, k, lo, hi);
  integer k; real f; integer lo, hi;
```
Hmm, but order matters? No, specifications can be in any order and group identifiers by specifier. Let me write:

```
real procedure Sum(f, k, lo, hi);
  real f; integer k, lo, hi;
```
Wait, can we write `integer k, lo, hi`? `<specification part> ::= <specifier> <identifier list> ;` and `<identifier list> ::= <identifier> | <identifier list> , <identifier>`. Yes: `integer k, lo, hi;`. But the report's syntax for procedure heading is:

```
<procedure heading> ::= <procedure identifier> <formal parameter part> ; <value part> <specification part>
```

Note: the heading ends with `;` after the formal parameter part, then value part and specification part. In the report's examples:

```
procedure Absmax (a) Size: (n, m) Result: (y) Subscripts: (i, k);
  comment ...;
array a; integer n, m, i, k; real y;
begin ... end Absmax
```

So specifications follow the heading and are part of the procedure body? Hmm, interesting: in the report, the specifications appear between the heading's `;` and the body. And `<procedure declaration> ::= procedure <procedure heading> <procedure body>`. Since the procedure body is a statement, and specifications aren't statements... The report's syntax is a bit loose here. In practice, MARST handles specifications in the heading. So:

```
real procedure Sum(f, k, lo, hi);
  real f; integer k, lo, hi;
begin real s; s := 0; for k := lo step 1 until hi do s := s + f; Sum := s end Sum
```

Hmm wait, but there's a subtlety: if we write the body as a block `begin ... end`, then the block declares `s` local. Good.

Hmm, another concern: for the by-name parameter `f`, when we write `s := s + f`, the name substitution replaces `f` with the actual parameter expression `(i*i)`. Then identifiers in it resolve... In MARST's C output, `i*i` would be compiled in the caller's context? Or in the callee's context? With Approach C, the actual parameter for `f` is written in the caller and references caller variables (e.g., `i` or `j`), which exist in the caller. So regardless of how MARST resolves, it works! Great — Approach C is robust: the summand expressions only reference caller-scope variables.

Hmm, but hold on: for the nested case, the inner call `Sum(a[i,j]*b[j,i], j, 1, 4)` is itself an actual parameter expression for the outer call's `f`. When the outer call's loop evaluates `f`, it evaluates the inner function designator, which invokes Sum recursively with its own actual parameters. MARST compiles the inner call once (at compile time, in the caller's context, e.g., main block or inside... hmm, the inner call is an actual parameter of the outer call, written in the main block context). The inner call's actual parameters: `a[i,j]*b[j,i]` (an expression), `j` (a variable), `1`, `4`. These are compiled in main's context. Inside the inner Sum, `f` is replaced by `a[i,j]*b[j,i]`, and `k` by `j`. Then the inner Sum's loop assigns to `j` (main's variable) and evaluates `a[i,j]*b[j,i]` reading main's i and j. 

But how does MARST implement this at the C level? If MARST implements by-name by passing... Let's think about the C generation. MARST would generate something like:

```
double Sum(char* f_expr, int* k, int lo, int hi) ...
```
Hmm, that doesn't work for arbitrary expressions. More likely MARST generates a closure-like mechanism. Hmm.

Actually, I bet MARST implements call by name using C's ability to... hmm. Let me think about a plausible implementation: MARST could generate, for each procedure with by-name parameters, a version of the body for each distinct combination? No, too complex.

Alternative plausible implementation: MARST generates by-name parameters as C functions with no arguments returning the value, where the C function body is the expression text, using... but the expression text references ALGOL variables by their C names, which are the C variable names of the declaring block. If ALGOL is block-structured and MARST generates C functions per block scope, then a by-name expression referencing `i` would compile to C code referencing the C variable for the block's `i`, which works only if the expression is evaluated in the same C scope. But with call-by-name, the expression is evaluated inside the callee's C function, where the caller's C variable isn't visible (unless passed as a parameter).

Hmm! So MARST must do something. Possibly:
(a) MARST passes by-name expression parameters as function pointers: for each call with a by-name actual parameter, it generates a separate C function containing the expression text, in the caller's scope, taking no arguments and returning the value. Then the callee calls it. This works if the expression's identifiers resolve in the caller's scope (true in Approach C).
(b) MARST implements by-name via pointers to variables for simple variable actuals, and something else for expressions.

Either way, Approach C works as long as the by-name expression only references caller-scope variables. 

Hmm, but careful: what about the `for k := ...` assignment to a by-name integer formal? If MARST represents by-name integer parameters as a function pointer returning the value (read-only), then assigning to `k` would fail! Hmm. That's a real risk.

Let's think about how MARST handles by-name parameters in general. The MARST manual... I have vague recollection that MARST's manual says something like: "In MARST, the parameters of a procedure are called by name, unless the value part says otherwise... call by name is implemented by ..." Hmm.

Let me think about it from the perspective of the ALGOL 60 → C translation with blocks. MARST generates C code where each ALGOL block becomes a C block or function. For non-local access to a variable in an enclosing block, C would need pointers or globals. A common trick: declare all variables as C globals or use static arrays indexed by scope depth. If ALGOL variables are C globals (with renaming per block level), then a by-name expression referencing `i` compiles to the C global for the main block's `i`, and it works regardless of where it's evaluated. And assignment to a by-name integer formal parameter `k` would need to write to the caller's variable — if by-name is implemented as a C macro/text substitution, assignment works; if implemented as a function pointer, it doesn't.

Hmm, risky. Let's think about whether there's an approach that avoids assigning to a formal parameter.

Alternative for the nested double sum avoiding assignment to a formal: use two different loop variables by... hmm.

What about: the summation procedure's loop variable is local `i`, and the summand expression references a caller variable... no.

Hmm OK, what about a completely different strategy for the double sum: note the required structure is "the summation procedure called twice, one call nested inside the other". What if the nesting is: outer call sums over j (the inner index) for a fixed... no, we need all combinations.

Wait, actually — here's an idea using Approach B (single global loop variable) plus value parameters! 

Σ_{i=1..3} Σ_{j=1..4} a[i,j]*b[j,i]. 

Consider computing: outer call `Sum(g, 1, 3)` where the loop variable is a global `k` (approach B) and g is the summand. The problem is the inner call clobbers `k`. But what if the inner call's summand expression references `k` in a way that... hmm, and the inner call's range is 1..4. 

Idea: The outer summand expression could be: `(expr using k) * Sum(...)`? No — we need the inner sum to depend on the outer k.

Hmm, here's a thought: what if the inner summation uses a *different* global variable as its loop variable? That requires the summation procedure to loop over a variable that can be either. With Approach B the loop variable is fixed (a specific global in the main block). But what if the summation procedure loops over a variable that is passed... Approach C again.

Alternatively!!! What if the summation procedure's loop variable is local, and we pass the *summand* as an expression referencing the procedure's own local? No (can't reference callee locals).

OK here's another thought. What if we use Approach B (global loop variable `k`) for the single-level sums, and for the double sum we use the nested calls where the inner call's loop variable is the SAME global `k`, but we compensate by restructuring the ranges? Like, the double sum over the rectangle could be computed as a "triangular" nested structure? Σ_{i=1..3} Σ_{j=1..4} f(i,j). With a single loop variable we can't have two indices at all. Unless... we use the outer loop variable and derive the inner from something else. No.

So: either Approach C (loop variable as a by-name formal), or find another trick.

Hmm hold on, here's yet another idea! What if the summation procedure takes the summand as a *string*? No, too weird.

What about making the summand a call-by-name expression that references the loop variable by using a *label*? No.

Hmm, what about this: The summation procedure loops over a local variable `i`, but ALSO the procedure has a by-name integer formal parameter used for something. Hmm.

Actually, here's a cleaner variant of Approach C that avoids assigning to a formal parameter in the for clause: Have the summation procedure loop over a local variable `i`, and pass the summand as a by-name real expression `f` whose text references... nope.

Alternatively, the summation procedure could take the loop variable as a by-name formal but NOT assign to it — instead use its own local loop variable and... no, then the caller's variable is irrelevant.

OK, so the question is whether MARST allows assignment to a by-name formal parameter (which is an integer per the specification). Let's reason about MARST more concretely. I want to recall the MARST implementation. Let me think... MARST 2.8. I believe the author is "J. (Hans) ...". Hmm.

Actually! I think I remember: MARST is by "Marc (M.) ..."? Hmm. Let me think about the MARST documentation structure: it has files like "marst.texi"? The implementation notes given in the task mention "MARST implements the 1976 Modified Report". MARST might be part of the "ALGOL 60 Repository"? Hmm, the ALGOL 60 Repository (at Uppsala? or "The ALGOL 60 Repository" by ...). Hmm, I'm not sure.

Let's consider: MARST translates ALGOL 60 to C. To implement call by name, the simplest robust approach for a compiler-writer: generate a C function (or a macro) for each by-name actual parameter expression. For a by-name parameter that is used as a variable (assigned to), the compiler must generate something lvalue-capable. A simple way: MARST could generate for each by-name formal parameter a C macro like `#define f (expr)`? Not at expression level.

Another simple way: MARST could pass by-name parameters as pointers-to-variable plus... For an expression actual parameter, it can't be an lvalue.

Hmm. In the ALGOL 60 report, 4.7.5.2 explicitly contemplates a formal parameter occurring as a left part variable in an assignment, requiring the actual parameter to be a variable. This is the "call by name used as an out/in parameter" idiom, used in old ALGOL for e.g. `procedure P(x); integer x; begin x := 5; ...` — wait, but that's actually rarely done because it's confusing. Actually, hmm, hold on. Actually in real ALGOL 60 implementations, assigning to a formal parameter that is called by name does modify the caller's variable — but many implementations would treat a formal parameter appearing in a left part as requiring call by value or as an error... The report explicitly permits it (with the restriction that the actual must be a variable).

Given the uncertainty, maybe I should design a program that works even if assignment to a formal parameter isn't supported. Let's think about alternatives for the nested double sum once more.

Alternative: Use TWO different global variables for the loop, and write the summation procedure so that it loops over a variable chosen by the caller. Hmm, impossible without assignment.

Alternative: What if the summation procedure loops over a local variable, and the summand is passed by name, and the *caller* provides an expression referencing a caller variable that the procedure updates via... the procedure can only update its own locals or non-locals it can see. AH WAIT. Here's an idea: the procedure can update a non-local variable if it can see one! In ALGOL 60, a procedure body can reference non-local variables (from enclosing blocks). So if the summation procedure's body contains an assignment to a variable that is non-local... but which non-local? The one in the main block. If we declare `integer k;` in the main block and inside Sum we do `k := ...`, that would refer to main's `k` IF Sum's body doesn't declare a local `k`. So:

```
begin
  integer k;
  real procedure Sum(f, lo, hi); real f; integer lo, hi;
    begin real s; s := 0; for k := lo step 1 until hi do s := s + f; Sum := s end Sum;
  ...
```

Here `k` inside Sum refers to main's `k` (non-local). This is Approach B. Now for the double sum, we need a second index `j`. If we declare `integer j;` in main too, then the inner call... loops over main's `k` again. Hmm.

But WAIT: what if we declare a nested block with its own `k`?! Block-structure: 

```
begin
  integer k;             -- main's k
  real procedure Sum(...);  -- declared in main, loops over main's k
  ...
```

Hmm, what if we declare Sum inside an inner block? No, the procedure's non-local references are resolved at its declaration site.

Hmm, here's a thought: what if the summation procedure's loop variable is non-local, referring to a variable `k` in the block where Sum is declared. Now, for the nested call, both calls use the same `k`. Unless... we make the outer loop variable be one thing and the inner loop variable another, by declaring TWO variables in the declaring block and having the procedure loop over... no, the procedure has one loop variable name.

Hmm, unless the procedure loops over a variable that is shadowed! Consider: Sum is declared in block B. Sum's body references `k`, resolving to B's `k`. If the outer call to Sum happens in a scope where B's `k` is accessible → main's (B's) `k` gets set. The inner call also sets B's `k`. Conflict.

Hmm OK. What if we exploit recursion depth: the inner call's loop variable is B's `k`, and after the inner call returns, `k` = 4 (exhausted). Then the outer loop resumes and sets k := 4+1 = 5 → 5 > 3 → exit. So the outer loop runs once. But what if we structure the outer call so that this works out? E.g., if the outer loop's until-bound is large... no, we can't hack the ranges.

What if the outer summand expression saves `k`? Like, the outer summand is an expression that involves the inner call and also references... Hmm: the outer summand f is evaluated once per outer iteration, and it contains the inner Sum call. When the inner call finishes, `k` = 4. Then the outer loop does `k := k + 1`. Hmm, so the outer loop can only run once. Unless the outer loop's test passes... 

What if the outer loop's step is negative? `for k := lo step -1 until hi`? No, that doesn't help.

Hmm, what if we arrange the nesting so that the outer loop's controlled variable is restored? Like, the outer summand expression contains the inner call and after it, we need k restored. What if the inner call's summand expression, when evaluated, restores k? The inner call's summand `f_inner` is evaluated with k = inner values. If `f_inner`'s expression contains something that modifies k... it's an expression, no assignment.

Hmm, unless the inner summand references a procedure that has a side effect. We could define another procedure with side effects, e.g., a real procedure that takes k and returns something while resetting the global k. But the task says compute results only by calling that same summation procedure — additional helper procedures might be acceptable? "Write ONE general-purpose summation procedure" — I'd rather not add helpers that do the summation, but a helper that restores an index isn't a summation. Still, it's hacky and could confuse.

Let's step back and consider: maybe the intended solution is much simpler than I think, and maybe the nested double sum CAN be done with a single index variable name if we use call-by-name with the callee's local loop variable... 

Hmm, hold on! What if the summation procedure's loop variable is local `i`, and the caller passes an expression that references `i`, and MARST resolves identifiers in by-name actual parameters in the CALLEE's scope? Then:
- `Sum(i*i, 1, 10)` → works (i = callee's loop variable).
- Nested: outer `Sum(F, 1, 3)` where F references `i` (callee's loop var of the outer activation). Inner: `Sum(G, 1, 4)` where G references... `i` would resolve to the inner activation's `i`. Same problem: we need two names.

Unless the procedure has TWO locals for the loop... no.

OK so with any single-loop-variable design, the double sum requires two distinct index names. Therefore the index name must be caller-controlled → Approach C (index as a formal parameter) or Approach B with two different globals and... 

WAIT. Approach B with two globals: what if the summation procedure loops over a variable that is non-local AND the caller can shadow it? Hmm, here's a thought: what if the summation procedure's loop variable `k` is non-local to Sum, i.e., it refers to the block where Sum is declared. Now suppose we declare Sum in a block, and call it from two different contexts, one of which has a local shadow... but the resolution of `k` inside Sum is fixed at Sum's declaration (lexical), so all calls use the same `k`. Right — ALGOL 60 is lexically scoped for non-local references (well, it's more subtle: "Identifiers occurring within a block and not being declared to this block will be non-local to it, i.e. will represent the same entity inside the block and in the level immediately outside it").

So no.

Therefore, Approach C (passing the loop variable by name) is the way... IF MARST supports assignment to a by-name formal parameter.

Hmm, hold on. Let me reconsider. What about passing the loop variable by name but NOT assigning to it inside the procedure — instead, the procedure loops over its OWN local variable, and... no.

Alternatively — what about this trick: the summation procedure loops over a formal parameter `k` (by name), but instead of assigning via the for clause, we can use the for clause's controlled variable — that IS an assignment. Hmm.

Hmm, but wait: is there another way to make the caller's variable be updated? What if the summation procedure's loop is over a local, but the *summand expression* passed by name is `a[i,j]*b[j,i]` where `i` and `j` are caller variables — but they don't change! So no.

OK, alternatively: what if the summation procedure is declared with a formal parameter for the index and the caller passes a *value* parameter... no.

Hmm, hmm. Let me reconsider the problem statement once more: "The summation procedure must work for an arbitrary summand: at each call, the summand is written as an expression in terms of the summation index, and the procedure evaluates it for every value of the index from the lower to the upper bound."

"the summation index" — singular, definite article. This suggests a single fixed index name that the summand expressions use! And the nested case... The task says for item 3: "the double sum ... with the summation procedure called twice, one call nested inside the other". If there's a single index name, then the nested call's inner summand would use the same index name... and we'd need two indices for a[i,j]*b[j,i].

Hmm! Unless... the double sum is computed with the inner call summing over one index and the outer over another, and the innermost expression uses the same identifier for both?! That can't give a[i,j]*b[j,i] with i≠j.

Unless... hmm, hold on. What if the summation procedure has the index as a local variable, and the two nested calls use the SAME local name but different ACTIVATIONS provide different storage (recursive C functions)? Then the innermost expression `a[i,j]*b[j,i]` needs `i` and `j` — two identifiers. Only one is the loop variable.

So the intended solution must involve either two variables (Approach C or two globals with two loop variable names) or... 

OH WAIT. Maybe I'm overcomplicating. What if the summation procedure's loop variable is a local `i`, and the caller passes an expression referencing... hmm, what if the caller declares its own `i` and the procedure's loop variable is `i` too, and MARST resolves by-name actual parameter identifiers in the caller's scope? Then the caller's `i` doesn't change → summand constant. Bad.

Hmm, what if the caller's index variable IS passed... 

Let me try yet another angle: maybe the intended solution passes the index to the summation procedure as a *value* parameter for the "current index" and... no, the procedure must vary it.

Hmm, hold on. Actually! Here's a neat possibility I overlooked: the summation procedure can take the summand as a call-by-name expression AND the caller can write the summand expression using the procedure's loop variable IF the loop variable is passed as a by-name formal... which is Approach C.

Alternatively, the caller could pass the summand as a *procedure* (real procedure with one integer argument). But then the caller must write a procedure declaration for each summand. That's not "an expression".

Hmm, hmm, but actually, wait. There IS a classic ALGOL 60 trick to pass an "expression in terms of an index" as a call-by-name expression where the index is the *callee's* loop variable, and it DOES work in real implementations. And for nesting, people use two variables by... hmm.

Let me look at this from yet another angle: maybe the intended solution uses the loop variable as a formal parameter (Approach C), and the task's phrase "an expression in terms of the summation index" is satisfied because the caller writes `Sum(i*i, i, 1, 10)`? Hmm, that has the index written twice (once in the expression, once as the variable). The task says the summand is "written as an expression in terms of the summation index" — consistent.

But hold on, maybe the intended design is:

```
real procedure Sum(f, lo, hi); real f; integer lo, hi; ...
```
with calls `Sum(i*i, i, 1, 10)`?? No, that's 3 parameters.

Hmm, alternatively maybe the intended design uses a *global* loop variable and the nested double sum works because... let me reconsider whether it really breaks. 

Outer: `Sum(F, 1, 3)`, inner: `Sum(G, 1, 4)`. Both loops over global `k`.
Outer loop: k := 1; test (1-3)*1 > 0? No → body: F evaluated → G call: inner loop k:=1..4, accumulates into s_inner, returns 30ish; then k = 4 after exhaustion. Then outer does k := k+1 = 5; test (5-3)*1>0 → yes → exit. So outer executes once with k=1.

Result would be Σ_{j=1..4} a[1,j]*b[j,1] = Σ_j (1+j)(j-1) = Σ_j (j²-1) = 30 - 4 = 26. Not 34. So wrong.

Unless the summation procedure saves and restores the loop variable! Hmm, that's actually a legit implementation: a well-written summation procedure could save the caller's index... but it can't, since it doesn't know which variable.

OK. Decision: Approach C — the summation procedure takes the summation index as a by-name integer formal parameter, and uses it as the controlled variable of the for clause.

But the risk: does MARST allow `for k := ...` where k is a by-name formal parameter, and does the assignment affect the caller?

Hmm, let me think about MARST's call-by-name implementation once more. If MARST generates C code, the natural way to support by-name including assignment is to pass a *pointer* to the actual parameter's storage... For an actual that is a simple variable, MARST can pass its address. For an actual that is an expression (like `i*i`), the by-name formal would need to be an expression evaluated each time — MARST would have to generate a thunk function.

If MARST's by-name mechanism is "pass a pointer for variables, generate a thunk function for expressions", then `k` (an integer by-name formal used as an lvalue) requires the actual to be a variable → we pass `&main_i`. Then `for k := ...` assigns through the pointer. That works!

If MARST instead treats all by-name formals as functions (read-only), then `for k := ...` would be a compile error in the generated C. Hmm.

Alternatively MARST might implement by-name by textual expansion into the generated C code of the procedure body, generating one C function per procedure but expanding by-name actuals as C expression text... that would require the C variable names to match across scopes; ALGOL non-local variables would need pointers anyway. Hmm.

Let me think about what a sensible ALGOL-60-to-C compiler does. Blocks: ALGOL blocks with local variables → C structs or globals with renaming. Non-local references: to reference a variable in an enclosing block from a procedure, you need either static nesting (C doesn't have it) or explicit pointers passed. Many simple ALGOL→C compilers handle non-local references by making all variables in the program globals (flat) if the program is block-structured with distinct names, but ALGOL allows shadowing...

Hmm, MARST supports `own`, arrays, procedures with by-name... Let me consider that MARST generates for each procedure a C function, and for non-local identifiers it uses... Honestly, I recall that MARST's implementation notes (the given document) don't mention non-local restrictions, so presumably full ALGOL 60 non-local access works.

Given the uncertainty, maybe I can design the program to work under BOTH interpretations:
- If by-name assignment to a formal works → Approach C is fine.
- If not → compile error.

Alternatively, design so that the loop variable is a *global* (Approach B), avoiding assignment to a formal entirely, and handle the double sum with two globals... but that requires the procedure to loop over two different variables. 

Hmm hold on, WAIT. New idea for the double sum with a single-loop-variable procedure and globals!

What if we use the fact that the summation procedure loops over a global `k`, and the inner call's summand expression references a DIFFERENT global... no. The loop variable name is fixed inside the procedure.

Hmm, unless!!! The summation procedure's loop variable is a global `k` in the block where Sum is declared. What if we declare Sum inside a block, and the two levels of the double sum use... no, same Sum.

OK here's another idea: What if we make the summand expression include an array reference where the "index" for the outer loop is obtained not from a variable but from... hmm, like using the loop variable to index a table? 

Honestly, let's reconsider: is Approach C's risk real? Let me try to recall MARST's actual behavior by thinking about its documentation. The implementation notes mention "Every formal parameter of a procedure must be specified in the procedure heading's specification part, including parameters called by name." This suggests MARST requires specifications and handles by-name. 

I found it — I think MARST is by "Alexander (A.) ..."? Hmm. OK let me try to recall the MARST source... I have a feeling MARST generates C code where:
- Simple variables become C variables (double for real, int for integer).
- Procedures become C functions.
- By-name parameters become... hmm.

There's another possibility: MARST implements call-by-name by generating C functions with the expression as the body, and for lvalue use of a by-name parameter, it would generate... 

You know what, there's a much safer approach that achieves everything with globals only, if I can find one. Let me think REALLY hard about the double sum with a single-loop-variable summation procedure and no assignment to formals.

Requirement: Σ_{i=1..3} Σ_{j=1..4} a[i,j]*b[j,i] where a is [1:3,1:4] and b is [1:4,1:3].

Idea: The inner summation call has range 1..4 and the outer 1..3. What if we nest them the other way and use a clever identity? Σ_i Σ_j a[i,j] b[j,i]. Hmm, if we could write the innermost expression using only the loop variable `k`, we'd need a[k,k]*b[k,k] — that's the diagonal. Not the same.

But hold on: what if we use the loop variable to index into a *flattened* array with computed indices? Like, the innermost expression needs a[i,j] where i is the outer index (not available as a variable during the inner loop). Unless the outer index is captured somewhere during the inner loop. The only way is a variable that the outer loop updates — but the inner loop clobbers it.

Unless: the outer loop's variable and the inner loop's variable are DIFFERENT, which requires the procedure to loop over two different variables at two recursion levels. Only possible with Approach C (index as parameter) or... 

OHHH WAIT. Here's an idea!!! What if the summation procedure's loop variable is a local variable `i`, and the summand expression is passed by name — and the caller's summand expression references `i`, resolving to the callee's local in ONE case... no. Hmm.

Hmm, what about: what if the summation procedure has TWO loop variables in its for clause, and the "range" parameters control... no, the for list is fixed.

What about: the summation procedure takes the range as two parameters AND the loop variable as a *by-name integer formal that is not assigned but read*... no.

Alternatively: exploit that the summation procedure's local loop variable could be accessed from the caller if the caller passes... no.

OK, so Approach C. Let me now also consider a hybrid to reduce risk: use Approach B for the single-index sums and Approach C for the double sum? No, we must use ONE summation procedure for everything, and it must have a consistent signature.

Alternatively: use Approach C but with the loop variable as a *value* parameter? No — value parameters can't be assigned meaningfully in ALGOL 60 semantics that affects the caller. Actually, hmm: if the loop variable is called by VALUE, then `for k := ...` assigns to the procedure's local copy — the loop still works correctly (lo, hi are also value params), and the summand expression `f` is by name and references the CALLER's variables... which don't change! So the summand would be constant. Bad.

So Approach C requires by-name for the index. And requires that assignment to a by-name formal propagates to the caller. 

Hmm, hold on. Let me reconsider. What if the summation procedure doesn't need the caller's variable to change, but instead the summand expression references the procedure's own local loop variable? That's the other classic idiom: `Sum(i*i, 1, 10)` where `i` resolves to the callee's local `i`. This requires MARST to resolve by-name actual parameter identifiers in the callee's scope. If MARST compiles by-name actuals as thunks in the CALLER's scope, this fails (undeclared `i`). If the caller declares `i` (main block integer i), then `i*i` resolves to main's `i`, which stays 0 or whatever → wrong results.

So the two idioms require different MARST behaviors:
- Approach B (global index in caller, summand references it): requires nothing special beyond by-name deferred evaluation and non-local access. Robust!
- Approach C (index as by-name formal, assigned in the for clause): requires by-name lvalue support.

Hmm, for the double sum, can we do something clever with Approach B? Let's think about Approach B where the loop variable is a main-block variable `k` and the summand references it. 

Σ_{i=1..3} Σ_{j=1..4} a[i,j]*b[j,i].

What if we nest with the SAME variable k but restructure: The outer call's summand expression is `Sum(G, 1, 4) * something`? Hmm. What if the outer summand is an expression that uses the outer index k before the inner call clobbers it — impossible as a single expression... 

UNLESS: we use the expression `E1 + E2` where evaluation order matters? No.

What if we use arrays to store the outer index? Hmm! Here's an idea: what if the outer loop's index is stored in an array element by the inner call? No...

What if we exploit `for` list semantics with the controlled variable being a global, and the inner call's summand references the global — and the outer loop's variable... 

Hmm, what if we use the outer summation's controlled variable and the inner one, both being the same global `k`, but make the inner range depend on the outer index so that the composition still computes the double sum? Like, Σ_{k=1..3} Σ_{m=1..4} a[?,?]. No.

OK let me think about ANOTHER approach entirely: maybe I can define the summation procedure with a *string* parameter and use `inchar`? Way too weird.

What about defining the summation procedure to take the summand as a by-name expression AND provide the index through a call-by-name formal that is used as an rvalue in the summand but as an lvalue in the for clause? That's Approach C.

Decision time. Let me weigh: how likely is MARST to support assignment to a by-name formal parameter?

Let me think about what MARST does with by-name more concretely by considering the ALGOL 60 → C translation. I'll try to recall any MARST documentation... 

I have a vague feeling that MARST is by "Marston Morse"? No. Hmm, "MARST" could stand for "MARST: MARsin ALGOL 60..."? 

Actually! I think I might recall: MARST is written by "B. (Bram) Adams"? Hmm no.

Let me try a different tack: search memory for "MARST ALGOL 60 compiler C". I believe there's a tool called MARST by "Jan Bergstra and ..."? Or "MARST" from the "ALGOL 60 Compiler" by "E. H. Dijkstra"? no.

Hmm, alternatively maybe MARST is by "Peter Y. T. ...". I can't recall.

Let's consider the implementation notes again for clues: "MARST implements the 1976 'Modified Report'... Every formal parameter of a procedure must be specified in the procedure heading's specification part, including parameters called by name." and "The bounds of an own array must be constants." and "Labels must be identifiers". These are pragmatic constraints, suggesting a hand-written compiler with a fixed design. The by-name support is likely implemented in the simplest way that satisfies the Modified Report.

A common approach in such compilers: implement by-name by generating C code where the by-name parameter is referenced as a macro-like expression. Since C lacks macros for expressions with ALGOL semantics, a simpler approach: represent a by-name actual parameter as a "thunk" function pointer: for each actual parameter expression, generate a separate C function `double thunk_n() { return (expr); }` placed in the caller's scope. Then in the callee, `f` is used as `thunk()`. For an lvalue use (`k := e`), the callee would need `k` as an lvalue — a function pointer can't be assigned to. So if the ALGOL program assigns to a by-name formal, MARST must handle it. If MARST doesn't support it, the generated C would fail to compile (assignment to function pointer) or MARST would report an error.

Hmm, but here's the thing: in ALGOL 60, assignment to a formal parameter is legal, so a conforming compiler should handle it somehow. MARST's author, being careful about the Modified Report, might have implemented it via passing pointers. 

Risky. Let me think about whether there's an approach that works in BOTH worlds.

Hybrid idea: Write the summation procedure with the loop variable as a by-name integer formal, but DON'T assign to it in the for clause. Instead... hmm, we need to vary it.

Alternative hybrid: Use a global loop variable for the loop, AND pass it... 

Hmm, what about this: make the summation procedure's loop variable a *global* variable declared in the main block, and for the nested double sum, use TWO summation procedures? Not allowed (ONE procedure).

What about: make the summation procedure's loop variable a global `k`, and for the double sum, do the nesting as: outer call over k=1..3; the outer summand expression references `k`... and the inner call over k=1..4 whose summand references `k`. Since both use the same k, the outer gets clobbered. 

BUT: what if the inner call's summand expression doesn't reference `k` at all, but instead the inner call's range is chosen so that... Hmm, what if the inner summand expression references an ARRAY element that encodes the outer index? Like, the outer loop's index k is used to index a table? Hmm, but the outer index is only available as `k` which gets clobbered by the inner loop.

WAIT!!! Here's an idea: what if the inner call's summand expression contains the inner call... no. What about using the inner call's *range parameters* to carry information? The inner call is `Sum(G, 1, 4)` — fixed range. Hmm, but what if the inner call's range depends on `k`: `Sum(G, f(k), 4)`? That doesn't give the outer index inside.

Hmm, what if the inner summand expression G references `k`? Then during the inner loop, `k` is the inner index. So G can only depend on the inner index. So the inner sum would be Σ_j a[j,j]*b[j,j] (with j = k). Wrong.

What if we could get the outer index via a *different* mechanism, e.g., an `own` variable or a global that we increment in the summand expression? No side effects in expressions.

What if we use the outer loop's controlled variable being a global `k` and the inner loop's controlled variable ALSO `k`, but we exploit that the inner loop's exhaustion leaves `k` at a value determined by the last assignment (k = 4? or the value after the failed test?). Per 4.6.5, the value of the controlled variable upon exit due to exhaustion is *undefined*. Hmm! Interesting — but MARST would leave it at whatever. Undefined means we can't rely on it.

OK. Let me think about the possibility that the intended solution is Approach B with a single global index, and that the double sum in the intended solution uses two index variables with... hmm, wait. Let me re-read item 3:

"the sum over i from 1 to 3 and j from 1 to 4 of a[i,j] * b[j,i], where a is an integer array with bounds [1:3, 1:4] and a[i,j] = i + j, and b is an integer array with bounds [1:4, 1:3] and b[j,i] = j - i. Fill both arrays first. Then compute the double sum with the summation procedure called twice, one call nested inside the other"

So we need `Sum(Sum(...), ...)`. If the summation procedure has one index variable per activation and the index is caller-provided (Approach C), then:

`Sum(a[i,j]*b[j,i], j, 1, 4)` nested inside `Sum(..., i, 1, 3)`.

Wait, careful: the outer call's summand is the inner function designator `Sum(a[i,j]*b[j,i], j, 1, 4)`. Hmm, but as an actual parameter for the outer's `f`, this expression is evaluated in the outer's loop each time. It's a call by name: the outer's `f` is replaced by `Sum(a[i,j]*b[j,i], j, 1, 4)` (parenthesized). Then inside the outer Sum, `s := s + f` evaluates that inner call. 

But there's a subtlety: the inner call's actual parameters are `a[i,j]*b[j,i]`, `j`, `1`, `4`. When is `a[i,j]*b[j,i]` evaluated? It's an expression actual parameter for the inner call's by-name `f`, so it's evaluated inside the inner Sum's loop. And `j` is an integer variable actual for the inner's by-name `k` (the loop variable) → the inner loop assigns to main's `j`. 

This all works IF:
(1) MARST supports by-name deferred evaluation for the summand expression, referencing caller variables (works regardless of scoping choice).
(2) MARST supports assignment to a by-name integer formal parameter (propagating to the caller's variable).
(3) MARST supports passing a simple variable as an actual for a by-name integer parameter, with the assignment visible to the caller.

Requirement (2)/(3) is the risk.

Hmm, hmm. Let me think about (3) differently: is there any way to get the loop to vary the caller's variable without assigning to a formal parameter? What if the summation procedure's loop uses a *global* variable, and we make the CALLER's index variable BE that global — for all calls. Then nesting fails.

What if... hmm, hold on! What about using the fact that a formal parameter's name can be shadowed within the procedure body? Like:

```
real procedure Sum(f, k, lo, hi); real f; integer k, lo, hi;
  begin ... for k := lo step 1 until hi do ... end Sum
```

If MARST implements by-name for `k` as a pointer to the caller's variable, then `for k := ...` writes through the pointer. 

Alternatively, here's a thought: what if I avoid assigning to the formal by using a LOCAL loop variable but passing the caller's index variable... no.

Hmm, OK, alternative safe approach for the double sum: Use the summation procedure twice nested where the INNER call's summand is written in terms of the summation index, and the OUTER index is made available through a *value* parameter of the inner... 

Hmm hold on, here's an idea!!! What if the summation procedure's signature is:

```
real procedure Sum(f, lo, hi); real f; integer lo, hi;
```
with by-name `f`, and the loop variable is a local `i`. Then for the double sum we need two indices. BUT what if we pass the summand to the inner call as an expression in terms of the inner index, and use the OUTER index through a call-by-value parameter of... 

OK, radical alternative: what if the summation procedure takes the summand as a by-name expression AND a loop variable that is by-name, and I ALSO declare a local variable in the main block for each index. Approach C. Let's just also consider: maybe I can implement the double sum in a way that uses only ONE index variable but still involves two nested calls and gives 34. 

Σ_{i=1..3} Σ_{j=1..4} (i+j)(j-i). Hmm, what if the inner call sums over j=1..4 giving values for each i, and the outer call sums those over i? The inner call's summand must involve i. If i isn't available as a variable... 

What if the inner call's summand expression references a variable that is set to the outer index by the outer call? Hmm, the outer call's loop variable IS the variable (Approach C) — the caller declares `integer i` and passes it. The inner call's loop variable is `integer j`. Both are main-block variables. The innermost expression reads both. This works. So Approach C.

Alright, let me also think: maybe there's an approach where the summation procedure has the loop variable as a local, but the CALLER passes the index expression as an expression in terms of a variable that the procedure sets through a *procedure-valued* mechanism... no.

Let me now think about the risk differently: can I write the program so that it doesn't assign to a formal parameter, yet still computes the double sum with nested calls? 

IDEA!!! What if the summation procedure's loop variable is a local `i` (or a global `k`), and the inner call's summand expression references the caller's variable that is NOT the loop variable but... 

Hmm, what if we use the ARRAY BOUNDS trick? Array bound expressions are evaluated at each entry into the block. Not helpful.

IDEA 2: What if the double sum uses the summation procedure for the outer sum over i, and the inner sum over j, where the inner summand expression uses a variable `j` that is... declared as a main-block integer and updated by the inner call. That's Approach C again.

IDEA 3: What if the inner call's loop variable is a main-block variable `j` (Approach C style) and the outer call's loop variable is ANOTHER main-block variable `i`, and we make BOTH of them by-name formals. Same thing.

OK so Approach C. Now, let me hedge: is there a way to write the for clause such that we don't assign to a formal? 

What if the summation procedure's loop variable is a formal parameter `k` and we assign to it via an ASSIGNMENT STATEMENT rather than the for clause? E.g.:

```
real procedure Sum(f, k, lo, hi); real f; integer k, lo, hi;
  begin real s; integer i; s := 0; i := lo;
    L: if (i-hi)*1 > 0 then goto done;
       k := i; s := s + f; i := i+1; goto L;
    done: Sum := s
  end Sum
```
Here `k := i` is an assignment to a by-name formal. Same risk.

Hmm, so no way around it if we want the caller's variable to change.

Alternatively: use a global loop variable `k` for the loop (Approach B, no formal assignment), and for the double sum use two DIFFERENT summation... no.

Hmm, hold on, hold on. What about this: use Approach B (global loop variable) but make the loop variable's identity switchable by declaring it as an `own` variable? No.

What about: the summation procedure loops over a global variable `k`, and for the double sum we use the nesting but with the observation that ALGOL allows the caller to declare a local variable with the SAME NAME as... no, the resolution inside Sum is lexical.

Hmm, unless: MARST might resolve non-local identifiers DYNAMICALLY? In some ALGOL 60 implementations, non-local identifier resolution is static, per the report. The report says lexical (4.1.3). So no.

OK, so let's estimate the risk of Approach C. Alternatively, I could hedge by writing the double sum in a way that works even if by-name assignment doesn't propagate... Let's think: if assignment to a by-name formal doesn't propagate to the caller (i.e., MARST gives the procedure a local copy), then:
- The inner call's loop over `k` (by-name formal) works fine locally (lo, hi are 1, 4; the loop runs 1..4 accumulating `f` = `a[i,j]*b[j,i]` where the caller's `j` never changes → constant summand → inner sum = 4 * a[i, j0]*b[j0, i] for some fixed j0. Wrong result but no crash.

So if Approach C's by-name assignment fails silently, we get wrong output (no error). If I use Approach B for everything and the double sum is wrong, same problem. Either way, I must pick.

Let me think about which is more likely to work in MARST.

Hmm, let me think about how MARST handles by-name and the "value part". The implementation notes say every formal parameter must be specified in the heading's specification part, including by-name ones. That's about specifications, not about lvalue-ness.

I wonder — maybe MARST implements by-name by generating C code where the by-name parameter is accessed via a C function pointer, and for assignment... Let me think about whether MARST even allows assignment to a formal parameter. In the Modified Report (1976), is assignment to a formal parameter allowed? The Modified Report has some restrictions. Hmm.

Actually, let me reconsider the whole approach. Maybe there's a fundamentally different and safer way to satisfy "the summation procedure called twice, one call nested inside the other" while using a single index name!

What if the two nested calls are: outer over i, inner over j, but the innermost expression uses `i` (the single global index) for one subscript and a CONSTANT or expression for the other? We need a[i,j]*b[j,i] with i from outer and j from inner. Hmm.

What if the arrays are declared so that a[i,j] = i+j... we must fill a and b as specified. The expression must be a[i,j]*b[j,i].

Hmm, what if the single index variable is `k`, and we write the double sum as:

Outer: `Sum( Sum(a[k, k]*b[k, k]...)` — no.

OK so with a single index we simply cannot express the double sum. The task explicitly asks for the double sum with a[i,j] where i ranges 1..3 and j ranges 1..4. So two indices are needed. The task author must have a working solution. How would they do it?

Possibility 1: Approach C (index as a by-name formal parameter). Call: `Sum(i*i, i, 1, 10)`. Hmm, but that's an odd signature for a "general-purpose summation procedure": Sum(summand, index, lo, hi).

Hmm wait, but actually — maybe there's a neater version: `Sum(summand_expression_in_index, lo, hi)` where the index is a global. Then for the double sum, we need two globals as indices... 

OH!!! WAIT. I think I've got it! What if the summation procedure's loop variable is a global `k`... and the CALLER can't change which global is used, BUT what if we make the double sum's inner loop use the SAME global `k` and the outer loop use... hmm no.

Hmm, unless the summation procedure is designed to loop over a variable that is *passed as an array element*? Nope.

Possibility 2: The task author intends Approach B for items 1,2,4 and for item 3 uses two different index variables with... hmm.

Possibility 3: Maybe the task author intends the summation procedure to have the signature Sum(f, lo, hi) with the index being a *local* variable of the procedure whose name they chose, and the summand expressions written in terms of that name — e.g., `Sum(i*i, 1, 10)` where `i` is the procedure's loop variable, relying on MARST resolving `i` in the callee's scope. And for the double sum... they'd need two names. Unless the double sum is:

`Sum(Sum(a[i,j]*b[j,i]...` — no.

Hmm, hmm. What if in the double sum, the author uses `i` for the outer and `j` for the inner, and the summation procedure declares BOTH `i` and `j` as locals, with the loop variable being... hmm! What if the procedure declares two locals and uses `j` as the loop variable? Then:
- `Sum(i*i, 1, 10)`: here `i` is not the loop variable; `i` would be unresolved in the caller → error.

What if the procedure declares locals `i` and `j`, and the loop variable is `i`, and the summand can reference `j` too, where `j` is... garbage.

Hmm, what if the procedure's body is:
```
begin integer i, j; ... for i := lo step 1 until hi do ... 
```
and the caller passes a summand referencing `i`. For the double sum, the caller passes an inner call whose summand references both `i` and `j`... but at the inner level, `i` is the inner loop variable and `j` is the inner Sum's local j (garbage). Unless the inner Sum sets `j` too... 

Hmm! What if the summation procedure ALSO has a second loop variable that it assigns? Like:

```
real procedure Sum(f, lo, hi); real f; integer lo, hi;
  begin integer i, j; real s;
    ...
```
Nope, `j` would be 0 or garbage.

OK so let's consider: is the task perhaps satisfiable with a summation procedure whose loop variable is a caller-provided variable, i.e., signature Sum(summand, index, lo, hi)? The task says "the summand is written as an expression in terms of the summation index". If the index variable must also be passed, the author would probably have mentioned it. Hmm, but the author wrote the task from their working solution. Let me re-read the task statement once more:

"Write ONE general-purpose summation procedure, and compute every result below only by calling that same procedure. The summation procedure must work for an arbitrary summand: at each call, the summand is written as an expression in terms of the summation index, and the procedure evaluates it for every value of the index from the lower to the upper bound."

"the summation index" — hmm, definite article, suggesting a single fixed index identifier shared by all calls. If the index were a parameter, the author might say "the index variable is passed as an argument". 

If there's a single index identifier used by all summand expressions, then that identifier must resolve to the procedure's loop variable (Approach A) — meaning MARST resolves by-name actual parameters in the callee's scope! And then the double sum needs two indices... which is impossible with one loop variable name.

Unless!!! Oh! Maybe the double sum in the author's solution uses the same index identifier `i` for BOTH levels, and the arrays are indexed such that the result is still... let's see: if both loops use the same variable, the inner loop clobbers. Unless the loops are nested in the other order... no.

Hmm, wait. Unless the author's summation procedure loops over a global index and the double sum is:

```
Sum(Sum(a[i,j]*b[j,i], j, 1, 4), i, 1, 3)
```
Hmm, that's Approach C with the index as a parameter. Actually hmm, hold on: what if the author's approach is:

`Sum(summand, lo, hi)` with the loop variable being a GLOBAL variable in the main block, and the summand referencing it. Then for the double sum, they'd need... 

Ugh. Let me try to think about whether a nested double sum with a single global index could give 34 by a different nesting:

Sum_{i=1..3} Sum_{j=1..4} a[i,j]*b[j,i] where a[i,j]=i+j, b[j,i]=j-i.

= Σ_i Σ_j (j²-i²) = Σ_i (30 - 4i²) = 90 - 56 = 34.

With a single loop variable and nested calls where the inner clobbers the outer: outer runs once with i=1 → gives Σ_j (j²-1) = 26. Not 34.

What if the author's solution instead has the inner call's summand reference the outer index via a variable that is NOT the loop variable but is set by... 

Hmm, hmm. WAIT A MOMENT. What about using `own` or a global array to remember the outer index? The outer loop's index is available as the global `k`. During the inner loop, `k` changes. But what if the outer summand expression is written so that the outer index value is captured in an ARRAY element before the inner call? As an expression: no assignment possible... BUT: array bound expressions are evaluated at each block entry — not helpful.

What about the trick: `a[i,j]*b[j,i]` where `i` is the loop variable and `j` is derived from `i`?? Like if j = f(i)... no.

OK. Let me now consider the possibility that the author's solution uses TWO variables for the two indices in the double sum, declared in the main block, and the summation procedure takes the index as a by-name integer parameter. That's Approach C, signature `Sum(summand, index, lo, hi)`. Hmm, but then for the single-index sums, the calls would be `Sum(i*i, i, 1, 10)`, `Sum(1/k, k, 1, 100)`, etc. That's fine and consistent.

Alternatively the author's solution might use a global index `i` for everything and for the double sum use... two nested loops with the same variable but... no.

I'm now fairly convinced that a working solution requires the index to be caller-provided OR the callee's loop variable name to be referenced by the caller's expressions.

Hmm, wait. Actually, let me reconsider Approach A once more (caller's expressions reference the callee's local loop variable). If MARST resolves by-name actual parameter expressions in the CALLER's scope (which is the natural thing for a compiler: the expression appears in the caller's source), then the caller must declare the index variable, and it would be the CALLER's variable, not the callee's. Then `Sum(i*i, 1, 10)` with main declaring `integer i` → `i` is main's variable, unchanging → sum = 10*i². Wrong. Unless the procedure modifies main's `i`... which it can't (non-local access from the procedure body to main's variable would work if the procedure body referenced it, but the procedure body doesn't reference `i`; it uses its own local loop variable named something else).

Hmm, unless the procedure's loop variable IS the caller's variable via non-local access! That's Approach B.

So really: Approach B (single global loop variable) is the only approach where all summand expressions use ONE index identifier and nothing needs assignment to a formal. And it fails for the double sum.

Hmm, so what if the author's solution for the double sum uses two identifiers, one being the global loop variable and the other being... 

OH!!!! WAIT!!! I think I've got it!!! What if the summation procedure's loop variable is a global `i` (Approach B), and for the double sum, the author uses the SAME global `i` for both levels, but the arrays are indexed as `a[i,j]` where... no. Hmm.

Hmm, but what if the author's summation procedure loops over TWO variables? Like:

```
real procedure Sum(f, lo, hi);
  ...
  for i := lo step 1 until hi do ...
```

What if the for clause's controlled variable is `i` where `i` is a global, and the double sum is computed as:

Outer: Sum(g, 1, 3) — sets global `i` = 1..3.
Inner: Sum(h, 1, 4) — sets global `i` = 1..4, clobbering.

The innermost expression h must be a[i,j]*b[j,i]. If we write h = a[i,i]*b[i,i]... wrong.

BUT WHAT IF the arrays are declared with the same name? Like, hmm.

OK, alternatively: maybe the author's solution uses the fact that after the inner call exhausts, the value of the loop variable is undefined per the report, but in MARST it'd be 4... Hmm, could the author write the double sum in a way that only needs the inner index and the outer index is recovered somehow? No.

Let me try assuming the author's solution is Approach C and think about whether MARST would accept it. Actually, you know what? There's a way to make Approach C robust even if by-name assignment doesn't propagate: hmm, no.

Alternatively, is there a way to get two independent indices with Approach B by using a nested BLOCK with a shadowing declaration? Consider:

```
begin
  integer k;                      -- main's k
  real procedure Sum(f, lo, hi);  -- declared here, references main's k
    begin real s; s:=0; for k := lo step 1 until hi do s := s + f; Sum := s end Sum;
```

Hmm, what if Sum is declared in an inner block that declares its own `k`, and there's ANOTHER Sum... no, one procedure.

Hmm, what about this: what if the summation procedure's loop variable is a global `k`, and we declare `k` TWICE in nested scopes such that... no, the resolution is fixed.

OK OK OK. Let me try yet another idea: what if the summation procedure takes the summand as a by-name expression, and the index is provided by the caller as a by-name INTEGER formal used as an lvalue — Approach C. And I should just check: does the Modified Report / MARST allow assignment to a formal parameter? 

The Modified Report on ALGOL 60 (1976) — I recall it discusses "the value part" and restrictions. I don't recall a restriction against assignment to formals. The Revised Report explicitly contemplates it (4.7.5.2). So a conforming implementation should support it. If MARST implements by-name for integer formals by passing a pointer (which it must do for lvalue support), then assignment works. If MARST implements by-name by deferred expression evaluation via thunks, assignment to a thunk would be an error.

Hmm, here's a thought: MARST might implement by-name parameters as pointers to the actual variable when the actual is a variable, and as thunks when it's an expression? That seems complicated. More likely: MARST implements by-name uniformly. How?

A clever uniform implementation: For each by-name formal parameter used in the callee, generate a C "getter" function. For assignment, though... 

Alternative uniform implementation: MARST could implement by-name for expressions by generating a C function per (procedure, formal-parameter) pair that evaluates the expression — but the expression depends on the actual parameter, which varies per call site. Unless MARST generates a specialized copy of the procedure body per distinct set of by-name actuals (like a "closure conversion"). That's possible but complex.

Hmm, let me think about it from the "what's easiest" standpoint: The easiest way to implement ALGOL 60 call by name in a C-generating compiler is to generate, for each call-by-name actual parameter, a C function with a generated name, e.g.:

```
double byname_3() { return (i*i); }
```
and then in the callee, replace `f` with `byname_3()`. For by-name parameters used as variables (lvalue), you'd need to generate something else. If the compiler is naive, assignment to a formal would produce broken C.

But maybe MARST handles by-name differently: maybe MARST passes by-name parameters as C pointers and requires the actual to be a variable? No — call by name is essential to ALGOL 60 and expressions like `Sum(1/k, ...)` are needed.

Hmm hmm. OK, let me consider a completely different strategy that satisfies everything with maximum robustness:

Strategy: Make the summation procedure's signature `Sum(f, lo, hi)` where `f` is a by-name real expression and the loop variable is a GLOBAL variable declared in the main block (Approach B). All summand expressions reference this global. For the double sum, we need two indices → we need two globals → we need the procedure to loop over two different globals. 

Hmm, unless...!!! WAIT. What if the summation procedure's loop variable is a global `k` declared in the main block, AND we ALSO exploit that the CALLER can pass a *different* variable for the loop if the procedure's loop variable is declared as... 

AAAH. Here's an idea!!! What if the summation procedure declares its loop variable as a formal parameter of kind `integer` (Approach C) — but instead of relying on the assignment propagating to the caller, we make the summand expression reference a variable that the procedure updates via a *global*. I.e., combine: the procedure loops over its formal `k`... no, we need the caller's variable to change for the double sum.

Hmm, ok, what about: the procedure loops over a global `k` (Approach B) — always the same global. For the double sum, use... 

Hmm, hold on! What if we could make the double sum work with a single loop variable by using TWO different summation procedures for the two levels? Not allowed ("ONE general-purpose summation procedure" — and "compute every result below only by calling that same procedure"). 

Hmm, but hold on: what if the double sum uses the same procedure but with the inner call's summand referencing the outer index via an ARRAY that we fill... We can't fill arrays from expressions.

Hmm, what if the outer loop's index is available inside the inner call because the inner call is nested INSIDE the outer's summand expression and the outer index is... 

WAIT!!! IDEA: what if the outer index is captured in an `own` variable or a global by using the SUMMATION PROCEDURE ITSELF? Like, the outer call sets global `k` to 1..3. The inner call sets `k` to 1..4. What if the innermost expression uses `k` for the inner index, and uses something else for the outer index... like a global `m` that we set... no way to set it per outer iteration.

Hmm, unless: the outer summand expression is `Sum(h, ...) * something` where `something` involves the outer index — but the outer index is only available as `k` before the inner call. In C, evaluation order within an expression is unspecified-ish, and in ALGOL it's unspecified anyway. Even if we could rely on `k` being read before the inner call... no, we need it during the inner loop.

OK, decision: Approach C (index as a by-name integer formal parameter). But let me hedge by ALSO making it work if MARST treats by-name formals as read-only? Impossible.

Hmm, hold on. Let me reconsider. Maybe there's a smarter formulation of the double sum that needs only ONE index and still uses two nested calls, giving 34.

Σ_{i=1..3} Σ_{j=1..4} a[i,j] * b[j,i].

What if the inner call sums over j and its summand is `a[i,j]*b[j,i]`, and we express the outer index i as a function of the inner index?? Like, if we nest as: outer over j, inner over i? Same issue.

What if the double sum is computed as: outer call over i ∈ [1,3] with summand = inner call over j ∈ [1,4] with summand = a[i,j]*b[j,i]. If the index identifier is the same (say `i`), the innermost expression is a[i,i]*b[i,i] where i is the innermost index — WRONG (we'd need the outer i).

Hmm, unless the arrays are set up so that a[i,i]*b[i,i] summed appropriately gives 34? No, the task dictates a[i,j]=i+j, b[j,i]=j-i and the double sum is over the rectangle.

Alright, so what if the author's solution for item 3 uses TWO index variables and the summation procedure takes the index as a parameter? Let's also consider: maybe the author's summation procedure signature is `Sum(summand, index, lo, hi)` and MARST handles it. OR maybe the author's signature is `Sum(summand, lo, hi)` with a global index, and for item 3 they used two different global index variables... which can't work with one loop variable.

Hmm, hmm. Unless!!! Oh! Here's a thought: what if the summation procedure's loop variable is declared as `own`? No relevance.

What if the summation procedure's loop variable is a global, and the caller can SHADOW it... in ALGOL 60, could the caller declare a local variable that shadows a global seen by the procedure? No — the procedure's non-local reference is resolved lexically at the procedure's declaration level.

Hmm, WAIT. Actually, hmm, is that definitely true in ALGOL 60? Section 4.1.3: "Identifiers (except those representing labels) occurring within a block and not being declared to this block will be non-local to it, i.e. will represent the same entity inside the block and in the level immediately outside it." So yes, lexical/static scoping. MARST follows this presumably (it's a straight-forward C generation with static scoping).

OK so Approach C. Let me now write the program with Approach C, and think carefully about making it as robust as possible.

Actually hold on, wait. Let me reconsider Approach C's parameter count and whether we even need the index as a parameter for the simple cases. We could have a signature `Sum(f, k, lo, hi)`. For items 1, 2, 4, we pass the same global index variable, e.g., `i`. For item 3, outer passes `i`, inner passes `j`. Both declared in the main block.

Program sketch:

```
real procedure Sum(f, k, lo, hi);
  real f; integer k, lo, hi;
  begin real s; s := 0; for k := lo step 1 until hi do s := s + f; Sum := s end Sum;

begin
  integer i, j;
  array a[1:3, 1:4], b[1:4, 1:3];
  real r1, r2, r3, r4;
  ...
end
```

Hmm, but wait: the main program must be a block or compound statement. Also, declarations: the outermost block. Let's structure:

```
begin
  integer i, j;
  array a[1:3, 1:4], b[1:4, 1:3];
  real procedure Sum(...);  -- can a procedure declaration be in the main block? Yes.
  
  -- item 1
  outinteger(1, Sum(i*i, i, 1, 10)); outstring(1, "\n");
  ...
end
```

Hmm, but there's an issue: for item 1, the summand is `i*i` — with i integer, `i*i` is integer type; then `s := s + f` where s is real and f is integer → f is converted to real. Fine.

Item 2: `1/k` — integer division? No: `/` always yields real per 3.3.4.2 ("The operator / is defined for all four combinations of types real and integer and will yield results of real type in any case"). Good, so 1/k is real. But careful: `1/k` where k=1..100 gives real sum. Good.

Item 4: `1/(n*(n+1))` — integer n, `n*(n+1)` integer, `1/(...)` real. Good. But we need a variable for the index; use `i`.

Hmm, but wait: for item 2, `Sum(1/k, k, 1, 100)` — the summand expression is `1/k` which references `k`, the caller's variable... but hold on! In Approach C, the summand expression is by-name, and the loop variable `k` (formal) is assigned by the for clause. The actual parameter for the formal `k` is the caller's variable, say `i` (main block). So the summand expression must reference the CALLER's variable name, which is whatever we pass as the index argument. So if we write `Sum(1/i, i, 1, 100)`, then the formal `k` maps to main's `i`, and the summand `1/i` references main's `i`. Consistent. 

So the calls would be:
1. `Sum(i*i, i, 1, 10)` → hmm, wait, but the summand `i*i` and the index argument `i` both refer to main's `i`. Fine.
2. `Sum(1/i, i, 1, 100)` — hmm, but careful: `1/i` where i is integer: `/` yields real. Good.
3. Outer: `Sum(<inner call>, i, 1, 3)` where the inner call is `Sum(a[i,j]*b[j,i], j, 1, 4)`. Here the inner call's summand references main's `i` (outer index) and main's `j` (inner index). And the inner call's index argument is main's `j`, which the inner loop modifies. The outer call's index argument is main's `i`, which the outer loop modifies. 

But WAIT: there's a subtlety! The inner call `Sum(a[i,j]*b[j,i], j, 1, 4)` is an actual parameter expression of the outer call. How does MARST evaluate it? The inner function designator is evaluated when the outer's summand `f` is evaluated. At that moment, the inner call's by-name parameters are set up: f_inner := `a[i,j]*b[j,i]`, k_inner := main's `j`, lo:=1, hi:=4. The inner loop assigns to main's `j` and evaluates `a[i,j]*b[j,i]` each time. 

But here's the thing: main's `i` must retain its outer value during the inner loop. It does, since only the outer loop modifies `i`. 

Then the inner call returns and the outer loop does `i := i+1`. 

So the double sum = Σ_{i=1..3} Σ_{j=1..4} a[i,j]*b[j,i] = 34. 

Now, does the nested call work if MARST's by-name for `k_inner` is implemented as a pointer to main's `i`? Yes.

Now: what if MARST implements by-name by deferred evaluation via thunks, and the formal `k` is used as an lvalue in `for k := ...`? Then the generated C would be `for (k = ...)`, where k is a function pointer — error. Hmm.

To hedge against that, maybe I should avoid using the formal `k` as the for-clause controlled variable, and instead use... hmm, no alternative.

Hmm hmm. Let me think about whether MARST would support assignment to a formal parameter. Let me think about what MARST does for `value` parameters vs by-name. In the generated C, MARST would generate a C function for each ALGOL procedure. For a by-name parameter, the natural C translation is... 

Hmm, thinking about it more: a C-generating ALGOL compiler could implement by-name elegantly using C's "computed" approach: represent each by-name parameter as a C function pointer with no arguments, and generate a separate C function per by-name actual expression. For an lvalue by-name parameter, the assignment `k := e` would need to write through. If MARST's author thought about ALGOL 60's requirement 4.7.5.2 (formal parameter as left part must correspond to a variable actual), they might have implemented by-name as pointers to variables whenever possible... but an expression actual can't be an lvalue, so assignment to such a formal would be an error anyway. So MARST might implement by-name as pointers-to-variable for variable actuals and thunks for expression actuals. In that case, Approach C works (since we pass variables as index actuals)!

Alternatively MARST might implement by-name uniformly as thunks and then reject assignment to a formal. 

Risk remains. Let me look for any way to double-check MARST's behavior... 

Hmm, what if I search my memory for MARST's README: "MARST 2.8 is a compiler for ALGOL 60, written in ..." Hmm. I have a faint feeling that MARST is by "Marcel (M.) J. van ...". Hmm.

OK, alternative hedging strategy: can I write the double sum in a way that requires only ONE index variable, while still calling the summation procedure twice nested? What if the two nested calls are over the SAME variable but I structure the computation so that the result is still 34? 

Σ_{i=1..3} Σ_{j=1..4} (i+j)(j-i). Hmm, if both levels use the same variable `k`, the outer loop runs once (k=1) and the inner runs k=1..4 → Σ_{j}(a[1,j]*b[j,1]) = Σ_j (1+j)(j-1) = Σ_j (j²-1) = 30-4 = 26. Not 34.

What if the outer range is 1..3 and inner 1..4 but I use the variable differently: e.g., the inner call's summand is `a[i, ...]`. Hmm.

So no.

Alternatively: maybe I can make the double sum work with a single index variable by having the inner call's summand be an expression in `k` that somehow encodes both i and j? Like, using the inner index k for j and encoding i via... the outer index can't be captured.

Hmm, unless the outer index is captured in a VALUE parameter of the inner call! Wait, what if the summation procedure's signature is `Sum(f, k, lo, hi)` and we pass the outer index... no.

Hmm, what about: what if the double sum is computed as
Outer: Sum over i of [ inner Sum over j of ... ]
and the inner summand expression references the outer index via a variable that the OUTER loop sets... which is main's `i`... which the outer loop sets... and the inner loop sets main's `j`. That's Approach C. Yeah.

OK, I'll go with Approach C but let me think about how to minimize risk. 

Alternative idea to reduce risk: what if the summation procedure's loop variable is a formal parameter of kind integer, but I ALSO declare in the main block a variable with the same name? Doesn't help.

What if instead of `for k := lo step 1 until hi`, I write the loop with an explicit integer local and assign to the formal k inside the body? Still assignment to a formal.

OK here's another thought — what if I don't assign to the formal, but instead use the formal as the summand's index by having the CALLER's expression reference the callee's... no.

Alright, let me think about the risk from a completely different angle: maybe I'm wrong that assignment to a by-name formal is needed. Let me reconsider Approach B for ALL FOUR items, and for item 3, use nested calls where the inner call's summand references the same global index but the ARRAYS make it work?! 

The task says: "the sum over i from 1 to 3 and j from 1 to 4 of a[i,j] * b[j,i]". If the author's solution wrote this with a single index variable name (say `i`) for both, they'd get the wrong mathematical value (26), and the author presumably checked the output... but did they? The task says "compute every result below" — the author expects specific outputs. If the author's solution produced 26 for item 3 due to the clobbering, they might have accepted it as "the" answer? Unlikely; they'd notice something's off... or maybe not.

Hmm, this is getting deep. Let me consider the possibility that the task intends the summation procedure to take the index as an explicit argument, making everything clean and correct. In that case the signature is Sum(summand, index, lo, hi)? Or maybe Sum(summand, lo, hi) with the index as a global?

Hmm, hold on, hold on! What about a THIRD design: the summation procedure takes the summand as a by-name expression and the index is provided via... a *procedure* parameter? Like `Sum(f, lo, hi)` where f is a real expression by name, and the index is a global... 

Or: what about making the summation procedure take TWO summand-related things? 

Hmm, let me think about the cleanest robust design that works in ANY conforming implementation:

Design D: The summation procedure takes the summation index as a by-name integer formal parameter, plus lo, hi, and the summand as a by-name real expression. Calls pass caller variables as the index. This requires:
- by-name expression evaluation (deferred): standard, must work.
- by-name integer formal used as lvalue in a for clause: requires assignment to a formal.

Design E: The summation procedure takes the summand as a by-name real expression and uses a global index variable (declared in the main block). Requires only deferred evaluation + non-local access. All summand expressions reference the global index. Item 3's double sum is impossible correctly.

Design F: Two-level loops via a summation procedure that takes the summand as a by-name expression and uses TWO loop variables, where the second loop variable is... hmm! What if the summation procedure has a for clause with ONE controlled variable, but the caller's summand can reference TWO variables if the procedure declares both as locals and updates both? No, the procedure only updates one.

Hmm, Design G: What if the summation procedure takes the summand as a by-name expression and the loop variable is a global `i` in main; for item 3, we call Sum twice nested, and we accept that the inner call clobbers the index. Then the value printed for item 3 would be 26 (if the outer runs once). Hmm, or maybe the outer runs more times? Let's trace MARST's for-loop implementation: per 4.6.4.2, `V := A;
