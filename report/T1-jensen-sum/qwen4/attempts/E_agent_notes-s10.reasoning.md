# Reasoning of qwen4:35b-a3b · E_agent_notes · T1 · sample 10

The model's thinking, as returned by Ollama, unedited.

## Turn 1

I need a general summation procedure. Something like this:

procedure sum(n, lower, upper, term); — call the summand by name. In MARST, every formal parameter must be specified in the heading's specification part, including call-by-name parameters.

Example:

real procedure sum(i, lo, hi, f);
  integer i, lo, hi; real f;
begin
  real s; s := 0;
  for i := lo step 1 until hi do s := s + f;
  sum := s
end sum;

But f is a formal parameter that gets call-by-name substituted. The expression uses i, which gets modified inside the loop — call-by-name passes f as text, and i is also passed by reference, so it gets evaluated for each value of i. This should work.

For the nested double sum, the inner summand depends on both i and j. Can be called twice: outer sum over i with summand = inner sum… actually "call the summation procedure twice, with one call nested inside the other" — the outer call's summand expression contains the inner call. But the inner call's summand also uses i. The inner sum procedure call itself uses its own index variable. Let me define the sum procedure with a local index variable, so nesting works. Use the formal parameter i as the index (passed by value? no — by name is needed for the expression). Hmm.

If the summand is call-by-name and references the index i which is also a formal parameter of sum, then nested calls: outer i gets bound to i of the outer loop variable; inner sum's i is bound to the inner loop variable. The summand expression a[i,j]*b[j,i] references i and j — i refers to whatever variable is bound as the formal parameter… call-by-name: the identifier i inside f is evaluated in the caller's environment. If the outer loop variable is i, and the inner sum's formal parameter is also named i… collision.

Simplest: use the formal parameter i as the loop variable, call by name (by right, name). In ALGOL 60, formal parameters are bound in the callee's environment; an expression like "a[i,j]*b[j,i]" — i is the caller's i variable… no, actually call-by-name substitutes textually; identifiers in the actual parameter expression are evaluated in the callee's environment, where i is the formal parameter (a variable). So it works: the i in the expression refers to the callee's loop variable. In nested calls, the inner call's expression references j (the caller's loop variable from the outer call's… wait).

Hmm, let me think: the outer sum call: sum(S, 1, 3, g), where g is the summand. The actual parameter for f is g — but I'll pass an anonymous expression directly. Expression for f: the actual parameter is text; inside sum, f is a formal parameter; every time f is evaluated, i is evaluated in sum's environment, where i is the formal parameter (integer variable). So the expression text needs to reference i, and the callee's parameter must be named i. But the caller also has its own loop variable, for the inner sum… the inner call happens inside the outer call's summand expression. The inner call's actual parameter expression references j, and j must be bound to the inner sum's parameter. If the inner sum's parameter is also named i, then references to j inside the expression won't be bound… unless j is a global variable.

Plan: global arrays a, b; global integer variables i, j? But sum's formal parameter i shadows… In MARST (transpiles to C), how are parameters implemented? Probably by-name via C macros or function pointers… risky. Let me just test.

Simple approach: declare global integer variables i, j. Sum procedure: procedure sum(lo, hi, f); integer lo, hi; real f; with its own local integer variable k as index? But f references the index… the expression needs to reference the index; if the index is sum's local variable, the expression text has to name that local variable — but the caller can't reference a local. So the index must be the formal parameter that gets call-by-name substituted.

MARST enforces "every formal parameter must be specified in the heading's specification part, including call-by-name parameters". So write:

real procedure sum(lo, hi, s, f); integer lo, hi, s; real f; ...

Wait, s is an integer loop variable passed by name, and the expression uses s? Then in nested calls, both the outer and inner use formal parameter s, and the inner expression references j… j is not a parameter.

Alternative: use two index positions. Expression for the double sum: outer sum has summand "inner sum", where the inner sum's summand references j… j needs to be accessible. If I make the outer call's summand expression be sum2(j, ...), where sum2's parameter is s… no wait.

Simplest trick: define sum so its loop variable is the formal parameter i, and pass i by name from the caller's global i? Or just write:

integer i, j;
array a[1:3,1:4], b[1:4,1:3];

real procedure sum(n, lo, hi, f); integer n, lo, hi; real f;
begin real s; s := 0; for n := lo step 1 until hi do s := s + f; sum := s end;

And call: sum(i,1,3, sum(j,1,4, a[i,j]*b[j,i])) — but i here: the outer sum's formal parameter n gets bound to the actual "i". When f is evaluated inside the outer sum, n varies. The inner call's expression a[i,j]*b[j,i] references i — inside the outer sum's environment, i is not a local (i is a global, and the outer sum's parameter is n). The global i never changes… bad.

Better: let the loop variable be passed by name: real procedure sum(n, lo, hi, f); integer n, lo, hi; real f; for n := lo... then call sum(i,1,3, sum(j,1,4, a[i,j]*b[j,i]))? Wait, the inner call is an actual parameter to the outer. During the outer call, f is evaluated with n varying. f = sum(j,1,4,a[i,j]*b[j,i]) — evaluating f calls the inner sum with n bound to global j, and inside the inner sum j varies. But the expression a[i,j]*b[j,i] is an actual parameter to the inner sum, evaluated in the inner sum's environment, where j is the formal parameter (bound to global j? no — bound by name to the actual parameter j which is a global integer). Hmm, call-by-name binding: the formal parameter j… the inner sum's parameter is n, not j. So the actual parameter j of the inner call refers to the global j, and the inner sum doesn't vary it.

Solution: give sum a parameter for the loop variable, and pass it by name from the caller, or rely on the expression referencing the formal parameter. In standard ALGOL call-by-name, if the summand text references the loop formal parameter by name — that only works if the parameter has the same name in both environments. In the nested case: the outer sum's parameter is i (bound to the actual argument? no, i isn't passed).

Hmm. Standard approach: loop variable as a formal parameter:

real procedure sum(lo, hi, f); ... but f must reference the loop variable. Text substitution: if f = "a[i,j]*b[j,i]" and i is sum's own formal parameter… i can't be sum's formal parameter if the parameter name is different.

Option: define sum with a fixed loop parameter name, say i:

real procedure sum(i, lo, hi, f); integer i, lo, hi; real f;

Then top-level call for case 3: sum(i,1,3, g) where g is a procedure… but I want an anonymous expression. Outer call: sum(i, 1, 3, ???). The ??? expression is evaluated in the outer sum's environment, where i is the outer loop variable. But the inner call sum(j,...) needs the inner loop to vary j, which isn't the outer's parameter i…

Trick: let the inner call use i as the loop variable too? Impossible — the outer is using i.

Another trick: let the outer sum's summand expression be sum(k, 1, 4, a[i,j]*b[j,i]), where the inner sum's loop parameter is named k… the actual expression text references i and j. i = the outer's loop variable (bound as the outer's formal parameter i). j must be the inner's loop variable — but the inner's parameter is k, not j.

Fix: pass j by name from the outside? The outer call's summand expression can include its own setup. Or: make the inner sum's summand reference the inner loop variable, and pass it in as a different name… actually the easiest is: have two loop variable positions. Define the expression for f so that it references whatever name matches the parameter name. If I define sum's integer parameter as "j":

real procedure sum(j, lo, hi, f); integer j, lo, hi; real f; begin real s; s:=0; for j:=lo step 1 until hi do s:=s+f; sum:=s end sum;

Then case 3: outer call sum(i,1,3, X) where i is a global? The actual parameter for the first argument is… wait, first parameter of sum is the loop variable, and by MARST rules must be specified in the specification part — can a name-parameter formal be specified as an integer? Specification part: "integer j, lo, hi; real f" — j is specified as an integer parameter, and call-by-name binding on an integer formal parameter: the actual can be any integer variable. The outer call sum(i,...) passes global i? No, no good — I want the outer loop variable to be a local to the call.

Key insight: if sum's loop parameter is named j and the summand expression references j, then the outer call sum(?,1,3, inner_expression) — but the outer loop variable, per the parameter name, will be j. So outer call: sum(j_outer, ...)? I want the outer loop variable to be i and the inner to be j. Both expressions have to work: the outer summand expression references the outer loop variable (j per the parameter), and the inner summand expression references the inner loop variable (j per the parameter). Collision — both are named j.

But nesting: the inner call is evaluated in the inner sum's environment… wait. Call-by-name: the actual parameter expression for f is evaluated in the callee's environment. When the outer sum evaluates f (its actual parameter, the text of the inner call), the inner call statement executes inside the outer sum's body. The inner call has its own environment where the loop formal parameter j is bound to the inner loop. The inner's actual parameter expression a[i,j]*b[j,i] references i and j. j resolves to the inner's formal parameter j (the loop variable). i resolves to… i doesn't exist in the inner's environment → global i. Bad, unless the outer's loop variable is also named i and accessible from the inner's environment? In MARST's C transpilation, nested procedure calls: the outer sum's body has the formal parameter i as a local. The inner call happens inside the evaluation of the outer's body — if MARST inlines by name via C macros/lambdas, then the i in the inner's actual expression might resolve to the outer's i in C's scope? Depends on MARST's by-name implementation. Risky.

Safer: avoid nesting by name collision. Use a different design: the sum procedure takes the summand expression by name, and the index is its own parameter named i; but for the double sum, the outer's summand is not an expression in i but a call… hmm.

Cleaner alternative approach: define the sum procedure so that the loop variable is passed by name from the caller? ALGOL 60 doesn't let you pass variables to procedures as "name of variable"… actually you can: parameter of the call sum(i, ...) — but i is undeclared.

How about this: a procedure with the loop variable as a parameter named i, plus an additional integer parameter for a second index? Like this:

real procedure sum(i, k, lo, hi, f)? Too complex.

Better idea: define the sum procedure so that it takes two loop-variable names? Not possible generically.

