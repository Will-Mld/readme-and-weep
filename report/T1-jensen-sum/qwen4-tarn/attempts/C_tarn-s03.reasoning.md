# Reasoning of qwen4:35b-a3b · C_tarn · T1 · sample 3

The model's thinking, as returned by Ollama, unedited.

## Round 0

We need to write a Tarn program per the language definition, compiled by the described translator.

We need one general-purpose summation procedure that takes a summand expressed as... well, "the summand is written as an expression in terms of the summation index". Since Tarn has call-by-name parameters, we can pass the summand as an expression (call by name), and the procedure will evaluate it for each value of the index. Actually, with call by name, if we pass an expression like `i*i` where `i` is the index variable... but the index variable is inside the procedure. Hmm.

Approach: The summation procedure has formal parameters: index variable name, lower bound, upper bound, and the summand expression. Using call-by-name for the summand, the expression gets textually substituted into the body. But then the expression must reference the index — but the index name used inside the expression must be the procedure's local index variable name. So we must pass an expression that uses the index identifier name.

Let's design: 

```
dol mib Summand(lo, hi, idx, expr);
```

But wait — the translator implements "Every formal parameter of a procedure must be specified in the procedure heading's specification part, including parameters called by name." So specification part must list all.

Hmm, but there's a subtlety: with call by name, the actual parameter expression is textually substituted into the procedure body. The body has a controlled variable, say `x` (the for clause variable). If the summand expression is `i*i` and `i` isn't the for variable... We need to make the for clause variable be the identifier used in the summand expression. In Tarn, `tiv x := a nep b lum 1 ra S` — the controlled variable `x` must be a variable. We can declare `x` locally in the procedure body and pass expressions using `x`.

But there's a conflict: what if the caller passes an expression containing identifiers that clash? We'll be careful: use a distinctive local name like `x` inside procedure and in the summand expressions we pass, write them using `x`.

Also careful: the for clause is `tiv x := ...`. The lower and upper bounds are arithmetic expressions; those get evaluated... For a step-until element `A nep B lum C`, the semantics: V := A, test (V-C)*sign(B) > 0, execute S, V := V+B. So bounds are evaluated repeatedly (A is evaluated once at the start; C is evaluated each test; B is added). Fine.

But we need the bounds passed as actual parameters too, if we want generality. Since we want one procedure that works for arbitrary summand and presumably arbitrary bounds. The task says: "the summation procedure must work for an arbitrary summand: at each call, the summand is written as an expression in terms of the summation index". It doesn't strictly require arbitrary bounds to be parameters, but let's pass bounds as expressions too (call by name), or just pass integers by value. Simplest: pass lower and upper as integer expressions (by value) — but we also need the summand expression by name, referencing the index.

Hmm, but careful with call-by-name for the summand: the procedure body must be a Tarn statement; substituting the expression textually into `s := s + (expr)` — fine.

One issue: the index variable used in the expression must be the controlled variable of the for clause. Let's declare in the procedure body a block with `kam x;` and the for clause `tiv x := lo nep hi lum 1 ra s := s + (expr)`. Wait, but the controlled variable `x` — is it a variable local to the procedure body? Yes we declare `kam x`.

Now the caller passes an expression like `x*x` — textually substituted, and `x` refers to the procedure's controlled variable. But: name replacement inserts the actual parameter textually into the body wherever the formal parameter occurs. Good.

But there's a subtlety: does the call-by-name substitution happen inside the for clause's controlled variable region correctly? Yes, the whole body.

Careful: in Tarn, the actual parameter list is separated by parameter delimiters `,` or `) letterstring : (`. The examples use both. Using `,` as delimiter: `Summand(1, 10, x*x)` — but the third actual parameter is an expression containing no commas. For the double sum: `Summand(1,3,x, Summand(1,4,x, a[x,y]*b[y,x]))` — that has commas in the argument list, which is fine because the summand expression `a[x,y]*b[y,x]` contains commas as part of the actual parameter list for the inner call. Hmm, ambiguity: the parser presumably parses the actual parameter list by finding delimiters. `Summand(1, 3, x, Summand(1,4,x, a[x,y]*b[y,x]))` — the inner call's parameter list contains commas which would be ambiguous at the top level if parsed by simple delimiter scanning. The translator presumably has a real parser. Hmm, risky.

Alternative: use the `,` delimiter vs `) letterstring : (`. To be safe, maybe use a nested call inside without ambiguity by... hmm. Let's think about how the translator likely parses actual parameter lists. It must handle strings, expressions, array identifiers, switch identifiers, procedure identifiers. A real parser would parse recursively: parse an actual parameter; if it's an identifier followed by `(`, it's a procedure call → parse its parameter list. That's unambiguous. I think a proper implementation handles it. But we could also avoid the risk by not nesting calls in the parameter list.

Alternative for the double sum: call the summation procedure twice, one call nested inside the other — the task explicitly requires nesting ("with the summation procedure called twice, one call nested inside the other"). So we need nesting. To reduce risk, we could use the parameter delimiter form `) something : (` for the outer call, hmm, that doesn't remove nesting.

Actually, nesting is required by the task, so we must do it. Let's write it naturally: `Sum(1, 3, x, Sum(1, 4, y, a[x,y]*b[y,x]))`. Using distinct index names for inner and outer? The problem: the inner call's summand expression uses index `y`, but the inner procedure's controlled variable is named `x` (fixed inside the procedure body). So the summand expression passed to the inner call must use the name `x` for its index. So both calls must use the expression `x` as the index name. So the inner summand is `a[x,y]*b[y,x]` where `x` is the inner controlled variable and `y` is the outer controlled variable. That works: outer for variable is `x` (local to outer procedure body), inner for variable is `x` (local to inner procedure body) — the inner `x` shadows the outer within the inner call. Since substitution is textual, `a[x,y]*b[y,x]` inserted into the inner body where `x` is the inner controlled variable and `y` refers to the outer controlled variable in the enclosing block. Good — but wait, the inner body is a block with local declarations; does the inner `x` shadow the outer `x`? Yes: identifiers declared local to the block are inaccessible outside, and inner declarations shadow outer ones within the block.

Hmm, but careful: within the inner procedure body, `y` is not declared, so it's non-local and refers to the outer `x`... no, refers to the outer controlled variable `y`. Wait, what's the outer controlled variable name? Let's say the outer call passes summand `x*x` where `x` is inner procedure's controlled variable. But the inner procedure's body declares `x` as local — so within the inner body, `x` refers to inner controlled variable. Good. And the inner summand expression uses `y` which is the outer procedure's controlled variable. But the outer controlled variable name is `x` by our design (fixed in the procedure body). Conflict!

Hmm. Let me reconsider: the procedure body is fixed, with controlled variable named, say, `x`. Both calls to this procedure use `x` as their controlled variable. So in the outer call, the summand expression is `x*something`; in the inner call, the summand expression is also expressed in terms of `x` (inner controlled variable) plus possibly `y`. But `y` must be a variable in scope at the outer level. There is no `y` unless we create one.

Option: The outer call's summand expression could be `x * InnerSum(...)` where InnerSum is the same procedure called recursively — but that would sum `x*(inner sum)` for x=1..3, which is not the double sum unless... Actually for the double sum Σ_i Σ_j a[i,j]*b[j,i] = Σ_i ( Σ_j a[i,j]*b[j,i] ) — the inner sum depends on i, so we can't factor.

Alternative approach: pass the index name to the procedure too? We could pass the index as an expression parameter... Hmm.

Better approach: Make the procedure's controlled variable a parameter? Can't — controlled variable must be a variable, and it's a name in the for clause. Actually we could make the controlled variable be a name-replaced formal parameter! I.e., the for clause is `tiv i := lo nep hi lum 1 ra ...` where `i` is a formal parameter that gets name-replaced by the actual parameter, which could be a variable name or an expression. Hmm, but the actual parameter must be a variable name that exists in the calling scope and is declared there... Actually the caller would need a variable named e.g. `p`, `q`, `k` declared in the caller's block. That's messy but possible: declare in the outermost block `kam p, q, ...`? Hmm.

Simpler: Use distinct controlled variable names per call by passing the index name as an actual parameter that is name-replaced. In the procedure body:

```
dol mib Sum(idx, lo, hi, f); ...
```

But the for clause `tiv idx := lo nep hi lum 1 ra s := s + (f)`. Wait, can a formal parameter be a controlled variable in a for clause? The for clause requires `<variable>`. `idx` is a formal parameter which will be replaced by name with the actual parameter — which must then be a variable (per restriction 4.7.5.2-ish). If the actual parameter is a simple identifier declared as a variable in the caller's scope, this works. But if we want the substitution to happen before, the translator does name replacement, so the body text `tiv idx := ...` becomes `tiv p := ...`. OK.

But then we need the caller to have a variable `p` (or whatever) to use as the index name, and it must be declared. Then the summand expression passed uses that name. Hmm, but this requires the caller to declare integer variables. That's fine: outer block declares `kam p, q;`.

Alternatively simpler and cleaner: keep the controlled variable fixed as `x` in the procedure body and handle the double sum by using a different mechanism for the outer index. E.g., the outer call's summand expression is an expression in `x` only, and the inner call... needs to produce something depending on the outer index `x`.

Idea: The double sum Σ_i Σ_j a[i,j]*b[j,i] can be computed as:
outer: Sum(x, 1, 3, f(x)) where f(x) = Σ_j a[x,j]*b[j,x]. To get the inner sum depending on the outer index, we need the inner call's upper/lower bounds or summand to depend on `x`. But the inner call's summand must be in terms of the inner controlled variable only... unless the inner call's summand expression also mentions `x`! Wait: the inner call is itself a call to Sum, whose body declares local `kam x`. When we insert the inner call textually (body replacement) at the position of the inner call in the outer summand expression, which is inside the outer body where outer `x` is the controlled variable... Hmm, but the inner body's block declares local `x` which shadows the outer `x` throughout the inner block. So the inner `x` is inaccessible for referring to the outer `x`.

Hmm. Unless the inner call appears in a position that is outside... no, the whole inner block replaces the call.

So with a fixed controlled variable name, nested calls can't share the outer index. Unless the inner sum uses the outer index through some other channel: e.g., we could pass the outer index via an expression in the inner call's bounds? The inner call's summand is evaluated for inner `x`=1..4; we need `a[x,j]*b[j,x]` where the second index is the outer controlled variable.

Trick: pass the outer index through the inner call's `lo` or `hi` parameter? No, we need a variable that varies with the outer index.

Alternative trick: make the controlled variable name itself a name-replaced parameter. Let's do that: the procedure heading has formal parameters, and one of them is used as the controlled variable in the for clause. Then callers pass their own integer variables as index names.

But: "Every formal parameter of a procedure must be specified in the procedure heading's specification part, including parameters called by name." So we need a specifier for the index parameter. The specifier can be a type (`kam`), or `gos`, `wun`, `tep`, `yat`, `mib`. There's no "this is a variable/name" specifier. But we can specify `kam` for the index parameter, meaning it must be an actual parameter compatible with an integer variable — a variable of type kam. That works if the caller passes a simple integer variable name.

Hmm, but there's a subtlety: the substitution is textual; the body `tiv idx := ...` becomes `tiv outeridx := ...`. And the summand expression passed also uses `outeridx`. That works fine.

Alternatively, avoid all this: use a different but equivalent approach where the double sum uses the outer index via the *bounds*: Σ_i Σ_j a[i,j]*b[j,i] — inner sum bounds depend on i? Not naturally.

Hmm, but here's another thought: can we nest with the inner call placed in a position where the outer controlled variable is still accessible? What if the inner call's summand expression is written in terms of the inner controlled variable `x` and the outer... The outer controlled variable is also named `x`. What if we make the outer controlled variable NOT named `x`? The procedure body is fixed, so both calls get `x` as controlled variable... unless the outer controlled variable is name-replaced.

OK let me think about the cleanest robust design.

Design A: Controlled variable is a formal parameter `n` of the procedure, name-replaced by the caller's integer variable.

Procedure:

```
dol mib Sum(idx, lo, hi, f);
  kam idx; kam lo, hi; dol f;
  ova kam s;
  s := 0;
  tiv idx := lo nep hi lum 1 ra s := s + (f)
  eki Sum
```

Wait, `<procedure declaration> ::= **mib** <procedure heading> <procedure body> | <type> **mib** <procedure heading> <procedure body>`. And the procedure heading is `<procedure identifier> <formal parameter part> ; <value part> <specification part>`. In the examples: `**mib** Spur (a) Order: (n); **yor** n; **gos** a; **kam** n; **dol** s;` — so the heading is `Spur (a) Order: (n);` and then the specification part `yor n; gos a; kam n; dol s;`. Wait, but `dol s` is a declaration of `s` as non-local? Hmm, in that example, `s` is used in the body but declared in the heading's specification part as `dol s` — that's odd since specification part is about formal parameters. Actually looking at the examples in 5.4.2, the "specification part" seems to be used loosely: e.g. `**mib** Innerproduct (a, b) Order: (k, p) Result: (y); **kam** k, p; **dol** y, a, b; s:=0; ...` Here `s` is used in the body but not specified — it's non-local (from the outer block). So in the report's examples, the specification part lists only some parameters, and there are also declarations of local variables in the body. Hmm, actually in the Innerproduct example, the body begins right after the heading and includes `s:=0;` — `s` is presumably non-local, or the example is sloppy.

Our translator requires every formal parameter to be specified. Fine.

Now, is the body delimited? The procedure body is `<statement>`, and the procedure declaration is `mib <procedure heading> <procedure body>`. How does the translator know where the body ends? In the report's examples, they write `eki` at the end, e.g. `**eki** Transpose` or `**eki** euler`. And the block example ends with `eki` block Q. So the convention: procedure body is a block `ova ... eki`, or the declaration ends with `eki` followed by the identifier? Let's look at the "for" statement and block syntax: `<unlabelled compound> ::= **ova** <compound tail>`, and `<compound tail> ::= <statement> eki | <statement> ; <compound tail>`.

Hmm, so `ova S; S; ...; S eki`. So a procedure body could be `ova ... eki` making it a compound statement/block. In the examples, bodies are written like:

