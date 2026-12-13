# Reasoning of qwen4:35b-a3b · E_agent_notes · T1 · sample 3

The model's thinking, as returned by Ollama, unedited.

## Turn 1

I need to write an ALGOL 60 program that uses a single general-purpose summation procedure. The summand is expressed as an expression with respect to the summation index, but in ALGOL 60, the summand can be passed by name: procedure sum(from, to, term)(integer from, to; real term). Call it as sum(1, 10, f(i)) (where f is a parameterless function... but the function must have the index as a global variable). The standard trick: make the index a global variable i, and call sum(1,10, g) (where g is a procedure). Or use sum(1,10, term) with term being a call-by-name real procedure? More simply: make the index variable a global integer i, and pass a function procedure.

Approach:

begin
  integer i;
  real procedure sum(a, b)(integer aa, bb); value aa, bb; integer aa, bb;
    begin real s; s := 0; for i := aa step 1 until bb do s := s + term? 

Wait, I need to include the summand as an expression. A common trick: call sum by using a dummy summand procedure. Define the following:

real procedure sum(aa, bb, term)(integer aa, bb; real term)? But a formal parameter of type real procedure — MARST might not support procedural parameters? MARST supports actual parameters... The Revised Report has switch and procedure names as designators. Does MARST support procedural parameters? Uncertain. The safer approach is: make the summand a global variable, and pass the summand expression by name via a parameter.

The most robustly simple way: make the summand expression a formal procedure parameter? That's risky. Alternative: pass the index upper bound and use a function that references the global i.

Plan:
- Global integer i.
- Procedure summation(aa, bb, f) where f is... I need to pass the summand. If the summand is written as an expression, I could make it a global real array term(0:?)... Actually, the simplest way is: pass the summand via a procedure without parameters that references the global i:

real procedure sum(aa, bb)(integer aa, bb); value aa, bb; integer aa, bb;
  begin real s; s := 0; for i := aa step 1 until bb do s := s + summandfn(); sum := s end;

But summandfn must change per case. Instead, define separate functions fn1, fn2... each referencing the global i, and pass it via a switch? Overkill.

Better way: pass the summand expression by name through a formal real procedure parameter? The trick to actually use: define the following

real procedure sum(aa, bb)(integer aa, bb); value aa, bb; integer aa, bb;
begin real s; s := 0; for i := aa step 1 until bb do s := s + term(i)? 

term(i) — term as an identifier for a function procedure? No.

Trick: pass the summand via a "dummy" procedure declaration using call-by-name. Example:

real procedure sum(aa, bb)(integer aa, bb);
begin real s; s := 0; for i := aa step 1 until bb do s := s + g(i)? no good.

Alternative trick that actually works: make the summand expression a function body via a parameterless procedure declared at each call site. Like this:

begin
  integer i;
  real procedure sum(aa, bb, f)? 

Does MARST allow procedural parameters? In MARST, formal procedure parameters are... I think MARST supports procedure parameters to some extent? Not confident. Let me try: use a text trick to pass the summand as a parameter of type "real procedure": declare the formal procedure as parameterless:

Procedure declaration:
procedure sum(aa, bb, term)(integer aa, bb);
  — but term needs to be an expression evaluated per i.

Trick: the summand expression can be passed by name via an integer-index trick: define a function procedure F? 

Alternative practical approach: use a global real variable "currentsummand" — but the summand is an expression with respect to i, so I could do this: define a dummy procedure summand that gets redeclared inside a block at each call site:

begin integer i;
  real procedure sum(aa, bb)(integer aa, bb); value aa,bb; integer aa,bb;
    begin real s; s:=0; for i:=aa step 1 until bb do s := s + summand; sum := s end;

Here summand is a parameterless real procedure declared at each site... but then sum needs to reference it. If summand is declared as an actual procedure at the outer level? I could declare a single parameterless real procedure whose body depends on which summation we're doing... no.