Actually the standard technique: pass the summand by procedure name and let the procedure take the index as an integer parameter. For nesting, define a helper: define sum with the index as the first parameter (call by name from the caller's global variable!). The caller declares a global integer variable i, j. Top level: sum(i, 1, 10, ...) where the actual parameter i is the global i; the sum's formal parameter i binds to it; the loop varies global i. Then the global i is modified — fine.

Case 3: I want a double sum. Outer: sum(i, 1, 3, f1) where f1 is… f1 needs to be an expression referencing the outer loop variable (global i) and calling the inner sum. Call-by-name: f1's actual parameter is evaluated in sum's environment, where i is a formal parameter bound (by name) to the global i. So the actual parameter text for f1 can be: sum(j, 1, 4, a[i,j]*b[j,i])?? But when this text is evaluated inside the outer sum, the call to sum(j,...) passes the global j; inside the inner sum, the formal parameter i binds by name to global j. So the inner loop varies global j! And the inner summand text a[i,j]*b[j,i] — evaluated in the inner sum's environment where i is a formal parameter bound to global j. j is… global j. So a[i,j] becomes a[j, j']… wait, the inner's formal i is bound to global j; references to i resolve to the inner's formal parameter (global j). References to j resolve to global j. Both are the same! a[j,j]*b[j,j]. Wrong.

Hmm, name collision again: the inner's expression text uses both i and j; i resolves to the inner's loop variable, but j should also be a loop variable — collision.

Solution: swap names so the inner expression only uses names that resolve correctly. If the inner expression is a[i,j]*b[j,i], I need i = outer loop variable, j = inner loop variable. The inner sum's formal parameter is named i (bound to j by name). So "i" in the text → global j (inner loop) ✓. "j" in the text → resolves to what? Not a formal parameter in the inner sum's environment → global j → but we want the outer loop variable there. If the outer loop variable is stored in a global named j… the outer sum's formal parameter i binds by name to the actual parameter, which is the global i (from the outer call sum(i,1,3,...)). So the outer loop modifies global i, not global j.

Fix: the outer call passes a global named j?? sum's first formal parameter is named i, but binds to whatever variable is passed. Outer call: sum(j, 1, 3, f1) where j is a global integer. Then the outer loop varies global j. Then the inner: inner sum's call — its actual first parameter is i (global), so the inner loop varies global i. Then in the inner summand text a[i,j]*b[j,i]: i → inner formal parameter → global i ✓ (inner loop). j → not a formal parameter in the inner environment → global j = outer loop variable ✓!!

So the global i and j are used as loop variables in the swapped fashion. This works with standard textual/semantic call-by-name. Whether MARST implements call-by-name correctly — it should (it's a real ALGOL 60 compiler). Also, f is a real formal parameter specified in the specification part: "real f" specifies call-by-name substitution of f. The actual parameter will be an arbitrary real expression — fine.

But does MARST allow call-by-name for an integer formal parameter that is an arbitrary integer variable? It should.

Also cases 1, 2, 4 are simple: sum(i,1,10, i*i) etc. Note that case 1 returns an integer expression; real formal parameter f — the actual parameter i*i is an integer expression assigned to the real s: s := s + f → real conversion is automatic (real expression). Fine. Case 2: 1/k — integer division! Must write 1/k as a real. Use 1 / k → in ALGOL, if both are integers, it's integer division. 1/1 = 0. Need real: 1/k → write as 1.0/k? Does MARST support real literals like 1.0? ALGOL 60 uses decimal literals; 1.0 should be a real constant. Or k/1… better: use real expression 1/k → write as 1.0/k. Or use a real variable: declare real one; one := 1; and 1… simpler: write the expression as 1.0/k. Hmm, does MARST accept the syntax 1.0? The ALGOL 60 unsigned real is in the form d1.d2 — yes, 1.0 is fine.

Sum of a[i,j]*b[j,i]: product of integers, added to real s — fine.

Case 4: 1/(n*(n+1)) → 1.0/(n*(n+1)).

Now the procedure heading: every formal parameter must be specified in the specification part. real procedure sum(i, k, lo, hi, f)? Let me use two indices to be safe? No — just one index i, and the global j trick handles case 3.

Procedure:

real procedure sum(i, lo, hi, f);
  integer i, lo, hi; real f;
begin
  real s;
  s := 0;
  for i := lo step 1 until hi do s := s + f;
  sum := i... no, sum := s
end sum;

Wait — does MARST allow the loop variable to be a formal parameter? for i := ... where i is a parameter — yes, in ALGOL 60 parameters are like local variables.

Hmm, one concern: does MARST really implement call-by-name semantics such that an undeclared identifier "j" in the actual parameter resolves to the global j? In standard ALGOL, identifiers in actual parameters for call-by-name substitution are evaluated in the procedure body's environment — undeclared ones resolve to globals. MARST transpiles to C; the by-name parameters are probably… if it uses macros, it might work. Risky but let me test.

Also note: in case 3, the outer call sum(j,1,3, sum(i,1,4, a[i,j]*b[j,i])). The inner call text is the actual parameter for f in the outer. When evaluating f inside the outer sum, "i" resolves to the outer's formal parameter i (bound by name to the global i passed by the outer caller… wait, the outer caller passes j as the first argument). Hmm, let me redo.

Globals: integer i, j; arrays a, b.

Outer call: sum(j, 1, 3, P), where P = sum(i, 1, 4, Q), Q = a[i,j]*b[j,i].

Outer sum environment: formal parameter i (first) is bound by name to the actual parameter, the variable j. So in the outer body, references to i → j (global). The loop varies i → global j = outer loop ✓.

f = P is evaluated: the call sum(i, 1, 4, Q) executes inside the outer body. Its actual parameters: first parameter is "i" → outer formal parameter i → global j?? Wait — "i" in P resolves in the outer body's environment, where i is the formal parameter bound to global j. So the inner call receives the global j as its loop variable!! And Q = a[i,j]*b[j,i] in the inner body: i → inner formal parameter i → bound to global j (same loop variable!). j → not a formal parameter in the inner body → global j. Both resolve to global j. So a[j,j]*b[j,j]. Wrong again — because the inner loop variable is also global j (since the outer loop variable is global j).

Collision: both loops vary global j; the inner varies j and the outer varies i… but I set the outer's loop variable to global j (passing j as the first argument). Let me re-choose: outer call sum(i, 1, 3, P), where the outer loop varies global i. Inner call inside P: sum(??, 1, 4, Q) — need to vary global j for the inner loop, and Q references i (outer loop) and j (inner loop). Inner environment: formal parameter i binds to whatever actual parameter is passed. Pass the global i? Then inner loop varies global i — same variable as the outer. No good. Need to pass a different name for the inner loop: pass a global variable named j: sum(j, 1, 4, Q)?? Then inner formal parameter i binds to global j, inner loop varies global j ✓. Q = a[i,j]*b[j,i] in the inner body: i → inner formal parameter → global j = inner loop variable. But we want i = outer loop variable. ✗.

The problem: the inner body's formal parameter named i shadows the outer's i. In Q, I want i=outer, j=inner. The inner loop variable is the inner's formal parameter (whatever its name). If the inner's formal parameter is named i, then it shadows. If the inner's formal parameter is named j… but the formal parameter name is fixed as i in the procedure definition. Unless I define the procedure with the parameter named i but the inner's actual parameter expression uses different names… shadowing is unavoidable: references to the name i in Q in the inner body always resolve to the inner's formal parameter.

Solution: reverse which global corresponds to which loop. Have the inner loop vary the global named i and the outer loop vary the global named j. That is: outer call sum(j,...) → outer loop = global j ✓. Inner call: need to vary global i for the inner loop. The first actual parameter of the inner call must be the global i. But P is evaluated in the outer body where "i" resolves to the outer's formal parameter i → global j. So writing sum(i,...) in P doesn't give us the global i. We need to reach the global i from within the outer body — shadowed by the formal parameter i!

Unless: the outer body also declares a local… no. Or: pass something different as the outer's first actual parameter to avoid the shadowing problem. The outer's first formal parameter is named i; whatever the actual is, references to i in the outer body go to that actual. If the actual is the global i → the outer loop varies i. Then in P (evaluated in the outer body), references to i = global i (outer loop). Good: I want outer loop = i in Q… wait, I want Q's i = outer loop, j = inner loop. Q is evaluated in the inner body. In the inner body, i is the inner's formal parameter. So Q's "i" cannot refer to the outer loop — shadowed. Unless the inner's loop variable is the inner's formal parameter and Q uses that name for the inner loop.

So: have Q use only the name i as the inner loop variable?? Q = a[i,j]*b[j,i] — I need both. In the inner body: "i" → inner formal parameter (inner loop variable) ✓ for j's position… wait, Q = a[i,j]*b[j,i] means a[innerloop, outerloop]*b[outerloop, innerloop]. So the first index of a is the inner loop variable, the second is the outer. a's dimensions are [1:3,1:4] — a[i,j]=i+j where i is… well, whatever, the task defines a[i,j]=i+j on [1:3,1:4] and b[j,i]=j-i on [1:4,1:3]. The sum is over a[i,j]*b[j,i] — a is 3×4, b is 4×3, so the first index of a ranges 1..3, the first index of b ranges 1..4. Sum = Σ_{i=1..3} Σ_{j=1..4} (i+j)(j-i) = Σ (j²-i²) over that range. Mathematically = Σ_i Σ_j (j-i)² = … let me compute: Σ_{i=1..3}Σ_{j=1..4}(j²-i²) = 4Σi² - 3Σj² (over j range)… = 4*(1+4+9) - 3*(1+4+9+16) = 4*14 - 3*30 = 56 - 90 = -34.

OK, back to naming. To get both loops with a single-index procedure, the summand expression must reference two different loop variables; each loop variable is the procedure's formal parameter named i. In nested calls, the inner call's expression is evaluated in the inner environment where i is shadowed. The outer loop variable is inaccessible under the name i in the inner body — unless via a global of a different name.

Trick: use a global variable with the same name pattern so that resolution works out. In the outer call sum(X, 1, 3, P), let X = the global g (declare global integer g). The outer loop varies g. P is evaluated in the outer body: references to i → formal parameter i → global g. P = sum(i, 1, 4, Q): the inner call's first actual parameter "i" resolves to global g — the inner loop varies g. Same variable again! Both loops in the same variable — actually that's fine if used correctly?? Both loops in the same variable: outer loop goes over 1..3, at each outer value, inner loop over 1..4. Since inner completes before outer continues, the variable is restored… no, it isn't restored — the outer loop for statement continues with its counter independent of the variable value (for loop counter is internal). Actually if inner destroys global g during the outer loop iteration, the outer for loop continues unaffected (the for statement uses its own counter? in ALGOL 60 semantics, the for loop variable is set at each step; the continuation is driven by internal comparison — modifying the variable inside the body doesn't affect iteration). So both loops can use the same global variable! But Q needs two indices i and j simultaneously — inner loop value and outer loop value. Q = a[i,j]*b[j,i] in the inner body: i → inner formal parameter → global g (inner loop). j → global j — but global j is never varied; it's constant 0 or whatever. ✗.