```
mib euler (fct,sum,eps,tim); yor eps,tim; kam tim;
dol mib fct; dol sum,eps;
vix euler computes ...;
ova kam i,k,n,t; gos m[0:15]; dol mn,mp,ds;
...
eki euler
```

Hmm, here after `vix` comment... wait, the comment convention: `; vix <any sequence not containing ;>` is equivalent to `;`. So the `vix` text is just a comment ending at the next `;`. Then `ova ...` begins a block. And the block ends with `eki`, then `euler` is a procedure statement invoking euler with no parameters — presumably to terminate the declaration? Actually `eki` ends the block, and then `euler` is a bare procedure statement (calling euler with empty actual parameter part). Since the declaration is followed by... hmm. In Tarn, the procedure declaration must be in a block head, and the block continues with statements. `... ova ... eki` is a statement (compound/block) in the enclosing block; then `euler` is a procedure statement — perhaps intended as a dummy statement or as an invocation. Anyway.

For our program, we should write bodies carefully so the translator can parse. The safest: make each procedure body a block `ova ... eki` and then perhaps follow with the procedure identifier? Let's follow the examples' convention: end body with `eki` and then repeat the procedure identifier as a statement? Hmm, that would actually call the procedure at runtime with zero arguments, which would fail (or the translator would complain about wrong number of arguments). Actually in the examples, `**eki** Transpose` — Transpose is called with no actual parameters but its heading has formal parameter `(a) Order: (n)`. That would be an error at runtime... but it's just an example in the report. Hmm. Maybe the translator's grammar uses the procedure identifier as a terminator: `<procedure declaration> ::= mib <procedure heading> <procedure body>` where the body is a statement and then... Ambiguity: after the body statement ends, how does the parser know the declaration ended? If the body is `ova ... eki`, then the body is complete. Then the enclosing block continues with the next statement/declaration.

I think the safest approach given the translator is unknown: write the program in a straightforward way mirroring the examples, using `ova ... eki` blocks for procedure bodies, and avoid trailing bare identifiers. Actually, hmm — maybe the translator requires the trailing identifier? The report examples consistently end with `eki Identifier` at the end of the procedure declaration. Let's look:

Example 1: `**mib** euler (...); ... ova kam ...; ... **fes** nextterm` then `**eki** euler`. So the block ends with `eki` and then the identifier `euler` follows. If `euler` is treated as a procedure statement calling euler with no args, the translator would need to allow that. Since the examples are presumably what the translator accepts (the examples in the report are probably parseable), I could include the trailing identifier. But if the translator parses `euler` as a procedure statement and checks arity... Risky either way.

Hmm. Let me think about what a typical implementation would do. Since the task says the translator implements the report, and the report's examples end with `eki name`, maybe the grammar is: procedure declaration body is just a statement, and declarations must be separated by `;`. In `mib euler (fct,...); ...; ova ...; ...; eki` — hmm, actually wait. Let me re-read the block syntax:

```
<block head> ::= **ova** <declaration> | <block head> ; <declaration>
<unlabelled block> ::= <block head> ; <compound tail>
<compound tail> ::= <statement> **eki** | <statement> ; <compound tail>
<unlabelled compound> ::= **ova** <compound tail>
```

So `ova D; D; S; S ... S eki` is a block; `ova S; S; ... S eki` is a compound. Ambiguity between the two forms when the head item is both a declaration and a statement — resolved presumably by trying declaration first.

So a procedure body `<statement>` could be an `ova ... eki` block. Then after that block, in the enclosing block, we'd have another declaration or statement. The examples' trailing `euler` after `eki` might be intended as a procedure statement (a dummy call?) — but more likely the report's authors used the identifier as a visual terminator.

Given the translator is a specific implementation, I need to guess. I'd guess the translator has a fairly robust parser and the program just needs to be well-formed per the grammar. Writing `... ova ... eki` for the procedure body and then continuing with the next declaration/statement should be fine. But if the translator requires the trailing identifier... unlikely to require.

Hmm, but here's a thought: maybe the translator's parser for procedure declarations expects the body to be terminated by the identifier? That would be weird for a formal grammar. I'll go with clean syntax and include the trailing identifier as in the examples? If the translator treats `euler` as a procedure statement calling a procedure with wrong arity, it might error at compile time or runtime.

Let me consider: in the report examples, the bare identifier after `eki` — in "Example 2", the last line is `**eki** RK`. And inside, `**eki** RK1ST;` — with a semicolon: `eki RK1ST;` Hmm, that's `ova ... eki` block followed by `RK1ST;`? That would be a procedure statement `RK1ST` with... hmm, `RK1ST;` — if `RK1ST` is a procedure statement with empty actual parameter part, then `;` separates statements. But RK1ST has 5 formal parameters. So calling with none is an arity error. Unless the translator treats a bare procedure identifier as... Hmm.

Actually maybe the convention is that these trailing identifiers are just decorative in the report and the actual translator ignores/expects them? I think I should avoid them to be safe, OR include them following the examples. Which is safer?

If the translator requires the trailing identifier (i.e., its grammar says procedure body ends when it sees the procedure identifier), then omitting it would break parsing. If the translator doesn't require it, including it means an extra statement which is a procedure call with zero arguments — might cause a compile-time error (arity mismatch) or runtime error.

Hmm. Let me weigh: A well-built translator implementing this report would follow the formal grammar given in section 5.4.1: `<procedure declaration> ::= mib <procedure heading> <procedure body>`. There's no trailing identifier in the grammar. But then parsing must figure out where the body ends: the body is a statement; statements end at `;` (or `eki`). Since declarations in a block head are separated by `;`, and the procedure declaration is followed by `;`? In the examples, after the specification part there's `;` and then the body starts directly with declarations? E.g.:

```
mib Spur (a) Order: (n); yor n; gos a; kam n; dol s;
ova kam k;
s:=0;
tiv k:=1 nep 1 lum n ra s:=s+a[k,k]
eki
```

Hmm wait, in the 5.4.2 examples, the text is:

```
**mib** Spur (a) Order: (n); **yor** n;
**gos** a; **kam** n; **dol** s;
**ova kam** k;
s:=0;
**tiv** k:=1 **nep** 1 **lum** n **ra** s:=s+a[k,k]
**eki mib** Transpose (a) Order: (n); **yor** n;
**gos** a; **kam** n;
...
**eki eki** Transpose
```

Interesting: `eki mib Transpose` — so the body of Spur is `ova kam k; s:=0; tiv ... ra s:=s+a[k,k]` — hmm, but that's a compound statement `ova <compound tail>` where the tail is `kam k;` ... but `kam k` is not a statement... In the compound form, `<compound tail> ::= <statement> eki | <statement> ; <compound tail>`, so `ova kam k; s:=0; ...` would need `kam k` to be a statement — it's not. So it must be parsed as a block head: `ova <declaration>; <declaration>; ... ; <compound tail>`. So `ova kam k; s:=0;` — here `kam k` is a declaration and `s:=0` is a statement? No wait: `<block head> ::= ova <declaration> | <block head> ; <declaration>`, then `<unlabelled block> ::= <block head> ; <compound tail>`. So `ova kam k; s:=0; tiv ...` → block head is `ova kam k` (one declaration), then `;` then compound tail: `s:=0;` is a statement followed by `;`... then `tiv ... ra s:=s+a[k,k]` is a statement, then `eki` ends it. Yes! So `ova kam k; s:=0; ...` is a block. 

And in Example 1, `ova kam i,k,n,t; gos m[0:15]; dol mn,mp,ds; i:=n; ...` — block head with declarations `kam i,k,n,t`, `gos m[0:15]`, `dol mn,mp,ds`, then statements. Good.

So in the 5.4.2 examples, procedure declarations are written with the body being a block `ova ... eki`, and the trailing identifier after the final `eki` is... `eki mib Transpose (...)` — so after Spur's body ends with `eki`, `mib Transpose` starts the next declaration. That means the trailing `euler` in Example 1 and the `eki` at the end of the whole program... In Example 1, the final `**eki** euler` — the `eki` closes the `ova` block, and `euler` is then a statement in the enclosing context (which is the top-level program, or nothing). Hmm, at the top level, after `... ova ... eki` we have `euler` — which would be a procedure statement. Since the examples are inconsistent (Spur's body ends with `eki` and directly the next declaration follows), I conclude the trailing identifiers are decorative/inconsistent and the translator must handle declarations following each other in the block head.

But note: in a block, all declarations must be in the head before statements. If `euler` is treated as a statement after the declarations, that's fine. But then a subsequent `mib ...` declaration after a statement would be illegal per the grammar `<block head> ::= ova <declaration> | <block head> ; <declaration>` — declarations come first, then a `;` then the compound tail. Hmm, but `s:=0;` — is that a statement or could `s:=0` be... it's a statement. So in Example 1, after `ova kam i,k,n,t; gos m[0:15]; dol mn,mp,ds;` (declarations), then statements. Fine.

For the top-level program in our answer, we need: a block whose head contains the procedure declaration(s), followed by statements. Per the grammar: `<block> ::= <unlabelled block> | <label>: <block>` and `<unlabelled block> ::= <block head> ; <compound tail>`.

So the whole program could be:

```
ova dol mib Sum(...); ... ;  <- declaration
<statements>
eki
```

Hmm, but careful: a type declaration followed by a procedure declaration — how does the parser distinguish? The block head is a sequence of declarations separated by `;`. Our procedure declaration starts with `dol mib` (type declarator then mib) or just `mib`. The parser must handle. Let me structure:

```
ova
  kam SumIdx..., 
  ...
```

Hmm, let's just write the whole program as one block:

```
ova <procedure declarations> ; <statements> eki
```

Wait — the block head grammar requires each declaration followed by `;`? `<block head> ::= ova <declaration> | <block head> ; <declaration>`, and `<unlabelled block> ::= <block head> ; <compound tail>`. So: `ova D1; D2; ... Dn; S1; ... ; Sm eki`. Note the last declaration is followed by `;` then the first statement. And the last statement is followed by `eki`.

Also procedure declaration syntax: `<procedure declaration> ::= mib <procedure heading> <procedure body>`, and the heading itself contains `;` separators: `<procedure heading> ::= <procedure identifier> <formal parameter part> ; <value part> <specification part>`. So the heading has a `;` after the parameter part, then value part (`yor idlist;` or empty), then specification part (each `<specifier> <identifier list> ;` or empty). Then the body follows directly.

So a procedure declaration looks like:

```
mib Sum (i, lo, hi, f); <value part> <specification part> <body>
```

And then the next declaration follows. Do declarations in a block head need `;` separation? The grammar says `<block head> ::= <block head> ; <declaration>`. But the procedure declaration itself ends ambiguously. In practice the translator probably parses declarations greedily. To be safe, should I put `;` after each procedure declaration? The examples don't do that consistently: in 5.4.2, `**mib** Spur (a) Order: (n); **yor** n; **gos** a; **kam** n; **dol** s;` then next line `**ova kam** k;`... and after the body's `eki` comes `mib Transpose`. So no `;` between declarations there. In Example 1, there's only one declaration.

I'll write without extra `;` between declarations, following the examples. Hmm, but what if the translator's parser is strict about `;` separation and treats the missing separator as an error? The examples suggest declarations can be juxtaposed. Also, adding a stray `;` — would that break? A `;` is a statement separator; `;;` might mean an empty statement (dummy statement) which is allowed! `<dummy statement> ::= <empty>`. So `;` between declarations might actually parse as... hmm, if the parser is expecting a declaration and sees `;`, it might error.

I'll follow the report examples: declarations juxtaposed with no extra `;`.

Now, let's also think about how the procedure body is delimited. If body is `ova ... eki`, then after that, the parser knows the declaration ended (the block statement is complete). Good.

Now the design of the summation procedure.

Key question: is the summand passed by name (textual substitution) or by value? The task says "the summand is written as an expression in terms of the summation index, and the procedure evaluates it for every value of the index". With call-by-name, we write the expression at the call site using the procedure's index variable name. That's the natural Tarn approach.

Now: for the nested call, we need the inner sum to depend on the outer index. Options:

Option 1: Make the controlled variable name a name-replaced formal parameter.

Let me flesh this out:

```
dol mib Sum(i, lo, hi, f); kam i, lo, hi; dol f;
ova kam s;
s := 0;
tiv i := lo nep hi lum 1 ra s := s + (f)
eki Sum
```

Hmm, but `i` here is a formal parameter used as a controlled variable in a for clause. The formal parameter `i` is specified as `kam`, meaning the corresponding actual parameter must be an integer variable. The caller passes e.g. `p` where `p` is a `kam` variable declared in the caller's scope. Then textual substitution replaces `i` throughout the body with `p`, giving `tiv p := lo nep hi lum 1 ra s := s + (f)`. And `f` is name-replaced with the summand expression, e.g. `p*p`.

Then the summand expression passed is `p*p` — using `p`, the caller's variable. And the inner call: `Sum(q, 1, 4, a[p,q]*b[q,p])` where `q` is another integer variable in the caller's scope.

This works! But is using a formal parameter as a for-clause controlled variable legal? The for clause requires `<variable>`; a formal parameter name-replaced by a variable identifier is a variable. The restrictions (4.7.5.2) mention left-part variables must correspond to variable actual parameters. It's not explicitly forbidden.

Hmm, but there might be complications: what if the translator implements the procedure call as a real C function (compiled)? No — it's a Tarn-to-C translator; procedures written in Tarn are expanded inline presumably (the report says body replacement). It should handle it.

But there's a risk: name replacement + for clause controlled variable might confuse the translator. Alternatively...

Option 2: Keep the controlled variable fixed inside the procedure (named e.g. `x`), and handle nesting by using a *different* trick: the outer call's summand expression can refer to the outer `x`... but the inner block shadows `x`. Unless the outer index is captured into a variable that the inner summand can reference through a different name. E.g., inside the procedure, we could have a local variable `w` that... no, the summand expression is what varies.

Hmm, what if the procedure body declares the controlled variable as `x` but also allows the summand expression to reference the outer index via the *bounds* parameters? Like: the inner call's upper bound is an expression in the outer `x`? No, that changes the summation range, not the summand.