Simplest robust way: pass the summand via a call-by-name real parameter through a procedural parameter. Try declaring a formal procedure parameter in MARST: does the MARST 2.8 manual say procedural parameters are supported? I recall MARST supports "procedure parameters"? Unclear. For now let me test with the tool.

Actually, another clean approach: define the following

real procedure sum(aa, bb, summand)(integer aa, bb; real procedure summand)? 

MARST might not accept a formal procedure parameter in the specification part. Let me test quickly.

Or, avoid procedural parameters entirely: use a global integer variable and pass the summand as text... can't.

Another approach: pass the summand via a one-element global real array? No — the summand must be computed inside the loop as an expression with respect to i.

Trick using a call-by-name array: declare sum(aa, bb, x) where x is an actual parameter list? No.

Best test: try a procedural parameter. MARST supports "procedure identifiers" as parameters, and probably supports type declarations in the specification part. Anyway let me try:

Program:

begin
  integer i;
  real procedure sum(aa, bb, f)(integer aa, bb; real procedure f);
    value aa, bb;
    integer aa, bb; real procedure f;
    begin real s; s := 0; for i := aa step 1 until bb do s := s + f(i); sum := s end;
  ...

Hmm, but the task says "the summand is written as an expression with respect to the summation index" — passing f(i) where f takes i as an argument works fine.

Case 3: nested calls with a[i,j]*b[j,i] — the summand is a product of array references; a call-by-name function f can't capture both indices in a single index parameter... actually it can: the inner call uses an f that references the global j: sum(1,3, g) where g(i) = ... but g needs to reference the global j set by the outer loop. Outer call: sum(1,4, h) where h(j) uses global i? Wait, the outer index is i in 1..3, and the inner is j. Nesting: call sum twice, one nested inside the other. Outer sum with index i from 1..3, summand references global j? No — nesting means the inner call is inside the outer summand expression.

Let me define this: global integer i, j. sum(aa,bb,f): for i:=aa... do s := s + f(). The summand f is a parameterless procedure that uses global i (and possibly j).

Case 3: outer sum(1,3, outerTerm), outerTerm() = inner sum over j: but the summand expression a[i,j]*b[j,i] with both i and j: inner sum(1,4, innerTerm), innerTerm() = a[i,j]*b[j,i] using globals i and j. But the outer summand must be the result of the inner sum — the outer term procedure returns the value of the inner call. Works if procedural parameters are supported:

real procedure innerTerm(); innerTerm := a[i,j]*b[j,i]? Wait, the outer term uses j? No: the outer term is the inner sum, whose result doesn't depend on i? Actually the inner sum over j of a[i,j]*b[j,i] does depend on i through a[i,j]. So outer term = sum(1,4, innerTerm) where innerTerm uses globals i,j. OK.

But wait: does the for loop inside sum reuse the global i? The inner call changes i... the inner sum(1,4,...) sets i to 1..4, destroying the outer i! Conflict. Need separate index variables per nesting level. Use separate globals i and j: but sum only uses one loop variable. Have sum use variable i, and for the inner case, define another real procedure sumj that uses j? That violates "one summation procedure" — well, same body but different loop variable. Hmm.

Alternative: make the loop variable a parameter that gets updated? In ALGOL 60, an integer parameter passed by value doesn't propagate. Trick: make the loop variable an element of the procedure's environment... classic approach: declare the summation index as a local own variable? Can't.

Alternative: pass the index variable as a by-reference parameter: procedure sum(v, aa, bb, f) where v is an integer parameter (call by name/reference) that gets incremented. ALGOL 60 parameters default to call-by-name, and assignment to a name parameter modifies the actual argument. So:

procedure sum(aa, bb, s, f)? Let me design it: real procedure sum(aa, bb, f)(integer aa,bb; real procedure f) with internal loop variable...

Simplest fix for nesting: sum uses only the global i, and for the double sum call it like this: outer sum over i uses global i; the inner needs its own variable j — but the inner sum would overwrite i. Instead, if I swap: the outer sum sums over the index that goes into a[i,j]... inner sum procedure: for j := ... but sum doesn't have j.

