# Reasoning of qwen4:35b-a3b · F_tarn · T1 · sample 4

The model's thinking, as returned by Ollama, unedited.

## Turn 1

Let me think through the design. We need a general-purpose summation procedure. The summation term (summand) is written as an expression in terms of the summation index. Since Tarn has call-by-name for unquoted parameters, we can pass an expression... but wait, expressions are values, not names. In call-by-name, a formal parameter not in the value list is textually replaced by the actual parameter. So we can pass a string? No, strings can only be used as actual parameters in further procedure calls.

Better: pass the summand as an expression... but call-by-name requires the actual parameter to be... In Tarn's procedure call syntax, actual parameters can be expressions. If the formal parameter is not in the value list, name replacement happens: the formal parameter is replaced everywhere in the procedure body by the actual parameter text. So if we write a call Sum(`f(i)`, 1, 10) — no wait, that would be string. We should write a call passing the expression directly as an actual parameter. For instance, define:

mib Sum(term, lo, hi); kam term? No — the type of term depends on the summand. Hmm. Type of the sum: result. Sum over i*i yields kam. Sum over 1/k yields dol.

Problem: a single procedure that works with both kam and dol summands. The type of the accumulator... maybe declare the accumulator as dol and the result as dol? But task 1 asks for the sum of i*i = 385, integer. Printing an integer vs real: emitn and emitr. Emitting 385.0 with emitr might show "385". The task says print the number, output only the number. If we output with emitr, it will probably show "385" (up to 12 significant digits). Hmm, risky.

Can we declare the type of the formal parameter as kam? Then the expression 1/k... if k is kam type then k is integer. Hmm, we can force conversion: declare the summand expression such that it works either way. For the 1/k sum, declare a dol variable? Actually the call-by-name substitution: the actual parameter expression is textually substituted. So in the body, term is replaced by e.g. "i*i" or "1/k". The type of the sum depends on the context of term in the body. If the body computes s := s + term with s declared kam, then term gets converted via entier(E+0.5)? Assignment: types must match — for kam variables the expression must be arithmetic; conversion from dol→kam yields entier(E+0.5). This would truncate the 1/k sum. No good.

Alternative: declare the accumulator as dol. Then the kam summand i*i gets added as dol (mixed arithmetic yields dol). The result 385 gets output via emitr → "385". Does the implementation print "385" for 385.0? Usually C's printf %g outputs "385". Probably fine, but the expected output for the checker might expect integers. Risky, but let's think: result 1 is the sum of i*i = 385, which is an integer. Printing "385" — whether via emitn(1, 385) or emitr(1, 385.0), if emitr formats with 12 significant digits it prints "385". That seems fine.

Sum of 1/k for k=1..100 ≈ 5.187377517639621. Sum of 1/(n(n+1)) for n=1..50 = 1 - 1/51 = 50/51 ≈ 0.9803921568627451. Double sum: sum over i=1..3, j=1..4 of (i+j)*(j-i) = sum over i,j of (j²-i²) = sum_i [sum_j j² - 4 i²] = sum_i [(1+4+9+16) - 4i²] = 3*(30) - 4*(1+4+9) = 90 - 56 = 34. Integer.

Now, how does the type of term get declared in the procedure heading? The spec part must specify the type of all formal parameters. If we declare term as type... in this language: kam, dol, hep, gos. If we declare term as dol, the expression i*i (kam arithmetic) is usable in arithmetic positions and converts to dol. kam→dol addition: by rule 3.3.4.1, + yields dol unless both operands are kam. So s stays dol. Good. So the declaration would be `dol term`. Then sum is dol. Result 1 is output with emitr → probably "385". Hmm, but is that acceptable? The expected answer might be the integer "385". emitr prints "up to 12 significant digits" — 385.0 prints as "385". Should be fine.

But wait — does the spec type of a name parameter affect anything? The implementation notes say all formal parameters must be specified. Declaring term as dol just documents the type; with name substitution the type isn't enforced, but the translator might check. If we write Sum(i*i, ...) as an actual parameter and term is dol, does the translator check the type? With call-by-name and text substitution, the expression i*i is arithmetic and can be used in arithmetic positions — probably fine.

But there's a subtlety: in the procedure body we need a for loop: `tiv ix := lo nep 1 lum hi ra s := s + term`. lo and hi: pass as kam by value, or as expressions? Let's pass lo, hi as kam by value (yor). The body uses term (name substitution) and the loop variable.

Nested call: outer Sum(... i ...) with term containing an inner call? Task: double sum via two calls, one nested inside the other. Example:

outer: S := Sum(inner_expr, 1, 3) where the inner expression is an expression in i... but term must be an expression in terms of the index, and the nested call should be a procedure statement... we could pass a function designator? Actually we can nest: define the term as `SumExpr`? Hmm, term is textually substituted, so we can put the entire inner call within the outer term: e.g. outer call Sum(inner_sum_expr, 1, 3)? But inner_sum_expr is an expression in i, and... the inner call Sum(e,1,4) needs an expression e involving i as a free variable. i is the inner loop variable. But the outer loop variable ix is a local variable of the procedure — inaccessible! The substitution of term happens textually within the body, and the loop variable name is fixed in the body. So the nested call: Sum( ... term is an expression containing outer's loop variable ... ). But how do we refer to the outer index in the inner term? If the procedure's loop variable has a unique name (e.g., "sx") and the term expression uses "sx", then when the outer call textually substitutes term="sx*sx" into the outer body's `s:=s+term`, we get s:=s+sx*sx, where sx is the loop variable — it works! For the double sum: inner call Sum(f(sx, sx), 1, 4), where f is... hmm, the inner term must be an expression in terms of the inner loop variable (inner's loop variable is also "sx" — same name, but a different call creates a new body instance? Both calls share the same procedure declaration; the name substitution inserts "sx*sx" or whatever; since both calls substitute into the same body, the loop variable sx is shadowed? Actually, the procedure body is the same code; the outer call creates loop variable sx running 1..3; within the term, there is another activation of Sum, which has its own local sx running 1..4. But term substitution happens within the outer body: outer body contains `s := s + INNER_TERM`, where INNER_TERM is the actual parameter of the outer call. If the actual parameter for the outer call is the inner call itself... but the inner call is a procedure statement, not an expression. However! We can define Sum to define a function designator: assign to the procedure identifier Sum:=... to make Sum a function that returns a value. Then function designators can be nested as actual parameters.

Design:

```
dol mib Sum(term, lo, hi);
  dol term; kam lo, hi;
  ...
  Sum := s
```

Wait — value part `yor` for lo, hi; spec `kam lo, hi`... value parameters must also be specified: `kam lo, hi;` then `yor lo, hi;`. Order: value part before spec part: `<procedure heading> ::= <procedure identifier> <formal parameter part> ; <value part> <specification part>`.

Body:

```
ova dol s; kam ix;
s := 0;
tiv ix := lo nep 1 lum hi ra s := s + term;
Sum := s
eki Sum
```

Call: emit: Sum(i*i term...). The term for call 1: `ix*ix`. But wait, "ix" — is the loop variable name local to each activation? If the procedure body acts like a block, each call creates a fresh local ix? In this translator, probably a single code instance... nested activation with same local names: outer body substituted with term containing inner call `Sum(ix*... )`. Hmm.

Double sum: sum over i of [sum over j of a[i,j]*b[j,i]]. Here i = ix (outer), j = ix2 (inner). Nested call as actual parameter: Sum(Sum(ix*ix,1,4), 1, 3)? No — the inner sum's summand is a[ix,j]*b[j,ix], which requires an expression in j, i.e., `a[ix,ix]*b[ix,ix]`? Wait, if we write the inner term as `a[ix,ix]*b[ix,ix]`, textually: the inner call Sum(a[ix,ix]*b[ix,ix], 1, 4) — substitution: `tiv ix := lo nep 1 lum hi ra s:=s + a[ix,ix]*b[ix,ix]`. Here a[ix,ix] uses the inner ix as both subscripts! But we want a[i,j] with i as the outer index. Problem: the inner loop variable shadows the outer one. The term `a[ix,ix]*b[ix,ix]` uses the inner ix for both — wrong.

Hmm. We need a reference to the outer index in the inner term. The outer loop variable is the local ix of the outer activation. But if the term contains the inner call which re-substitutes... substitution is textual per activation. The inner activation has its own ix. When the outer term textually places the inner call, e.g., outer term = `Sum(a[ix, j?]...` — impossible, the inner term can only use the inner loop variable name "ix", colliding with the outer one.

Solution: use different loop variable names? We can't control the inner body's loop variable name. Unless we give a parameter... no.

Alternative approach: don't rely on the loop variable for the outer index. Instead, make the term a function designator? No — term is substituted textually; the term for the outer call must be an expression using the outer loop variable. If the outer term is the inner call itself: Sum( Sum(X,1,4), 1, 3 ), where X = `a[ix,ix]*b[ix,ix]`. Inner activation: loop ix 1..4, computes sum of a[ix,ix]*b[ix,ix] = a[1,1]*b[1,1]+...= sum (2ix)(0) = 0. Outer term is the inner call, substituted into `s:=s+term` inside the outer body: `s := s + Sum(a[ix,ix]*b[ix,ix],1,4)` — the inner call evaluates with outer's ix?? No! The inner call's term is `a[ix,ix]*b[ix,ix]`, substituted into a new instance of the body, where ix is inner's loop variable 1..4. So the inner sum is always over a[ix,ix]*b[ix,ix] = 0 for each i. Result 0 ≠ 34.

We need the outer index in the inner summand. The inner term is fixed text; it can reference an expression that captures the outer index. Idea: make the term itself a procedure call with no arguments? E.g., define a function that returns the current outer index? Hmm.

Alternative: name the inner loop variable differently — can't.

Another idea: pass the outer index differently. In the inner call, use a term that references a nonlocal variable holding the outer index. For example, use a global kam variable `ii` in the main block, and have the Sum procedure... but the inner term textually uses identifier names. If we make the outer term = `Sum(g, 1, 4)`, where g is... an expression using the inner ix, but we need the outer index value i. The outer term can't reference ix from inside the inner substitution.

Hmm, so a purely text-based approach fails for nesting because of the same fixed loop variable name. Unless: the term for the outer call references the outer loop variable through a name that isn't shadowed. The outer term is substituted into `s := s + term` inside the outer body — the surrounding scope there has ix (outer loop). If the outer term references a name that the inner activation doesn't define... but the inner activation defines its own ix anyway, shadowing.

Wait — what if the inner term doesn't use the loop variable? Impossible.

Alternative trick: make the term an expression calling a function with a term as its argument... same substitution problem.

Different design: the summation procedure takes the summand as a string? Strings can only be used as actual parameters in further procedure calls. Hmm.

Another approach: use a parameter that is itself an expression for the inner call: outer term = expression in outer ix... but the term for the outer call can be anything; the problem is only with the inner term referencing the outer index.

Idea: make the loop variable of the outer activation a different name from the inner. Can't change the body.

Idea: pass the index as a global variable rather than a loop variable? If Sum's loop uses a global variable, nested calls collide even more.

Idea: give the Sum procedure an extra parameter for the index name? Impossible — identifiers aren't first-class.

Idea: parameter delimiter `) <letter string> : (` — a parameter delimiter using a letter string! `<parameter delimiter> ::= , | ) <letter string> : (`. Interesting but doesn't help.

Hmm wait, reconsider: maybe the actual approach is different. The intended nesting: outer Sum with term = an expression in terms of the outer index; to reference the inner sum within the outer term, use the inner call whose term references a[i][j]*b[j][i] — here the inner index is inner's loop variable, and outer's i is...

What if the outer term textually contains an expression using "ix", and the inner loop variable is also "ix"? Text substitution is done by the translator — perhaps the translator handles shadowing systematically ("possible collisions are... avoided by appropriate systematic renaming"). Hmm, the semantics section states that collisions are avoided by systematic renaming, but that's about collisions between inserted identifiers and existing ones. The inner loop variable is part of the procedure body; there's no renaming of it.

Alternative: define two different summation... no, the task demands one general-purpose procedure.

Alternative: avoid name collision by using the loop variable name as an actual parameter expression in a place where substitution can't happen... Actually, here's a thought: what if the term for the outer call doesn't contain the inner call inside a loop context? The outer term is substituted at one location in the body: `s := s + term`. Whatever is in the term is evaluated in the context of the outer body where ix is defined. The term for the outer call can be `Sum(outer_term_text...)`. The issue: the inner term can only refer to the inner loop variable name. But what if the inner term contains the expression using "ix", and the outer activation renames it? No.

New idea: make the inner term an expression using ix, and make the outer index referenceable via a different mechanism: the outer call's term contains an expression like `a[SOMETHING,ix]*...`? No wait, for the outer term the loop variable is the outer's ix, and for the inner it's the inner's ix. Text collision: the outer term is embedded in the outer body (with outer's ix in scope). If the outer term = `Sum(F, 1, 4)`, where F is the inner term text, then in the outer body we see `s := s + Sum(F,1,4)` — but the inner call is a separate activation, its body has its own ix; the F substituted there is text `a[ix,ix]*b[ix,ix]` — evaluated with inner ix. The outer ix is not visible there, unless the inner activation also... no, the inner's block makes ix local, hiding the outer's ix.

What if the inner term text itself is `a[OUTER,ix]*b[ix,OUTER]`, and OUTER is something? There's no way to spell the outer index.

Hmm, unless... the outer term isn't the inner call. Instead, the inner call appears inside the outer term in a position where the outer ix is in scope: the outer term is substituted textually into the outer body. If the outer term = `Sum(T2, 1, 4)` with T2 = `a[ix, ix2]*b[ix2, ix]`? T2 is substituted into the inner body at `s:=s+T2`. In the inner body, ix refers to the inner loop variable. So a[ix,ix2] uses inner ix for both. No.

Key insight: the inner term text is fixed within the inner call. It gets substituted into the inner body, where the identifier for the loop variable is the inner's. Any occurrence of "ix" there is the inner index. So the inner term can never reference the outer loop variable via the name ix... unless there's name resolution: if the translator renames the procedure's locals per call to avoid collisions! Section 4.7.3.2 says collisions between inserted identifiers and those already present are avoided by systematic renaming of the formal/local identifier involved. This suggests that each activation of the procedure gets fresh local names, but the substitution text uses the name as it appears at the call site? I'm going too deep. Let's test empirically.

Actually, the simplest robust approach: make the inner term not need the outer index as an identifier — instead, use an array where the inner index picks the inner dimension and the outer index is... via a different route: the outer term is `S[i]`? We need the outer index in the inner summand.

Alternative approach to nesting: instead of nesting the inner Sum call within the outer term, nest by having the inner call be part of the summand expression that references the outer index through a global variable that the outer loop... but the outer loop is inside the procedure and uses local ix. Unless the outer term can be written as an expression using the identifier for the procedure's loop variable — that's "ix" and gets shadowed.

Hmm wait, what if the loop variable is a nonlocal variable declared in the main program?! If the procedure body declares `kam ix`, it's local and shadows. But what if the loop variable is declared sul (own)? Still local.

What if the term for the outer call doesn't use the loop variable but uses a different variable whose value equals the outer index? Not possible.

OK, another thought: what if the summation procedure takes the summand's argument as... Let me reconsider the substitution model. Call-by-name: "a formal parameter not quoted in the value list is replaced everywhere in the procedure body by the corresponding actual parameter, after enclosing it in parentheses where possible syntactically." So term gets replaced by "(actual)". If the actual is an expression like `a[ix,ix]*b[ix,ix]` written at the outer call site... no wait, that's for the inner call at the outer call site.

Let me think about what nesting actually looks like at the source level:

```
X := Sum( Sum( a[ix,ix]*b[ix,ix], 1, 4 ), 1, 3 )
```

Outer call: term := `Sum(a[ix,ix]*b[ix,ix], 1, 4)` substituted into outer body: `s := s + Sum(a[ix,ix]*b[ix,ix],1,4)`. But here's the point — the inner call is a procedure statement/function designator in the substituted text. When this text is executed inside the outer activation... a function designator calls the procedure → new activation of the body → inner body: `s:=0; tiv ix:=1 nep 1 lum 4 ra s:=s + a[ix,ix]*b[ix,ix]`. Inner ix = 1..4, so the inner sum = Σ a[ix,ix]*b[ix,ix] = Σ (2ix)*0 = 0. And the outer ix is inaccessible. Result: outer sum of 0 over i = 0. Wrong (should be 34).

So a simple approach gives 0. Need a trick.

Trick idea: make the summand a function designator with an extra argument? Define a helper function... but "one general-purpose summation procedure" — presumably can't define helpers? The task says write one general-purpose summation procedure; presumably other identifiers/variables are allowed but no other summation. A helper function that returns the current outer index isn't really a summation.

Trick idea 2: shadowing — what if the inner term uses the name "ix" and refers to the outer index via a variable that isn't shadowed in the inner activation? The inner activation declares ix as local. But what if the inner term text is `a[ix,ix]*b[ix,ix]`, and the inner activation... no.

Trick idea 3: swap the roles. Make the inner call's summand a[i,j]*b[j,i] with j = inner index, i = outer index. For the inner activation to see the outer index, the outer index must be a nonlocal identifier with a different name from the inner loop variable. Outer loop variable is named "ix" (fixed in the body). Inner loop variable is also "ix" — collision. Unless the translator renames locals per activation! Actually, a proper call-by-name implementation renames the inserted identifiers to avoid collisions with locals of the body. If the actual parameter expression contains "ix"... hmm, but the renaming applies to inserted identifiers vs. existing ones: "possible collisions between identifiers inserted through this process and other identifiers already present in the procedure body are avoided by appropriate systematic renaming of the formal or local identifier involved."

So when we insert the actual parameter text, if it collides with a local of the body, the body's local gets renamed? That's a stretch.

Let me step back: maybe it's simpler — the outer term doesn't need the loop variable name. What if the outer term is `Sum(...)*0 + Sum( a2[ix, ix]*... )` — same problem.

Completely different approach to nesting: call the outer Sum with a term containing the inner call, with the inner call's summand referencing arrays indexed by the inner loop variable and... what if the inner call's summand text is `a[SOMETHING,ix]*b[ix,SOMETHING]`... SOMETHING must evaluate to the outer i. What identifiers does the inner activation have? Its locals: term (formal), lo, hi, s, ix, Sum, plus nonlocals from the main program. The main program has variables. If the main program has a kam variable, say "outer_i"... the inner activation sees it as a nonlocal! So:

- Main declares `kam ii;` (nonlocal visible everywhere).
- Outer loop variable: ix (procedure local). Need to copy ix to ii... impossible, the body is fixed.

Hmm, but wait: if the inner term uses a name that resolves to the outer loop variable when evaluated in the inner context... no, the inner context declares ix locally.

Alternative: use different loop variable names — impossible, same procedure.

Unless... the term for the outer call is something that can set a nonlocal variable: side effect? An expression can't assign. But a function designator can assign! Define another function that returns 1? Not a loop.

OK, fundamentally different: what if the outer Sum doesn't loop over i directly but instead the double sum is done as: inner call computes sum over j for each i, and that result needs to be indexed by i... The task says "call the summation procedure twice, one call nested inside the other." Nested call: inner call is inside the outer call's arguments. The natural text:

Sum( f(i, inner_sum(j)), 1, 3 ) where inner_sum depends on i.

If the inner loop variable name = "ix" and the outer is also "ix"... the only escape is that the inner activation renames its loop variable when the body is instantiated for that call — if the translator implements name renaming per call. Honestly, let me test the behavior on the tool. The translator is a real implementation; let's write a program and see.

Actually wait — perhaps simpler: what if the loop variable of the Sum procedure is a formal parameter that is called by value?? No, the loop variable has to vary.

Another idea: loop over a passed variable: `tiv V := lo nep 1 lum hi` where V is a formal parameter, called by name (not by value)! Then the loop variable is the actual parameter expression, textually substituted. So pass a variable as the loop variable: e.g., the procedure signature has a parameter for the controlled variable... hmm, but the loop variable must be assignable; if the formal V is a non-value parameter and we pass a main-program variable "g" as it, the loop assigns to g. Then the outer call: Sum( ... ) loops over g, and the term can use g and the inner call can loop over h (main variable)... but the inner loop variable is still the procedure's internal loop variable name. Hmm, same collision: inner call `Sum(X,1,4)` — X is the inner term, using the inner loop variable, whose name is the same formal V name... if the loop variable name is a formal parameter called by name, then the "tiv V := ..." loop uses the name of the passed actual parameter. So the outer call passes variable G as the loop variable; the term can use G freely. The inner call passes H as the loop variable; the inner term uses H... but the inner term also needs G! The inner term text is written at the outer call site where G is in scope, but the inner term is substituted into the inner body: `tiv V := ...` with V→H... wait, the inner term `a[G,H]*b[H,G]` is textually substituted; the identifier G in the inner term — the inner activation has G as a nonlocal (from main). Does the inner activation have a local G? Only if the inner call passes G as the loop variable — it doesn't, it passes H. So the G in the inner term resolves to the main G! And the inner term uses H as the inner loop variable and G as the outer index.

So the design: the summation procedure has a formal parameter for the loop/controlled variable, called by name (unquoted). Signature: Sum(V, term, lo, hi)? But the implementation notes: all formal parameters must be specified in the spec part, including those called by name. And the type of V: kam or hep — declared in the spec. V is the loop variable: kam. term: declared as dol (or kam?). lo, hi: kam, by value? If lo/hi are by value, we pass expressions like 1, 10, etc. Fine.

But hmm — with call-by-name for V: `tiv V := lo nep 1 lum hi ra ...` — the loop assigns to V which is textually the passed variable. Works.

Also term's type: declare as `dol term` in spec. Outer term for case 1: `V*V` — kam arithmetic; s:=s+term with s dol → dol. Fine.

But wait, can we use the loop variable V as an actual parameter expression in term? term is substituted at `s := s + term`. V → passed variable (e.g., outer G). Good.

Nesting: outer call: Sum(G, G*G, 1, 10) → loop variable G, summand G*G. Double: outer: Sum(G, INNER, 1, 3), where INNER = `Sum(H, a[G,H]*b[H,G], 1, 4)`? Wait, the inner term is `a[G,H]*b[H,G]` with H as the inner loop variable. Inner call: Sum(H, a[G,H]*b[H,G], 1, 4): loop variable H (main variable, kam), term substituted: s:=s + a[G,H]*b[H,G], H loops 1..4, G reads outer G. The inner sum is an expression (function designator) — the type of the Sum procedure identifier: declared as `dol mib Sum`. So the inner call is a dol expression; the outer term = inner call expression; s:=s+term → fine.

Wait, but does the translator do the textual substitution at compile time or runtime? Call-by-name in a translator to C is usually implemented as C macros/lambdas. The implementation is opaque; let's test.

Actually, do we even need V as a passed loop variable? Alternative: term as an expression referring to "ix" that the procedure renames... passing the loop variable is cleaner. But note: the procedure identifier Sum is used as a function designator: `dol mib Sum(V, term, lo, hi);` — the first symbol of the declaration is the declarator: `<procedure declaration> ::= **mib** <procedure heading> <procedure body> | <type> **mib** <procedure heading> <procedure body>`. So `dol mib Sum(...)`. Good — like the euler example: `dol mib fct`? Actually the euler example: `**mib** euler (...);` and `dol mib fct;` appears in the spec part. Example "kam mib Step (u); dol u; Step:=..." — yes, the pattern is confirmed.

Value part: yor lo, hi? lo and hi are kam. If by value, then the call Sum(G, G*G, 1, 10) passes 1, 10 — expressions, fine as value parameters. The spec part must specify all parameters including lo, hi as kam, term as dol, V as kam. Spec syntax: `<specification part> ::= <empty> | <specifier> <identifier list> ; ...` with specifier possibly being kam/dol/etc. So the heading:

`dol mib Sum(V, term, lo, hi); kam V; dol term; kam lo, hi; yor lo, hi;`

Wait, order: value part before spec part, but the spec must include the value parameters? "The specification of formal parameters called by value must be supplied." And "in this part, a formal parameter may not appear more than once." So the spec part: `kam V; dol term; kam lo, hi;` and value part `yor lo, hi;` — but the value part comes before the spec part in the heading. Hmm, then the spec would list lo, hi again — "may not appear more than once" refers to within the spec part; appearance in both value part and spec part... example: `mib Innerproduct (a, b) Order: (k, p) Result: (y); yor k; kam k, p; dol y, a, b;` — here k is in yor and also in kam spec. So OK.

Hmm wait, actually, do we even need lo/hi as value parameters? They could also be passed by name. Simpler: pass everything by name except... let's keep lo, hi by value, kam.

Actually, do we need V (passed loop variable) as a formal parameter? Alternative: loop variable is local "ix" in the body and term refers to... the local name of ix — collision problem for nesting. Passing V solves it because each call supplies its own variable.

Wait, but V is a non-value formal parameter — the substitution inserts the actual variable text into the loop. `tiv V := lo nep 1 lum hi ra` → `tiv G := 1 nep 1 lum 10 ra ...`. Fine.

Then the body:

```
ova dol s;
s := 0;
tiv V := lo nep 1 lum hi ra s := s + term;
Sum := s
eki Sum
```

Hmm — but the substitution of term: term is a name parameter, replaced with the actual parameter. The actual parameter for case 2 is `1/V`? Let's define calls:

Main program block:

```
kam i, j... 
```

Actually main needs arrays: kam a[1:3,1:4]; kam b[1:4,1:3]; fill a[i,j]=i+j, b[j,i]=j-i. Loop variables: main can use the Sum loop variables directly: pass main variables as V. Declare `kam g, h;` in main.

Calls:
1. emitr(1, Sum(g, g*g, 1, 10))? Wait — V is kam; g is kam. term = g*g, kam arithmetic → term substituted into `s := s + g*g`: s is dol, g*g is kam → + yields dol. s is dol. Sum returns dol 385.0. emitr prints "385". Good.

2. Sum(h, 1/h, 1, 100) — term `1/h`: h is kam, 1/h → / yields dol. s := s + 1/h, s dol. Good.

3. Sum(g, Sum(h, a[g,h]*b[h,g], 1, 4), 1, 3) — the outer term is the inner call (function designator, dol). s := s + inner. Inner loop: inner term `a[g,h]*b[h,g]`: g kam, h kam → kam; fine. Wait — the inner call's V is h, term is `a[g,h]*b[h,g]`. But the inner term is substituted into the inner activation of the body: `s := s + a[g,h]*b[h,g]`, where inner s is... each activation has its own local s? In C translation, the procedure body is one function; recursion handles locals. But call-by-name V: if V is textually substituted, the body becomes `tiv h := lo nep 1 lum hi ra s := s + a[g,h]*b[h,g]` — but the same body function is used for both the outer and inner activations; the outer passes V→g, the inner V→h. With textual substitution in a single function... how does the translator implement name parameters? Probably generates separate code per call site, or uses function pointers. If the body is compiled once with the formal V as a parameter... with V as a name parameter, the loop variable assignment `V := ...` would need a pointer to the actual variable. The translator probably handles this. Let's test.

Potential pitfall: nested call in term — does the translator substitute text at compile time? Anyway, let's write the program and test.

4. Sum(h, 1/(h*(h+1)), 1, 50) — h kam: h*(h+1) kam; 1/... → / yields dol. Good.

Output: emitr(1, result). But result 1 = 385 — print as real "385". Result 3 = 34 → "34". Results 2, 4 with 12 significant digits: 5.18737751764, 0.980392156863.

Hmm, is it OK to print 385 with emitr? "Up to 12 significant digits" → "385". Should be fine.

But wait — should the sum in case 1 be an integer? The expected output might be checked numerically; "385" == "385". Fine.

Another consideration: `1/h` — h is kam; unary minus in 3.3.4? No. Division with kam operands: / yields dol, correct real division. Good.

Another consideration: value part `yor lo, hi` — the call passes literal 1, 10; converted to kam. Fine.

Also the spec part must specify V and term. V: kam, term: dol. But term is sometimes a function designator of type dol — fine, and sometimes kam arithmetic; in `s := s + term` with s dol: kam+? Actually term alone: `s := s + term` — the expression `s+term` is arithmetic; kam term is allowed anywhere dol is expected. OK.

Hmm, does the translator type-check term as dol? We declared it dol; using it in an arithmetic expression is fine.

Wait, but for case 1 term = g*g: we pass an expression where a dol-type formal is expected — kam expression, automatically convertible. Probably fine.

Let's also recheck the for statement: `tiv V := lo nep 1 lum hi ra` — V is a name parameter → substituted with g. `tiv g := 1 nep 1 lum 10 ra`. The step-until element semantics are given in 4.6.4.2. Fine.

Also `Sum := s` assignment to the procedure identifier, and use as function designator Sum(...). Good.

Edge: parameter delimiters `,` in the call — actual parameter list separated by commas. OK.

Now let's write the program:

```
dol mib Sum(v, term, lo, hi); kam v; dol term; kam lo, hi; yor lo, hi;
ova dol s;
s := 0;
tiv v := lo nep 1 lum hi ra s := s + term;
Sum := s
eki Sum;

ova kam g, h;
kam a[1:3, 1:4], b[1:4, 1:3];
tiv g := 1 nep 1 lum 3 ra tiv h := 1 nep 1 lum 4 ra a[g,h] := g+h; b[h,g] := h-g;
...
```

Wait, a[g,h] := g+h — two assignment statements separated by `;` inside the ra body: `ra a[g,h]:=g+h; b[h,g]:=h-g;eki;eki`. The body of the for statement is the statement following ra — a sequence needs an ova...eki. Do it this way: `tiv g:=... ra ova a[g,h]:=g+h; b[h,g]:=h-g eki eki`.

Then:
- emitr(1, Sum(g, g*g, 1, 10)) — wait, g's value after the loop is undefined (3? per 4.6.5 undefined upon termination). Doesn't matter, Sum doesn't use g outside the loop.
- emitr(1, Sum(h, 1/h, 1, 100)); emits(1, "\n")?

Output per line: emitr followed by a newline. `emits(1, "\n")`.

Hmm wait — actually for case 1, maybe it's better to print the integer? The result of Sum is dol. Print with emitr → "385". Good.

- Double: emitr(1, Sum(g, Sum(h, a[g,h]*b[h,g], 1, 4), 1, 3));
- Case 4: emitr(1, Sum(h, 1/(h*(h+1)), 1, 50));

Potential issue: `1/h` when h is kam — `1/h` is kam/dol division? 1 is kam, h is kam → / yields dol. Fine.

Potential issue: nested function designator as an actual parameter — actual parameters can be expressions, fine.

Potential issue: call-by-name for v with different actual parameters in different calls to the same procedure — if the translator generates one body with v as a macro parameter, the body is instantiated per call site. The outer term contains a call to the same procedure at another call site — recursion in C is fine.

Let me write it and test. Also ensure the file ends with a newline (the tool probably handles it).

One concern: the spec part requires all formal parameters to be specified — including v, term, lo, hi. Spec part order: write `kam v; dol term; kam lo, hi; yor lo, hi;` — wait, the value part must come before the spec part in the heading: `<procedure heading> ::= <procedure identifier> <formal parameter part> ; <value part> <specification part>`. So: `dol mib Sum(v, term, lo, hi); yor lo, hi; kam v; dol term; kam lo, hi;` hmm, the value part is `yor lo, hi;` — is that "yor <identifier list> ;"? Yes.

Then the body.

Let me write the complete program:

```
dol mib Sum(v, term, lo, hi); yor lo, hi; kam v; dol term; kam lo, hi;
ova dol s;
s := 0;
tiv v := lo nep 1 lum hi ra s := s + term;
Sum := s
eki Sum;

ova kam g, h;
kam a[1:3, 1:4];
kam b[1:4, 1:3];
tiv g := 1 nep 1 lum 3 ra ova a[g,h] := g + h; b[h,g] := h - g eki eki;
emitr(1, Sum(g, g*g, 1, 10)); emits(1, "\n");
emitr(1, Sum(h, 1/h, 1, 100)); emits(1, "\n");
emitr(1, Sum(g, Sum(h, a[g,h]*b[h,g], 1, 4), 1, 3)); emits(1, "\n");
emitr(1, Sum(h, 1/(h*(h+1)), 1, 50)); emits(1, "\n")
eki
```

Wait: `kam a[1:3,1:4]` — array declaration syntax: `<array declaration> ::= <local or own type> **gos** <array list>`. So kam arrays need the gos declarator: `kam gos a[1:3,1:4]`. Actually the default type for gos is dol; kam gos is allowed. So: `kam gos a[1:3,1:4]; kam gos b[1:4,1:3];`. Or declare kam a[...], but then the declarator kam is needed.

Also, multiple declarations in the main block: type declarations, array declarations are statements/declarations separated by `;` in the ova...eki block head. Block head: `<block head> ::= ova <declaration> | <block head> ; <declaration>`. Declarations are separated by semicolons. Fine.

Concern about `Sum := s` — assignment to the procedure identifier as a left part; requires the procedure to be declared as dol mib — done.

Another concern: `emits(1, "\n")` — the string uses double quotes.

Also: can `Sum(...)` be used as an expression inside an actual parameter? Yes, function designator is an expression.

Let me test.

## Turn 2

Interesting — "a semicolon was found after the program" at line 12: did the program terminate early? Line 12 is `emitr(...Sum(g, g*g...)`. Hmm, "invalid start of program" — perhaps the translator interprets a top-level `mib` declaration as a precompiled unit that must be separated from the main program? Maybe the issue is: after the procedure declaration `eki Sum;`, the translator expects the program to be a single block, and the trailing `;`... Actually, the error says a semicolon was found after the program — line 12? Line composition: is line 1 `dol mib Sum...`? Actually the entire first line is the heading + the beginning of the body. Let me count the lines: line 1: `dol mib Sum(v, term, lo, hi); yor lo, hi; kam v; dol term; kam lo, hi;`, line 2: ova, line 3: s:=0, line 4: tiv..., line 5: Sum:=s, line 6: eki Sum;, line 7: blank line, line 8: ova kam g,h, line 9: kam gos a..., line 10: kam gos b..., line 11: tiv..., line 12: emitr...Sum(g, g*g...).

Hmm, "a semicolon was found after the program" at line 12 — that's strange. Perhaps the parser got stuck much earlier and misinterpreted something. The error is an "invalid start of program" at lines 12–16, which are the emitr lines. The translator is probably compiling line by line: a program is either a block or a precompiled procedure. It parsed `dol mib Sum(...)...eki Sum` as a program (a procedure?), then found a semicolon after it. That is, the leading procedure declaration may have been treated as a complete "program" and terminated. Maybe procedures have to be inside the main block? Or does the translator treat a top-level mib declaration as an independent unit and require it be separated some other way?

In the euler example, the procedure was declared and then the program continued. Perhaps the issue is: `eki Sum;` — the `;` after Sum ends the procedure declaration, then the next `ova` block becomes the main program, and `Sum` is... but the error says the error is at the emitr lines. Hmm.

Maybe the problem is `emits(1, "\n")` or `emitr(1, ...)`: standard procedures are used as procedure statements / function designators. `emitr(1, x)` as a statement should be fine. But the error "invalid start of program" on each emitr line... The translator says "the program's standard output...", hmm.

Wait — maybe the issue is: `Sum := s` — assignment to a procedure identifier within the body; fine.

Perhaps the real issue is: the procedure declaration has to be terminated, and after that the main block is the program, but the translator only accepts a program as "either a single block, or a sequence of procedure declarations followed by a block"? The error starts at line 12. Actually, maybe it's parsing line by line: it successfully parsed lines 1–6 as a "precompiled procedure" (the mib declaration) and the program ended? "A semicolon was found after the program" — that means the entire program is considered complete after `eki Sum;`?? And lines 7–16 are junk. But the junk lines are the main block — they should be valid. Unless... the main ova block starting at line 8 parsed fine, but the emitr statement failed?

Let me test a minimal program: just the procedure + a main block that calls it.

## Turn 3

Interesting — the simple version works! Difference from the first failure: I used `kam gos a[1:3,1:4]; kam gos b[1:4,1:3];` and a for statement. The error was at line 12 = the emitr line. Wait, in the first attempt "semicolons found after program" was at line 12, but the program was 16 lines. Hmm, actually maybe the line count is different. Let me recount the first program: the lines are... whatever. The simple version works. Maybe there was some parsing issue in the first program, perhaps at `tiv g := 1 nep 1 lum 3 ra ova a[g,h] := g + h; b[h,g] := h - g eki eki;` — no, the error was at a later line.

Anyway, let me incrementally build up the whole program and test it.

## Turn 4

Error on line 11. Counting the lines: 1: dol mib..., 2: ova dol s; 3: s:=0; 4: tiv...; 5: Sum:=s; 6: eki Sum;; 7: ova kam g,h; 8: kam gos a...; 9: kam gos b...; 10: tiv g...; 11: emitr line. Hmm, "semicolon found after program" on line 11? Weird. Could the problem be the array declaration syntax `kam gos a[1:3,1:4]`? Or does the parse fail earlier and "program" ends somewhere?

Wait — the error says "invalid start of program" on lines 11–14, and on line 11 "semicolon found after program". So the translator thinks the program ended at line 11. Maybe the issue is: a block inside ova is fine but… hmm. In a simple program that succeeded, everything fit. Let's try binary search: add just one emitr line at a time.

Actually, maybe the issue is: `Sum(h, 1/h, ...)` — 1/h at kam h… that shouldn't matter.

Or the array declaration line? Let me try testing the array part alone.

## Turn 5

In other words, the array part fails. The "semicolon after the program" warning occurs at line 5 (the emitr line). So the translator thinks the program ended at line 4? The problem might be in `kam gos a[1:3,1:4];` — array declaration syntax: `<local or own type> gos <array list>`. Maybe `kam gos` needs to be parsed differently, or maybe the array bounds are... Let me test just the array declaration alone.

## Turn 6

Arrays work. In other words, either the problem lies in multiple gos declarations on separate lines, or perhaps the compound `ova a[g,h] := g+h; b[h,g] := h-g eki eki` — this was in the failing test. Let's test with two array declarations and a nested for loop.

## Turn 7

In other words, a `for` statement that uses `ova ... eki` internally seems to be unparseable in this form — the translator complains that "equal numbers of 'ova' and 'eki' brackets were found," and then fails. Probably the grammar of for statements in this translator is stricter: `<for clause> <statement>`, where statement includes compound statements. But maybe a nested compound statement after a for clause needs parentheses? Or maybe it's a newline problem. Let me try putting the ova on the same line, or wrapping it in parentheses. Actually, maybe the parser is confused about the difference between the for body statement "ova ... eki" and "eki" — could it be that it's parsing the first `eki` as terminating the for statement, and then the following `eki` ends up closing the outer ova, leaving extra content behind? No — the error says "equal numbers of 'ova' and 'eki' brackets were found." This suggests it parsed ova=eki but found extra… strange.

For now let me just try several variations.

## Turn 8

Interestingly, the first one failed: a for statement containing a single statement `a[g,g] := g eki`. Hmm, "found the same number of 'ova' and 'eki' brackets" — maybe the for body here is being parsed strangely: `tiv g:=1 nep 1 lum 3 ra a[g,g]:=g eki` — maybe a subscripted assignment `a[g,g] := g` is being parsed as... Actually, wait, in the first variant the for body is `a[g,g] := g`, followed by `eki`. Error on line 2? The whole thing is 2 lines. Second variant, two statements inside `ova` — that compiled without issue! So the problem is with a for statement whose body is a single simple assignment statement. Maybe `a[g,g]:=g eki` — hmm, `g:`... no, that's not it.

Maybe the problem is: in `tiv ... ra a[g,g]:=g`, when `g` follows after `a[g,g]:=`... or maybe it's because of label ambiguity: `a[g,g]:=g` — hmm.

Wait, actually maybe the problem is with `lum 3 ra a[g,g]`: the for list element is... maybe it's `ra a[`... no, that's not it either.

Let me test: a for whose body is a single assignment to a simple variable.

## Turn 9

In the first variant, x := x + g didn't produce output? It compiled successfully, but stdout is empty. Wait, in the first test the output is blank. Hmm — the for statement `tiv g := 1 nep 1 lum 3 ra x := x + g` is followed by a newline, then `eki emitn(1,x)`. The output was blank… emitn should output "6 ". Maybe the for statement consumed everything up to… Hmm, actually maybe the for statement body is `x := x + g` and then… the next line is `eki emitn(1,x)`. Strange — empty output means emitn wasn't executed? Or does the whole program parse differently: the for statement body is `x := x + g` and then… actually, maybe emitn(1,x) was executed but emitted… no, if it were emitn it should output.

Wait, maybe the for statement is: `x := x+g \neki 1 lum 3 ra ...` is parsed and x gets incremented and then… the output is empty, meaning nothing was emitted. Maybe `emitn(1, x)` after `eki` — the outer block closes after the for statement, and the final `emitn(1, x)` is outside the block… it should still execute though.

Hmm, the second variant: the output is blank again. a[1,1] should be 1. Something is swallowing the last statement. Is `eki` functioning as…? Hmm, maybe the trailing statement after `eki` isn't being executed because the translator treats everything after `eki` as…? No, actually the program is `ova ...; for ...eki emitn(...)`. If the for body absorbs `eki` (as a terminator)… no, that's not it.

Wait — maybe the problem is that in the for list element `g \neki 1 lum 3 ra`, the parser parses `lum 3 ra x := x+g` — and then at line start… hmm.

Let me try a simple test: `ova kam x; x:=5; emitn(1,x)` and `ova emitn(1,7) eki`.

## Turn 10

Need to figure out why the previous full program failed. From my testing:

1. Simple program: `dol mib Sum(...); ... eki Sum;` followed by `ova kam g; emitr...` worked, and output 385.
2. Adding `kam gos a[1:3, 1:4]; kam gos b[1:4,1:3];` and a for loop to fill the arrays produced an error: "invalid start of program or precompiled procedure" and "semicolon found after program".

Hmm, the pattern of failure: in test 4 (two gos arrays inside the ova block after procedure declarations), errors on lines 5–6. In test 5, `ova kam g, h; kam gos a[...]; kam gos b[...]; ...` also failed similarly on line 5 (the gos line).

But test 6's `ova kam gos a[1:3,1:4]; emitn(1,a[1,1])` worked (as a complete program). And test 8 with two gos arrays also worked: `ova kam gos a[1:3,1:4]; kam gos b[1:4,1:3]; emitn...` output 0. So the declaration `kam gos a[...]; kam gos b[...]` works on its own.

The failing case: after a top-level procedure declaration `dol mib Sum(...) ... eki Sum;` — the translator appears to accept a file consisting of procedure declarations followed by a single block. Errors like "invalid start of program or precompiled procedure" occur on lines containing `kam gos` declarations. Interesting — maybe the translator's parsing of a file containing a top-level mib declaration requires only declarations + block... but `kam gos` inside the block failed.

Actually, in test 4 the error was on line 11 (`emitr(1, Sum(g,...))`? no — line 11 in test 4's program... test 4's program: line 1 mib, line 2 ova, line 3 s:=0, line 4 tiv, line 5 Sum:=s, line 6 eki Sum;, line 7 ova kam g,h;, line 8 kam gos a, line 9 kam gos b, line 10 tiv fill, line 11 emitr Sum... line 12 emitr 1/h. Hmm, errors: line 11 warning semicolon after program; lines 11–15 errors. Wait, does the line number differ from my numbering? Test 4's program:

1: dol mib Sum...
2: ova dol s;
3: s := 0;
4: tiv ...
5: Sum := s
6: eki Sum;
7: ova kam g, h;
8: kam gos a[1:3, 1:4];
9: kam gos b[1:4, 1:3];
10: tiv g ... fill
11: emitr(1, Sum(g, g*g, 1, 10)); emits(1, "\n");
12: emitr(1, Sum(h, 1/h, 1, 100)); emits(1, "\n");
13: emitr(1, Sum(g, Sum(h,...)...)); ...
14: emitr(1, Sum(h, 1/(h*(h+1)), 1, 50)); ...
15: eki

Errors start on line 11. Hmm, but the earlier successful test output 385 with `emitr(1, Sum(g, g*g, 1, 10)); emits(1, "\n")` on a single line followed by `eki`. So the call Sum(g, g*g, 1, 10) worked as a statement. In test 4, line 11 is `emitr(1, Sum(g, g*g, 1, 10)); emits(1, "\n");` — same content but followed by more lines. The "semicolon found after program" warning on line 11 suggests that the translator thinks the program ended at line 10! That is, after the fill loop `...eki eki;` — the double `eki` terminated the program: the inner `eki` closed the inner ova (inside the for body), and the second `eki`... wait, my fill line: `tiv g := 1 nep 1 lum 3 ra ova a[g,h] := g + h; b[h,g] := h - g eki eki;` — the `;` after the second eki. In successful test 8, `tiv ... ra a[g,g] := g\n` was on its own line... hmm, test 8's successful case (from my message: "ova kam g; kam gos a[1:3,1:4]; tiv g := 1 nep 1 lum 3 ra a[g,g] := g\n\neki" — wait, that test... let me recall which tests succeeded.

From the tool results:
- Test A (first): full program → error.
- Test B: mib Sum + `ova kam g; emitr(1, Sum(g, g*g, 1, 10)); emits(1, "\n")` + `eki` → success, output 385.
- Test C: `ova kam g; emitr(1,1)...eki` → success.
- Test D: full program again → error (line 11 warning semicolon after program).
- Test E: `ova kam g,h; kam gos a; kam gos b; tiv fill; emitr a[1,1]...` → error line 5.
- Test F: `ova kam gos a[1:3,1:4]; emitn(1,a[1,1])` + eki → success, output 0.
- Test G: `ova kam gos a...; a[1,1]:=7; emitn...` → success, output 7.
- Test H (parallel pair): two gos arrays + emitn → success, output 0. Test I: `ova kam g; kam gos a; tiv g:=1 nep 1 lum 3 ra a[g,g]:=g` with a single line + newline... actually, the pair I sent: first variant `... ra a[g,g] := g\neki emitn...`? Let me check: I sent two parallel calls: one `ova kam g; kam gos a[1:3,1:4]; emitn(1, a[1,1])` +eki → output 0, and another containing the for loop and single line ending with `eki`... actually, looking at the transcript: after the "two gos arrays" test, I sent `ova kam g; kam gos a[1:3,1:4];\ntiv g := 1 nep 1 lum 3 ra a[g,g] := g\n` → failed with "equal number of ova and eki brackets"?? Wait, that program had only one ova and one eki... hmm, no — the failing ones said "equal number of 'ova' and 'eki' brackets found".

Actual sequence: after Test E, I sent two tests in parallel: `ova kam gos a[1:3,1:4]; emitn(1, a[1,1])\neki` and `ova kam gos a[1:3,1:4]; a[1,1]:=7; emitn(1,a[1,1])\neki` — both succeeded (outputs 0 and 7). Then two more: `ova kam gos a...; kam gos b...; emitn(1,a[1,1])\neki` → 0 and `ova kam g; kam gos a[1:3,1:4];\ntiv g := 1 nep 1 lum 3 ra a[g,g] := g\n\n` hmm.

The actual calls used in the transcript:
1. First message: full program → error.
2. Second message (parallel): mib+block simple → 385 success; simple emitr → success.
3. Third message: full program → error.
4. Fourth: `ova kam g, h; kam gos a; kam gos b; tiv fill; emitr...` → error line 5.
5. Fifth (parallel): `ova kam gos a[1:3,1:4]; emitn(1,a[1,1])\neki` → 0; `ova kam gos a[1:3,1:4]; a[1,1]:=7; emitn(1,a[1,1])\neki` → 7.
6. Sixth (parallel): `ova kam gos a; kam gos b; emitn(1,a[1,1])\neki` → 0; `ova kam g; kam gos a[1:3,1:4];\ntiv g := 1 nep 1 lum 3 ra a[g,g] := g\n` — result was... the results shown: one output 0, the other failed with "equal number of 'ova' and 'eki' brackets found"? Wait, the sixth message had two invokes; results were "0" success and "equal number of ova and eki" error? Hmm, actually no — looking back at the conversation: the sixth invoke pair had `ova kam gos a...; kam gos b...; emitn(1, a[1,1])\neki` → output 0 and `ova kam g; kam gos a[1:3,1:4];\ntiv ... := g\n` → error "equal number of ova and eki brackets found"? The shown result was only the outputs; let me reread the given transcript.

Actually, I can't fully reconstruct it; but the key data:
- Filling arrays with `tiv g := 1 nep 1 lum 3 ra a[g,g] := g` failed with "equal number of 'ova' and 'eki' brackets found" — that program was `ova kam g; kam gos a[1:3,1:4];\ntiv g := 1 nep 1 lum 3 ra a[g,g] := g\n` — it had one ova, no eki... but the error says equal number of ova and eki. Weird. Could it be... `kam gos` — wait, `gos` is fine. Hmm, "equal number of ova and eki brackets" is a check: the program must have equal numbers? The test that failed there was the one ending in `a[g,g] := g` — hmm.

And then `ova kam g, x; x := 0; tiv g := 1 nep 1 lum 3 ra x := x + g\n\neki emitn(1, x)` → success 6. So for loops work, but the structure matters: in that successful test the for loop was the last statement before `eki`, and `emitn` was on the line after `eki`? Wait, no — that test was `...ra x := x + g;\nemitn(1, x)\neki`? Actually looking at the last pair of the transcript: `ova kam g, x; x := 0;\ntiv g := 1 nep 1 lum 3 ra x := x + g;\nemitn(1, x)\neki` → output 6. Hmm, wait, but the last result shows two results: first `ova kam x; x:=5; emitn(1,x)` (no eki) → "missing eki" error; second multi-line for → 6 success.

OK, rather than reverse-engineering the parser quirks from memory, the safest path is: the very first simple test (Test B) compiled and ran: procedure declaration + a block containing emitr calls. The failing cases consistently involved array declarations `kam gos` combined with... Test E failed at line 5 `kam gos a[1:3, 1:4];` — with "warning: semicolon found after program" on line 11? No, Test E's warning was on line 5? Test E's transcript: errors on lines 5–6: "invalid start of program or precompiled procedure" ×3 on line 5 and ×1 on line 6, warning on line 5? Actually Test E showed: line 5 warning semicolon after program? Let me reread: Test E result:

```
prog.tarn:5: warning: semicolon found after program
prog.tarn:5: error: invalid start of program or precompiled procedure (×3)
prog.tarn:6: error: invalid start of program or precompiled procedure (×1?)
```

Hmm, no — Test E (the 4th message) errors: line 5 warning, ×3 invalid start on line 5, ×1 invalid start on line 6. Was Test E's program line 5 `kam gos a[1:3, 1:4];`? Let me count Test E:

1: `ova kam g, h;`
2: `kam gos a[1:3, 1:4];`
3: `kam gos b[1:4, 1:3];`
4: `tiv g := 1 nep 1 lum 3 ra ova a[g,h] := g + h; b[h,g] := h - g eki eki;`
5: `emitr(1, a[1,1]); emits(1, "\n"); emitr(1, b[1,1]); emits(1, "\n")`
6: `eki`

Warning on line 5: "semicolon found after program" — so the program ended at line 5! That means the parser considered the program complete after the `emitr(1, a[1,1]); emits(1, "\n")` line. Why? Because line 4 contains `ova ... eki` — the internal ova/eki pair... the outer `ova` on line 1 and the final `eki` on line 6. But the `ova` inside the for body on line 4 and the `eki` immediately after it close internally. Then why did the program terminate on line 5?

Hmm, maybe: the translator handles top-level "program or precompiled procedure" — the file is parsed as a sequence of top-level blocks/procedures; the error "invalid start of program" appears at positions where a new top-level unit is expected. Maybe the translator is line-oriented in some way? The `;` after the internal `eki eki;` on line 4 — maybe the parser matched the ova on line 1 to the first eki on line 4, and the second `eki` on line 4 closed... no.

Alternate theory: the translator parses a block `ova ...eki`, and a top-level `;` after a block is invalid ("semicolon found after program"). In the failing full program, the warning appears on the first line following the line where... The warning is on line 11 in the full program, on line 5 in Test E — the warning is... line 4 of Test E ends with `eki eki;`. Line 5 emits the error. Hmm, so the program is recognized as ending after line 4 (the for with the double eki). The parser matched: ova on line 1 ↔ first `eki` on line 4; second `eki` on line 4 — is it treated as a top-level eki closing...? And the `;` after that → "semicolon found after program". So the pairing of ova/eki: the `ova` inside the for body on line 4 was not matched with the `eki` inside the for body! Maybe because... the for statement body `ova a[g,h] := g + h; b[h,g] := h - g eki` — that's a compound statement `ova <compound tail>`, and the compound tail: `<statement> ; <compound tail>` or `<statement> eki`. That should parse fine. But the parser perhaps got confused by `ra ova` — no.

Hmm, wait — maybe the issue is: the declaration `kam gos a[1:3, 1:4];` — the translator requires array declarations in this form... Test H succeeded with `ova kam gos a[1:3, 1:4]; kam gos b[1:4, 1:3]; emitn(1, a[1,1])\neki` output 0. So the declarations are fine.

So the difference in Test E: the for loop with `ova ... ; ... eki` inside the for body, on the same line as the for clause, ending with `eki eki;`. Let me look at the other successful for test: `ova kam g, x; x := 0;\ntiv g := 1 nep 1 lum 3 ra x := x + g;\nemitn(1, x)\neki` → 6. Simple assignment in the for body works.

And the failing one: `ova kam g; kam gos a[1:3,1:4];\ntiv g := 1 nep 1 lum 3 ra a[g,g] := g\n` — "equal number of ova and eki brackets found"?? That program had one `ova` and zero `eki`... unless `gos` contains...? No. Wait, "equal number of 'ova' and 'eki'" — that error usually means extra brackets. One ova, zero eki = not equal → but the error says equal found? Maybe that error message appears when counts don't balance and... confusing.

Wait, actually that test was `ova kam g; kam gos a[1:3, 1:4];\ntiv g := 1 nep 1 lum 3 ra a[g,g] := g\n\n` — hmm, did I write that? The transcript's sixth invoke was `ova kam g; kam gos a[1:3,1:4]; emitn(1, a[1,1])\neki` → 0. And... hmm.

Let me stop reconstructing and just design a final program that avoids the risky syntax: avoid nested `ova` inside a for body on one line, and avoid trailing `;` after `eki`. Write each statement on its own line, end the program with an `eki` without trailing semicolon... but wait, the final `eki` closes the outer ova; a program is a block; per the implementation notes the source file must end with a newline — fine.

Known good patterns:
- Test B: full procedure + block:
```
dol mib Sum(v, term, lo, hi); yor lo, hi; kam v; dol term; kam lo, hi;
ova dol s;
s := 0;
tiv v := lo nep 1 lum hi ra s := s + term;
Sum := s
eki Sum;
ova kam g;
emitr(1, Sum(g, g*g, 1, 10)); emits(1, "\n")
eki
```
Worked (output 385). Note the trailing `eki Sum;` — the procedure ends with `eki Sum` (a procedure statement that calls it? Actually `eki Sum` is a compound statement followed by a procedure statement Sum; with a semicolon after? There was no semicolon after `Sum`). Then a newline, `ova kam g;` starts the main block. So a file can contain mib declarations, then a main block. Good.

Now what's needed: filling the arrays and double-nested Sum calls. Failure mode to avoid: probably the compound statement in the for body `ova ...; ... eki` combined with a following statement on the same line? Risky. Alternative for filling arrays: use a while element? `tiv g := 1 dap g <= 3 ra ...` — but the dap element assigns V := E each iteration... that's a while loop: L3: V := E; if ¬F goto end; S; goto L3. So `tiv g := 1 dap g<=3 ra ...` reassigns g:=1 each iteration — infinite. No good.

Better: avoid ova inside the for body by wrapping the body differently? A for statement is `<for clause> <statement>` — the statement could be a block: `tiv ... ra ova ...; ...eki` is a compound statement; that's what I did. Maybe it's fine in itself, and the problem was the `;` after the double eki on that line, or the combination with the following line.

Actually, wait — Test E failure: the warning "semicolon found after program" is on line 5, meaning the program ended on line 4. So the parser treated the whole thing up through the end of line 4 as a complete program. The pairing of ova/eki: outer ova on line 1 + ... first eki on line 4 closes the outer? Then the second `eki` on line 4 is unpaired — an error? Then `;` → "semicolon found after program". So the parser failed to see the `ova` inside the for clause+body. Perhaps: `... lum 3 ra ova a[g,h] := g + h; b[h,g] := h - g eki eki;` — hmm, why would it fail? Maybe the for list parsing consumed oddly: for list element is `3`? `nep 1 lum 3` — step-until A nep B lum C: A=g, B=1, C=3. Then `ra`. Then the body `ova a[g,h] := g + h; b[h,g] := h - g eki`. That's an ova with a compound tail of two basic statements then eki. Seems right.

Alternatively, the parser might not accept two consecutive `eki eki` (compound closed then the for statement's...? No, a for statement doesn't add an eki). Hmm, actually wait: the intended structure of the fill in Test E was: the for body is a compound `ova a[g,h]:=g+h; b[h,g]:=h-g eki` — one pair. The double `eki eki` was because... I wrote `... h - g eki eki;` — that's two ekis! Why? Probably a habit from the example (4.1.2 examples have `eki for i and k`). In the example: `tiv i:=1 nep 1 lum m ra tiv k:=i+1 ... ra ova w:=...; ...; ...eki for i and k` — nested for loops, each for body being an ova compound, and the example shows two `eki`... but in that example the ekis close the two ova compounds (one per nested for body). In my Test E, one for loop with body `ova a[g,h]:=g+h; b[h,g]:=h-g eki` needs one eki, not two! I wrote `eki eki` — one too many. That extra `eki` prematurely closed the outer ova! Then `;` → warning "semicolon found after program", subsequent lines "invalid start of program". This explains everything!

Similarly Test D (full program) line 4: `tiv g := 1 nep 1 lum 3 ra ova a[g,h] := g + h; b[h,g] := h - g eki eki;` — one too many eki. Line 11 of the full program in Test D is... hmm, Test D errors start at line 11. Test D: line 1 mib, 2 ova dol s, 3 s:=0, 4 tiv fill `...eki eki;`, 5 `Sum := s`, 6 `eki Sum;`, 7 `ova kam g, h;`, 8 kam gos a, 9 kam gos b, 10 tiv fill `... eki eki;`, 11 emitr... Warning on line 11: semicolon after program. Hmm, so by line 11 the program had ended. The outer ova on line 7 was closed by... the extra eki on line 10 (the second of `eki eki`). Right! Consistent: the double `eki` in the fill line was the bug, not the structure.

And Test E line 4: `... eki eki;` same problem. Then the error on line 5: emitr after program ended. Line 6 `eki`... wait, Test E had `eki` on line 6 and errors were only on lines 5–6. Consistent.

The earlier mysterious failure: "equal number of 'ova' and 'eki' brackets found" in the test `ova kam g; kam gos a[1:3,1:4];\ntiv g := 1 nep 1 lum 3 ra a[g,g] := g` — that program has one ova, zero eki → not equal... the error message is misleading but whatever — probably it complained the counts weren't balanced... actually the error says "equal number ... found" — perhaps when the counts are unequal? Whatever.

Conclusion: use exactly one `eki` to close the for body's compound. Let me write the final program carefully:

```
dol mib Sum(v, term, lo, hi); yor lo, hi; kam v; dol term; kam lo, hi;
ova dol s;
s := 0;
tiv v := lo nep 1 lum hi ra s := s + term;
Sum := s
eki Sum
ova kam g, h;
kam gos a[1:3, 1:4], b[1:4, 1:3];
tiv g := 1 nep 1 lum 3 ra ova a[g,h] := g + h; b[h,g] := h - g eki;
emitr(1, Sum(g, g*g, 1, 10)); emits(1, "\n");
emitr(1, Sum(h, 1/h, 1, 100)); emits(1, "\n");
emitr(1, Sum(g, Sum(h, a[g,h]*b[h,g], 1, 4), 1, 3)); emits(1, "\n");
emitr(1, Sum(h, 1/(h*(h+1)), 1, 50)); emits(1, "\n")
eki
```

Concerns:
1. `Sum(g, g*g, 1, 10)` as a procedure statement: g is the controlled variable, type kam; term = g*g is called by name → substituted into body as (g*g). lo=1, hi=10 by value. Worked in Test B (385 ✓ = sum of i² for 1..10 ✓).

2. `Sum(h, 1/h, 1, 100)`: term expression `1/h` — when textually substituted into body's `s := s + term` → `s := s + 1/h`, h is... the controlled variable declared kam in the for clause inside Sum's body? Wait — v is the controlled variable, declared `kam v`. h is an actual parameter name substituted for v? No! In Sum's body, the for clause uses v; h (the actual parameter) is textually replaced wherever it appears... but h doesn't appear in the body. Hmm! Call-by-name replacement: any formal parameter not in the yor list is replaced textually throughout the body. v is not in the yor list → h is replaced for v throughout the body. So `tiv h := lo nep 1 lum hi ra s := s + term` → the term `1/h` is substituted. h is the for-controlled variable of type kam. `1/h`: 1 is integer literal (kam), h is kam → `1/h` with / always yields dol. Good — result is real. In Test B, g*g was integer → s is dol, assignment of integer to dol variable is fine.

3. Double nested call: `Sum(g, Sum(h, a[g,h]*b[h,g], 1, 4), 1, 3)` — inner Sum called with lo=1, hi=4 by value; term = a[g,h]*b[h,g] is by name; v=h is by name → inside inner Sum, h is controlled variable (type kam), a and b are... actual parameters of outer Sum? Wait — outer call is Sum(g, <inner call expression>, 1, 3): formal parameter term is replaced by the expression `(Sum(h, a[g,h]*b[h,g], 1, 4))`? Actually the actual parameter is the expression Sum(h, a[g,h]*b[h,g], 1, 4) — but that's a function designator, and... outer Sum doesn't define a value (no type declarator → procedure, not function). Hmm! Using a procedure statement as an actual parameter expression of another procedure call. Inner Sum is called as a procedure statement; the value of the whole thing as an actual parameter to outer's term... but term appears in `s := s + term` and needs a value. The inner call has no value! Problem.

Fix: the inner Sum call must return a value, or I need to structure the double sum differently. But the task says "compute the double sum by calling the summation procedure twice, one call nested inside the other". So the nested call must produce a value. Options:

(a) Make Sum a function: `kam mib Sum(...)` or `dol mib Sum(...)`. Function designators: a call inside an expression. Then outer call: `Sum(g, Sum(h, a[g,h]*b[h,g], 1, 4), 1, 3)` — the inner call as actual parameter of an expression works if Sum defines a value (type declarator is the first symbol: `dol mib Sum...`).

But wait — call-by-name substitution: term formal parameter is replaced textually by the actual expression; the inner function designator `Sum(h, ...)` inside the outer's term gets substituted into the outer Sum body `s := s + term` → `s := s + Sum(h, a[g,h]*b[h,g], 1, 4)`. Then evaluating this activates inner Sum as a function (since the name Sum refers to the same procedure; type dol declared first → function designator; body assigns Sum := s → returns value). But h: in inner Sum, h is v replaced by actual parameter name h... circular? In inner call, actual parameter v is h (identifier). h gets replaced for v in inner body. The controlled variable of the for clause becomes h. Then inner computes sum over h of a[g,h]*b[h,g], but g is outer's controlled variable — by name, outer v→g, so in outer body `tiv g := lo nep 1 lum hi ra s := s + Sum(h, a[g,h]*b[h,g], 1, 3?)`... wait, but the inner call's arguments h and g — inside the outer Sum body after replacement, g is the controlled variable of the outer for clause. The textual substitution should work: outer body becomes `tiv g := 1 nep 1 lum 3 ra s := s + Sum(h, a[g,h]*b[h,g], 1, 4)` and then inner Sum activates for each g with h as its controlled variable.

Danger: name conflicts — inner call has actual parameters h (for v) and expression `a[g,h]*b[h,g]`. When inner body is substituted, v→h textually; inner for clause: `tiv h := 1 nep 1 lum 4 ra s2 := s2 + a[g,h]*b[h,g]`, where s2 is Sum's local s... wait, both invocations of Sum share the same body template with its own local s each activation? Each call creates its own local scope (block semantics). Inner Sum's local s is separate from outer's s. But the textual substitution: inner Sum's body has `s := 0; tiv h := ...; s := s + term→a[g,h]*b[h,g]`. g must be non-local visible — g is the controlled variable of the outer for clause within the outer Sum activation... wait no, the outer for clause is in outer Sum's body. Inner function designator appears inside outer Sum body text. Scope: identifier g in inner Sum body — g is not declared in inner Sum body... but wait, in the inner function designator, v is called by name with actual parameter h. But inside, h is used for the controlled variable. And the term expression `a[g,h]*b[h,g]` references g — g resolves to outer Sum's controlled variable (non-local to inner Sum). Hmm, is that valid? Per 4.7.3, procedure body acts as a block; identifiers not declared within are non-local. g is... declared in the outer context as controlled variable? The controlled variable of the for clause — does it need a declaration? Section 2.7/5: the for clause has `<variable>` — a controlled variable; per 4.6 the controlled variable probably must be declared (kam). In my Sum, `kam v` is declared in the specification part; v→g is replaced, so in the outer body, occurrences of v are replaced by g, including the declaration `kam v` → `kam g`. Good, so g is declared. Inside inner Sum body (separate block), g is non-local → resolves to outer g. Should work with call-by-name.

But hmm, subtle: two different Sum activations of the same procedure with by-name parameters — the replacement happens per call as if a new block; should be fine.

(b) Alternative avoiding the value issue: make the nested call an expression... The task explicitly asks for the double sum by nesting two calls of the same procedure. The function approach (a) is the natural way.

But wait: can a function designator appear as an actual parameter in the first place? 3.2.1: actual parameter ::= string | expression | ... and the inner call is an expression (function designator). Yes, if Sum is a function.

So declare: `dol mib Sum(v, term, lo, hi); yor lo, hi; kam v; dol term; kam lo, hi;`. Type dol as the first symbol → defines a value. Then `Sum := s` in body assigns the value; type must match: s is dol. Good.

Then the four computations:
1. `emitr(1, Sum(g, g*g, 1, 10))` — wait, as an expression: Sum(g, g*g, 1, 10) as function designator → value. g is controlled variable, type... g must be declared. In the main block, g is used as actual parameter name for v. The for clause inside Sum declares v→g as kam. But the main block also references g? No — main only passes name. Actually, `emitr(1, Sum(g, g*g, 1, 10));` — the actual parameters g, g*g: g is textually substituted for v in the body; no problem, g need not be declared in the main block since it never appears standalone... but it appears inside the expanded body's `tiv g := ...` clause — the declaration is replaced along with it (the `kam v` in the specification part is replaced with kam g). OK.

But note: the main block declares `kam gos a[1:3,1:4], b[1:4,1:3]` — wait, array declaration syntax: `<array declaration> ::= gos <array list> | <local or own type> gos <array list>`; `<array segment> ::= <array identifier> [ bound pair list ] | <array identifier> , <array segment>`. So `kam gos a[1:3,1:4], b[1:4,1:3]` — array list = segment , segment; segment1 = a[1:3,1:4], segment2 = b[1:4,1:3]. The parser might handle it. Safer to use two separate declaration statements.

2. Sum over 1/k: term = 1/k with k kam → 1 is kam, k is kam; `/` yields dol. s is dol. Sum = 1 + 1/2 + ... Good.

3. Double: Sum(g, Sum(h, a[g,h]*b[h,g], 1, 4), 1, 3). a and b are kam arrays; product is integer; inner sum s2 is... inner activation of Sum: local dol s; result is dol (sum of integers as real = exact for these magnitudes). Outer: s := s + <inner value> → real sum. Result: sum_{i=1..3} sum_{j=1..4} (i+j)(j-i) = sum_i sum_j (j²-i²) = sum_i [ (1+4+9+16) - 4i² ] = sum_i [30 - 4i²] = 90 - 4*14 = 90-56 = 34. Output as 34 with emitr.

Wait — a[h,g]... b[j,i]=j-i with bounds [1:4,1:3]: b is declared [1:4,1:3], first index is 1..4 (j), second is 1..3 (i). b[h,g] with h 1..4, g 1..3: b[h,g] := h-g in the fill loop fills all valid entries: h is 1..3 in the loop (only h 1..3!). Hmm, fill loop: `tiv g := 1 nep 1 lum 3 ra ova a[g,h] := g + h; b[h,g] := h - g eki` — I need a nested loop for both g (1..3) and h (1..4). The task: a[i,j] = i+j for i 1..3, j 1..4 — but the sum only uses a[g,h] and b[h,g] over the summed indices, so any unfilled entries are irrelevant... but b[h,g] with h up to 4 and g up to 3 — all entries with h≤4, g≤3 are accessed. b is declared b[1:4,1:3] — all entries are exactly those accessed. So must fill all: nested loops g=1..3, h=1..4.

Fill:
```
tiv g := 1 nep 1 lum 3 ra
  ova kam h;
  tiv h := 1 nep 1 lum 4 ra b[h,g] := h - g
  eki
eki
```
Hmm, but I need to declare h kam before use in main block too. And a[g,h] := g+h fills exactly a[1:3, 1:4]. But wait, if I declare h in main block and also pass h as actual parameter name to inner Sum — h becomes the controlled variable of the inner for clause; that's fine (same identifier used as kam in both places).

Actually, simpler: since only the summed values matter, I could fill inside... but the task says "first fill both arrays". A double loop. Write:

```
ova kam g, h;
kam gos a[1:3, 1:4], b[1:4, 1:3];
tiv g := 1 nep 1 lum 3 ra ova tiv h := 1 nep 1 lum 4 ra b[h,g] := h - g; a[g,h] := g + h eki eki;
...
```
Careful with eki count: for-body is compound `ova ... ; ... eki`. Inner for body is a basic statement. So: outer for body = `ova <tail>`, tail = `<stmt> ; <tail>` with stmt = inner for statement, ending in one `eki` closing the ova. So `... ra ova tiv h := 1 nep 1 lum 4 ra b[h,g] := h - g; a[g,h] := g + h eki;`? Wait, tail: after `a[g,h] := g+h` comes `eki` closing the ova compound. Yes, one eki. But note: `tiv h := 1 nep 1 lum 4 ra b[h,g] := h - g` — body is basic statement; then `;` separates tail; then `a[g,h] := g + h`; then `eki` closes ova. Then `;` after that... outer for continues with next element? No — the for list is already complete with `ra`. A `;` after the for statement is just a statement separator. So the line: `tiv g := 1 nep 1 lum 3 ra ova tiv h := 1 nep 1 lum 4 ra b[h,g] := h - g; a[g,h] := g + h eki;` — hmm wait, this has the ova closed by the first `eki`... count: ova(1) ... b[h,g]:=(h-g) ; a[g,h]:=g+h eki(1). Balanced. Then trailing `;`.

But risk: does `for ... ra ova ...` confuse the parser (as happened with the extra-eki misinterpretation)? The earlier failures were explained by my extra-eki bug. The parser probably handles nesting fine. But I can't test anymore — tool calls exhausted! I have to submit the final program with careful construction.

Wait — can I actually call the tool again? "Used all tool calls" — no. Must finalize without testing. Must maximize correctness by reasoning.

Let me reconsider whether making Sum a function breaks Test B's working case: In Test B, `Sum` was a procedure (`dol mib Sum...` — wait, Test B had `dol mib Sum(...)`! Type dol as first symbol — that's already a function! Procedure declaration: `<procedure declaration> ::= mib <procedure heading> <procedure body> | <type> mib <procedure heading> <procedure body>`. Test B: `dol mib Sum(v, term, lo, hi); yor lo, hi; kam v; dol term; kam lo, hi;` — type dol first → function designator with value. And Test B called `emitr(1, Sum(g, g*g, 1, 10))` — as a function designator inside an expression! Worked, output 385.

So Test B already used a function with by-name term `g*g` and by-name v `g`, and it worked. The nested call case: inner function designator as actual parameter expression. Concern: per 4.7.5.4, calling by value cannot correspond to procedure identifier etc. — we don't call by value here. The inner call as an expression is fine.

Another concern: in the nested case, the inner Sum call's v actual parameter is `h`, and h is also... in the main block h is declared kam (controlled variable of fill loop). Inner Sum body: v→h. Inside, `tiv h := 1 nep 1 lum 4 ra s := s + a[g,h]*b[h,g]` (with term substituted, lo/hi are 1,4). g is non-local → main block's g (outer Sum's controlled variable). Recursion depth: outer Sum's for clause controls g; body evaluates `s := s + Sum(h, a[g,h]*b[h,g], 1, 3)`? No wait, outer's hi is 3, inner's bounds are 1..4.

Hold on, outer call: Sum(g, <inner>, 1, 3): lo=1, hi=3, v→g. Inner: Sum(h, a[g,h]*b[h,g], 1, 4): v→h, term = a[g,h]*b[h,g] by name.

Outer body after replacement:
```
ova dol s; s := 0;
tiv g := 1 nep 1 lum 3 ra s := s + Sum(h, a[g,h]*b[h,g], 1, 4);
Sum := s
```
Wait — but `Sum := s` assigns to procedure identifier Sum — function designator value assignment. And the `Sum(h, ...)` inside body is a function designator (another activation). Per 5.4.4: "any occurrence of the procedure identifier in the body other than as the left part of an assignment denotes an activation" — but here, an activation of Sum within Sum body would refer to... a different activation (recursion). The translator presumably handles activations with fresh local scope. But hmm — recursion: Sum calls itself. Does this implementation support recursive procedure calls? Call-by-name textual substitution creates a new block each activation, so it should. But there might be a problem: the inner `Sum(h, a[g,h]*b[h,g], 1, 4)` — after outer body text is formed, the inner designator refers to the Sum procedure. Its activation creates local s (separate), for clause `tiv h := 1 nep 1 lum 4 ra s := s + a[g,h]*b[h,g]`. g here — in inner Sum activation scope, g is not declared locally → non-local → resolves to... main block's g? But main block's g is not a controlled variable of any for clause in main. Wait — the outer activation's for clause declares g (from v→g substitution in specification part `kam v` → `kam g`). But that declaration is in the outer activation's body scope, not main. The inner activation references g — non-local from inner to outer? Hmm, scope: the inner activation is textually created inside the outer activation's body. At runtime, g in the inner body should resolve to the outer activation's controlled variable g. With proper lexical scope, yes. Textual replacement: the inner body is inserted where the designator appears, inside the outer body where g is declared. If the translator implements scope lexically on the expanded text, it works.

But there is a risk that the translator's textual replacement uses the same identifiers causing capture issues: inner body declares h (from v→h) — h is also used in term expression a[g,h]*b[h,g]... that's the point: term references h which becomes the controlled variable — by-name substitution handles that correctly.

Also, the implementation notes say the translator "translates Tarn programs to C" — perhaps it inlines procedure bodies? Recursive self-call with by-name parameters... uncertain but plausibly supported.

Safer alternative structure: avoid making the inner call an argument expression — instead nest calls differently? The task requires "calling the summation procedure twice, one call nested inside the other" to compute the double sum. The function approach (a) is the natural way.

But wait: can function designators appear as actual parameters in the first place? 3.2.1: actual parameter ::= string | expression | ... and the inner call is an expression (function designator). Yes, if Sum is a function.

Actually, wait a moment — let me reconsider whether making Sum a function breaks Test B's working case: Test B was already `dol mib Sum(...)` — type dol first → function. Confirmed working.

One risk remains: when outer Sum body is textually expanded with term := Sum(h, a[g,h]*b[h,g], 1, 4), the inner designator's actual parameter `h`... inner's v→h. And inner's lo=1, hi=4 are by value. All fine.

Another risk: the implementation might reject recursion or require something. Since I can't test, accept the risk; the language definition supports it.

Also, should I worry about `1/h` in result 2 — when term is substituted, the for clause is `tiv h := lo nep 1 lum hi ra s := s + 1/h` — h is kam. Fine.

Result 4: `1/(h*(h+1))` → real. Fine.

Also: emitr prints "up to 12 significant digits, followed by a space" — expected output:
1. 385 (emitted via emitr as real: probably "385" or "385.000000..."? Test B emitted "385 " — great, output was "385 ").
2. Sum 1/k, k=1..100 ≈ 5.1873775176... 12 significant digits: 5.18737751764? Compute: H_100 = 5.187377517639621... 12 significant digits: 5.18737751764.
3. 34.
4. Sum_{1..50} 1/(n(n+1)) = 1 - 1/51 = 50/51 = 0.980392156862745... 12 significant digits: 0.980392156863.

Formatting is up to the implementation; not my problem.

One more consideration: main block `ova kam g, h;` — declaring h and g; then fill loop; then four emitr calls; then final `eki` closes the block; the file must end with a newline — the program text should end with a newline after the final `eki`. No trailing semicolon after the final `eki` (would trigger "semicolon found after program" warning — actually just warning, but avoid).

Should I put a `;` between statements inside the block? Fine, statements are `;`-separated. After the last statement before `eki`, no semicolon needed.

Also procedure declaration line: end with `... kam lo, hi;` and body on subsequent lines, terminated with `eki Sum` — Test B had `Sum := s` newline `eki Sum;` then `ova kam g;`. Worked. Note Test B had `eki Sum;` — trailing `Sum;` — procedure statement Sum calling the function as a procedure statement? That's a statement; fine, keep or drop. Keep exactly: `eki Sum` — hmm Test B had `eki Sum;` — trailing semicolon after Sum then newline and ova. Worked. Do the same but avoid the extra semicolon: `eki Sum` then newline `ova kam g, h;`. A `;` is needed between the procedure statement Sum and the next block? Procedure declaration is a top-level item, not part of the block; the block starts with ova. Test B worked with `eki Sum;` — replicate that, though the warning didn't appear? Actually, Test B: line 5 `Sum := s`, line 6 `eki Sum;` — no warning shown. Fine, either way; write `eki Sum` (no semicolon) — hmm, is a separator needed between `eki Sum` and `ova`? These are separate top-level units; the translator accepts a sequence of "program or precompiled procedures"... a file with a procedure followed by a block worked in Test B with a `;` after Sum. To be safe, mimic Test B exactly: `eki Sum;`.

Wait, but in Test B the final `emitr...; emits(1,"\n")` line ended without a semicolon, then `eki`. In my program, the main block ends with an emitr line then `eki` on a final line without trailing `;`, then newline.

Also let me double-check the for list element parsing in the fill loop: `tiv g := 1 nep 1 lum 3 ra ova ...` — hmm wait, in the nested fill, the outer for's body starts with `ova` immediately after `ra`. Test B worked similarly: `tiv v := lo nep 1 lum hi ra s := s + term;` body is a basic statement. And the report's example 4.1.2 has `tiv i:=1 ... lum m ra ova w:=...` — nested ova after ra. Fine.

Now the nested fill line. Write for clarity across multiple lines:

```
tiv g := 1 nep 1 lum 3 ra ova
  kam h2;
  ...
```
Hmm, avoid extra identifiers; h is already declared kam in main. Just:

```
tiv g := 1 nep 1 lum 3 ra ova
  tiv h := 1 nep 1 lum 4 ra b[h,g] := h - g
  ;
  a[g,h] := g + h
  eki
;
```

Hmm wait — carefully: the inner for statement `tiv h := 1 nep 1 lum 4 ra b[h,g] := h - g` — its body is basic statement. But wait: does the for clause's controlled variable h conflict? h is declared kam in the main block; fine.

Then the compound tail inside the ova: `<statement> ; <statement> eki`. So: `ova tiv h := ... ra b[h,g] := h - g ; a[g,h] := g + h eki`. Balanced ekis.

Write it all on fewer lines to reduce risk:

Final program:

```
dol mib Sum(v, term, lo, hi); yor lo, hi; kam v; dol term; kam lo, hi;
ova dol s;
s := 0;
tiv v := lo nep 1 lum hi ra s := s + term;
Sum := s
eki Sum;
ova kam g, h;
kam gos a[1:3, 1:4], b[1:4, 1:3];
tiv g := 1 nep 1 lum 3 ra ova tiv h := 1 nep 1 lum 4 ra b[h,g] := h - g; a[g,h] := g + h eki;
emitr(1, Sum(g, g*g, 1, 10)); emits(1, "\n");
emitr(1, Sum(h, 1/h, 1, 100)); emits(1, "\n");
emitr(1, Sum(g, Sum(h, a[g,h]*b[h,g], 1, 4), 1, 3)); emits(1, "\n");
emitr(1, Sum(h, 1/(h*(h+1)), 1, 50)); emits(1, "\n")
eki
```

Check line 10 (fill): tokens: `tiv g := 1 nep 1 lum 3 ra` ova `tiv h := 1 nep 1 lum 4 ra` `b[h,g] := h - g` `;` `a[g,h] := g + h` `eki` `;`. The trailing `;` is after the for statement — a statement separator inside the compound... wait, the fill for statement is a statement in the main block; `;` separates from the next statement. OK.

Potential parsing pitfall: for list element `g nep 1 lum 3`... no, the controlled variable is g: `tiv g := 1 nep 1 lum 3 ra` — for list is one element `1 nep 1 lum 3`. Good.

Potential pitfall: `a[g,h]*b[h,g]` — a is a kam array; product is integer → term passed to inner Sum as expression; inner s is dol; assignment converts via entier(E+0.5) — exact for integers. Fine.

Potential pitfall: `Sum(h, 1/h, 1, 100)` — 1/h with h kam: `/` yields dol. Sum value is real.

Potential pitfall: nested Sum(h, ..., 1, 4) as actual parameter of outer call — actual parameter list: `Sum(g, Sum(h, a[g,h]*b[h,g], 1, 4), 1, 3)`. Actual parameter syntax: expressions delimited by `,`. Inner call has commas — parsing: `<actual parameter> ::= <expression>`; expression includes function designator with its own parenthesized parameter list — should parse since parens nest. The report example `x[sin(n*pi/2),Q[3,n,4]]` shows nesting works. OK.

Also note: the implementation says every formal parameter must be specified in the heading — done: yor lo,hi; kam v; dol term; kam lo,hi. Wait — specification order in heading: after `;` comes the value part then specification part: `<procedure heading> ::= <procedure identifier> <formal parameter part> ; <value part> <specification part>`. Mine: `...hi); yor lo, hi; kam v; dol term; kam lo, hi;` — value part `yor lo, hi;` then specification `kam v; dol term; kam lo, hi;`. Correct.

One: `term` called by name must be an expression; actual parameter `g*g` is an expression ✓; inner call is an expression ✓.

`Sum(g, g*g, 1, 10)`: note g is also... main block declares g; but g doesn't appear standalone; the expansion declares it. But wait — main block declares `kam g, h` and the fill loop uses g as controlled variable — fine. Then result 1 passes name g — expansion declares kam g in Sum's scope; no collision issue with main's kam g (same type anyway).

Result 3: outer expansion has `kam g` from specification (v→g) — collides with main's g declaration? Different scopes; fine.

Also, does the by-name substitution of v in Sum body for the name g cause the body's declaration `kam v` → `kam g`? Yes.

Edge: result 1 worked (385) in Test B — confident.

Line 6 `Sum := s` and `eki Sum;`: the procedure declaration ends with `eki Sum`, then `Sum` is a procedure statement — but Sum is a function; calling it as a procedure statement... The implementation might complain that the function's value is unused? Test B had exactly `eki Sum;` and compiled fine. Keep.

Also the main block: `ova kam g, h;` — type declaration; then array declaration `kam gos a[1:3, 1:4], b[1:4, 1:3];` — hmm, one-declaration array list: `<array declaration> ::= <local or own type> gos <array list>`; array list = segment , segment where segment = identifier [boundpairlist]. `a[1:3, 1:4], b[1:4, 1:3]` — parsing ambiguity: segment1 = `a[1:3, 1:4]`... could it parse as a[1:3, then , b[...]? No — b is an identifier, not a bound expression... bound expressions are arithmetic expressions; `b` is an identifier and could be a variable (kam) — `[1:3, 1:4], b` hmm: segment = a [ 1:3, <array identifier?>...] — no, inside brackets is a bound pair list: `<lower>:<upper>` pairs. `1:3, 1:4` = two pairs. Then `, b[1:4,1:3]` is a new segment. The parser might ambiguously parse the `a[1:3, 1:4], b[...]` boundary, but standard parsing should handle it. To be safer, split into two declarations:

```
kam gos a[1:3, 1:4];
kam gos b[1:4, 1:3];
```

Test H verified that two separate `kam gos` declarations work (output 0). Do that.

Final:

```tarn
dol mib Sum(v, term, lo, hi); yor lo, hi; kam v; dol term; kam lo, hi;
ova dol s;
s := 0;
tiv v := lo nep 1 lum hi ra s := s + term;
Sum := s
eki Sum;
ova kam g, h;
kam gos a[1:3, 1:4];
kam gos b[1:4, 1:3];
tiv g := 1 nep 1 lum 3 ra ova tiv h := 1 nep 1 lum 4 ra b[h,g] := h - g; a[g,h] := g + h eki;
emitr(1, Sum(g, g*g, 1, 10)); emits(1, "\n");
emitr(1, Sum(h, 1/h, 1, 100)); emits(1, "\n");
emitr(1, Sum(g, Sum(h, a[g,h]*b[h,g], 1, 4), 1, 3)); emits(1, "\n");
emitr(1, Sum(h, 1/(h*(h+1)), 1, 50)); emits(1, "\n")
eki
```

Verify expected values:
1. Σi², i=1..10 = 385.
2. H_100 ≈ 5.18737751764.
3. 34.
4. 50/51 ≈ 0.980392156863.

One more check on the fill line: after inner for `... ra b[h,g] := h - g`, then `;`, then `a[g,h] := g + h`, then `eki`, then `;`. Inner for body: `b[h,g] := h - g`. But wait — could the parser see the `;` and treat it as for list continuation or something? For list is terminated by `ra`. Fine. And the inner for statement is fully formed: `tiv h := 1 nep 1 lum 4 ra b[h,g] := h - g`. Then compound tail continues.

Hmm, one subtle point: nested for loops where inner for's controlled variable h... outer for's body is a compound ova; fine.

Also `b[h,g] := h - g` — assignment to kam array variable from integer expression ✓. a[g,h] := g+h ✓.

I'm reasonably confident. Also need trailing newline at EOF — code block content ends with newline after final `eki`.

Note about result 2 output format: emitr up to 12 significant digits — probably prints "5.18737751764". Fine, print-only the numbers as required.