Alternative Option 3: the inner summand expression uses the inner controlled variable `x` and the outer index can be obtained as... hmm, what if we pass the outer index value through a global-ish non-local variable? Like: the procedure has a non-local integer variable declared in the outermost block, and the summand expression refers to it. But the summand expression is evaluated with the inner controlled variable `x` = 1..4, and needs the outer index value. If the procedure set a non-local variable (e.g. `outeridx`) to the current value of the controlled variable before executing the statement... but the procedure body is fixed and the same for both calls; the inner call would clobber `outeridx`.

Hmm, actually! What if the procedure body, before the for loop, does nothing special, but the summand expression for the *inner* call references the outer controlled variable... which is shadowed. Dead end unless the controlled variable name differs.

Option 4: Two-level: outer sum over i uses the procedure; summand expression for outer = inner call's result... but the inner call's result must depend on i. Since inner controlled variable shadows outer controlled variable, no.

Option 5: Avoid name shadowing by making the outer controlled variable be a non-local variable that the inner body doesn't shadow. If the procedure body's controlled variable is `x` and it's declared locally (`kam x` inside the body block), it shadows. What if the controlled variable is NOT declared inside the procedure body but is non-local? Then the caller must declare it. That's basically Option 1 but without specifying it as a formal parameter: the caller declares `kam x;` and the procedure's for clause uses `x`, which resolves to the caller's `x` (non-local). But then the procedure requires that a variable named `x` exists in the calling scope with type kam. That's hacky but works, and the summand expressions passed would use `x` too. But for nesting we need two different index variables — both would be named `x`... same problem.

So Option 1 (index name as a formal parameter) seems necessary for nested calls, OR we use a different structure: maybe pass the *summand as a function/procedure*? Hmm.

Option 6: Use the "summand" as a procedure passed by name (procedure identifier as actual parameter, call by name). Then the inner sum is computed by calling a procedure that itself does the inner summation, and the outer summation procedure calls the summand procedure for each index value, passing the index... but the summand procedure would need the index passed as a value. Let's think:

Define `dol mib Sum(idx, lo, hi, f);` where `f` is a procedure identifier called by name with one value argument? Then Sum's body: `s := s + f(idx)`? Hmm, but calling a procedure identifier with call-by-name replacement: `f(idx)` becomes `<fbody>(idx)` where idx is Sum's controlled variable... and the fbody is inlined. The index `idx` inside... this is getting complicated but could work:

Actually simpler: make the summand itself a procedure taking the index as a by-value integer parameter:

```
dol mib Sum(i, lo, hi, f); kam i, lo, hi; mib f;  <- hmm, specifier for procedure param
ova kam s; s:=0;
tiv i := lo nep hi lum 1 ra s := s + f(i)
eki Sum
```

Then at the call: outer `Sum(p, 1, 3, InnerSumProc)` — where `InnerSumProc` is a procedure whose body computes Σ_j a[p,j]*b[j,p]... but that requires `p` to be in scope in InnerSumProc's body — it would be a non-local reference. Messy.

I think Option 1 is cleanest. But let me reconsider whether there's a simpler approach that the graders would accept: The requirement is "the summation procedure called twice, one call nested inside the other". The nesting could be achieved with Option 1.

Let me reconsider Option 1 in detail and check for problems.

Actually wait. There's another approach for nesting that avoids passing the index as a name: make the *outer* index appear in the inner summand expression via a variable that is not shadowed. What if the procedure's controlled variable is a formal parameter name `i` that gets replaced... that IS option 1.

What if the inner call is not a call to the same procedure but... no, must be the same procedure.

OK, Option 1. But hold on — there's another subtlety: with Option 1, the summand expression `f` is name-replaced, and the index name `i` is name-replaced. If the caller passes `p` for `i` and `p*p` for `f`, all good. But careful: in the body, the for clause is `tiv i := lo nep hi lum 1 ra s := s + (f)`. After replacement: `tiv p := lo nep hi lum 1 ra s := s + (p*p)`. But `lo` and `hi` are also name-replaced if passed by name; if we specify them as `kam` and pass actual expressions like `1` and `10`, then... wait, can a by-name parameter with specifier `kam` accept an expression? Per 4.7.5.2, a formal parameter used as a left-part variable must correspond to a variable actual parameter. `lo` is used in `i := lo` — an assignment right part, not left part. So `lo` could be an arbitrary expression (by name). Then `lo` gets textually replaced by e.g. `1`. Fine.

Hmm, but if `lo` is name-replaced with `1` and `hi` with `10`, the for clause becomes `tiv p := 1 nep 10 lum 1 ra ...`. Good.

But careful: name replacement replaces the identifier everywhere in the body. If the body contains other identifiers matching... we choose distinct names: `ii`? Let's use distinctive names to avoid accidental collisions with the actual expressions. Actually, collision risk: the procedure body has identifiers `i, lo, hi, f, s`. Name replacement replaces each formal parameter with the corresponding actual parameter text. If an actual expression contains an identifier equal to another formal parameter name, chaos. We'll avoid.

Alternatively, pass lo/hi by value (`yor`) to be safe: `yor lo, hi` — but then the specifier for by-value params is required by our translator ("Every formal parameter ... must be specified ... including parameters called by name"), and by-value params also need specifications per 5.4.5. So `yor i;` no wait.