Option: pass the loop variable via a procedure? Give sum an additional actual parameter: sum(v, aa, bb, f) where v is a call-by-name integer parameter used as the loop variable: for v := aa step 1 until bb. Assignment to a name parameter writes to the actual argument. So call sum(i, 1, 10, f) and sum(j, 1, 4, g). Works with one procedure, no procedural parameter problem? Still need the procedural parameter f.

Can I avoid the procedural parameter? Alternative: don't pass the summand at all as a parameter — instead write the summand expression inside a block that locally declares sum? No, sum must be written only once.

Hmm, maybe MARST supports procedural parameters. The MARST 2.8 documentation (by Peter Ruuskanen? Actually is MARST by Anton Scara?)... I think MARST supports procedural parameters. The task explicitly says "the summation procedure must work for an arbitrary summand: at each call, the summand is written as an expression with respect to the summation index" — this suggests passing an expression by name, i.e., a real procedure parameter or a text macro. Since MARST enforces "every formal parameter must be specified in the procedure heading's specification part, including parameters called by name," parameters called by name are supported.

Let me just try it. Let me write:

begin
  integer i, j;
  integer array a[1:3, 1:4], b[1:4, 1:3];
  real procedure sum(aa, bb, f)(integer aa, bb; real procedure f);
  ...

Hmm wait, f needs to be called with the index. If I pass the loop variable v as a name parameter and the summand as a parameterless function? Let me make f take an argument: f(v). Then case 3: outer sum(i,1,3, outerf), outerf(k)= inner sum(j,1,4, innerf)... but wait, outerf must return a real; inner sum returns a real. innerf(k)=a[i,k]*b[k,i]? Note: if I use name parameter v for the loop variable, then f's argument k equals i/j. Inner summand a[i,j]*b[j,i]: outer index is i (variable i), inner is j. outerf(k) where k is outer index i, returns sum(j,...) with summand a[k? ...]

Let me define f to take an index argument: f(k). Outer: sum(i, 1, 3, outerf), outerf(k) = inner sum over j: sum(j, 1, 4, innerf), innerf(m) = a[k, m]*b[m, k]? Wait a[i,j]=i+j, b[j,i]=j-i. Sum over i,j of a[i,j]*b[j,i]. In outerf(k) (k=i) the inner summand: a[k,j]*b[j,k] = (k+j)*(j-k). OK.

But note: does assignment to a name parameter v work in MARST? for v := aa step 1 until bb, where v is a name parameter — should work, writes to the actual variable.

Also for cases 1,2,4 the loop variable: use a dummy variable.

But wait — is a real procedure parameter allowed in MARST's spec? Let me test it. Also the "value" part: value aa, bb; integer aa,bb; real procedure f. MARST might require all formal parameters to be specified — no problem.

Potential problem: calling f as f(k) — a real procedure parameter called with an argument. Should work if supported.

Let me write the full program and test:

begin
  integer i, j, k;
  integer array a[1:3,1:4], b[1:4,1:3];
  real procedure sum(aa, bb, v, f)? Order: put the parameterless loop variable v first? Let me define:

real procedure sum(aa, bb, v, f)(integer aa, bb, v; real procedure f)?

Hmm, can you mix in the spec: integer aa, bb, v; real procedure f; — but v should be call-by-name (no value). Write it as:

real procedure sum(aa, bb, f)(integer aa, bb; integer v?...

Simplest: sum(aa, bb, f, v)? Let me just do: procedure sum(aa, bb, v, f)(integer aa, bb, v); real procedure f; hmm, the spec part after double colon: "integer aa, bb, v; real procedure f;" — the order within the spec part is irrelevant.

But wait, can the same procedure identifier `f` be both a formal parameter and get called as f(k)? Yes.

Body:
begin real s; s := 0; for v := aa step 1 until bb do s := s + f(v); sum := s end;

Calls:
1. outinteger? Sum of i*i is integer 385, but output as real? Print "385" — use outreal or outinteger. Sum procedure returns real; either works. Print with outreal → "385". Either is fine. Use outinteger(channel 1) after conversion? sum returns a real. Print with outreal(channel 1, sum(...)) → output "385". Hmm, outreal might print as "385" or "385.000..."? Up to 12 significant digits — probably "385". OK.

Define the summand functions: for case 1, the summand i*i: f(k)=k*k. Need parameterless? Pass a function: real procedure sq(k); sq := k*k. Or inline: the task says the summand is written as an expression with respect to the summation index — passing a function f(k) is fine.

But can I pass an anonymous function? MARST has no lambda. Use named local functions:

real procedure sq(x); sq := x*x;
real procedure inv(x); inv := 1/x? Note 1/k with integer k: in ALGOL 60, 1/k is real division. inv := 1.0/x? 1/x where x is integer, 1 is integer → integer division 1/1=0! Need real: inv(x) := 1.0 / x — can you write 1.0? Does MARST support real literals like 1.0? Probably. Or inv(x) := 1 / realpart? Use inv := 1.0/x or 1.0*x? Just write inv(x) := 1.0/x. Hmm, does MARST accept "1.0"? It probably supports decimal real constants. I'll test.

For case 4: t(n) := 1.0/(n*(n+1)).

Case 3: fill arrays a[i,j] := i+j; b[j,i] := j-i, then double sum with nested calls: sum(i,1,3, outerf) where outerf(k) := sum(j,1,4, innerf), innerf(m) := a[k,m]*b[m,k]. Wait, b's indices: b[j,i] with b's bounds [1:4,1:3]. b[m,k], m is 1..4, k is 1..3. Good.

But note: name parameter v for the inner call: sum(j,1,4,innerf) writes to j each iteration. And outerf calls inner sum inside outer's loop body — no problem.

Output: print each result on one line with outstring(1, "\n").

Let me also decide on output format: result 2 (sum of 1/k, 1..100 ≈ 5.187377518), result 4 (sum of 1/(n(n+1)) from 1..50 = 1 - 1/51 = 50/51 ≈ 0.980392156863). Outreal prints up to 12 significant digits. OK.

Write the program:

begin
  integer i, j;
  integer array a[1:3, 1:4], b[1:4, 1:3];
  real procedure sum(aa, bb, v, f)(integer aa, bb, v);
    real procedure f;
    begin real s; s := 0; for v := aa step 1 until bb do s := s + f(v); sum := s end;

Wait — spec part: "real procedure sum(aa, bb, v, f)(integer aa, bb, v); real procedure f;" hmm, but a formal parameter of a real procedure type in the spec part... in MARST, is `real procedure f` a valid spec? Probably. Also f must not be given a value (no value f).

Hmm wait, but there's an issue: procedure heading "real procedure sum(aa, bb, v, f)(integer aa, bb, v); real procedure f;" — the spec part must list f as a real procedure. Syntax: real procedure f; in the spec part should be fine.

  real procedure sq(x); real x? no, integer x: real procedure sq(x); integer x; sq := x * x; — x*x is integer, assigned to real procedure result, OK.

Also the functions must be declared before use and must be within scope. And the functions must reference the parameters correctly.

  real procedure sq(x); integer x; sq := x * x;
  real procedure inv(x); integer x; inv := 1.0 / x;
  real procedure t(x); integer x; t := 1.0 / (x * (x + 1));
  real procedure outerf(k); integer k; outerf := sum(j, 1, 4, innerf)??

Problem: nested calls — innerf must be declared before outerf uses it; also j is global. Order: declare innerf first, then outerf. innerf(m) = a[k?]... no wait: innerf is the inner summand with inner index m: innerf(m) := a[i, m] * b[m, i] using global i. But i is the outer name loop variable — the outer call sum(i,1,3,outerf) assigns to global i. And innerf references global i and parameter m. Then outerf(k) := sum(j, 1, 4, innerf)? No wait — innerf uses i, not k. Let me redo: outer sum over i (global i is loop variable via name parameter). Outer summand: f(i) = inner sum over j of a[i,j]*b[j,i]. innerf is parameterless? No, I made f take an argument: sum(aa,bb,v,f) calls f(v). So innerf(m) should equal the inner summand a[i,m]*b[m,i] (i is global, set by outer loop). But m is the value of the inner loop variable j. So innerf(m) := a[i, m] * b[m, i]? Wait b[j,i] = b[m, i] where i is outer index. b bounds [1:4,1:3]: b[m,i], m 1..4, i 1..3.

Then outer summand = sum(j, 1, 4, innerf), where j is global. But outerf isn't needed as a named procedure — can the summand be the expression "sum(j,1,4,innerf)"? Summation procedure signature: sum(aa,bb,v,f) with f a real procedure parameter. To pass "sum(j,1,4,innerf)" as f, we need a function. So define outerf(m) := sum(j, 1, 4, innerf) — note outerf takes argument m (value of outer loop variable i) but ignores it; uses global i. Hmm wait: outer sum: sum(i, 1, 3, outerf). For each i, computes outerf(i) = sum(j,1,4,innerf). innerf(m) = a[i,m]*b[m,i]. Correct: sum_i sum_j a[i,j]*b[j,i].

But note: inner call sets j; innerf uses i (global, unchanged during inner call). Outer loop variable is i (global). OK.

Also declaration order: innerf before outerf. Both real procedures with integer parameters.

Potential subtlety: when calling f(v), f is a formal procedure parameter called by name — MARST should generate a call.

Also: sum returns real; result 1: 385.0? outreal prints "385". OK — the task says print only the number. OK.

Edge: "value" part: value aa, bb — should I use value? Without value, aa, bb are name parameters, no problem. Skip value or include it; the spec must include them.

Let me write it and test.

Program text:

begin
  integer i, j;
  integer array a[1:3, 1:4], b[1:4, 1:3];
  real procedure sum(aa, bb, v, f)(integer aa, bb, v);
    real procedure f;
    begin real s; s := 0; for v := aa step 1 until bb do s := s + f(v); sum := s end;
  real procedure sq(x); integer x; sq := x * x;
  real procedure inv(x); integer x; inv := 1.0 / x;
  real procedure t(x); integer x; t := 1.0 / (x * (x + 1));
  real procedure innerf(m); integer m; innerf := a[i, m] * b[m, i];
  real procedure outerf(x); integer x; outerf := sum(j, 1, 4, innerf);
  begin
    for i := 1 step 1 until 3 do for j := 1 step 1 until 4 do
      begin a[i, j] := i + j; b[j, i] := j - i end;
    outreal(1, sum(1, 10, i, sq)); ...

Wait sum(aa,bb,v,f): I put v third. Call: sum(1,10,i,sq)? Actual parameters: aa=1, bb=10, v=i, f=sq. But wait: for loop "for v := aa step 1 until bb" — v is a name parameter, OK.

Hmm, note about passing f=sq: is a procedural argument allowed? Test.

Calls:
outreal(1, sum(1, 10, i, sq)); outstring(1, "\n");
outreal(1, sum(1, 100, j, inv)); outstring(1, "\n");
outreal(1, sum(i? wait use a dummy variable... sum needs a variable for v; reusing i is fine: after filling arrays. sum(1, 3, i, outerf) — outerf ignores its argument and uses global i which is the loop variable being assigned. OK.
outreal(1, sum(1, 50, i, t)); outstring(1, "\n");

Wait, but outerf references innerf before innerf's declaration? Declare innerf before outerf — yes, order matters.

One concern: outerf's body calls sum(j,1,4,innerf) — passing innerf as a procedural argument, no problem.

Also 1.0 literal — I'll test whether MARST accepts it. Fallback: inv := 1 / x, but x is integer → integer division. Use realpart(x)? MARST may not have that. Alternative: 1.0 might not be supported; in that case use inv := x / (x*x)? Hmm 1/x: can be written as (x / (x*x))? integer division again. Better: t? Just test it anyway.

Also outreal format: prints up to 12 significant digits, e.g., result 2 is about 5.18737751764. OK.

Let me test.

## Turn 2

The formal parameter part seems to have issues: maybe procedure-type formal parameters in a spec part aren't parsed that way, or maybe the grouping in parentheses of the heading confused things. Line 4 is the heading: "real procedure sum(aa, bb, v, f)(integer aa, bb, v);" followed by the spec part "real procedure f;". Error: "missing semicolon after formal parameter part" at line 4 — maybe the spec part needs to be on a single line? No, line breaks shouldn't matter. Maybe "real procedure f;" in the spec part isn't supported as a form for procedure-type formal parameters. Maybe MARST doesn't support procedure-type formal parameters at all.

Let me test a small program that has a procedure-type formal parameter and see what happens.

## Turn 3

Procedure-type formal parameters can't be used at all in MARST's spec section? Maybe the grammar expects a spec section without procedure designators, like `f;`. In fact, MARST's grammar might only support `integer x;` in the spec section, and not support procedure-type formal parameters. So procedure-type formal parameters can't be used.

Alternative: use a single summation procedure with a switch-based approach... but the summand (summand) differs per call. Trick: pass the summand via a switch? Or define a procedure that takes an integer "kind" parameter and evaluates the expression? But the task says "the summand is written as an expression using the summation index, and the procedure evaluates it." Hmm.

Alternative: a generic sum procedure that takes two procedures via... can't pass procedures. But I could write a summation procedure that takes a switch selecting from a set of procedures: `sum(lo, hi, switch_kind)` — but the switch has to be declared in the calling scope... in ALGOL 60 you can pass a switch as a formal parameter! `procedure sum(lo, hi, s)(integer lo, hi, s)` hmm, the syntax for a switch formal parameter is: within the formal parameter list `integer lo, hi; switch s` hmm, actually can the switch formal parameter be written as `procedure sum(lo, hi, s); integer lo, hi; switch s;`? Formal switch parameter: in the heading's formal part just list `s` in the identifier list, and specify `switch s` in the spec section. I think the Revised Report's grammar supports switches as actual parameters. But MARST might support it.

But the task requirement: the summand should be an expression in terms of the summation index. Passing different expressions via switches is a workaround, but each summand would become a named procedure, not an expression. A simpler alternative: a sum procedure that takes an integer "which" code and evaluates via a switch over expression bodies inside the procedure:

real procedure sum(lo, hi, sel)(integer lo, hi, sel);
  s := 0;
  if sel = 1 then for ... s + f1 else ...

But the task says the summand is written as an expression using the index. The code-based selection approach would evaluate the expression for each value of the index. But that puts the expressions inside the sum procedure and defeats the point of "generic".

Better approach: test whether MARST supports procedure-type formal parameters when the spec is written correctly. The error "missing semicolon after formal parameter part" is at the heading... maybe the syntax for the procedure-type formal part is: `real procedure f` inside the parens without the spec section: `procedure apply(f)(real procedure f)`? Hmm. The actual correct form of a procedure designator formal parameter is: within the formal parameter part you can write `integer procedure f` (the procedure designator itself serves as the spec section). Example:

procedure apply(x, f); real x; f := ... no wait.

Revised Report 4.2: "procedure identifier(actual parameter part)(procedure specification part)" where the formal parameter part can contain `procedure` declarations like `integer procedure f;`. My first attempt put `real procedure f;` in the spec section. Error "missing semicolon after formal parameter part" — this refers to the parenthesized formal part `real procedure f; real x` hmm. Maybe in procedure-type formal parameters the syntax must be: heading `real procedure sum(aa, bb, v, f)(integer aa, bb, v)` followed by the spec section `real procedure f;` — and the error on line 4 "missing semicolon after formal parameter part" might be because the parser sees `real procedure f` inside the spec section but can't handle it. Maybe the parser only handles formal spec sections starting with array/switch/label/string? Maybe procedure-type formal parameters are simply not supported in this implementation (known MARST limitation?).

Quick workaround: avoid procedure-type formal parameters. Use switches: declare the procedure sum with a switch formal parameter? Switch as formal parameter — MARST might support it. Test:

procedure sum(lo, hi, sel)(integer lo, hi); switch sel; ... call by name? Formal switch parameter: heading `procedure sum(lo, hi, s); integer lo, hi; switch s;` hmm, but a switch formal parameter has to appear in the spec section, and the actual switch is passed by name; that's standard. Let me test whether MARST accepts switch formal parameters.

Actually simpler: a sum procedure with an integer kind and case inside:

real procedure sum(lo, hi, kind)(integer lo, hi, kind);
begin real s; s := 0;
  if kind=1 then for ... s + i*i
  else if kind=2 ... s + 1.0/i ...
  ...
  sum := s end

But the task demands "a single general-purpose summation procedure... summands written as an expression using the summation index". A case-based one is not general-purpose. Better to find a way to pass an expression. Trick: pass by name? Can't pass a procedure.

Another approach: use `call by name` for the index? No.

Alternative: have the sum procedure call a function through a label? ALGOL 60 has no function pointers other than procedure designators.

Test switch formal parameter:

begin
procedure sum(lo, hi, s)(integer lo, hi); switch s;
begin real t; t:=0; for lo := ... end
integer switch sw := ...
end

Hmm, but the summand differs per call; with a switch approach each summand would need its own procedure and you'd pass a switch over those — still "one summation procedure" that loops the index and evaluates via `go to`... actually a switch can only be used with `go to` over statements, not expressions. So to evaluate a summand at each index with a switch: put statement bodies for each summand inside the sum procedure:

procedure sum(lo, hi, sel); integer lo, hi, sel;
begin integer s...

Hmm. Let me first test whether MARST supports switch formal parameters and procedure-type formal parameters in some syntax. Let me test a few variants.

## Turn 4

The first variant worked — with procedure-type formal parameters in the form where you use the procedure designator `real procedure f` in the specification part... no wait, I wrote the procedure-type formal parameters in the *specification part* after the end of the heading: `procedure apply(f, x); real procedure f; real x; apply := f(x);`. That worked! Great. So then why did the parenthesized style fail? Probably the parenthesized style isn't supported for procedure-type formal parameters. Alright, let's use the semicolon style.

Now let's write the complete program using the old-fashioned style:

real procedure sum(aa, bb, v, f); integer aa, bb, v; real procedure f;
begin real s; s := 0; for v := aa step 1 until bb do s := s + f(v); sum := s end;

Note that v is passed by name (that's fine). The summand function f takes an integer argument.

For the double sum: an outer sum using a procedure outerf that does the inner sum. The inner procedure needs access to i — i is a global integer in the main block, and is modified by the for loop in the outer sum (passed by name? actually the v parameter of sum is a formal parameter; I'll pass `i` as an actual argument by name; then the for loop over v will modify i). But careful: the outer sum passes v = i by name; inside outerf(i's value) we reference i. Since actual argument `i` is a variable in the main block, it works.

But nested calls: outer sum with v=i (main block's i), inner sum with v=j (main's j). Inner f(m) := a[i,m]*b[m,i], outer f(x) := sum(1,4,j,innerf). But j must be declared in the main block. Also, innerf uses the current value of i — but the outer for loop binds v := i by name, and the for loop sets i. Good.

Wait: the actual argument of outerf is passed as f(x) with a real procedure designator f. Outer f: procedure outerf(x); integer x; begin outerf := sum(1,4,j,innerf) end. Hmm, j is main's integer; no problem.

Actually, can the actual argument be a procedure designator used by name? It should be possible.

Let's write the complete program and test it.

## Turn 5

Verification: 1. sum i²(1..10)=385 ✓. 2. H_100 ≈ 5.187377517639621 ✓. 3. Double sum: Σ_{i=1..3} Σ_{j=1..4} (i+j)(j-i) = Σ_i Σ_j (j²-i²) = Σ_i [ (1+4+9+16) - 4i² ] = Σ_i [30 - 4i²] = 90 - 4·14 = 34 ✓. 4. sum 1/(n(n+1)) = 1 - 1/51 = 50/51 ≈ 0.980392156863 ✓.