Alternative: don't let j be a global — have Q reference the outer loop variable via a different name that maps to global g… the outer loop variable is the outer's formal parameter i. From the inner body, references to i hit the inner formal parameter. Unreachable.

Alternative: don't nest the calls via call-by-name shadowing — instead, pass a procedure? Define a procedure that captures… ALGOL 60 call-by-name is usually dynamic scoping — the inner body's environment includes the outer's locals via C block scope if MARST inlines by name. Actually, if MARST implements call-by-name by textual substitution into C code, then the outer's body has a local C variable for formal parameter i; the inner call appears as text within the evaluation of f in the outer body… if the inner call is implemented as a C macro, the macro parameter i of the inner sum's expansion shadows the outer's i in C — same problem.

Different approach: define the sum procedure with two index formal parameters? The task says "call that same procedure" — one procedure, but the double sum needs two indices; the task explicitly says: "compute the double sum with two calls to the summation procedure, one nested inside the other." So two calls to sum, nested. The inner call is the outer's summand. The inner summand is an expression in the inner index; but for a[i,j]*b[j,i] we also need the outer index i.

Hmm wait — maybe the trick is this: in the outer call, the summand expression is the entire inner call; the inner call varies index i' (the inner's formal parameter). The summand of the inner call must be an expression in the inner index and can also refer to the outer index. In standard ALGOL dynamic scoping, the inner call's summand expression is evaluated in the inner procedure's environment, which doesn't include the outer's locals — unless via call-by-value/textual C scope. Hmm, but in ALGOL 60: identifiers in actual parameter expressions are bound in the callee's environment; free identifiers resolve to the caller's… actually the rule is: evaluation of an actual parameter expression happens in the caller's environment? no — for call-by-name, the expression is evaluated in the callee's environment each time it is used. Free identifiers (like j) resolve to global declarations.