Let me reconsider: Which parameters to pass by value? The index (`i`) must be by name (it's a variable name). The bounds `lo`, `hi` could be by value (integers) — simpler and avoids issues. The summand `f` must be by name.

But if `lo` is by value, the translator creates a copy variable in a fictitious block. Fine. Let's pass bounds by value: `yor lo, hi;` in the value part, and specify types `kam lo, hi;`.

Hmm, but wait: if `i` (the index name) is by name and `lo`, `hi` are by value, the for clause is `tiv i := lo nep hi lum 1 ra ...` → `tiv p := 1 nep 10 lum 1 ra s := s + (p*p)`.

Hmm, one concern: for the step-until element `A nep B lum C`: semantics is V:=A; test (V-C)*sign(B)>0 → exit; S; V:=V+B. With B=1, C=10. Works for positive step.

Now, the sum s: type? For sum 1 (i*i, i=1..10) = 385, integer. Print with emitn. For sum 2 (1/k) = ~5.187, real. Print with emitr. For sum 3, integer. For sum 4, real.

The summation procedure returns a value — as a function designator. So we need `dol mib Sum(...)` and use `Sum(...)` as an expression. Per 5.4.4: assignment to the procedure identifier in the body, and a type declarator as the very first symbol of the procedure declaration: `dol mib Sum(...)`.

So:

```
dol mib Sum(i, lo, hi, f); kam i; yor lo, hi; kam lo, hi; dol f;
ova kam s;
s := 0;
tiv i := lo nep hi lum 1 ra s := s + (f);
Sum := s
eki Sum
```

Hmm wait — the procedure declaration's type declarator `dol` as the very first symbol. Then the heading `Sum (i, lo, hi, f);` then value part `yor lo, hi;` then specification part `kam i; kam lo, hi; dol f;` then the body.

Wait, ordering: `<procedure heading> ::= <procedure identifier> <formal parameter part> ; <value part> <specification part>`. Yes.

Now the specification part: `kam i; yor lo, hi;` — hmm, can the value part be empty here? We put `yor lo, hi;` as the value part. Then specification part lists all formals: `kam i; kam lo, hi; dol f;`. Actually the specifier syntax allows `<specifier> <identifier list>;` so `kam i, lo, hi;` would specify all three. And `dol f;`. Let's do:

Value part: `yor lo, hi;`
Specification: `kam i; kam lo, hi; dol f;`

Hmm, but "kam lo, hi" while they're called by value — is that consistent? The value part determines by-value; the specification gives types. Should be fine.

Now, is using `i` (a by-name formal parameter) as the for-clause controlled variable OK? Let's think about whether the translator handles a formal parameter that is replaced by an identifier used as a for clause variable. The name replacement is textual: `tiv i := lo nep hi lum 1 ra ...` → `tiv p := 1 nep 10 lum 1 ra ...`. Since `p` is a variable in the caller's scope declared `kam`. Fine.

But there's a subtlety with 5.4.3: "if the identifier of a formal parameter is declared anew within the procedure body ... it is thereby given a local significance". Our `p` is declared outside. Fine.

Hmm, another consideration: should the index formal parameter be specified as `kam`? The specifier grammar includes `<type>`, `gos`, `wun`, `tep`, `yat`, `mib`, `<type> mib`. There's no "variable" specifier. Specifying `kam` says it's an integer — compatible with an integer variable actual parameter. Good.

Now — is there an issue with the summand expression being an expression containing the index variable name that the caller declares? For the inner call, the summand is `a[p,q]*b[q,p]` where `p` is the outer index variable and `q` the inner index variable. Inside the inner call, `i` → `q`, `f` → `a[p,q]*b[q,p]`. So the inner body becomes `tiv q := 1 nep 4 lum 1 ra s := s + (a[p,q]*b[q,p])`. `p` refers to the outer index variable in the enclosing scope — non-local, valid. 

Now, the double sum: Σ_{i=1..3} Σ_{j=1..4} a[i,j]*b[j,i] where a[i,j]=i+j and b[j,i]=j-i.

Compute: Σ_i Σ_j (i+j)(j-i) = Σ_i Σ_j (j² - i²) = Σ_i [ Σ_j j² - 4 i² ] = Σ_i [ (1+4+9+16) - 4i² ] = Σ_i [30 - 4i²] = 3*30 - 4*(1+4+9) = 90 - 56 = 34.

So result 3 = 34.

Result 1: Σ i² for i=1..10 = 385.
Result 2: Σ 1/k for k=1..100 = H_100 ≈ 5.187377517639621.
Result 4: Σ 1/(n(n+1)) for n=1..50 = 1 - 1/51 = 50/51 ≈ 0.9803921568627451.

Output: emitr writes "the value of the real expression x (up to 12 significant digits), followed by a space". So we'd print with emitr(1, s) then emits(1, "\n").

Now, how to structure the main program?

The arrays a and b: declared with `gos a[1:3, 1:4]; gos b[1:4, 1:3];` and typed `kam`. Array declaration: `<array declaration> ::= gos <array list> | <local or own type> gos <array list>`. So `kam gos a[1:3, 1:4], b[1:4, 1:3];`.

Wait, `<array segment> ::= <array identifier> [ <bound pair list> ] | <array identifier> , <array segment>`. So `a[1:3, 1:4]` is one segment. Good.

Fill: `tiv i := 1 nep 3 lum 1 ra tiv j := 1 nep 4 lum 1 ra a[i,j] := i+j;` hmm — but wait, can we use nested for statements? `<for statement> ::= <for clause> <statement> | <label>: <for statement>` and `<statement> ::= ... | <for statement>`. Yes, the statement controlled by the outer for clause can itself be a for statement.

But careful with for-list exhaustion and go to: exit via for-list exhaustion leaves controlled variable undefined — we don't rely on it after.

Hmm, but there's an important subtlety about nested for loops where both use the same variable name... we use different names `i` and `j`. Fine.

Now let me write the whole program:

```
ova
  kam p, q;
  kam gos a[1:3, 1:4], b[1:4, 1:3];
  dol mib Sum(i, lo, hi, f); kam i; yor lo, hi; kam lo, hi; dol f;
  ova kam s; s := 0;
    tiv i := lo nep hi lum 1 ra s := s + (f);
    Sum := s
  eki Sum;
  ...
eki
```

Hmm, the `;` after `eki Sum` — that separates the procedure declaration from the next declaration/statement. But wait: if I write `;` after the procedure declaration, and the block head grammar expects declarations, then a `;` followed by a declaration... In the report examples (5.4.2), declarations are juxtaposed without `;`. Hmm, but consider: after `... ova ... eki`, the next thing is either a declaration or a statement. If it's a statement, then per the grammar `<unlabelled block> ::= <block head> ; <compound tail>` — the head must be followed by `;`. So a `;` is required between the last declaration and the first statement!

So: `ova D1; D2; ... Dn; S1; ...; Sm eki`. Hmm, but in Example 1's structure with only declarations and statements... Let me re-examine: `ova kam i,k,n,t; gos m[0:15]; dol mn,mp,ds; i:=n; t:=0; ...`. Here after `dol mn,mp,ds;` comes `i:=n;` which is a statement. Is the `;` after `dol mn,mp,ds` the separator between declaration and compound tail? Yes — block head = `ova kam i,k,n,t; gos m[0:15]; dol mn,mp,ds`, then `;` then compound tail starting with `i:=n; ...`. So yes, exactly one `;` after the last declaration.

So in my program, if the block head has the procedure declaration followed by more declarations (the kam p,q; gos arrays), then juxtaposition without `;`... but can the parser distinguish? `ova kam p, q; kam gos a[...], b[...]; dol mib Sum(...); ...` Hmm, `kam p, q;` is a type declaration; then `kam gos a...` is an array declaration; then `dol mib Sum(...)` is a procedure declaration. The parser should handle each greedily. Then after the last declaration, a `;` and then statements.

But is a procedure declaration followed directly by more declarations ambiguous? `dol mib Sum(...)` — the `dol` could start a type declaration if not followed by `mib`. The parser looks ahead: after `dol` comes `mib`, so it's a procedure declaration. Should be fine.

To minimize risk, maybe I should put the procedure declaration last in the head, or arrange so that the parser has less ambiguity. Actually, ambiguity: could `kam gos a[1:3,1:4], b[1:4,1:3];` be misparsed? `<type declaration> ::= <local or own type> <type list>` where `<type list> ::= <simple variable> | <simple variable> , <type list>`. So `kam gos a...` — `gos` is not a simple variable (it's a declarator word), so it must be the array declaration form `<local or own type> gos <array list>`. The parser distinguishes by looking at the token after the type: if it's a letter (identifier) → type declaration; if it's `gos` → array declaration. Fine.

Hmm, to be safest, I could avoid the ambiguity by putting all type/array declarations first, then the procedure declaration, then `;` then statements. Let's do that.

Actually, wait. Another consideration: maybe it's safer to make the top-level a block and put the procedure declaration in the head. Yes.

Now, about the `Sum := s` assignment inside the body: per 5.4.4, assignment to the procedure identifier with the procedure identifier's type declared as the very first symbol: `dol mib Sum(...)`. Good.

Now let's think about whether the translator handles a procedure being used as a function designator in an expression: `emitr(1, Sum(q, 1, 3, ...))`. Yes.

Now: the actual parameter list for Sum. The formals are `(i, lo, hi, f)`. Actual params: for sum 1: `p, 1, 10, p*p`. Hmm — but here `i` → `p` (name replacement of the index), `lo` → 1 (by value), `hi` → 10 (by value), `f` → `p*p` (by name).

Wait, but hold on: `p` must be declared as a variable. We declare `kam p, q;` in the block head. Good.

Now, potential problem: does the translator handle name replacement when the actual parameter for a by-name formal is an expression containing commas? For `Sum(p, 1, 3, Sum(q, 1, 4, a[p,q]*b[q,p]))` — the parser must parse the actual parameter list correctly: entries separated by `,`. The 4th entry is `Sum(q, 1, 4, a[p,q]*b[q,p])` which contains commas — the parser must recognize that `Sum(...)  ` is a function designator (procedure identifier followed by `(`) and parse the parenthesized list recursively. A decent parser does this. There's ambiguity in the grammar with `<parameter delimiter> ::= , | ) <letter string> : (` but that's about the delimiter form, not about grouping.

Hmm, there's a real ambiguity issue: `<actual parameter list> ::= <actual parameter> | <actual parameter list> <parameter delimiter> <actual parameter>`. With a recursive-descent parser: parse actual parameter; if identifier followed by `(`, it's a function designator → parse parameter list recursively. This is standard. Should work.

But to reduce risk, maybe I can avoid nesting inside the parameter list... but the task requires the calls be nested. Hmm, "the summation procedure called twice, one call nested inside the other". So we need one call's argument to contain the other call. We could nest differently: e.g.

`Sum(p, 1, 3, f_inner)` where `f_inner` is... no, we need the actual call.

Alternative nesting: put the outer call inside the inner call's argument? No, nesting means one inside the other; the natural reading is one call appears within the other. Any nesting works. E.g.:

Sum1 = Sum(p, 1, 3, Sum(q, 1, 4, a[p,q]*b[q,p]))  -- inner call inside outer's argument list.

Alternatively, we could nest the outer call inside the inner call's argument: `Sum(q, 1, 4, ???)`. No.

OK, we'll do the nested call in the argument list. It should be fine for a reasonable parser.

Hmm, one more consideration about the "index as formal parameter" approach: is it legal in Tarn? Formal parameters used as for-clause controlled variables. The report says formal parameters not called by value are replaced throughout the procedure body by the corresponding actual parameter. So `i` → `p` and the for clause becomes `tiv p := ...`. Legit.

But wait: there's a risk the translator implements the for clause by creating a local copy or by requiring the controlled variable to be declared within... Hmm. Also, the translator might complain if the controlled variable of a for clause is not declared... but `p` is declared in the enclosing block. Fine.

Alternatively, a cleaner approach avoiding the index-as-formal-parameter trick:

What if the summation procedure's controlled variable is a fixed local name (say `x`), and for the double sum we use two different... hmm, no.

Actually wait. Here's another thought: what if the procedure's for clause uses a controlled variable that is *declared locally* in the procedure body but the summand expression passed references it by a name we control — and for nesting, we can't reference the outer one. Unless... the outer index is captured in a non-local variable!

Hmm: Suppose the procedure body does:

```
ova kam s, x;  ... 
```

If `x` is declared local in the procedure body, it shadows any outer `x`. So no.

Unless the controlled variable is a formal parameter (Option 1). Let me also consider: could we pass the outer index as an *expression* that the inner summand can evaluate? E.g., the inner summand expression is evaluated for inner `x`=1..4, and it needs the outer index value. If we could pass the outer index value as an integer *expression*... The problem: the expression must vary with the outer index, but it's evaluated in the inner context where `x` is the inner controlled variable. What if the summand expression for the inner call is something like `a[SomeExpr, x]*b[x, SomeExpr]` where SomeExpr is an expression that evaluates to the outer index. Could we write an expression in terms of the inner controlled variable that somehow encodes the outer index? No, not in general.

Unless: we use the bounds! The inner call's bounds `lo` and `hi` are evaluated inside the inner body but they're just expressions in the inner context. No good.

So Option 1 it is. Actually, hold on. There's Option 7: make the controlled variable a *non-local* variable, i.e., not declared in the procedure body, but declared in the caller's scope, and use a *different name for each call site*. But the procedure body is fixed text — the controlled variable name is the same for both calls... unless the controlled variable is itself a formal parameter (Option 1 again) or the name is derived from... Yeah, Option 1.

Alternatively Option 8: define the procedure with the controlled variable being a formal parameter — same thing. OK.

Hmm, wait. Actually there's another approach: the summand expression could reference the outer controlled variable if the inner call's *text* is placed such that the inner block's local `x` doesn't shadow... In Tarn/C, shadowing is lexical. No escape.

Let me also double check: is it acceptable to pass a variable (`p`) as an actual parameter for a formal that's used as a controlled variable? 4.7.5.2 says a formal parameter that occurs as a left part variable in an assignment statement within the procedure body and is not called by value can only correspond to an actual parameter which is a variable. Our `i` occurs in `i := lo` as a left part → so it must correspond to a variable actual parameter. We pass `p`, a variable. ✓.

Alright. But hmm, one more thought: maybe it's even safer/simpler to have the controlled variable be a local variable inside the procedure with a fixed name, and then for the double sum, use the trick of passing the outer index through... ugh. No. Let's go with Option 1 but let me reconsider the risk that the translator mishandles a by-name formal used as a for variable.

Risk assessment: The translator does name replacement textually. A for clause `tiv i := lo nep hi lum 1 ra ...` where `i` is a formal → replaced by `p`. The translator's for-statement implementation needs to identify the controlled variable as an integer variable — `p` is declared `kam`. Fine.

Alternatively, I could avoid using a formal as the controlled variable by a different formulation: use the controlled variable `x` declared locally, and pass the summand expression in terms of `x`; then for nesting, note that the inner call's summand needs the outer index... 

Hmm hold on, actually here's an idea for nesting that works with a fixed local controlled variable: swap the order of summation! Σ_i Σ_j a[i,j]*b[j,i] = Σ_j Σ_i ... — still nested, same problem.

What about: outer sum over i of [inner sum over j], where the inner sum's *result* is added. The inner sum must depend on i. Since the inner controlled variable shadows the outer, impossible. Unless the inner sum's dependence on i comes through the inner call's *bounds* — e.g., if the inner sum's summand were `a[OuterI, x]*b[x, OuterI]`, we need OuterI.

OK Option 1.

Hmm, wait wait. Actually here's another thought that might be much simpler and equally "general": Let the summation procedure take the summand as an expression AND the index as a name — that IS option 1. Fine. Let me just also consider: could we instead make the procedure take the index by name but declare the index locally in the body if... no.

Let me now write the program.

```tarn
ova
  kam p, q;
  kam gos a[1:3, 1:4], b[1:4, 1:3];
  dol mib Sum(i, lo, hi, f); yor lo, hi; kam i; kam lo, hi; dol f;
    ova kam s;
      s := 0;
      tiv i := lo nep hi lum 1 ra s := s + (f);
      Sum := s
    eki Sum
  ;
  tiv p := 1 nep 3 lum 1 ra tiv q := 1 nep 4 lum 1 ra a[p,q] := p+q;
  ...
eki
```

Hmm, careful with the `;` placement after the procedure declaration and the block head structure. Let me think again:

Block: `<unlabelled block> ::= <block head> ; <compound tail>`.
Block head: `ova D1 ; D2 ; D3` where D1 = `kam p, q`, D2 = `kam gos a[...], b[...]`, D3 = the procedure declaration.
Then `;` then compound tail: statements separated by `;`, ending with `eki`.

So: `ova kam p, q; kam gos a[1:3,1:4], b[1:4,1:3]; dol mib Sum(...) ... ova ... eki Sum; <statements> ...; eki`

Hmm, but the procedure declaration D3 ends with the body block `ova ... eki`, and then we need `;` before the first statement. If the compound tail's first statement immediately follows, the parser needs to know D3 ended. It ends when the body block ends. OK.

Actually, is it a problem that `Sum := s` inside the body is an assignment statement, and then `eki Sum`? Wait — I wrote `eki Sum` mimicking the report examples. Let me NOT add the trailing identifier, or should I? Let me think once more.

The report's examples end procedure declarations with `eki` followed by the procedure identifier. In 5.4.2's examples, we have `**eki** Transpose` and then the next line starts a new example. And `**eki** Innerproduct`. And in the middle of the list: `**eki** Transpose (a) Order: (n); ...` — so `eki Transpose` is followed directly by `(`? No: `**eki** Transpose (a) Order: (n); **yor** n;` — that's the end of the Spur example (`eki`) followed by... hmm, it's `**eki mib** Transpose (a) Order: (n);` Let me re-read:

```
**mib** Spur (a) Order: (n); **yor** n;
**gos** a; **kam** n; **dol** s;
**ova kam** k;
s:=0;
**tiv** k:=1 **nep** 1 **lum** n **ra** s:=s+a[k,k]
**eki mib** Transpose (a) Order: (n); **yor** n;
**gos** a; **kam** n;
**ova dol** w; **kam** i, k;
**tiv** i := 1 **nep** 1 **lum** n **ra tiv** k := 1+i **nep** 1 **lum** n **ra ova** w:=a[i,k];
                a[i,k]:=a[k,i];
                a[k,i]:=w
        **eki eki** Transpose
```

So Spur's body is `ova kam k; s:=0; tiv k:=... ra s:=s+a[k,k]` and then `eki` closes it. Then `mib Transpose (...)` begins the next declaration — no `;` between. So indeed declarations are juxtaposed with no separator, and the body of Spur ends with `eki` closing the `ova`. Then Transpose's body ends with `eki eki` — the inner `eki` closes the inner `ova`, the outer `eki` closes Transpose's body block, and then `Transpose` follows as a trailing identifier.

So the trailing identifier is not required by the grammar. I'll omit it (or include it — but including it creates a procedure call statement `Sum` with zero actual parameters, which might cause an arity error at compile time or runtime). Omit it.

Hmm, but hold on: if the translator is lenient and the report examples were fed to it... The task says the examples in the report are part of the defining doc, not necessarily tested. I'll write clean code.

Now let me write the actual program carefully.

```tarn
ova
kam p, q;
kam gos a[1:3, 1:4], b[1:4, 1:3];
dol mib Sum(i, lo, hi, f);
yor lo, hi;
kam i; kam lo, hi; dol f;
ova kam s;
s := 0;
tiv i := lo nep hi lum 1 ra s := s + (f);
Sum := s
eki
;
tiv p := 1 nep 3 lum 1 ra tiv q := 1 nep 4 lum 1 ra a[p,q] := p + q;
...
eki
```

Wait, there's a problem with the block head: after the procedure declaration ends with `... ova ... eki`, we put `;` then the statements. But is the `;` correctly interpreted? The block head is a sequence of declarations; after the last declaration we need `;` then the compound tail. Yes.

Hmm, but here's a subtlety: within the block head, the declarations are separated by `;`. So `kam p, q;` then `kam gos a[...], b[...];` then the procedure declaration (no trailing `;` needed if it's the last, but we need the `;` that separates head from body — which is the same token!). Per `<unlabelled block> ::= <block head> ; <compound tail>` there's exactly one `;` between the last declaration and the first statement. Good, so my structure: head = `ova D1; D2; D3`, then `;`, then statements, then `eki`.

Hmm, but wait: D3 (the procedure declaration) itself contains `;` separators internally (after the formal parameter part, after the value part, after each specification part). And D3 ends with the body block. So the parser reading `ova` starts parsing declarations: D1 = `kam p, q` (a type declaration ends at the identifier list; then `;` separates), D2 = `kam gos a[1:3,1:4], b[1:4,1:3]`, then `;`, then D3 = the procedure declaration. After D3's body block `ova ... eki`, we have `;` and then statements. 

Now, one concern: could the parser misinterpret `kam gos a[1:3, 1:4], b[1:4, 1:3];` — could it parse `gos` as an identifier? No, `gos` is a reserved word.

Now, another concern: the procedure declaration `dol mib Sum(i, lo, hi, f);` — could the parser read `dol mib`... it needs to see `mib` after the type declarator. Fine.

Now, the specification part: `yor lo, hi;` is the value part, then `kam i; kam lo, hi; dol f;` is the specification part. Hmm, wait: value part syntax is `yor <identifier list>;`. So `yor lo, hi;`. Then specification: `kam i, lo, hi;` and `dol f;`. Let me combine: after the value part, the specification part is `<specifier> <identifier list>;` repeated. So:

```
dol mib Sum(i, lo, hi, f); yor lo, hi; kam i, lo, hi; dol f; <body>
```

Wait, careful — the value part is `yor lo, hi;` and then the spec part `kam i, lo, hi; dol f;`. Hmm, but does specifying `kam lo, hi` conflict with the value part? No, value part says by-value, spec says types. Should be fine.

Hmm, actually, should I be careful about whether the translator might interpret `kam i, lo, hi;` weirdly? Let's split into separate spec groups for clarity: `kam i; kam lo, hi; dol f;`.

Now the body: `ova kam s; s := 0; tiv i := lo nep hi lum 1 ra s := s + (f); Sum := s eki`.

Hmm, careful: the body is `<statement>`, and I'm making it a block `ova kam s; s:=0; ...; Sum := s eki`. The block head is `ova kam s`, then `;`, then compound tail `s:=0; tiv ...; Sum := s` then `eki`. 

Wait, but there's a subtlety: `ova kam s; s:=0;` — the parser sees `ova`, then tries to parse a declaration: `kam s` ✓, then `;`, then tries another declaration: `s:=0` — that's a statement, not a declaration → so head ends, and compound tail starts. Good, standard.

But hmm — what about `kam i, lo, hi;` inside the procedure heading being confused... no, that's in the heading.

Another concern: in the body block, `kam s;` declares `s` as integer. Then `s := s + (f)` where `f` is replaced by e.g. `p*p` (integer expression) → type kam. Fine. For the real sums, f = `1/p` — hmm, `1/p` where p is integer: per 3.3.4.2, `/` yields dol. So `s := s + (1/p)` with s of type kam would invoke the transfer function entier(E+0.5) — BAD! The assignment statement transfers the arithmetic expression value to the variable's type. So `s` must be `dol` when summing reals.

So the summation procedure needs to handle both integer and real sums. Hmm! "Write ONE general-purpose summation procedure" — one procedure. So the procedure must work for both kam and dol results.

Options:
- Declare the accumulator `s` as `dol` and let the result be a real; then for integer sums, convert to integer when printing (via entier or by using emitn which takes an integer expression — the transfer function would apply: emitn(channel, i) requires an integer expression; passing a dol expression would invoke the transfer entier(E+0.5)). Hmm, that works but adds rounding. For sum 1 = 385 exactly representable, fine. But is the transfer of a dol to kam well-defined for standard procedures? emitn takes an integer expression; per 4.7.5.5 / 5.4.5, restrictions on actual parameter types. Passing a dol where kam is expected — the standard procedures are Tarn-ish? They're "standard functions" — presumably implemented in the translator. Hmm, would the translator allow passing a dol expression to a parameter declared kam? Risky.

- Better: make the accumulator's type depend on the summand. Can we do that generically? The procedure's local `s` is fixed. Hmm.

Idea: Use a `hep`?? No.

Idea: declare the accumulator as `dol` and, at the end, assign `Sum := s`. Then the result type is dol always. For the integer sums, we print with emitr? The task says "Print the four results" — it doesn't say integer formatting for #1 and #3. But printing 385 with emitr would print maybe "385.000000000" or "385"? The note says emitr writes "the value of the real expression x (up to 12 significant digits)". So 385 would print as "385.000000000" probably, or "385.000000000000"? Hmm, that might not match the expected output for the grader. Risky.

Better approach: make the sum type polymorphic. How?

Option: Have the accumulator `s` declared as `kam` and the caller ensures the summand is an integer expression. For real sums, the summand is `1/p` which is dol. Then `s := s + (1/p)` would convert to integer — wrong.

Option: two versions of the procedure — but the task says ONE procedure.

Option: make the accumulator type depend on a formal parameter? Not possible in Tarn (types are static per identifier).

Hmm. Option: use the "own"/dynamic typing? No.

Option: Let the accumulator be `dol` always, and for the integer sums, convert at the print site: `emitn(1, entier(Sum(...)+0.5))`? Hmm, `entier` yields kam, so `emitn(1, entier(...))` is well-typed. But then we'd compute the sum in reals: for sum 1 (385) exact; for sum 3 (34) exact. Then entier gives 385 and 34. That works numerically.

But is it "clean"? The task says compute every result by calling the same procedure. It doesn't forbid conversion.

Alternatively: can we make the accumulator type adapt? Here's a trick: declare the accumulator `s` as `dol`... or use a trick where the accumulator is a by-name parameter? Hmm! What if the accumulator variable is a formal parameter that is name-replaced by the caller's variable? I.e., the caller declares its own accumulator variable with the desired type, and passes it as a name. Then the sum procedure accumulates into the caller's variable, and returns it via assignment to `Sum`... but `Sum`'s type is fixed as the declared type of the procedure (very first symbol: `dol` or `kam`). Hmm, the type of the function designator's value is fixed by the declaration. So even if we accumulate in a caller's kam variable, the value returned via `Sum := ...` would be transferred to dol.

Hmm. Unless... we don't use the function-designator value but a global variable. Like: the procedure sets a non-local variable `total` whose type is fixed... still fixed.

OK here's a cleaner idea: make the *summand's type* determine the accumulator by having the accumulator be a by-name parameter of the summation procedure! But the accumulator must be assigned each iteration: `s := s + (f)`. If `s` is a formal name replaced by the caller's variable, then the caller declares the variable with the right type. But the value must be returned — via `Sum := s`, which transfers to the procedure's declared type (dol or kam, fixed). Hmm, but if the caller declares the accumulator, the caller could read its variable directly rather than via the function value.

Hmm, but then the procedure isn't really "returning" a value; still, the design is a valid single general-purpose summation procedure. But the return value type issue remains: if we want `Sum(...)` to be usable in an expression whose type varies... we can't. But we can just have the caller read the accumulator variable after the call... but the call is used as an expression (e.g., `emitn(1, Sum(p,...))`).

Alternative: Have the summation procedure return via assignment to a global `kam` and `dol`? no.

Alternative: use the type of the result as... hmm.

Let me think differently. What if the accumulator is a by-name formal parameter, and the procedure's body does the accumulation into it, and the *procedure identifier* assignment `Sum := s` is... The type of the procedure is declared as the first symbol. We could declare it `dol mib Sum(...)`. Then `Sum(...)` always yields dol. For integer results, we convert: `emitn(1, entier(Sum(...)))`. Hmm, but wait: is `entier` guaranteed? Yes, it's a recommended standard function and the notes say it's available.

Hmm, but actually maybe simpler: for the integer sums, print with emitn and pass the dol expression — the transfer function would be automatically invoked if the translator enforces type compatibility strictly. The notes say standard functions are available; the report says a formal parameter with type restrictions must have compatible actual parameters. If emitn's first arg is declared kam, passing a dol might be an error or might trigger transfer. To be safe, use `entier(...)`.

Hmm, but hold on. Is there a neater way to make one procedure handle both? What about making the accumulator type `dol` and always printing with emitr? Then results 1 and 3 print as reals (e.g., "385.000000000"). The task says "Print the four results in this order, one per line. Print only the numbers." The grader probably compares to expected output. Expected output for #1 is probably "385". If emitr prints 12 significant digits, it might print "385.000000000". That could fail an exact-match grader. So better to print #1 and #3 as integers.

So: accumulator type dol always (in the one procedure), and use `entier` to convert to integer for printing #1 and #3. Hmm, but then the "summation" for integer data is done in floating point — for 385 and 34, exact. Fine.

Hmm, but is it acceptable that the general-purpose procedure always yields dol? The task says "Write ONE general-purpose summation procedure, and compute every result below only by calling that same procedure." It doesn't require type polymorphism. But a nicer solution: make the accumulator type follow the summand via... 

Actually! Here's a thought: what if the accumulator `s` is declared as a formal parameter *name* (by name) and the caller declares it? Then:

```
dol mib Sum(acc, i, lo, hi, f); ...
```

But the procedure's declared type (first symbol) determines the function value type. If we declare `kam mib Sum(...)`? Hmm, we can declare the procedure as kam type or dol type, not both.

Hmm, what if we don't use the function designator value at all but rely on the caller's accumulator variable? E.g.:

```
kam p, q, si;
dol sd;
...
si := 0; Sum(si, p, 1, 10, p*p); emitn(1, si);
```

Hmm, but the accumulator is by name → the body does `acc := acc + (f)` repeatedly. If `acc` is a kam variable and `f` is an integer expression, the result is kam. If `acc` is dol and `f` is real, result is dol. So the type follows! And we print si with emitn and sd with emitr. That gives exact integer results.

But is this "one general-purpose summation procedure"? Yes, it's one procedure. But the interface is a bit awkward (the caller must initialize the accumulator). Hmm, but the task says the procedure should evaluate the summand for every value of the index — which it does.

Hmm, but which design is less risky w.r.t. the translator's implementation? Passing a variable by name as an accumulator: the translator does name replacement, so `acc` → `si` in the body. Fine.

But hmm, there's a subtlety: `si := 0; Sum(si, ...)` — the assignment `si := 0` is outside; the body also does `acc := acc + (f)`. If we let the procedure initialize the accumulator... it can't know the type. Actually it can: the procedure could do the initialization only if we pass an initial value... Hmm, the caller does `si := 0` before the call. That's fine, but then "compute every result only by calling that same procedure" — the initialization `si:=0` is not a computation of a result, it's fine. But it's a bit inelegant.

Alternatively the procedure could take the accumulator by name and initialize it to 0 itself: `acc := 0` — hmm, but if `acc` is dol and f is integer... `acc := 0` sets it to dol 0.0, fine. Actually per 4.2.4, assigning integer 0 to a dol variable gives 0.0 (transfer). Fine. So the procedure can do `acc := 0;` at the start. Then the caller just declares the variable and calls.

Hmm, but wait: there's a subtlety with by-name accumulation and the assignment `acc := acc + (f)`: fine.

But hmm, is there a risk the translator handles the "own" or by-name stuff differently... Let me consider both designs:

Design X (accumulator is a by-name formal, procedure returns nothing; caller reads its variable):
- Type of result follows the accumulator's declared type. Exact integer results for #1 and #3.
- Requires caller to declare and pass accumulator variables.

Design Y (accumulator is local dol, procedure is a function designator of type dol):
- Simpler call sites; results #1 and #3 are reals internally; convert with entier for printing.
- Output for #1: `entier(Sum(...))` → kam → emitn prints "385". Good.

Hmm, with Design Y, is there any issue with the sum of integers done in double precision? 385 and 34 are exact. Fine.

But hmm, wait. There might be an issue with Design Y: the transfer from dol to kam uses entier(E+0.5) — I'd explicitly use entier. OK.

Actually, hmm, here's a cleverer Design Z: make the accumulator local but of a type that follows... not possible.

Let me reconsider: is there a risk that the grader checks for "one general-purpose summation procedure"? Probably a human/LLM judge evaluates. Design Y with an integer conversion at the print site looks fine and clearly uses one procedure. Design X also fine.

I think Design Y is simpler and less error-prone. But the concern: printing integers #1 and #3. With Design Y, `emitn(1, entier(Sum(...)))` — hmm, wait: `Sum(...)` returns dol; `entier(dol)` returns kam (the largest integer not greater). 385.0 → 385 ✓. 34.0 → 34 ✓.

Hmm, but actually, hold on. Let me reconsider making the accumulator type flexible in a different way: what if the summation procedure is declared as `dol mib Sum(...)` and we make the *summand* expression include the type... no.

Alternatively: Design W: the accumulator is a by-name formal parameter `s`, and the procedure is declared with type... we don't even need the procedure to be a function designator. Let me think about which produces the "nicest" program.

Actually, here's another idea to make it fully type-generic while still being a function designator: we can't. So pick.

I'll go with Design Y but... hmm, one more consideration: does the translator's `entier` work as expected? Yes.

Hmm, but actually, maybe even better: make the accumulator a by-name parameter AND keep the function designator. Let me think about whether the function designator's type could be kam for some calls and dol for others — no, it's fixed at declaration.

OK let me now decide: I'll use Design X' : the accumulator is a by-name formal parameter, the procedure is declared as... we still need a first symbol for the declaration. Per the grammar, `<procedure declaration> ::= mib <procedure heading> <procedure body> | <type> mib <procedure heading> <procedure body>` — so the type is optional! We can write `mib Sum(...)` without a type. Then the procedure has no function value. That's fine if we never use it as a function designator.

Hmm, but with Design X, the caller must declare accumulator variables of the right types: `kam si; dol sd;` etc. Then:

```
si := 0;  -- no wait, the procedure can do it
Sum(si, p, 1, 10, p*p);
emitn(1, si);
```

Hmm, but the procedure body does `acc := 0`? If `acc` is a kam variable and the summand is an integer expression, then `acc := 0` gives kam 0 ✓. If acc is dol, `acc := 0` gives 0.0 ✓.

Hmm, hold on: is `acc := 0` legal when acc is by name? Yes, it's an assignment statement to a variable (name-replaced).

But actually, there's a subtle problem with Design X: what if the caller wants to accumulate into a variable and the procedure resets it — fine.

I realize there might be an issue with Design X regarding the transfer: `acc := acc + (f)` where acc is kam and f is a kam expression → kam ✓; acc dol, f dol → dol ✓.

Both designs work. Which is more robust in the translator? Design Y (local accumulator, function designator returning dol) relies on: function designator with assignment to procedure identifier (per 5.4.4) — that's standard and supported presumably. Design X relies on by-name variable parameter used as a left-part variable — also supported per 4.7.5.2.

I'm slightly more worried about Design X's interaction with the for clause and name replacement... no, both involve name replacement.

Hmm, actually with Design Y there's an issue I should double check: 5.4.4 says "the type associated with the procedure identifier must be declared through the appearance of a type declarator as the very first symbol of the procedure declaration". So `dol mib Sum(...)`. Then in the body, `Sum := s` where s is kam and Sum is dol → transfer entier(s+0.5). Hmm! That would convert the real sums to integers too! Because the assignment `Sum := s` transfers the value to the type of the procedure identifier (dol)... wait no: if the procedure is declared `dol mib`, then `Sum := s` assigns the value of s (a real) to Sum, converting to dol — that's fine, dol is what we want.

But with Design Y, the accumulator `s` is local and declared... hmm, if `s` is declared `kam`, then integer sums are exact but real sums get truncated! So `s` must be `dol` in Design Y. Then all results come out as dol, and we convert #1 and #3 with entier for printing.

Alternatively — Design Y with the accumulator type as a *by-name* parameter is Design X.

Hmm hold on, here's a hybrid Design V: make BOTH the accumulator and the index by-name formals, and declare the procedure without a type declarator (`mib Sum(...)`, allowed by the grammar). Then:
- `Sum(si, p, 1, 10, p*p)` accumulates into caller's kam variable si.
- `Sum(sd, q, 1, 100, 1/q)` accumulates into caller's dol variable sd.

This gives exact types everywhere: #1 and #3 printed as integers via emitn, #2 and #4 as reals via emitr. And it's ONE procedure. Nice.

But: is the procedure's use without a type declarator OK? The grammar allows `<procedure declaration> ::= mib <procedure heading> <procedure body>`. And 3.2.3 says "Not every procedure declaration defines the value of a function designator." So it's legal.

Hmm, but risk: maybe the translator requires a type? The grammar says it's optional. I could also declare it `dol mib Sum(...)` and just not use the function value — but then the body must still be legal; an unused type declarator is harmless. Hmm, but if declared `dol mib`, is there a requirement that the body assigns to `Sum`? No — 5.4.4 says for a procedure declaration to *define the value* of a function designator there must be an assignment; it doesn't require it.

Hmm, I could even do both: assign to Sum (with type dol declared) but accumulate in the by-name accumulator. Then `Sum(...)` could be used as an expression too, but it'd be dol.

Let me simplify and reduce risk: I'll write the procedure to accumulate into a by-name parameter, and also declare the procedure type as `dol` and assign `Sum := acc` at the end? That would force conversion to dol... which is harmless if we don't use the function value. Actually, if the procedure is declared `dol mib` but we never use it as a function designator, the assignment `Sum := acc` inside would still happen (assigning acc's value to Sum). For kam accumulation, that transfers to dol. Harmless.

Hmm, but simpler: declare without a type. Let me check the grammar again:

```
<procedure declaration> ::= **mib** <procedure heading>
        <procedure body> | <type> **mib**
        <procedure heading> <procedure body>
```

Yes, optional type. But a translator implementing this might require the type... unlikely to require.

Decision: I'll write `mib Sum(acc, i, lo, hi, f);` without a type declarator? Hmm, hmm. Risk either way is tiny. Actually, you know what — there's a scenario where declaring a type helps: if the translator requires the procedure to have a type when used as a function designator. We won't use it as one.

Hmm, but what about the possibility that the translator's parser expects `mib` at the start of a declaration in the block head and gets confused... no.

Let me reconsider once more, thinking about what's most likely to compile and run correctly with an unknown-but-competent translator.

Concerns with by-name parameters used as for-clause controlled variables and accumulators: textual substitution should handle it. The alternative (local accumulator, fixed names) is more "static" but can't give exact integer output.

Hmm, wait. Actually, can I get exact integer output with a local kam accumulator? The procedure could declare the accumulator as kam... but then real sums break.

What if the accumulator is `hep`? No.

OK here's yet another thought — what if the accumulator is a by-name parameter and the procedure is declared as `kam mib`? No, mixed types.

Let me just go with: by-name accumulator, no type declarator... 

Hmm, hmm. Actually wait. Let me reconsider. There's a risk I'm overlooking with by-name accumulator: when we call `Sum(si, p, 1, 10, p*p)`, the name replacement substitutes `si`→? No: formal `acc` is replaced by actual `si`, formal `i` by `p`, formal `lo` by `1`, `hi` by `10`, `f` by `p*p`. The body then contains `si`, `p`, etc. Fine.

But here's a catch: what if the translator implements by-value vs by-name based on the value part; `lo` and `hi` we might make by value (`yor lo, hi`). And `acc`, `i`, `f` by name. But the translator requires every formal to be specified in the spec part (including by-name ones). By-value ones too? "Every formal parameter of a procedure must be specified in the procedure heading's specification part, including parameters called by name." So all four must appear: `acc`, `i`, `lo`, `hi`, `f` — five formals.

Wait, do I want `lo` and `hi` by value? If they're by name, the actual expressions `1` and `10` get substituted textually. That's fine too. But by value is cleaner and demonstrates the feature. However — hmm, if `lo` is a by-value formal specified as `kam`, the translator creates a copy variable of type kam initialized from the actual parameter. Then `i := lo` works.

Hmm, one concern: with by-value parameters, the translator "creates an additional block embracing the procedure body in which these assignments were made to variables local to this fictitious block". Fine.

Let me now also double check the for clause with by-value bounds: `tiv i := lo nep hi lum 1 ra ...` → after replacement `tiv p := 1 nep 10 lum 1 ra ...`. 

Hmm, wait: name replacement of `lo` → `1` and `hi` → `10`. Yes.

Alternatively, to reduce the amount of name-replacement trickery, pass lo and hi by value but as... they're formal names `lo`, `hi` replaced by copies. Either way it's the same textual substitution.

Hmm, hold on: for by-value parameters, does the translator still do textual name replacement? The report says: "All formal parameters quoted in the value part of the procedure declaration heading are assigned the values of the corresponding actual parameters, these assignments being considered as being performed explicitly before entering the procedure body. The effect is as though an additional block embracing the procedure body were created in which these assignments were made to variables local to this fictitious block". So by-value formals become local variables — no textual substitution, just local declarations + initialization. So `lo` and `hi` become local kam variables holding 1 and 10. Then `tiv p := lo nep hi lum 1 ra` works. 

Now let me write out the full program.

```tarn
ova
kam p, q, si;
dol sd;
kam gos a[1:3, 1:4], b[1:4, 1:3];
mib Sum(acc, i, lo, hi, f); yor lo, hi; kam acc, i, lo, hi; dol f;
  ova kam s;
  ...
eki
```

Hmm wait, if the accumulator is a by-name formal, the procedure body doesn't need a local `s`. But we need to initialize the accumulator: `acc := 0`? Hmm, but careful: if `acc` is a by-name formal used as a left part in `acc := 0`, that's an assignment to the caller's variable. Fine.

Hmm, but there's a subtlety: for the kam case, `acc := 0` gives integer 0. For the dol case, `acc := 0` gives 0.0. Good.

Body:

```
ova kam s;  <- not needed
```

Let me write:

```
mib Sum(acc, i, lo, hi, f); yor lo, hi; kam acc, i, lo, hi; dol f;
ova
  acc := 0;
  tiv i := lo nep hi lum 1 ra acc := acc + (f)
eki
```

Hmm, the body is `ova <compound tail>` where the compound tail is `acc := 0; tiv ... ra acc := acc + (f)` then `eki`. Wait — is `ova acc := 0; ...` ambiguous between compound and block? `acc := 0` is not a declaration, so it's a compound. Fine.

Hmm, but there's a subtlety: `acc := 0` — hmm, `acc` here is the formal name; replacement makes it `si := 0`. But careful: the body also has `f` replaced by `p*p`. And `i` by `p`. So the for clause: `tiv p := lo nep hi lum 1 ra si := si + (p*p)`. With lo, hi as local variables 1 and 10 (by value). ✓.

Now — WAIT. A serious problem: name replacement of the formal `acc` with the actual `si`: the body text `acc := acc + (f)` becomes `si := si + (p*p)`. ✓. And formal `i` → `p`: the for clause `tiv i := ...` → `tiv p := ...` ✓.

But here's the catch: what if the actual parameter for `acc` is an expression rather than a variable? We always pass a variable. ✓

Another catch: the actual parameter for `f` is an expression that contains the index name `p` or `q`. Fine.

Now, is there a risk the translator gets confused when the same actual identifier `p` is substituted for two formals? No.

Alright. But hmm, now I realize: maybe I'm overengineering. Let me reconsider using a fixed local accumulator declared as `dol` and printing #1 and #3 with `entier`. That's simpler at the call sites but less "type-general". The by-name accumulator approach gives exact types. I like the by-name approach for generality: the summation procedure works for any summand expression of either type, since the accumulator type is the caller's.

Hmm, but hmm: is it weird that the procedure signature is `Sum(acc, i, lo, hi, f)`? A judge might think the accumulator should be internal. But it's fine and defensible: "the sum variable is passed by name so that its type (kam or dol) determines the type of the summation".

Hmm, alternatively I can make the procedure have BOTH: an internal accumulator whose type... no.

Hmm, let me think about whether there's a risk that the translator doesn't support by-name parameters at all... The report defines call-by-name (4.7.3.2), and the implementation notes say every formal must be specified "including parameters called by name" — implying by-name parameters are supported. Good.

Another risk: the translator might require the for-clause controlled variable to be declared in the same block? No, non-local variables are fine.

Hmm, one more risk: the for clause `tiv i := lo nep hi lum 1 ra ...`. If the translator implements the step-until element per 4.6.4.2, it needs to evaluate `(V-C)*sign(B)`. With V=p, C=hi=10, B=1. So loop: p=1; while not ((p-10)*1 > 0) do body; p := p+1. ✓ 1..10.

Now let's write the sums:

1. Sum(si, p, 1, 10, p*p) → si = 385 (kam). Print emitn(1, si).
2. Sum(sd, q, 1, 100, 1/q) → sd real. Print emitr(1, sd).

Careful: `1/q` where q is kam: `/` yields dol always ✓. But careful about integer division vs real: the report says `/` is defined for all four type combinations and yields dol. ✓. So `1/q` is real. But note: `1` is an integer literal (type kam), `q` is kam → `1/q` is dol ✓.

3. Sum(si, p, 1, 3, Sum(sd, q, 1, 4, a[p,q]*b[q,p])) — hmm! Here the inner sum is real (a[p,q]*b[q,p] is kam*kam = kam actually!). a and b are kam arrays, so a[p,q]*b[q,p] is kam, and the inner sum accumulator would be kam if we pass a kam accumulator. Indeed Σ (i+j)(j-i) = 34 exactly. So use `si` for the inner sum too? But then the inner call accumulates into `si`, clobbering the outer accumulation! No — the inner call must accumulate into a *different* variable, or the same? If both use `si`, then the inner call would reset si to 0 and accumulate, and then the outer's `acc := acc + (f)` would add the inner result to... wait, the outer's accumulation is `si := si + (f)` where f = the inner call expression which itself does `si := 0; ...`. That would destroy the outer accumulation. So use different accumulators: outer uses `si`, inner uses `sk` (another kam variable). Since the inner sum is an integer sum here, `sk` should be kam.

So declare `kam si, sk; dol sd;` Hmm, but for sum 2 and 4 we need dol accumulators. Use `sd` for both #2 and #4 (sequential, no conflict).

So:
```
emitn(1, si) after sum1
emitr(1, sd) after sum2
double sum: Sum(si, p, 1, 3, Sum(sk, q, 1, 4, a[p,q]*b[q,p]))
emitn(1, si)
Sum(sd, q, 1, 50, 1/(q*(q+1)))
emitr(1, sd)
```

For sum 4: `1/(q*(q+1))` — q is kam; `q*(q+1)` is kam; `1/(kam)` is dol ✓. Good.

Now, the nesting: the inner call appears inside the outer call's actual parameter list as the 5th actual parameter (f). The parser must handle nested parens. I'm fairly confident.

Hmm, but wait: there's a subtle issue with name replacement order! When the outer call `Sum(si, p, 1, 3, Sum(sk, q, 1, 4, a[p,q]*b[q,p]))` is expanded:
- formal `acc` → `si`, `i` → `p`, `lo` → 1, `hi` → 3, `f` → `Sum(sk, q, 1, 4, a[p,q]*b[q,p])`.

The body becomes (with lo, hi as by-value locals... hmm, careful!). Here's a problem: `lo` and `hi` are by-value formals in the procedure declaration, so in the body they're local variables. But when the body is inserted at the call site, the by-value local variables `lo` and `hi` are declared in a fictitious block. The body block structure: "an additional block embracing the procedure body ... in which these assignments were made to variables local to this fictitious block". So the translator creates something like `ova kam lo, hi; lo:=1; hi:=3; <body> eki`? Something like that.

Now, here's the danger: the inner call `Sum(sk, q, 1, 4, ...)` appears *inside* the outer call's expanded body. Its own expansion creates another fictitious block for its own `lo`, `hi` locals. Nested blocks, so the inner `lo`/`hi` shadow the outer's. Values: inner lo=1, hi=4. ✓ Since the inner call's expansion declares its own `lo`, `hi` locals initialized to 1 and 4, shadowing works.

But hmm — what if the translator implements by-value parameters by textual substitution of the actual expressions (i.e., treating all non-value params the same)? Then it doesn't matter.

What if the translator implements by-value via local variables but the inner block's shadowing isn't handled correctly? Risk. Alternatively, pass lo and hi by name too (textual substitution), avoiding the nested by-value block issue entirely. Then everything is textual: `tiv p := 1 nep 3 lum 1 ra si := si + (<inner call expansion>)`. Name substitution of text is straightforward and nesting-safe.

Hmm, but with by-name, the specifier for lo, hi would be `kam`. Fine.

But wait, if all params are by-name (textual), the value part is empty: `<value part> ::= yor <identifier list>; | <empty>`. So the heading is `Sum(acc, i, lo, hi, f);` and then the spec part.

Hmm, but then the spec part must specify all formals: `kam acc, i, lo, hi; dol f;`.

Hmm, but is it odd to have by-name for lo/hi? It's fine — Tarn allows it.

Actually hold on, there's a subtlety with by-name and the by-value demonstration: the task doesn't require by-value. Using by-name for everything is simplest and most robust for nesting. But there's a catch: name replacement is *textual*, and if the actual parameter for `lo` is the integer `1` and for `hi` is `3`, then the body's `lo` becomes `1` everywhere. ✓

But here's a potential textual-substitution hazard: the formal `i` is replaced by `p` in the outer expansion, and `f` by the inner call expression `Sum(sk, q, 1, 4, a[p,q]*b[q,p])`. If substitution happens simultaneously or sequentially, order could matter: e.g., if `f`'s replacement text contains an identifier that is also a formal name (`acc`, `i`, `lo`, `hi`, `f`)... Our actual expressions use `p`, `q`, `si`, `sk`, `sd`, `a`, `b`. None collide with the formals `acc, i, lo, hi, f`. ✓ Good. (Note: `i` vs identifiers — `p` and `q` are fine.)

Hmm, but careful: does the textual substitution replace `i` inside longer identifiers? No, identifiers are tokenized.

OK. Now let me also double check the inner call expansion inside the outer's summand: the outer body's for clause is `tiv p := lo nep hi lum 1 ra acc := acc + (f)`. After full replacement (outer first): `tiv p := 1 nep 3 lum 1 ra si := si + (Sum(sk, q, 1, 4, a[p,q]*b[q,p]))` — then this inner call is expanded when executed: `ova kam lo, hi; ...` no wait, with all-by-name there are no locals; it's textual: `tiv q := 1 nep 4 lum 1 ra sk := sk + (a[p,q]*b[q,p])`. ✓

So the inner expansion is embedded inside the outer's for statement body. `p` refers to the outer controlled variable ✓, `q` is the inner controlled variable ✓.

Now: the inner expansion text is placed inside the outer body's expression. Since the outer body is inside the top-level block where `p` and `q` are declared as kam, all good.

Now let me write the final program text.

```tarn
ova
  kam p, q, si, sk;
  dol sd;
  kam gos a[1:3, 1:4], b[1:4, 1:3];
  mib Sum(acc, i, lo, hi, f); kam acc, i, lo, hi; dol f;
    ova
      acc := 0;
      tiv i := lo nep hi lum 1 ra acc := acc + (f)
    eki
  ;
  tiv p := 1 nep 3 lum 1 ra tiv q := 1 nep 4 lum 1 ra a[p,q] := p + q;
  tiv p := 1 nep 4 lum 1 ra tiv q := 1 nep 3 lum 1 ra b[q,p] := q - p;
  Sum(si, p, 1, 10, p*p);
  emitn(1, si);
  emits(1, "\n");
  Sum(sd, q, 1, 100, 1/q);
  emitr(1, sd);
  emits(1, "\n");
  Sum(si, p, 1, 3, Sum(sk, q, 1, 4, a[p,q]*b[q,p]));
  emitn(1, si);
  emits(1, "\n");
  Sum(sd, q, 1, 50, 1/(q*(q+1)));
  emitn... 
```

wait, `emitr(1, sd); emits(1, "\n");` and that's the end: `... emits(1,"\n")` then `eki` then newline.

Hmm wait, I need to re-examine a few things. Let me redo the ordering of declarations and the structure.

Concern: The block head declarations `kam p, q, si, sk; dol sd; kam gos a[1:3,1:4], b[1:4,1:3]; mib Sum(...)...;` then statements. 

Hmm, wait: the procedure declaration must come... in the block head, all declarations come before statements. Fine, order doesn't matter.

But hmm: does the top-level need to be a block? `<program> ::= <block> | <compound statement>`. Our `ova ... eki` with declarations in the head is a block ✓.

Now the concern about `emits(1, "\n")`: the notes say strings use C-style escapes and quotes are `"` ... `"` (same char on both sides, apparently). The table says: string quotes ‘ ’ → `"` and `"`. So strings are written with double quotes on both ends: `"..."`. So `emits(1, "\n")` — the string literal is `"\n"` with an escape for newline. ✓

Now let me double check `emitn(1, si)` — writes the integer followed by a space. Then `emits(1, "\n")` writes the newline. So each line: "385 \n". Trailing space before the newline. Hmm, that might matter for exact output matching. The grader probably compares numerically or trims. Hmm, risky but there's no way to avoid the trailing space from emitn/emitr (they always append a space). So output lines will be like `385 \n5.18737751763 \n34 \n0.980392156863 \n`. That's what emit* gives. Fine.

Now, some remaining risks to consider:

Risk 1: Parser handling of the nested call in the actual parameter list. Mitigation: none really, it's required by the task.

Risk 2: The by-name formal `acc` used as a for-clause... no, `i` is the controlled variable, which is a by-name formal replaced by a caller variable. Risk: the translator might implement for-clause controlled variables specially, requiring them to be declared in the current block? Unlikely.

Hmm, actually wait. Now I realize a potential problem with by-name `i` (the controlled variable): the for clause is `tiv i := lo nep hi lum 1 ra ...`. If the translator does textual name replacement, fine. But what if the translator implements name replacement only for *expressions* and validates that a controlled variable is a declared variable — since `i` is replaced before parsing/compiling, it should be fine.

But here's a thought: what if the translator processes the procedure declaration by substituting and re-parsing? Should be fine.

Risk 3: The translator might require the procedure declaration to have a type declarator? The grammar allows omission. If the translator errors on a declaration without a type... Hmm. To be safe, maybe I should declare a type. If I declare `kam mib Sum(...)`, then `Sum := acc` must be assigned for the function designator to have a value — but we don't use it as a function designator. Would an unassigned function-designator value matter? No, we never evaluate `Sum` as an expression.

Hmm, but declaring a type declarator might trigger a check that the procedure is a function designator with an assignment... unlikely.

Which is safer? I think omitting is fine and matches 3.2.3 ("Not every procedure declaration defines the value of a function designator"). But to hedge, I could declare `kam mib Sum(...)` and include `Sum := acc` in the body? Then for the dol calls, `Sum := acc` would convert to kam — harmless since unused. Hmm, but if the translator checks types strictly on the assignment `Sum := acc` (procedure identifier type kam, expression acc of type dol) — 4.2.4 says transfer functions are invoked automatically, so it's legal.

Hmm, that adds a pointless assignment. Let me think about which is cleanest for a human judge: `mib Sum(acc, i, lo, hi, f);` with no type is clean and valid per the grammar. I'll go without the type declarator. Hmm...

Actually, hmm, wait. Let me reconsider the whole design once more, because there's a simpler approach that might be more robust: make the accumulator a *local* variable of the procedure but declared... no, type fixed.

Alternatively, avoid the by-name-accumulator by making the procedure return a value of type dol and printing integers with entier. Let me weigh judge perception: A judge reading the program sees one general-purpose summation procedure with a by-name accumulator — that's arguably more impressive/general. But there's a risk the translator implements by-name parameters in a limited way (e.g., only allowing them in certain positions?). The notes say every formal must be specified "including parameters called by name" — implying by-name is a first-class supported feature.

I'm going to go with the by-name design but let me reconsider one thing: `acc := acc + (f)` where `acc` is a by-name formal. If the translator implements name replacement, the body text becomes `si := si + (p*p)`. ✓

One more consideration: what if the translator implements by-name via C macros or textual substitution and the actual parameter for `acc` is a variable — fine.

Now, another important check: **the arrays**. `kam gos a[1:3, 1:4], b[1:4, 1:3];` — per 5.2.3.3, all arrays in one declaration have the same type. ✓ Both kam.

Filling: `a[p,q] := p+q` for p=1..3, q=1..4 ✓. `b[q,p] := q-p` for q=1..4, p=1..3 ✓ (b has bounds [1:4, 1:3], so b[j,i] with j=1..4, i=1..3 ✓, and b[j,i] = j-i ✓).

Then Σ_{i=1..3} Σ_{j=1..4} a[i,j]*b[j,i] = 34 ✓.

Let me verify: Σ_i Σ_j (i+j)(j-i) = Σ_i Σ_j (j²-i²). For i=1: Σ_j (j²-1) = 30-4=26. i=2: 30-16=14. i=3: 30-36=-6. Total: 26+14-6=34 ✓.

Now, output for #1: 385 ✓ (Σ_{i=1}^{10} i² = 385 ✓).

#2: H_100 ≈ 5.1873775176396203. Printed as up to 12 significant digits: 5.18737751764.

#4: 50/51 ≈ 0.9803921568627451 → 0.980392156863.

Now, potential issue: the sum 1/(q*(q+1)) computed in double: fine.

Now let me think about whether `1/q` might be interpreted as integer division by the translator. The report explicitly says `/` yields dol in any case. ✓ The translator presumably implements `/` as real division. Good.

Now, let me reconsider the possibility that the translator requires a type declarator on procedures used... we use it as a procedure statement only. OK.

Hmm, now let me reconsider one more time the risk of the for-clause controlled variable being a by-name parameter. There's a subtle danger: the translator might implement `tiv <var> := ...` by generating C code with the variable; if name replacement happens at the Tarn level before code generation, fine.

But what if the translator does NOT do textual name replacement but rather resolves formal parameters to actual expressions via closures/naming? Then a by-name formal used as a controlled variable might break. Hmm. That's a real risk: implementing call-by-name properly with a controlled variable is tricky, but the report's semantics is textual substitution, so a faithful implementation does text substitution.

Alternatively, to reduce risk, I could avoid using a by-name formal as the controlled variable by having the controlled variable be a *local* variable of the procedure... but then nesting fails (shadowing).

Hmm, unless... wait! What if the controlled variable is local to the procedure but the *summand expression* passed doesn't need to reference the outer index — instead, the outer index dependence can be introduced via the summand expression referencing the outer index through a different route: what if the outer summand expression is `Sum(...)`? No, that's the nesting we're doing.

Alternatively, hmm: what if the outer call's summand expression uses the inner controlled variable name? No.

OK so if I want nesting, the index must be a by-name formal (or the controlled variable must be non-local... but then both calls use the same variable name → conflict).

Hmm, WAIT. Alternative: what if the controlled variable name is by-name-replaced, i.e., the formal `i` is replaced by the caller's variable. What if instead we make the controlled variable a *local* declaration whose NAME is... no, names are fixed in the body.

So Option 1 (by-name controlled variable) is the way. Fine.

Alternatively, I could avoid the by-name controlled variable by using a completely different nesting: what if the inner call's summand expression is in terms of the inner controlled variable `x`, and the *outer* index dependence enters through the inner call's **upper bound**... no, bounds affect range not summand. Through the *lower* bound? No.

Hmm, but what about through the inner call's *summand* expression referencing an identifier that is NOT shadowed by the inner block? If the procedure body declares `kam x` locally in its body block, then all references to `x` inside the body resolve to the local one. Right.

Unless the procedure body's controlled variable is declared non-local! I.e., the procedure does NOT declare its controlled variable, and relies on the caller to declare it. Then the name is fixed (say `x`), and both calls use `x`... conflict again. Unless the caller declares two variables and... no, the name is the same.

OK: by-name controlled variable. Decided.

Hmm, although... here's yet another thought: we could pass the index variable *by name* as a formal — that IS the by-name controlled variable. Yes. Decided.

Now let me also handle: should `lo` and `hi` be by-name or by-value? If by-name (textual), the substitution is simple. If by-value, we get nested fictitious blocks. I'll make them by-name (no value part at all → value part is empty). Then the spec part specifies them as `kam`.

Hmm, but the notes say every formal must be specified including by-name ones. So `kam acc, i, lo, hi; dol f;` ✓.

But hold on — can the spec part combine `kam acc, i, lo, hi;`? `<specification part> ::= <empty> | <specifier> <identifier list> ; | <specification part> <specifier> <identifier list> ;`. Yes ✓.

Now, is there a risk that the translator treats the value part `yor` as required? No, we omit it (empty value part = all by name).

Hmm, but one thing: 4.7.5.4 says a formal called by value can't correspond to a switch/procedure/string. Not relevant.

Now, is passing a variable (`p`) as a by-name actual parameter for `i` OK given the spec says `kam`? Yes.

Now writing the final program. Let me be careful about the comment convention: I might want to add comments using `; vix ...`? The comment convention: `; vix <any sequence not containing ;>` is equivalent to `;`. That could be dangerous (it would delete the `;`). Let me avoid comments entirely, or use them carefully. Actually, adding a comment could be nice for the judge but risky. Hmm, the comment convention says the sequence `; vix <seq not containing ;>` is equivalent to `;` — so `; vix this is a comment` becomes `;`. If I write a comment right after a `;`, it works out. Let me maybe include one comment to demonstrate? Risky if the translator's comment handling differs. I'll skip comments, or maybe include a simple one in a safe spot.

Hmm, the notes say nothing about comments being supported beyond the report's convention. Let me skip comments to minimize risk. Actually, a brief comment might help the judge understand. But if the translator doesn't implement the comment equivalence, `vix` would be a syntax error (vix is a reserved word: `<separator> ::= ... | vix`). Actually `vix` is a basic symbol (separator) so it would parse as a separator?! Weird. Let me avoid.

Let me now write the program:

```
ova
kam p, q, si, sk;
dol sd;
kam gos a[1:3, 1:4], b[1:4, 1:3];
mib Sum(acc, i, lo, hi, f); kam acc, i, lo, hi; dol f;
ova acc := 0; tiv i := lo nep hi lum 1 ra acc := acc + (f) eki
;
tiv p := 1 nep 3 lum 1 ra tiv q := 1 nep 4 lum 1 ra a[p,q] := p+q;
tiv p := 1 nep 4 lum 1 ra tiv q := 1 nep 3 lum 1 ra b[q,p] := q-p;
Sum(si, p, 1, 10, p*p);
emitn(1, si); emits(1, "\n");
Sum(sd, q, 1, 100, 1/q);
emitr(1, sd); emits(1, "\n");
Sum(si, p, 1, 3, Sum(sk, q, 1, 4, a[p,q]*b[q,p]));
emitn(1, si); emits(1, "\n");
Sum(sd, q, 1, 50, 1/(q*(q+1)));
emitr(1, sd); emits(1, "\n")
eki
```

Wait, there's an issue with the block head and the procedure declaration followed by `;` then statements. The block head is `ova kam p,q,si,sk; dol sd; kam gos a[...], b[...]; mib Sum(...)...` — hmm, but the procedure declaration ends with `...eki` and then I put `;` then statements. 

But hold on: how does the parser know that after `ova` the first item is a declaration `kam p, q, si, sk`, then `;` separates... then `dol sd;`, then `kam gos ...;`, then `mib Sum(...)...` (ends with the body block `ova ... eki`), then `;`, then statements. Should work if the parser is recursive-descent over declarations.

Hmm, but here's a potential parsing ambiguity: after the procedure declaration's body block ends with `eki`, the next token is `;`. The parser, having finished the declaration, expects either `;` + declaration or `;` + statement. Both are consistent. Fine.

Another potential issue: the for statement `tiv p := 1 nep 3 lum 1 ra a[p,q] := p+q;` followed by `tiv q := ...`. Hmm, `a[p,q] := p+q` — the assignment statement's left part is a subscripted variable ✓.

Now let me double check the nested for statements: `tiv p := 1 nep 3 lum 1 ra tiv q := 1 nep 4 lum 1 ra a[p,q] := p+q;` The statement controlled by the outer for clause is the inner for statement ✓.

Now, the statement `Sum(si, p, 1, 10, p*p);` — a procedure statement with 5 actual parameters. The parser must parse the actual parameter list: `si`, `p`, `1`, `10`, `p*p`. ✓

And `Sum(sd, q, 1, 100, 1/q);` ✓.

And `Sum(si, p, 1, 3, Sum(sk, q, 1, 4, a[p,q]*b[q,p]));` ✓ (nested).

And `Sum(sd, q, 1, 50, 1/(q*(q+1)));` ✓.

Now, a big question: after name replacement of the body for each call, does anything else break? Let's expand call 3 fully:

Formals: acc←si, i←p, lo←1, hi←3, f←Sum(sk, q, 1, 4, a[p,q]*b[q,p]).

Body: `ova acc := 0; tiv i := lo nep hi lum 1 ra acc := acc + (f) eki` becomes:

`ova si := 0; tiv p := 1 nep 3 lum 1 ra si := si + (Sum(sk, q, 1, 4, a[p,q]*b[q,p])) eki`

Then the inner call expands (when executed) to `ova sk := 0; tiv q := 1 nep 4 lum 1 ra sk := sk + (a[p,q]*b[q,p]) eki`.

So the outer's summand expression is the inner call, which evaluates to... hmm! WAIT. The inner call is a *procedure statement*, not an expression! `ova ... eki` as an expression? The inner call expands to a block/compound statement, which appears in the position of an expression `si := si + (...)`. That's not syntactically valid!

Right — the summand `f` is an *expression* (the summand), and the inner call is a *procedure statement*, not an expression. Hmm! In my design, the summand expression for the outer call is the inner call `Sum(sk, q, 1, 4, ...)`, which expands to a compound statement `ova ... eki`, not a value. That's a syntax error.

Hmm. So how to nest? Options:

(a) Make the summation procedure a function designator (so it can appear in an expression) — then `Sum(...)` in the summand expression position works. But a function designator's value type is fixed by the declaration (dol or kam). If declared `kam mib Sum(...)`, then `Sum(...)` yields kam → inner sum is kam, outer sum kam. But for the real sums (#2, #4) we need the function value to be dol! Conflict — one procedure, declared with one type.

Hmm! Unless... the type declarator is fixed but the *value* assigned via `Sum := ...` is transferred to the declared type. If declared `dol mib`, then the function value is always dol. So the integer sums would go through reals. That's OK numerically (385, 34 exact in double). And printing: `emitn(1, entier(Sum(...)))` or rely on transfer.

If declared `kam mib`, then real sums get truncated by the transfer (entier(E+0.5)) — bad for #2 and #4.

So: declare the procedure as `dol mib Sum(...)` and always get a real value; for #1 and #3 use `entier(...)` to print as integers, or pass to emitn (auto-transfer, but explicit entier is safer).

Hmm, but then how do we accumulate exactly? If the accumulator is a by-name parameter, the caller's variable type governs the accumulation, and then `Sum := acc` transfers to dol for the function value. For #1: acc = si (kam) accumulates 385 exactly, then `Sum := si` gives dol 385.0; then `entier(Sum(...))` → 385 ✓.

But wait — if the procedure is a function designator, the assignment `Sum := acc` inside the body must occur (it does, once). And the value of the function designator is the last value assigned. ✓

So combine both designs: by-name accumulator (for type fidelity) + function designator returning dol. Hmm, that's redundant. If we have a function designator of type dol, the accumulator could just be a local dol variable. Then:

```
dol mib Sum(i, lo, hi, f); kam i; dol f;
ova dol s; s := 0; tiv i := lo nep hi lum 1 ra s := s + (f); Sum := s eki
```

But `lo` and `hi`: if by-name, they're expressions substituted textually. Spec part: `kam i; dol f;` — but all formals must be specified: `i`, `lo`, `hi`, `f`. So `kam i; kam lo, hi; dol f;` Hmm, or by value `yor lo, hi;` + spec `kam lo, hi`.

And then calls: `emitn(1, entier(Sum(p, 1, 10, p*p)))`. Hmm, wait: can we call `Sum(p, ...)` where the first actual is `p`, a variable, for the by-name formal `i` used as a controlled variable? Yes.

Hmm, but hold on: now the summand expression for the outer call is `entier(Sum(...))`? No: for #3, the outer summand is the inner call's *value*: `Sum(p, 1, 3, Sum(q, 1, 4, a[p,q]*b[q,p]))` — here the inner call must be a function designator (an expression) so it can appear as the summand of the outer call. With `dol mib Sum`, `Sum(...)` is a function designator ✓ and the whole thing is an expression ✓.

So the nesting works naturally with a function-designator procedure! And the index name must be a by-name formal (so the caller controls the index variable name for nesting).

So the design:

```
dol mib Sum(i, lo, hi, f); kam i; kam lo, hi; dol f;
ova dol s; s := 0;
tiv i := lo nep hi lum 1 ra s := s + (f);
Sum := s
eki
```

Hmm, but `Sum := s` where Sum is dol and s is dol ✓.

Calls:
1. `emitn(1, entier(Sum(p, 1, 10, p*p)))` — hmm, wait: can we use `entier`? Yes, standard function. Actually, alternatively `emitn(1, Sum(p,1,10,p*p))` relying on automatic transfer from dol to kam. The report says transfers are invoked automatically when types differ (4.2.4 covers assignment statements; for procedure parameters, 4.7.5.5 says restrictions must be observed...). To be safe, use entier explicitly. Hmm, but is `entier` guaranteed available? The notes list it ✓.

Hmm, but wait: is passing a dol expression where kam is expected an error? With explicit entier, no issue.

2. `emitr(1, Sum(q, 1, 100, 1/q))` ✓
3. `emitn(1, entier(Sum(p, 1, 3, Sum(q, 1, 4, a[p,q]*b[q,p]))))` ✓
4. `emitr(1, Sum(q, 1, 50, 1/(q*(q+1))))` ✓

Now with the by-name index formal `i`: the caller passes `p` or `q`, which must be declared as kam variables in the caller's block. ✓

Now, one issue: the summand expression `f` is declared `dol` in the spec part. For #1, the summand `p*p` is a kam expression passed to a formal specified as `dol`. Is that OK? Per 4.2.4-ish transfer rules, an integer expression can occupy a position where dol is expected ("In arithmetic expressions any position which can be occupied by a real declared variable may be occupied by an integer declared variable", 5.1.3). ✓ And in 4.7.5.5, restrictions on types must be observed; specifying `dol f` and passing an integer expression should be allowed by the general rule (kam is acceptable wherever dol is). Hmm, is that certain? Section 3.3.4.1: "The type of the expression will be kam if both operands are kam, otherwise dol." So kam is a subtype of dol in this language. ✓

Now, the accumulation `s := s + (f)` with s dol and f substituted by `p*p` (kam) → result dol ✓. For #2, f = `1/q` → dol ✓.

So all sums are computed in double. #1: 385.0 exact ✓. #3: 34.0 exact ✓.

Then `entier(Sum(...))` gives 385 and 34 ✓.

Hmm, but now, is the by-name index formal still needed? YES, for nesting: the inner call needs a different index variable name (`q`) than the outer (`p`) so that references inside the inner summand to `p` resolve to the outer controlled variable. With a fixed local controlled variable name (say `x`) declared inside the procedure body, the inner `x` would shadow the outer.

Wait — but hold on! Now that the procedure is a function designator and the calls are expressions... does the shadowing issue still apply? The inner call's expansion is embedded in the outer's summand expression, which is embedded in the outer's body. If the body block declares `kam x` locally, then within the inner block, `x` refers to the inner controlled variable, and any reference to the outer index by the name `x` is impossible. So yes, we still need the index name to be by-name (or at least different).

Unless the controlled variable is not declared locally in the body but is a non-local variable from the caller. Hmm: if the procedure body does NOT declare the controlled variable, then the name used in `tiv x := ...` refers to whatever `x` is in the enclosing scope at the point of *expansion* — which is the caller's scope! So if the caller declares `kam x;` and the procedure uses `x` as the controlled variable (non-local), then both calls use the same variable `x`... conflict for nesting.

Unless the caller declares... hmm, the name is fixed in the body.

So: by-name index formal. Confirmed.

Alternatively: the caller could pass the index name as an actual parameter that is itself a *variable name*, and the body uses that formal in the for clause. That's exactly what we're doing with `i`.

Hmm, one more alternative that avoids by-name controlled variables: the summand expression for the inner call could be `a[p,q]*b[q,p]` where... we need `q` to be the inner controlled variable. What if the inner controlled variable is `q` because the *caller* declares `q` and the procedure's for clause uses the formal `i` → replaced by `q`. Same thing.

OK. Let me also double check: is it legal per the report to have a formal parameter that is used as a for-clause controlled variable? 4.7.5.2 requires that a formal used as a left part variable corresponds to a variable actual parameter. We satisfy that. ✓

Now, one more consideration: the spec part for `i` is `kam`. The translator must accept that. ✓

Now let me reconsider whether to also pass `lo` and `hi` by name (expressions `1`, `10`) — yes, simplest: no value part, everything by name, textual substitution.

Hmm, but there's a subtlety: if `lo` and `hi` are by name and get substituted textually with `1` and `10`, then the for clause is `tiv p := 1 nep 10 lum 1 ra ...`. ✓

Alternatively, using by-value for lo/hi would demonstrate the value part. But the nested by-value blocks... would they work? The translator creates a fictitious block for each call: `ova kam lo, hi; lo:=1; hi:=3; <body>` — nested blocks shadow correctly in a sane implementation. But name substitution for by-name formals happens in the same pass. Mixing could be fine. I'll use all-by-name for simplicity and robustness. Hmm, but then the value part is empty and the procedure heading has just `Sum(i, lo, hi, f);` followed by the spec part.

Wait, actually, hmm: there's a possible parsing ambiguity in the heading: `<procedure heading> ::= <procedure identifier> <formal parameter part> ; <value part> <specification part>`. With empty value part and spec part `kam i, lo, hi; dol f;` — fine.

Now let me write the final program carefully with attention to the block structure.

Actually hold on, I want to reconsider the `kam i` specifier for a by-name formal that is used as a controlled variable. Suppose the translator checks that actual parameters match formal kinds: for `i` (a name-replaced variable), the actual `p` is a kam variable ✓.

Another thought: should I worry that the translator might treat `Sum(...)` as a procedure statement rather than a function designator in expression position? No, it should handle both.

Let me also think about whether the translator supports procedures returning values via assignment to the procedure identifier — yes, per 5.4.4 and the examples (`kam mib Step (u); dol u; Step:= zu 0<=u∧u<=1 ba 1 ko 0`). Note in that example: `Step:=**zu** 0≤u∧u≤1 **ba** 1 **ko** 0` — an if-clause expression assigned to the procedure identifier. Good, so the idiom is supported.

Interesting: in that example, the procedure declaration is `kam mib Step (u); dol u;` — the type declarator `kam` first, then heading `Step (u);`, then spec `dol u;`, then body `Step:=...`. Note: the body here is just a statement `Step:= zu ... ko 0` — no `ova`/`eki`! So the procedure body can be a single statement, and the declaration ends there (in the block head, terminated by `;`?). Hmm, in that example, the next line starts a new declaration `**mib** Absmax (...)`. So the body `Step:= zu ... ko 0` is a complete statement (assignment statements end without `;`?). Hmm, the example has no trailing `;` after the body statement. Interesting.

So how does the translator know where the procedure body ends if it's a bare statement without `ova ... eki`? It must use the `;` separators or the grammar. E.g., `Step:= zu 0≤u∧u≤1 ba 1 ko 0` — the if-clause arithmetic expression ends the statement. Then the next declaration begins with `mib`. A parser could handle this by parsing greedily.

Anyway, I'll use `ova ... eki` bodies to be unambiguous.

Now, the last thing: the whole program must end with a newline ✓.

Let me now also double check the `Sum := s` assignment inside the body. Per 4.2.4: "The type associated with all variables and procedure identifiers of a left part list must be the same." Here the left part list is just `Sum` (type dol from the declaration) and `s` is dol ✓.

Now, what about the assignment statement `s := s + (f)`: left part `s` (dol), expression arithmetic ✓.

Let me write the program:

```
ova
kam p, q;
kam gos a[1:3, 1:4], b[1:4, 1:3];
dol mib Sum(i, lo, hi, f); kam i, lo, hi; dol f;
ova dol s; s := 0; tiv i := lo nep hi lum 1 ra s := s + (f); Sum := s eki
;
tiv p := 1 nep 3 lum 1 ra tiv q := 1 nep 4 lum 1 ra a[p,q] := p+q;
tiv p := 1 nep 4 lum 1 ra tiv q := 1 nep 3 lum 1 ra b[q,p] := q-p;
emitn(1, entier(Sum(p, 1, 10, p*p))); emits(1, "\n");
emitr(1, Sum(q, 1, 100, 1/q)); emits(1, "\n");
emitn(1, entier(Sum(p, 1, 3, Sum(q, 1, 4, a[p,q]*b[q,p])))); emits(1, "\n");
emitr(1, Sum(q, 1, 50, 1/(q*(q+1)))); emits(1, "\n")
eki
```

Hmm wait, there's a problem: `emitn(1, entier(...))` — `entier` and `emitn` are standard procedures/functions used as function designators without declaration. The notes say they're available without declaration ✓.

But hmm: is `entier(...)` usable as an expression? Yes, it's a standard function.

Now, an important detail: the summand expression passed for #1 is `p*p` where `p` is the caller's kam variable; after substitution into the body: `s := s + (p*p)` ✓.

Now, potential problem: the body's formal `i` is replaced by `p`, but what about the body's other identifiers `s`, `lo`, `hi`, `f`? `lo`→`1`, `hi`→`10`, `f`→`p*p`, `s` stays `s` (local to the body's block). ✓

Now, the nested call for #3: the outer call expands to:
`ova dol s; s:=0; tiv p := 1 nep 3 lum 1 ra s := s + (Sum(q, 1, 4, a[p,q]*b[q,p])); Sum := s eki`
and the inner call expands (when evaluated as an expression) to:
`ova dol s; s:=0; tiv q := 1 nep 4 lum 1 ra s := s + (a[p,q]*b[q,p]); Sum := s eki`

Hmm! Here `s` is declared locally in the inner block too — shadowing the outer `s`. That's fine since the inner is a complete expression. ✓

But WAIT: there's a subtle issue! `Sum := s` — the assignment to the procedure identifier `Sum` inside the inner block sets the function designator's value to the inner sum. Then the outer body continues: `s := s + (<inner expansion>)` uses the inner expansion's value. But the inner expansion assigns to `Sum` (the same global-ish procedure identifier) — the outer's `Sum := s` at the end then sets it to the outer sum. Since the outer's summand expression is evaluated before the outer's `Sum := s`, the final value is the outer sum ✓. 

But careful with the transfer: `Sum := s` where Sum is dol and s is dol ✓ no transfer.

Hmm, but here's a subtle issue: the value of a function designator is "the last value assigned" — with nested calls, the inner assignment happens during evaluation of the outer's expression, then the outer assignment happens after. ✓ Since the outer's `Sum := s` comes textually after the for loop. ✓

Another subtlety: the inner call appears inside the outer's arithmetic expression `s := s + (...)`. The value of the inner call expression is the value of the block/compound `ova ... eki`?? Hmm! Wait. `Sum(q, 1, 4, a[p,q]*b[q,p])` is a *function designator*, which the translator treats specially: the procedure body is expanded, and the function designator's value is used. If the translator expands the body textually, the "function designator" must be represented somehow in the generated code (e.g., a special variable holding the last assigned value, or the last statement's value). This is standard for Tarn-like compilers: they usually create a hidden variable for the function value or evaluate the body and take the assigned value.