So in Q (the inner's summand) "j" → global j, "i" → inner formal parameter. To make Q = a[innerloop, outerloop]*b[outerloop, innerloop]: the inner loop name is i ✓ (formal parameter), the outer loop must be global j. So global j must hold the outer loop variable. The outer call: sum(first_actual, 1, 3, P). The outer's formal parameter i binds to first_actual. For the outer loop to vary global j, first_actual must be global j: outer call sum(j, 1, 3, P). Then in the outer body, i → global j, outer loop varies global j ✓. P is evaluated in the outer body; P = sum(?, 1, 4, Q); for the inner loop to vary… the inner call's first actual must be something whose global name differs from j (since j is taken by the outer loop). But references from the outer body can only see: formal parameters i (→global j), lo, hi, f, local s, sum, and globals a, b, j, plus the loop variables of other globals. The global i is shadowed…

Unless the outer's first actual is not global j but the global i, and the inner's first actual uses a third global variable k! Setup: globals i, j, k? Outer call sum(i, 1, 3, P): outer loop varies global i. P is evaluated in the outer body: "i" there → outer formal parameter i → global i (outer loop value) — good, that's the expression for the outer index. P = sum(k, 1, 4, Q)?? Inner call's first actual is k → inner loop varies global k. Q = a[i, ?, ...] — in Q, "i" → inner formal parameter i → global k (inner loop) ✓ for inner index position; "j" → global j. So Q = a[i,j]*b[j,i] = a[innerloop=k value, outerloop=global j]… wait, Q's i resolves to the inner formal parameter = global k = inner loop ✓. Q's j → global j. But we wanted global j to be the outer loop; but here the outer loop is global i. So Q's j resolves to global j which is constant. ✗. The name in Q for the outer loop must be "i", but "i" is shadowed by the inner's formal parameter.

Fundamental: in Q, references to i hit the inner's formal parameter; references to j hit global j. So Q can only produce two distinct index values: inner loop (via i) and global j (constant unless varied). So have the outer loop vary global j! And the inner call's loop variable must vary something — via the inner's formal parameter i = first actual of inner call. The inner call is text in P, evaluated in the outer body. Write P = sum(??, 1, 4, Q). We want the inner loop to vary a variable distinct from global j. The inner's first actual is evaluated in the outer body; the options for the name there: i → outer formal parameter → global j (collision), or any other global that is not shadowed: j is the outer loop variable; can we have another global named…? Q's free name j → global j = outer loop ✓!! Wait: Q's j → global j = outer loop variable ✓, Q's i → inner formal parameter → inner loop variable. So Q = a[i,j]*b[j,i] = a[innerloop, outerloop]*b[outerloop, innerloop] — exactly what we need! And a is [1:3,1:4], b is [1:4,1:3]: the first index of a should range 1..3 (outer? no wait).

Sum of a[i,j]*b[j,i]: per the task, i goes 1..3, j goes 1..4. a[innerloop=i', outerloop=j']… let me map: task's sum Σ_{i=1..3}Σ_{j=1..4} a[i,j]·b[j,i] where a is 3×4 (first index 1..3), b is 4×3. In Q: a[i,j] → a[innerloop, global j]. For correct dimensioning: a's first index (range 1..3) = the i of the task. Q's i = inner loop variable. So inner loop must go over 1..3, and global j (outer loop) goes over 1..4! Then b[j,i] → b[global j, innerloop] = b[outerloop(1..4), innerloop(1..3)] — b is [1:4,1:3] ✓.

So: outer loop ranges over 1..4 (global j), inner loop ranges over 1..3. Q = a[i,j]*b[j,i], inner range 1..3, outer 1..4. Result is the same: ΣΣ (i+j)(j-i) = -34 by symmetry of the double sum (summing all pairs i=1..3, j=1..4 — same set). ✓.

So the calls: outer: sum(j, 1, 4, sum(i, 1, 3, a[i,j]*b[j,i])). Let me trace the binding once more:

- Outer call: sum(j,1,4, P). Outer environment: formal parameter i ↔ global j (call-by-name). Loop "for i:=1 step 1 until 4" varies i → global j ✓ outer loop 1..4.
- f = P evaluated: P = sum(i, 1, 3, Q) is evaluated in the outer body: "i" → outer formal parameter i → global j = current outer loop value. So the inner call is sum(<value of global j>, 1, 3, Q). Inner environment: formal parameter i ↔ global j (since the actual parameter expression is "i", which resolves to the outer's i in the outer body = global j). Inner loop varies i → global j: destroys global j during the inner loop — but the outer for loop is unaffected (for statement semantics). ✓ inner loop 1..3.
- Q = a[i,j]*b[j,i] in the inner body: i → inner formal parameter → global j = inner loop ✓. j → global j?!? wait — j is a global and the inner formal parameter i is bound to global j. References to "j" resolve to global j = inner loop value (since global j currently holds the inner loop value!). Both i and j in Q → global j. ✗✗.

Aaargh. The collision: global j is a single variable; outer loop stores into it, then inner loop overwrites it. Q needs two different values: outer loop and inner loop. Since the inner loop overwrites global j, the outer loop value is lost.

So we need two distinct storage variables: one for the outer loop, one for the inner. Names visible in Q: i (→ inner's formal parameter) and j (→ global j). Only two names, but if inner's formal parameter i ↔ global j, then… both map to global j. Need Q's j → outer loop storage: global j must be the outer loop variable, and inner's formal parameter i must be bound to a different variable (inner loop storage). The inner's first actual must be a different global, say global h, written in P as sum(h, ...)? But P is evaluated in the outer body — h isn't shadowed there ✓. But wait: does it work if the first actual of the inner call is the global h: inner's formal parameter i ↔ global h, inner loop varies global h ✓. Then Q: i → inner formal parameter → global h = inner loop ✓; j → global j = outer loop ✓ (outer call passed global j as the first actual; outer's formal parameter i ↔ global j; outer loop varies global j ✓).

So: declare integer j, h (h for the inner loop). Global: integer j, h; array a[1:3,1:4], b[1:4,1:3].

Calls:
1. sum(?, 1, 10, i*i) — loop variable: any unused integer variable; use h? but h is… fine, h is reused. Actually cases 1, 2, 4 each use their own variable or h; h gets reused sequentially, no problem. But note case 3 must not conflict: it's evaluated in order anyway.

But wait — a subtle point about for loop semantics when the loop variable is modified inside the body: the inner loop varies global h; the outer loop for i:=1..4 uses formal parameter i ↔ global j — the inner body doesn't touch global j. ✓ no interference.

But hmm, one more: in case 3, the outer loop varies global j and reads h? No, the outer body only references i (=global j). The inner call's text P is evaluated in the outer body, and P references h (global) — fine.

Also need: MARST's call-by-name — does it evaluate in the callee's environment? Yes, that's standard. And for loop variable as formal parameter — allowed.

Actually, wait, there may be a simpler classic approach: just write nested calls with the inner call's loop variable being the formal parameter and the outer loop variable being a global with a different name. That's essentially what I did with h and j.

Alternatively, even simpler: outer loop varies global j and inner loop varies global h. That's exactly this. Good.

Let me also double-check case 1: sum(h, 1, 10, h*h)? The summand text h*h: h → sum's formal parameter i? No! Q's text "h*h" — h resolves to global h, not the formal parameter i (named i). Formal parameter name is i; the expression must reference i for the loop variable. So case 1: sum(i, 1, 10, i*i) — "i" resolves to… the call's actual parameter is evaluated in the caller's environment: global i? In case 1 I haven't declared a global i… if I don't declare global i, then the actual parameter "i" — inside the call sum(i, 1, 10, i*i), the first actual parameter is the expression "i" — this gets evaluated in the caller's environment… in call-by-name, the name is bound to the formal parameter; the expression text "i*i" is evaluated in the callee's environment where i is the loop formal parameter. The first actual parameter: if the first formal parameter is switchable… the formal parameter i of sum is specified as integer — call-by-name binding of an integer parameter with actual parameter text "i": in the callee, references to i are the formal parameter. First actual parameter "i" — evaluated as an integer expression in the callee's environment = the formal parameter itself → assigns to itself, and the loop sets it. Fine — the loop varies the formal parameter anyway. So sum(i,1,10, i*i) works regardless of global i. Actually I can pass anything integer; the loop overrides it. Let me pass i (undeclared global? then i is… hmm, if global i is undeclared and I write sum(i,...), the actual parameter i in the caller environment — unresolved? MARST might complain. Safer: declare global integer i? But then in case 3, the text of P references i — resolved in the outer body → outer formal parameter (shadowing global i). Fine.

Hmm wait, actually if I declare global integer i, j, h — in case 3, the inner's formal parameter i binds to h (global), inner loop varies global h… and Q's j → global j = outer loop. All good.

Cases 2, 4: sum(k?, ...) — the loop variable must be referenced by the same name as the formal parameter in the summand text! The summand text uses a name; for it to bind to the loop variable, it must be named i (the formal parameter's name) — unless another global integer variable of the same name as… exists. The formal parameter's name is i. The summand "1.0/i" — i → formal parameter ✓. Or the summand references global h: text "1.0/h" — h → global h, constant! No. So the summand for all single sums must be expressed in terms of i. Cases: sum(i,1,10,i*i); sum(i,1,100, 1.0/i); sum(i,1,50, 1.0/(i*(i+1))).

Wait, is 1.0 a valid literal in MARST ALGOL? Real constants in ALGOL 60: unsigned real like 1.0, or with exponent. Should be fine. Alternatively, avoid: use the expression 1 / (i*1)… no, still integer division. Or declare a global real one: one := 1.0… but then 1.0 literal is needed once — fine, test it.

Output: outinteger(1, result) / outreal(1, result) followed by newline string. Result 1 is integer 385 — print with outinteger? sum returns a real. Case 1 as a real is 385 — the expected print is probably "385". outreal prints 12 significant digits — 385 would print as "385"? outreal prints the value with up to 12 significant digits — probably "385" or "385.0"? Unknown format. Safer to print case 1 as integer: ent? Can I convert real to integer? In ALGOL 60 you can't convert real→integer implicitly, but outinteger(1, s1) where s1 is real — type error. Can I compute the case 1 sum as an integer? The procedure returns real. Options: print the integer result with outinteger(1, ent(...))? ent returns real. Hmm.

Maybe MARST's outreal prints integers without a decimal point? Unclear. Let me test to check the output format. Plan: test the program; see the output; adjust.

Case 3 result -34 as a real: prints as -34. Case 2: harmonic sum H_100 ≈ 5.1873775176… Cases: print each on one line.

Output plan:
outreal(1, s1); outstring(1, "\n") etc. But if outreal prints "385" fine; if it prints "3.85000000000E2" that's bad. Let me test.

Actually maybe better to make the procedure flexible… the task says print the results; probably the expected values: 385, H100, -34, and 1 - 1/51 = 50/51 ≈ 0.980392…. Case 4: Σ_{n=1..50} 1/(n(n+1)) = 1 - 1/51 = 50/51 ≈ 0.980392156863.

Let me write the program:

begin
  integer i, j, h;
  array a[1:3, 1:4], b[1:4, 1:3];
  real procedure sum(i, lo, hi, f);
    integer i, lo, hi; real f;
    begin
      real s;
      s := 0;
      for i := lo step 1 until hi do s := s + f;
      sum := s
    end sum;
  ...

Wait — name collision: global integer i and formal parameter i — formal parameter shadows in the procedure; fine. But outer call sum(j, 1, 4, P): first actual parameter j → formal parameter i ↔ by name. Inside sum, for i := lo ... varies the actual variable j ✓.

Hmm, one concern: MARST might require that actual parameters be variables of the right type; j is integer ✓.

Also: does MARST allow a real procedure whose body assigns sum := s? Yes.

Filling arrays: for i:=1 step 1 until 3 do for jj… use j: for i:=1,1,3 do for j:=1,1,4 do a[i,j]:=i+j. b[j,i]:=j-i: for j:=1,1,4 do for i:=1,1,3 do b[j,i]:=j-i. Note: the loop variable i (global) is used both in filling and in case 3 — no problem sequentially.

Case 3 call: out… s3 := sum(j, 1, 4, sum(i, 1, 3, a[i,j]*b[j,i])).

Wait — trace once more. Outer call: sum(j, 1, 4, P), P = sum(i, 1, 3, Q), Q = a[i,j]*b[j,i].

Outer body: i is formal parameter ↔ j (global, by name). Loop varies global j, 1..4 ✓.

Evaluate f (P): inner call sum(i, 1, 3, Q) — actual "i" here is evaluated in the outer body → outer's formal parameter i → global j (current outer value). So the inner's loop variable formal parameter i ↔ global j. Inner loop varies global j, 1..3!! Destroys outer loop variable — fine for iteration but Q reads global j = inner loop. And Q's "j" → global j = inner loop. Both same. ✗!!

Damn. Right — as I identified before, the inner's first actual must not be "i" but a different global h: P = sum(h, 1, 3, Q)?? But wait, then the inner loop varies global h, and Q's i → inner formal parameter ↔ global h ✓ inner loop, Q's j → global j = outer loop ✓. But wait, in P the "i" is… P must be written as sum(h, 1, 3, a[i,j]*b[j,i]), where in Q, i → inner formal parameter (inner loop, h) and j → global j (outer loop). But wait — Q is evaluated in the inner body; Q's "i" resolves to inner's formal parameter i ✓ (bound by name to global h, varied by the inner loop 1..3 ✓). Q's "j" → global j, outer loop 1..4 ✓.

So the inner loop goes over i=1..3 (task's i indexes a's first dimension and matches a[i,j], a is [1:3,1:4] ✓), outer j goes over 1..4 (b[j,i], b is [1:4,1:3] ✓). Result: Σ_{h=1..3}Σ_{j=1..4} a[h? wait Q = a[i,j]*b[j,i] = a[inner, outer]*b[outer, inner] = (h+j)(j-h)… a[i,j]=i+j with i=inner(h), j=outer: a = h+j; b[j,i] = j - i = j - h. Product = (h+j)(j-h) = j² - h². Summing over h=1..3, j=1..4 = -34 as computed. ✓.

So the call: sum(j, 1, 4, sum(h, 1, 3, a[i,j]*b[j,i])). Hmm wait, but Q's text uses names i and j; in the inner body: i → formal parameter (→ global h) ✓; j → global j ✓ (outer loop).

So the inner call line: s3 := sum(j, 1, 4, sum(h, 1, 3, a[i,j]*b[j,i])).

Let me confirm the outer's first actual: "j" resolves in the caller (main) environment → global j ✓. Outer loop varies global j 1..4 ✓.

But wait: the inner call's actual parameter h resolves in the outer body — h is a global ✓ (not shadowed there). Good.

But subtle: when does the inner call's binding happen? Each evaluation of f: call inner sum(h,1,3,Q) — h is evaluated… h is a variable; the formal parameter i is bound by name to global h. Inner loop for i:=1 step 1 until 3 varies global h 1..3. Then Q: i → inner's formal parameter i → global h; j → global j.

Now, does MARST really do call-by-name with correct scoping for nested shadowing? MARST probably transpiles by-name parameters as C macros/lambdas with captured scope, or textual substitution. Textual substitution into C: the outer sum's body is expanded with parameter i as… if MARST generates a function with formal parameters, by-name is usually implemented via macros: #define i j … this could break scoping. Risky but let me test — the expected answer is -34.

Fallback if MARST has a problem with this: an alternate nesting trick that works with strict textual substitution: since textual substitution replaces the parameter name with the actual parameter text… e.g., f as a macro → text "a[i,j]*b[j,i]" substituted everywhere f appears, and i as macro → "h"… then Q becomes a[h,j]*b[j,h], where j → global j, h → global h… then both loops: the outer loop varies macro i→j… hmm, same thing.

Anyway let me write it and test.

For cases 1, 2, 4, also note the summand texts use i → the formal parameter (loop). ✓ regardless of global i.

Output formatting: let me test how outreal prints. Print all four with outreal? Or outinteger for the first? The sum procedure returns real. Case 1: result is 385.0. Print with outreal — check the format in the test. If outreal prints "385" for integer values, good; can also print all four with outreal.

Actually to be safe, print case 1 as integer: can't pass real to outinteger. Can print with a second call: define the same procedure… no. Just use outreal for all and check the output. Expected lines:
385
5.18737751763...
-34
0.980392156862...

Let me write the complete program:

begin
  integer i, j, h;
  array a[1:3, 1:4], b[1:4, 1:3];
  real procedure sum(i, lo, hi, f);
    integer i, lo, hi; real f;
    begin
      real s; s := 0;
      for i := lo step 1 until hi do s := s + f;
      sum := s
    end sum;
  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do a[i, j] := i + j;
  for j := 1 step 1 until 4 do
    for i := 1 step 1 until 3 do b[j, i] := j - i;
  outreal(1, sum(i, 1, 10, i * i));
  outstring(1, "\n");
  outreal(1, sum(i, 1, 100, 1.0 / i));
  outstring(1, "\n");
  outreal(1, sum(j, 1, 4, sum(h, 1, 3, a[i, j] * b[j, i])));
  outstring(1, "\n");
  outreal(1, sum(i, 1, 50, 1.0 / (i * (i + 1))));
  outstring(1, "\n");
end

Wait: sum(i, 1, 10, i*i) — first actual parameter "i": in the caller environment, global i — but the loop sets it anyway. Fine. But wait: passing global i as a name argument, and the summand i*i also refers to the global i… in the callee, the formal parameter i shadows global i. The actual parameter expression "i" for the first parameter — in ALGOL 60, actual parameter expressions are evaluated in the callee's environment (for by-name), so "i" → formal parameter. Either way consistent.

Hmm, one more: real f is call-by-name; the actual parameter 1.0/i — integer division concern: 1.0 is real, i is integer → real division ✓. i*i is integer → assigned into s := s + f: real expression ✓. a[i,j]*b[j,i] is integer ✓.

Potential issue: literal 1.0 — MARST probably supports. Test.

Also, "the source file must end with a newline" — the tool will probably handle.

Let me test.

## Turn 2

Cases 1 and 2 work. Case 3 fails on subscript bounds — probably the nested call-by-name binding isn't doing what I expected: maybe the outer formal parameter i gets bound to j by value? Or the inner call's binding is wrong, and something goes out of bounds. Let me investigate with a debug print — print the index inside. Quick test: write a small program that checks the binding behavior.

Possible issue: MARST might implement call-by-name parameters, but "j" inside Q resolves to global j; global j should be the outer loop variable 1..4. And i → the inner formal parameter = global h, 1..3. a[i,j] should be in bounds. Unless the actual of the outer's first argument is by value? Even if the outer first argument j is passed by value... the loop variable would still be a copy of the formal parameter i — that's fine. Hmm.

Maybe the problem is: MARST's call-by-name is implemented as a C macro substitution of the actual argument *text*. The text of the outer's first actual argument is "j"; then every occurrence of i inside the outer body gets textually replaced with "j"... the outer body has "for i := lo step 1 until hi" → "for j := ...", and "s := s + f" is also fine. Then P is evaluated: P = sum(h,1,3,Q). Inner call: first actual argument h... inner body: "for h := lo..." wait no, inner loop variable replacement: inner's formal parameter i → actual argument text "h": "for h := 1..3" varies global h ✓. Q = a[i,j]*b[j,i]: i is inner formal parameter → "h", j → global j. But global j never gets varied (outer loop was replaced... outer loop varies j ✓ since outer first actual argument is "j"). So global j = outer loop 1..4, h = inner 1..3. a[h,j]... should be in bounds!

However... the text of the actual argument for f: the text of Q is a[i,j]*b[j,i] — the i here is first textually substituted with the inner's actual argument... but macro expansion order: the actual argument of the inner call "h" is used as a macro for i inside the inner body — but if the macro i is already defined as "j" from the outer call? Nested macro definitions in C would be a redefinition error, but MARST might handle it.

Or, maybe MARST implements by-name differently — maybe it passes a closure that captures the *caller's environment*, and free identifiers in Q like j... are resolved in the caller's environment, which is main's environment, where j is global ✓ and i is undefined in main → error, or i is resolved to something. Hmm, in Q: i resolves in the caller (main) environment: no global i in main? Wait, I declared global integer i, j, h in main! I declared integer i, j, h. So in main's environment, Q's i → global i, j → global j. Global i is never modified (stays 0) → a[0, j] is out of bounds! That's it!

Wait, but the error is on line 9 (the for loop of sum) — that's the sum procedure body, and the fault trace shows nested sum. The subscript fault is probably a[i,j] with i=0.

Hmm, so which is it? If by-name evaluates in the callee's environment, i → inner formal parameter. If it's evaluated in the caller's environment (main), i → global i = 0 → fault. MARST seems to be using caller-side evaluation, or main's environment. Interesting: if the actual argument expression is evaluated in the caller's environment, then in case 3: Q's i → main's global i. But global i was used in an earlier loop; after the fill loop, global i = 3 (from "for i:=1 until 3", final value 3). Hmm, then i=3, and a[3,j]... in bounds. j → main's global j = 4 after fill. a[3,4]*b[4,3]... in bounds? Then where does the fault come from?

Maybe it's the binding of the outer loop: outer call sum(j,1,4,P): if MARST passes first argument by reference (global j), the loop varies j ✓. Inner call sum(h,1,3,Q): varies h ✓. Q in the callee's environment: i → inner formal parameter...

Let me debug directly: write a test that prints the values of i and j inside the nested call.

## Turn 3

Interesting: only "30" was output, meaning the outer sum returned 30? Let me think: if sum of (i*10+j) for j=1..4 gives the inner sum, then... expected value: for each j, sum over i=1..3 of (10i+j) = 10*(1+2+3) + 3j = 60+3j. Summing j=1..4: 4*60 + 3*10 = 240+30 = 270. Got 30.

If the inner sum is computed with i fixed... 30 = ? If i and j are treated as globals: i is never changed inside sum? Let me think: inside sum, the formal parameter i. If MARST's call-by-name expands the text "j" of the actual argument for i, then the outer loop "for i := lo step 1 until hi" becomes "for j := 1 step 1 until 4" — j varies. Inner f = i*10+j → but the inner call's actual argument is h... inner sum(h,...) → i is replaced with h... but wait, if the outer call already replaced the text "i" with "j", then the outer body has... f = i*10+j with i→? In the outer call, is f a by-name parameter? f = i*10+j, and the outer call has no value specification for f; when evaluating f inside the outer body, i → replaced by the outer formal i, which loops with the text of the actual argument "j"... it's getting complicated. Result is 30 = sum? If inner sum = 10*3 + j is computed for each... hmm.

Result 30: if j varies over 1..4 and inner = constant 10? Sum = 40. If i varies and inner sum = j... no. If the outer loop doesn't vary at all (j stays at some value) and the inner loop sums correctly: the inner sum over i=1..3 of (10i + j), with j fixed... = 60+3j. Not constant.

30 = sum of 10*i*...? Let me think: if f = i*10+j, and both i and j resolve to globals: i is never changed inside sum's body? If formal parameters are real parameters and the actual argument is passed by reference... no.

Or, if MARST implements call-by-name as a closure with dynamic scoping, and identifiers in f resolve to the procedure body's environment: f = i*10+j; i → the innermost i in the environment chain of the call site. Inside the outer body, the loop variable i is local; at the moment f is evaluated (during the outer's iteration, when evaluating "s + f", the current environment has i = outer loop variable, and then inner sum is called... inside the inner body, f is evaluated with an environment where i = inner formal loop variable, and j = outer formal loop variable (dynamically visible!). Then it should work: 270 is the expected value. Got 30.

30... hmm, if the inner loop varies h from 1..3, but f's i doesn't resolve to the inner i, instead i → outer i? Then inner sum = 3*(10*outer_i + j)... outer sum = sum over outer_i of 3*(10*outer_i + j)... but does j vary? If j is fixed at 0 (global initial value): inner = 3*10*outer_i = 30*outer_i; outer sum = 30*(1+2+3+4)=300. Not 30.

If inner sum = j for each i (i is fixed?...)... outer sum = sum of j for j=1..4, j varies, inner doesn't depend on anything: sum of 10*i+j? If i is fixed at 0 and j varies over 1..4: 0+10 = 10 each, sum=40. If i=1 fixed: 20 each → 80.

30 = sum of j for j=1..3? = 6. No. 30 = sum of 10 for three times. Hmm, 30 = 10*(1+2)? Let me think: outer loop doesn't execute correctly (only once), inner executes correctly: inner sum over i=1..3 of (10i+j) = 60+3j; if j=... then no.

Maybe call-by-name doesn't apply to f; f is declared real and passed by value! Then f = i*10+j is evaluated once at call time with i, j in main's environment: global i is uninitialized (0?), j is 0 → f=0? No.

Hmm. Actually, MARST's formal parameters i, lo, hi are... in the outer call sum(j, 1, 4, P), P is by name. If f is not passed correctly by name... but case 2 worked with f = 1.0/i using loop variable i — there i was the formal parameter used in the loop, and f referenced it correctly. That means f's i resolved to the formal parameter i (the loop variable). Good — so in this implementation, by-name works when the by-name argument references the procedure's own formal parameter (text substitution). This supports the text substitution/macro theory.

With text substitution, nested calls: the actual argument for the outer's f is P = sum(h,1,3,Q) (with Q = i*10+j). Inside the outer body: "for i := lo step 1 until hi" — replace i with the actual argument text "j": "for j := ...". Also, occurrences of i in f... f is used as "s + f"; f itself is a by-name parameter → text P. When we evaluate f, P expands to sum(h,1,3,Q) → inner call: replace inner i with actual argument text "h": loop "for h := lo..hi". Q = i*10+j: i → inner formal i → text substitution "h"? If substitution is textual everywhere, then Q's i → "h", giving h*10+j, and j is the outer formal (loop variable). Result should be 270.

Observed value is 30. Hmm.

Let me test simpler cases to understand. Test A: sum(i,1,3, i*i), output. Expect 14. Test B: pass a global function? Let me test what sum(j,1,4, i*10+j) gives in a single call: if j varies 1..4 and i is... i resolves to main's global i, which is undefined? Let me run a test that outputs inside.

Actually maybe this problem: outer call sum(j,...) — does MARST pass integer formal i by reference to j? No, default is call-by-name, but maybe MARST treats integer parameters specially... whatever — empirical debugging is the way.

Test: output each f inside the loop for a nested call.

## Turn 4

Now I can see how it works. The inner sum outputs 3 lines, and then the inner sum's result is 1, 2, 3, ... no wait. The output trace:

Outer loop iteration 1 (i=1 in the text... i.e., outer loop variable = actual argument of outer j = main's j). Lines: "1 : 1", "2 : 1", "3 : 1" — these are outputs of the outer body: outer loop variable i (after substitution: the j of the actual argument "j") outputs i = 1,2,3?? Wait, the outer loop should iterate j over 1..4. But it's outputting 1,2,3 and then "1 : 1", "2 : 1", "3 : 1", and "3".

Looking closely: lines "1 : 1", "2 : 1", "3 : 1" — outer loop i=1,2,3?? Then "1 : 1 : 1" — hmm, this is "1 : 1" (outer), then f is evaluated, which triggers the inner loop and outputs its own lines "1 : 1" "2 : 1" "3 : 1"? No wait, inner f = sum(h,1,3,i*10+j) is a single expression; evaluating it outputs 3 lines (inner loop variable h=1,2,3) and returns the inner sum. But the returned f value being 1? Then "3" — that's the final line of the first group? Let me carefully parse the whole output:

```
1 : 1 
2 : 1 
3 : 1 
1 : 1 : 1 
2 : 1 
3 : 1 
3 
1 : 2 
2 : 2 
3 : 2 
2 : 1 : 2 
2 : 2 
3 : 2 
6 
...
```

Hmm, interesting. Outer loop: "for i := lo step 1 until hi". With text substitution i→j (actual argument): the loop variable is j?? Then the f expression is... f = P = sum(h,1,3,i*10+j). If the outer loop uses variable j (main's j), and f references the formal parameter i, which got substituted with the actual argument text "j"...

First group: outer loop is i=1,2,3 (so the outer loop variable is... something that takes values 1,2,3 — but the outer should iterate 1..4 over j!). Unless the outer loop variable is being affected by the inner call: the inner call's actual arguments are h (loop), 1 (lo), 3 (hi), and f=Q=i*10+j. In the inner body "for i := lo..." → i gets replaced with "h". f is evaluated inside the inner loop: Q's i → inner formal i → h? Then Q = h*10+j... but the inner body's output shows f = constant 1 for each h=1,2,3. That means f is not being re-evaluated — f's expression was evaluated only once and... f's value is 1 throughout the inner loop.

Wait, maybe the semantics are: the actual argument for the formal parameter f is evaluated once per loop iteration (by-name), but the substitution is... hmm.

Observation: inner f value = 1, 2, 3, 4 — matches the value of the outer loop variable! And Q = i*10+j evaluates to the outer loop variable's value (i.e., 1, 2, ...). So in Q's environment, both i and j are resolving to the outer loop variable?! That is, in Q's environment, i → outer formal i (which in the text became... hmm), and j → outer loop variable.

Ah! I think MARST is implementing call-by-name through dynamic scoping of closures: when f is evaluated inside sum, the identifier i in the text of f binds to the procedure body's loop variable i (dynamically visible). In the nested case: inner sum's body has its own formal i, and f's i should bind to that. But apparently f's i is bound to the outer loop variable.

From the trace: outer loop outputs i=1,2,3 (should be 1..4? only outputs 3 times... no wait, outer should iterate j over 1..4). First group: outer iterations output 1,2,3. Hmm, but outer loop is 1..4. Unless the inner call is destroying the outer loop variable!

Theory: text substitution: outer body: "for i:=lo step 1 until hi" — i is the formal parameter, substituted with the actual argument text "j": loop variable j (main's j). "s := s + f" — f is substituted with P = "sum(h,1,3,i*10+j)": now this "i" is... the substitution of the outer formal i (text "j") is applied to all occurrences in the body, but Q's "i" is inside the actual argument, which is also being substituted? If substitution is applied recursively/repeatedly: Q's i → outer i's actual argument "j"... then Q = "j*10+j"?? And the inner body substitutes inner formal i with the actual argument text "h": Q's i → h? Order matters.

Observation: outer loop only outputs i=1,2,3 (3 times!), then group ends with "3", and the next group is "1:2" "2:2" "3:2"... wait, actually looking again: the second group of 4: "1 : 2", "2 : 2", "3 : 2", then "2 : 1 : 2", "2 : 2", "3 : 2", "6".

Hmm, the pattern is: for each outer value v=1,2,3,4:
- Lines "1 : v", "2 : v", "3 : v"
- Line "v : 1 : v"
- Lines "v : 2", "v : 3"
- Line sum result = 3v

Wait, that doesn't match what I read. Let me recount the actual output:

```
1 : 1 
2 : 1 
3 : 1 
1 : 1 : 1 
2 : 1 
3 : 1 
3 
```

So 7 lines for v=1: "1:1", "2:1", "3:1", "1:1:1", "2:1", "3:1", "3".

For v=2: "1:2", "2:2", "3:2", "2:1:2", "2:2", "3:2", "6".

Hmm, weird: for v=1, inner is outputting f=1 three times; for v=2, first line has f=2 then... let me align: group v=2: "1 : 2", "2 : 2", "3 : 2", "2 : 1 : 2", "2 : 2", "3 : 2", "6".

So the first 3 lines: "h?:v"? Actually these are outputs of the inner loop: inner loop outputs "h : f", with f = outer loop value v. Inner loop: h=1,2,3, f = v. So inner sum = sum of v three times = 3v. Then line "v : 1 : v": is this outer output "i : f" with outer loop variable = v?? No wait — for v=1: "1 : 1 : 1" = "1 : 1" then inner triggered evaluation outputting "1 : 1\n"... hmm, the output of f's evaluation is interleaved.

Actually the structure is: outer loop outputs "i : f", and f's evaluation (the inner call) itself outputs 3 lines. But the observed group has 7 lines and the pattern is... let me think about what happens with full text substitution.

Outer call: sum(j, 1, 4, P), P = sum(h,1,3,i*10+j).
Body: for i:=lo step 1 until hi. All formal parameters get substituted... assuming MARST does textual substitution for each formal parameter with its actual argument in the body (like a C macro). Substitutions: i→j, lo→1, hi→4, f→P. Body becomes:

for j:=1 step 1 until 4 do begin s := s + sum(h,1,3,i*10+j) end

Now P contains "i" and "j". "i" — but wait, does substitution apply recursively? If the substitution of i→j is applied only to the body and not to the text of the actual argument, then P's "i" refers to main's global i (uninitialized, maybe 0). Then f = sum(h,1,3,i*10+j) evaluates the inner call with i (main's global = 0). Inner body: for i:=1 step 1 until 3 → inner formal parameter i... does MARST substitute formal parameters at all? If formal parameters are truly substituted textually, then inner: for i:=... where i is the inner formal, substituted with actual argument "h": for h:=1 step 1 until 3. f's Q = i*10+j, i→h: h*10+j? Then the f value would be h*10+j varying per h — but the observed f values within the inner loop are constant (all = v). So f is not varying: f's value was fixed throughout the inner loop.

Observed inner: f = v constant, where v = outer loop variable value (1,2,3,4... but outer only outputs i=1,2,3?? no wait — outer outputs "i" per iteration: groups v=1,2,3,4 — yes! Four groups: first lines "1:1","2:1","3:1" hmm, that's 3 lines but should be 1 line per outer iteration.

Hmm wait, maybe I misparsed. The outer line is "i : f", and when f is evaluated, the inner lines are output first, then... no, outputs are left-to-right: outinteger(i) outputs "i ", then outstring(": "), then f's evaluation outputs the inner lines and f value, then newline. So the outer line should look like: "1 : <inner's 3 lines> <fvalue> \n". The inner's 3 lines: "1 : 1\n2 : 1\n3 : 1"? And after f's evaluation, the outer line continues with the f value, then newline.

So outer iteration 1 (i=1): output is "1 : " + inner lines "1 : 1 \n2 : 1 \n3 : 1 \n" (note each inner line ends with \n from inner's outstring) + f value + "\n". Rendered, it becomes:

"1 : 1 : 1 \n2 : 1 \n3 : 1 \n<f>\n"

Which matches the first 4 lines: "1 : 1", "2 : 1", "3 : 1", "1 : 1 : 1"?? Hmm, no. Line 1 = "1 : 1 : 1"? Observed line 1 is "1 : 1 ", line 4 is "1 : 1 : 1". Hmm.

Wait, maybe the inner f value output within the inner loop is "h : f", and when the inner sum returns 3v, the outer line completes with the value 3v. So group v=1:
- "1 : 1 " — no...

Let me look at group 2: lines "1 : 2", "2 : 2", "3 : 2", "2 : 1 : 2", "2 : 2", "3 : 2", "6".

Alternative parsing: maybe outreal of f is... no.

New theory: MARST does not do text substitution; it uses dynamic scoping via thunks with variable capture. In the inner call, f (Q = i*10+j): the i and j of Q bind dynamically to whatever is current: i → inner loop variable? Observed f values are constant per group and equal to outer loop variable v...

Ugh, let me just brute force it: write a test that outputs in a cleaner format (each output on its own labeled line) and run it in several configurations.

Actually, hmm, another parsing: group v=1 lines:
1. "1 : 1"
2. "2 : 1"
3. "3 : 1"
4. "1 : 1 : 1"
5. "2 : 1"
6. "3 : 1"
7. "3"

What if the outer loop is iterating twice?? And there are two nested things... actually, what if the outer loop variable is the inner h?? Due to the text substitution: outer body "for i:=lo...until hi do s:=s+f", f→P="sum(h,1,3,i*10+j)". If i→j substitution is applied to the body: outer loop is "for j:=1 step 1 until 4". Then inner call: inner body substitutes i→h, lo→1, hi→3, f→Q="i*10+j". If substitution is applied to Q with i→h: Q="h*10+j"? Then inner loop: h=1..3, f value = h*10+j varying... doesn't match.

If substitution doesn't touch Q at all (the actual argument isn't rescanned — like a C macro's argument not being rescanned after substitution? In C, macro arguments are rescanned unless parenthesized... complex).

Let me try yet another theory: MARST passes by-name arguments correctly, but identifiers in the text of the by-name argument bind to the enclosing environment at the point of evaluation (dynamic scoping, like Algol's thunks). Then: outer loop variable is formal i (procedure-local, values 1..4? no wait, outer is sum(j,...) so outer formal i corresponds to actual argument "j"...

OK honestly, the observed behavior:
- Outer loop outputs i=1,2,3,4 across groups (first token of groups: 1,2,3,4 — yes, group 1 has lines starting with "1", group 2 with "2"... but wait, group 1 lines 1-3 start with 1,2,3, and line 4 starts with "1"...).

I need a cleaner experiment. Let me make a test that outputs a unique tag per line.

## Turn 5

Interesting! With the expression "0" for f, the nested call sum(j,1,4,sum(h,1,3,0)) is... the nested loops section outputs only 1,2,3,4 — meaning the inner call output nothing! Since f was the constant expression 0, maybe the inner call wasn't evaluated? No — it should be evaluated for each iteration of the outer loop. But in the output there's only one group of 1..4, with a total of just 4 lines. If f is a constant, maybe MARST optimizes/pre-evaluates? Or does f get evaluated... hmm, if f=0 (constant), maybe evaluation of the call by name... no, there are no outputs at all from the inner loop. Does that mean the expression for f was evaluated zero times?! But s := s + f requires the evaluation of f, and that requires the inner call, which should output 3 lines per evaluation.

Wait — could it be that MARST short-circuits: f as a constant... no. Or: the inner call outputs 1,2,3,4 — hmm, actually maybe that's the inner loop! The outer loop variable is... the outer outputs its own formal parameter i. Hmm, in the "nested loops" section only one sequence of 1..4 appears, but what's expected is: the outer outputs 1..4, and each iteration triggers the inner outputting 1..3. Total would be 4 outer lines + 12 inner lines interleaved. What was observed is just 4 lines. So either the inner body wasn't executed at all, or its output got overwritten?

Could it be that... the inner f expression got bound, and evaluated once and cached? No, the inner should output 1,2,3 three times.

Hmm, wait — maybe what happened is: the inner call was evaluated (for each outer iteration? once?), and the inner loop output... but where did those lines go? Maybe outinteger buffers, and the inner output was... no, the output appears.

Wait, maybe I got confused: does the inner sum call inside the by-name expression get evaluated at... f is declared as a real formal parameter. In MARST, real formal parameters default to call-by-name. f := the expression "sum(h,1,3,0)". If f gets evaluated at each use in the outer body → inner outputs 1,2,3 four times. If f is evaluated only once → output is 1,2,3 once. What was observed is neither: the inner output is zero.

Could it be that the observed sequence 1..4 in "nested loops" was actually the inner loop?! The outer loop variable is "j" — but wait, if f is never used, maybe the compiler eliminates the loop... no, s:=s+f does use it.

Hmm, actually the reason the inner wasn't evaluated is because the compiler substituted f... and f=0 is constant... no, even so it should be evaluated at each iteration.

Let me try testing with f that has side effects via a non-constant expression, and count how many times the inner is executed.

## Turn 6

The inner output doesn't appear at all, and the value is 0. That is, the inner call `sum(...)` inside the by-name expression is not executed. Perhaps when the outer procedure receives f as call-by-name, the compiler... actually it might be this: the outer's formal parameter `f` shadows the call. Hmm.

Hypothesis: the MARST compiler treats by-name arguments as text, and when passing `sum(h,1,3,0)` (procedure call) as an argument to a `real` parameter, it might convert it to call-by-value, and the inner call's result is computed only once at the time of the call... but the inner call outputs nothing.

Wait, does the inner call actually execute but the outinteger output inside it gets swallowed?? No, that can't be right.

Or, the inner sum's return value is 0 (sum := s, s=0, since f is constant), and the inner loop runs but... it should output the i values.

Hmm wait, in this last test, the inner f = 2*h (h is uninitialized, maybe 0). The outer's f expression is 2*h: if f is evaluated by-name each time, then h is uninitialized → 0, which matches the output ": 0". The inner call should execute... where does the inner's own output go? If f is a by-name parameter, every use of f in the outer body causes the expression 2*h to be evaluated — but 2*h isn't a procedure call, so no output. I was confusing myself!

In this last test, f was NOT a nested sum call. So no inner output was expected. The value is... h uninitialized → 0? The outer's f = h+i is evaluated each iteration as h+i, with h=0 giving 0. I see.

Back to the earlier probe where the nested sum call output nothing from the inner. In that probe, f = sum(h,1,3,0), and the inner outputs 1,2,3. The output showed only the outer's 1,2,3,4. So the inner really never executed. Why? If f=0... no, the by-name expression sum(h,1,3,0) should be evaluated on every use. Unless MARST's by-name mechanism... evaluates the argument once at the call site? Even then it would still be evaluated once → inner should output 1,2,3.

Unless the MARST compiler evaluates by-name arguments as call-by-value when the expression is a function call? Even then it would still be evaluated.

Or! The inner output got interleaved and... hmm.

Wait, maybe in that earlier probe, the by-name argument for f was bound to a text substitution in the outer body, but the inner procedure's own formal parameter i is shadowing the global variable... no, output should still appear.

Let me reproduce that exact earlier probe: nested call with the inner outputting i. Earlier probe "outer loop / nested loops": the nested section output "1 2 3 4" — I interpreted that as the outer. Maybe that was... the inner. Hmm, if the outer's loop variable j takes values... maybe the outer didn't output anything and...

Actually wait: the outer's loop is `for j := 1 step 1 until 4`, and the body outputs i (the outer's formal parameter i, bound to j). If by-name substitution replaced i with j in the body, the output would be 1,2,3,4. No problem. The inner call inside f never executed because... hmm.

Let me test directly: does a by-name call argument ever get executed?

## Turn 7

Now I see it clearly. The inner call `sum(h,1,3,0)` outputs "1 1 0 / 2 0 / 3 0" — wait no, the inner f is 0, and the inner's loop over h from 1 to 3 outputs the h value and f. Inner call: output of h = 1,2,3. In the trace "1 1 0 / 2 0 / 3 0": the outer's i=1 output... actually each line is: outer outputs i and f. f = sum(h,...). The inner executes, outputs its own line, then returns 0 (s=0? no wait, the inner is sum(h,1,3,0) so f=0; s = 0+0=0, return 0). So per outer iteration: line "i 1 0"? Hmm.

Look at test A: lines:
```
1  1  0 
2  0 
3  0 
0 
2  1  0 
...
```
First line "1  1  0": is this the inner's h=1 with f=0? The inner outputs "h : f" = "1 0" per iteration → 3 iterations giving "1 0", "2 0", "3 0". So the inner call's output is "1 0 / 2 0 / 3 0"? Then the outer should output "1 " + f.

The actual interleaving: outer is about to output the integer i=1, then outputs f, which triggers the inner call, and while evaluating the output expression, it outputs the inner's lines. Order: outer outputs "1 " (no newline), then evaluates f → inner outputs "1 0\n2 0\n3 0"? But the first line displays as "1  1  0" — hmm, three values.

Wait, the inner is sum(h,1,3,0) with f=0, s: outputs outinteger(i)=h, then f=0 → "1 0", "2 0", "3 0", return 0. But the first line shows "1  1  0". That's h=1, then 1, then 0. Hmm, where did this "1" come from?

Maybe the outer is outputting "1 " and f, and f is the inner call, whose output is... no wait. Let me recount: maybe the inner call is being executed multiple times... The pattern of each block is:
"outer_i 1 0 / 2 0 / 3 0 / 0", then the next block "2 1 0 / 2 0 / 3 0 / 0".

Interpretation: The first token of the first line of each block is the outer's i (1,2,3,4). Then "1 0", "2 0", "3 0" are the inner's lines (h=1,2,3, f=0). Then "0" is the outer's f (evaluated inner returns 0).

So line 1: "1 " (outer, no newline) then inner outputs "1 0\n..." — so "1  1  0" = outer's "1 " + inner's "1 0". Then "2 0", "3 0" are the inner's lines. Then the outer's f outputs "0", and the outer outputs "\n". So the outer's line ends with "0 \n". That's consistent!

Great — so the nested calls really are being executed, and it's all correct. The earlier probe where the inner's output appeared to be missing was actually the same thing: output "1 \n2..." hmm, whatever. Key confirmation: A outputs outer i=1..4, and inside each there is the inner h=1,2,3. So nested by-name works!

Then why did my original program get the bounds fault? In the original program, f = sum(h,1,3, a[i,j]*b[j,i]). The outer's loop variable is i, and the expression references the global arrays a and b via i and j. When the outer call is sum(j,1,4, ...), the by-name substitution binds the outer formal parameter j to the actual argument j (global). Then the inner call sum(h,1,3, a[i,j]*b[j,i])... The inner's formal parameter h binds to the global h? The global h is uninitialized. The inner's loop is for h := 1 step 1 until 3, so that's fine. Then it evaluates a[i,j]*b[j,i] — but here i is the inner... wait no, i is the global i, and it's uninitialized? No wait — in the original main program, `i` was used in the for loops that fill arrays before calling sum; the global i ends at 3 (or whatever value the loop left it at). Hmm, but by-name substitution: the inner body's text has i in it... the inner sum has no parameter named i! Its parameters are i, lo, hi, f — yes, i is the first parameter. The inner call sum(h,1,3,expr) binds the inner formal parameter i to the actual argument h (global h, uninitialized). So inside the inner, the formal parameter i is the global h itself, used as the loop variable: for i := lo step 1 until hi → for h := 1 step 1 until 3, fine. Then it evaluates the inner's f = a[i,j]*b[j,i], where the inner i is h (loop 1..3) — fine; j is bound to the outer formal parameter j (global j, loop 1..4) — fine. So there shouldn't be a bounds problem...

Except: by-name substitution is textual, and the inner's `a[i,j]` where i is the inner loop variable... hmm, h is uninitialized global integer = 0? The inner's loop resets it.

Wait, the fault said "value of subscript expression not within declared bounds" in procedure sum, line 9 (the line with `s := s + f`). Which call? b[j,i] with bounds [1:4,1:3]. For b[j,i], j must be 1..4, i must be 1..3. If outer variable j is 1..4 (bound to global j via outer's by-name parameter) and inner i is h 1..3, it's fine. But maybe the problem is: the inner f expression is evaluated in the inner scope where `i` refers to the inner's formal parameter (bound to global h), and `j` refers to... the inner has no j parameter, so it should resolve to the global j, which is bound by the outer's by-name formal parameter... but is global j actually being assigned values 1..4? The outer's formal parameter j is passed by name → by reference → global j is being assigned by the outer's loop. But when the inner call sum(h,1,3,a[i,j]*b[j,i]) is evaluated, the expression's identifiers are... does the compiler substitute the actual argument by name? If f is by-name, its text is evaluated in the caller's context where i is outer formal (bound to global j? no...).

This is getting complicated. Textual substitution problem: the inner's actual argument expression a[i,j]*b[j,i] — here i and j must resolve to the outer loop's variables. In the caller's context (the main program), i and j are globals. The outer call is sum(j,1,4,expr): the outer's formal parameter i is bound by name to the actual argument "j". Hmm wait, in the original code I wrote sum(j,1,4, sum(h,1,3,a[i,j]*b[j,i])) — the outer's first actual argument is j. So the outer formal parameter i → bound to global j. The outer loop is for i (→global j) := 1..4. The inner f expression: a[i,j] — here i is... the inner call sum(h,1,3, a[i,j]*b[j,i]) is evaluated in the outer's scope, where `i` is the outer formal parameter (global j), and `j` is... in the main/global scope, `j` is a global integer, uninitialized at that point? No wait — the original main program declared integer i, j, h. The outer call's actual arguments: j and h are global. The inner f expression uses i and j: the `i` here — in the main scope, i is global... no, in the main scope i is... The main has integer i, j, h declared. The main calls sum(j,1,4, inner). Inside the outer body, i refers to the outer formal parameter. The inner call is written in the main as an actual argument — its expression a[i,j]*b[j,i] resolves in the main scope: i and j are globals. But the main's global j is uninitialized when passed... no, the main passes j as the actual argument, and the outer's loop variable is the outer formal i bound to the global j. So global j gets values 1..4 by the outer loop. Then the inner f = a[i,j]*b[j,i] evaluated inside the inner body: the inner formal parameter i is bound to the actual argument h (global h) — the inner loop sets h=1..3. Then a[i,j]: i is inner formal (global h, 1..3 OK), j: no j parameter in inner scope → global j = outer loop variable = 1..4. b[j,i]: fine.

So why the fault? Maybe MARST's by-name parameter mechanism passes arguments as procedures and does textual substitution in some weird way, or maybe the loop `for i := lo step 1 until hi` leaves i beyond hi? In ALGOL, after a for loop, the variable value is implementation-dependent, but bounds checks happen at access, not after the loop.

Another thought: the fault might be that the inner f expression is evaluated once... the fault trace lists "procedure sum line 9" twice. Maybe when evaluating a[i,j] with j = 0: if the inner's f expression is evaluated lazily and by-name substitution happens in an environment where j is... in the inner call, actual argument for inner's i parameter = h. h is global, initially 0. The inner's loop for i := 1..3 sets h. That's OK.

Hmm, but maybe the real problem is: nested calls share globals — the outer's actual argument for the first parameter is `j`, and the outer's formal parameter i becomes an alias for global j. Inside the outer, the loop uses the outer's lo, hi formal parameters — these are by value. Fine.

Let me test the actual array case in isolation to see which access fails. Print the indices.

## Turn 8

The fault occurred in `outinteger(1, f)` at line 13 — that is, when evaluating f the very first time. So the first evaluation of f = inner sum(h,1,3, a[i,j]*b[j,i]) fails at the index. At that point, what is the inner h loop variable? The inner is called with f being evaluated. The inner formal parameter i is bound by name to the actual argument h. The inner's loop is for i:=1..3 → h=1,2,3. Then f_inner = a[i,j]*b[j,i], and inner's i is h (1..3, OK), j is bound to the outer formal parameter i (bound by name to the global j). But global j is…… the outer's for loop variable is the outer formal parameter i, bound to the global j — meaning global j gets set to 1..4. At the point of the first inner evaluation, global j = 1. So a[h, 1] is fine. b[j, i] = b[1, h] is also fine……

Hmm, but wait: the fault trace shows that outinteger faulted when evaluating f. The fault is a "subscript expression out of range" — probably when evaluating the inner f expression inside the inner's loop: a[i, j] with i=h…… unless the substitution is wrong: perhaps the inner's first formal parameter i gets bound to h, but the expression in the inner's body is…… The inner has no array reference inside its body. The array reference is inside the actual argument text, and should be evaluated in the *caller's* scope, where i and j are global. In the caller scope (the outer procedure body)…… the outer body's scope has formal parameter i (the outer's own first parameter, bound by name to the global j? no, no — the outer's first parameter i is bound by name to the actual argument j, which is the global j. By-name binding means that occurrences of the outer formal parameter i within the outer body refer to the actual argument's variable, i.e. the global j).

So in the outer body's scope: identifier `i` = outer formal parameter = global j. Identifier `j` = global j (since the main declares it). Both are the same global variable! So a[i,j] becomes a[j,j], and b[j,i] becomes b[j,j]. When j is 2,3,4: b[j,j] with second index j=4 > 3 → fault! That's it. The first line printed "1  1" — that's the outinteger(1,i) printing i=……hmm, the first line "1  1 " is the inner h=1 and the f evaluation: a[i,j]*b[j,i] = a[j,j]*b[j,j] = a[1,1]*b[1,1] should work…… and then fault on the next evaluation? The fault trace shows a fault at line 13's outinteger, but only the first line was printed. Actually, the fault might have occurred during evaluation of f at the first outinteger — "1  1 " is printed, then " " — a trailing space suggests that the f output produced "1 " and then faulted? Hmm, "1  1  " — maybe outer i=1? No, the outer i……

Either way: the name collision is the problem — the inner expression's `i` and `j` collide with the formal parameter names. Solution: rename the global variable so it doesn't collide with the summation procedure's formal parameter names (i, lo, hi, f). If I rename the globals to, say, u, v, w…… no wait, the inner expression needs to reference the outer loop's variable. The outer loop's variable is the outer's formal parameter `i` bound by name to some variable — if I pass a globally distinct name that doesn't collide, it should be fine. E.g.: pass sum(p,1,4, sum(q,1,3, a[p... ])) — hmm, but the expression references variables p and q? The outer's loop variable is formal parameter i, bound by name to actual argument p. Inside the outer body, the expression refers to…… the outer body's formal parameter names are i, lo, hi, f. The outer body's `i` = global p. The inner f expression a[p, ...]? The actual argument text is evaluated in the outer body's scope: identifiers p and r (globals) resolve to globals, and globals p gets assigned the outer loop values 1..4.

So: fill arrays with a[u,v] := u+v etc. Then compute sum(p, 1, 4, sum(q, 1, 3, a[p, r? ]))…… hmm, I need two different index variables for the double sum: outer p (1..4) and inner q (1..3). But the inner sum's loop variable is its formal parameter (first one). So inner call sum(q, 1, 3, a[p, s]*b[s, p])? No wait: what I need is Σ_i=1..3 Σ_j=1..4 a[i,j]*b[j,i]. Outer is over j (1..4) via global variable p, inner is over i (1..3) via inner loop variable (formal parameter). But inside the inner body, I can't reference the inner loop variable by name — the expression a[i,j] needs the inner's index i, but the inner index's name is the inner's first formal parameter, which is bound to whatever actual argument I pass. Pass an actual argument that names a variable…… the inner's first formal parameter i is bound by name to that variable and is set to 1..3. Then f = expression containing that variable…… but the expression is written in the outer scope, where that variable is a global. E.g., inner call: sum(q, 1, 3, a[q, p] * b[p, q]) — here `q` is the inner formal parameter i bound by name to global q, set to 1..3. And p = global, set to 1..4 by the outer loop. But p doesn't collide with the outer formal parameter names (i, lo, hi, f) — good. And q, p, r are not formal parameter names. But wait: the inner call is written inside the outer body; the outer body's formal parameter `i` is bound to the global variable we pass as the outer's first argument. If I pass global p as the outer's first argument: sum(p, 1, 4, sum(q,1,3, a[q,p]*b[p,q])). Inside the outer body, formal parameter i → global p. Outer loop sets p=1..4. The inner f expression a[q,p]*b[p,q] is evaluated in the inner body's scope: q = inner formal parameter i → bound by name to global q (loop 1..3). p resolves to…… no parameter named p exists in the inner scope → search outer scope → the outer's formal parameter? Outer has no formal parameter named p, so it resolves to global p.

But note: b[p, q] — b's bounds are [1:4, 1:3]: p is 1..4, q is 1..3, fine. a[q, p]: a's bounds are [1:3,1:4], fine.

Also case 4: 1/(i*(i+1)) — integer division issue! i*(i+1) is integer; in ALGOL 60, 1.0/(i*(i+1)) — a real divided by an integer → fine.

Also case 3 result: sum of a[i,j]*b[j,i]. Let me verify: a[i,j]=i+j, b[j,i]=j-i. Product = (i+j)(j-i) = j²-i². Sum over i=1..3, j=1..4: Σj² *3…… compute: for each j: Σ_i (j²-i²) = 3j² - (1+4+9)=3j²-14. Sum over j=1..4: 3(1+4+9+16) - 56 = 3*30-56 = 90-56=34.

Hmm, wait — but should the collision also affect cases 1/2? Case 1: sum(i,1,10,i*i) — formal parameter i, actual argument expression i*i is evaluated in the main scope where the global i…… is the loop variable. No problem, it worked. Case 2 is fine too.

Actually, a simpler way: for the double sum, pass different actual variables to avoid collision. Let me test the fixed version.

## Turn 9

Line 16 uses `i` in case 1's `sum(i, 1, 10, i * i)` — since I removed the global `i` declaration, case 1's expression `i*i` can't find it. Pass a globally declared variable to case 1. For example, rename the global: declare integer i, j... wait, the collision only happened in case 3. In cases 1 and 2, we were passing an `i` that refers to the global i? If a global i exists, the formal parameter i binds to it by name — since that's the sole use, no problem. So re-add the global but avoid the double-use collision: declare integer u; and use sum(u,1,10, u*u)? Since the formal parameter i binds by name to u, it works with u*u. Let's just declare a global `z` and use it in cases 1 and 2.

## Turn 10

Line 16 references `i` — line 16 is `outreal(1, sum(i, 1, 10, z * z));`. Hmm, the actual argument of the by-name parameter is… no wait, MARST requires a specification in the heading… the error says line 16? Let me count the lines. Line 16: `outreal(1, sum(i, 1, 10, z * z));` — yes, the `i` here is not declared anywhere! In the first program, `i` was a global integer. Even now that I renamed the global to z, I left `sum(i,...)` as-is — but the first actual parameter also has to be an identifier. Pass `z`: sum(z,1,10, z*z) — since the formal parameter i is bound by name to z, it works.

## Turn 11

All four outputs are mathematically correct: 385, H₁₀₀≈5.187..., Σ(i+j)(j−i)=−34, and 1−1/51≈0.9804. Here is the final program:

## Turn 12

(no reasoning)
