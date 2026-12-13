# Reasoning of qwen4:35b-a3b · F_tarn · T4 · sample 3

The model's thinking, as returned by Ollama, unedited.

## Turn 1

Let me think about Tarn semantics.

1. An integer function random, with a Boolean parameter restart. The state must be kept between calls. It's declared inside the function itself, so `sul kam state;` — own variable. Inside the procedure body, we can declare own variables. The procedure declaration syntax is: `<procedure declaration> ::= mib <procedure heading> <procedure body> | <type> mib <procedure heading> <procedure body>`. The body is a statement. Own declarations require a block: `ova sul kam state; ... eki`. But wait — a procedure body is treated as a block, so declarations inside the body... hmm, the body must be a statement, and declarations only appear in the block head after `ova`. Actually, according to the example in the report, the procedure body is `ova ... eki mib euler`, so the body is a compound statement containing declarations in a nested block. Own variable: `sul` marks a declaration as own. Can a procedure body itself contain declarations directly? The example wraps everything in `ova`. Let's do that.

Also: the random function must assign to the procedure identifier in a left-hand part: per section 5.4.4, `random := value`, where `kam mib random(...)` — the type declarator must be the very first symbol: `kam mib random(restart);`.

But note: random is an integer function. Assignment to the procedure identifier happens inside the body. Also, random itself is called from within its own body: "Any occurrence of the procedure identifier within the body of the procedure, other than in the left-hand part of an assignment statement, denotes invocation of the procedure." So the state update `state:=25173*state+13849` etc., then `random:=state`.

Wait, but can an own variable be declared in the procedure body? Per the implementation notes, own array bounds must be constants, but own simple variables should be fine. `sul kam state;` — but declarations must appear in the block head of an `ova ... eki`? A block is `<block head> ; <compound tail>` where the block head is `ova <declaration>...`. So `ova sul kam state; kam i; ...` then statements.

But note the procedure body itself is treated as a block; however, per the syntax the body must be a statement, and a compound statement `ova S; S eki` contains no declarations. So declarations have to be inside a nested ova...eki block. Own variable: `ova sul kam state; ... eki`. Own state should survive calls: sul keeps the value on re-entry. Good.

Actually wait, can we declare it directly inside the procedure body, without the ova? The procedure heading has a specification part: `<specifier> ::= mib | <type> mib | ...`. Hmm, we can't declare a local variable in the heading. So use a nested ova with `sul`.

Actually, does sul work for a variable declared inside an inner block within the procedure body? Yes: "Upon re-entry into the block, the value of the own variable is unchanged."

However, there's a subtlety: when random is called from its own body — no wait, it doesn't call itself. No issue.

Also, the boolean parameter restart: a formal parameter, by name. But restart is a variable of the calling program. No problem. Note though: within random, restart is a name for the actual argument. In main we call random(true) — the actual parameter is the boolean expression `true`, but the parameter must be a variable? Per 4.7.5.2: a formal parameter used in the left-hand part of an assignment must correspond to an actual parameter that is a variable. restart is used in a boolean expression (`zu restart ba`), and this is... "the expression must likewise be hep" — in an if clause, any boolean expression works, so there's no assignment-restriction issue? For an if statement, the condition can be any boolean expression, no problem. But to be safe, let's use a variable: `hep rr; rr:=true;` hmm, `true` is... let's just pass `true` and hope. The translator is lenient, so it might be safer to use a boolean variable. I'll use a variable.

2. Sorting procedure: takes an integer array a, an integer n, and a boolean function parameter before. The procedure `sort(a, beforefn)` where beforefn is a boolean function used as a function designator `beforefn(x,y)`. Call it from within sort as `before(x,y)`? Wait, formal parameter names can't be a reserved word... "before" is fine as an identifier. Inside sort: `if before(a[j], a[i]) then swap`. The formal parameter is the procedure identifier passed by name; in the body we use `before(...)` as a function designator that returns a boolean. We pass `less` which is declared as `hep mib less(x,y); ... less:=...`.

Hmm, but a function designator's value: for it to have a value, the body must assign to the procedure identifier, and the type declarator must be the first symbol: `hep mib less(x, y); ... less:=x<y`. Yes.

But wait: "assignment to a procedure identifier is only allowed within the body of the procedure that defines the value of the function designator." No problem.

Sorting: simple selection sort or insertion sort, O(n²), n=20 is fine.

3. Second comparison: "x mod 100 is less than y mod 100, or when they are equal, x is greater than y." mod: for kam ÷... need the remainder. In Tarn, `%` is ÷ (truncated integer division). x mod 100 = x - (x÷100)*100, but for negative values mod could be either sign. Values are generated from random, so they're nonnegative (state is in [0,65535]). The 20 values are returned in the range 0..65535. So x - (x÷100)*100 works. Or more simply: x - 100*(x÷100). Note: 25173*state could overflow: 25173*65535 ≈ 1.65e9, within 32-bit int range (max 2.147e9). Plus 13849: 1.65e9+13849 < 2.147e9. OK. And 65536 * ... no problem.

Actually, the spec says "replace state with (25173 * state + 13849) mod 65536". If state is nonnegative, no problem.

Program structure: the whole program is a block. Declarations:

```
kam mib random(restart); ...
```

Wait, formal parameters must all be specified (per the implementation notes). `kam random(r); kam r;`? But the notes say all formal parameters must be specified including by name. So:

```
kam mib random(r); kam r;
ova sul kam state;
zu r ba ova state:=1; random:=1 eki ko ova state:=25173*state+13849; random:=state%65536 eki
eki random
```

Hmm, the body is a statement: `zu r ba <stmt> ko <stmt>`. An if clause with a ko. But note: the `ko` form: `<conditional statement> ::= if clause unconditional statement ko statement`. The unconditional statement after `ba` — use an ova...eki block.

Alternatively, simpler: `zu r ba state:=1 ra...` hmm. Use:

```
zu r ba ova state:=1; random:=1 eki ko ova state:=state*25173+13849; random:=state%65536 eki
```

Wait, but `state*25173` — kam*kam = kam, fine.

Hmm, but note: after the assignment `random:=1`, random itself as a procedure identifier within its own body... no recursion, no problem.

But there's a subtlety about `%`: `state%65536` — kam%kam → kam. Good.

Sort procedure:

```
mib sortprocedure(a, n, before); kam n; gos a; hep before;
ova kam i, j, w;
tiv i:=1 nep 1 lum n ra ova
  w:=a[i];
  j:=i;
  zu ... 
eki sortprocedure
```

Use insertion sort or selection sort. Selection sort using before:

```
tiv i:=1 nep 1 lum n ra ova
  kam k; -- declarations must go in the block head...
```

Let me declare all the kam variables in the head of the ova: `ova kam i, j, k, w;`.

Selection sort:
```
tiv i:=1 nep 1 lum n ra ova
  k:=i;
  tiv j:=i+1 nep 1 lum n ra zu before(a[j], a[k]) ba k:=j eki;
  w:=a[k]; a[k]:=a[i]; a[i]:=w
eki
```

Nested for statements with ; between them. Note: the syntax for `for list` uses commas between elements. Statements within a compound are separated by `;`. Compound tail: `<statement> ; <compound tail>` or `<statement> eki`.

Hmm, `tiv j:=i+1 nep 1 lum n ra zu ... ba k:=j` — the controlled statement is the assignment. Then `;` and the next for. OK.

Wait: passing `before` as a parameter: within sort, use `before(a[j],a[k])` as a function designator. Call-by-name substitution of a procedure identifier: passing a procedure identifier as an actual parameter is permitted per the syntax of actual parameters. Inside sort's body, `before` refers to the actual procedure `less`. No problem.

Define less:

```
hep mib less(x, y); kam x, y;
less:=x<y
```

Wait — a boolean function with kam parameters. But the second comparison uses mod: `less2(x,y)`:

```
hep mib less2(x, y); kam x, y;
less2:=(x-100*(x÷100)) < (y-100*(y÷100)) | (x-100*(x÷100))=(y-100*(y÷100)) & x>y
```

Watch out for precedence: `|` (∨) is 5th, `&` (∧) is 4th, so ∧ binds tighter than ∨. So `A|B&C` = A ∨ (B∧C). Good. But for safety let me add parentheses.

Actually, in boolean expressions can the operand of a function designator be kam? Yes, kam variables can be used where dol is allowed (arithmetic).

Main program: the whole program is a block. Declarations at the top level:

```
kam mib random(r); kam r;
ova ...  -- can't have ova at the top level before the other declarations? 
```

Program: a block whose head is a sequence of declarations followed by statements. Can procedure declarations be mixed in? Yes: `<block head> ::= ova <declaration> | <block head> ; <declaration>`. Declarations include type, array, switch, procedure. So the top block:

```
ova
kam mib random(r); kam r;
...body...;
hep mib less(x,y); kam x,y; less:=x<y;
hep mib less2(x,y); kam x,y; less2:=...;
mib sortit(a, n, before); kam n; gos a; hep before; ...;
gos arr[1:20];
kam rr;
statements...
eki
```

Wait, but if the procedure body itself contains `;` — the procedure declaration ends with the body, and the body itself is a statement. How does the translator parse the end of a procedure declaration vs. the next `;`? In the example in the report: `... eki mib Transpose ...` and `**eki** Transpose` — in this implementation, does the procedure declaration end with the identifier name? Looking at the example: `**mib** Spur (a) Order: (n); **yor** n; ... **eki mib** Transpose...` — hmm, in the example the body ends with `eki` followed by the procedure identifier name, e.g. `eki mib Transpose` and `**eki** Innerproduct`. Also in the euler example, it ends with `**eki** euler`. So this implementation seems to accept a trailing identifier name after the procedure body? That appears in the examples in the report. But the syntax definition says `<procedure declaration> ::= mib <procedure heading> <procedure body>`. The body is a statement, and a labeled compound statement `L: ova...eki`? An identifier followed by... hmm, maybe the report examples rely on the convention that the procedure identifier following the body acts as a terminator. But the formal syntax doesn't include that. This implementation (1976 revision) — unclear. To be safe, let me make the procedure body an ova...eki compound statement and not add a trailing name. But then how does the parser know the procedure declaration ended? A statement follows; the statement would be parsed as... The next declaration `hep mib less...` — the first statement of the body would be the whole `ova...eki` block, and then `;`? Hmm.

Actually the parser might be lenient, or the trailing identifier might be required. In the example, the body ends with `eki Identifier`. Perhaps in this Tarn dialect the procedure declaration is terminated by the identifier name. Let's test empirically. Let me write a program and compile it.

Also, top level: after the last procedure declaration, we need statements: the main block's head ends, and statements follow. If the procedure declarations are terminated by names, the parser can figure it out.

Alternatively, avoid procedure declarations at the top level? We need declarations anyway (arrays can only be declared in a block head). The top level is a block: `ova <decl>; <decl>; ... ; <compound tail>`. After the last declaration (type/array/switch) comes a statement. Procedure declaration followed by a statement — ambiguous, resolved by the identifier-name convention.

Anyway, let me write it and test.

For the second sort call: "Sort the same array again" — the array is already sorted; sorting again with a different comparison re-sorts. No problem.

Print: one number per line, only the numbers. Use `emits(1, "\n")` after emitn. emitn writes a number followed by a space. So: `emits(1, emitn(1, arr[i]); emits(1, "\n")` as statements: `emitn(1,arr[i]); emits(1,"\n")`.

Main statements:
```
rr:=true; -- hep
random(true); -- reset the state and return 1
```
Hmm, "Call random(true) once" — the result is discarded; it's a procedure statement `random(true)`. But random is a procedure that defines a function designator; a procedure statement that calls it — no problem. Actually wait: if random defines a function designator, is it valid as a statement? Function designators can also be used as statements (like `Transpose(W,v+1)`). Yes.

Then fill: `tiv k:=1 nep 1 lum 20 ra arr[k]:=random(false)` — but `false`: a boolean literal. Pass `false`? The formal parameter r is used in the condition `zu r ba`. r is a name-parameter replaced by `false` — syntactically no problem. But the note 4.7.5.2 concern doesn't apply. Pass `false` directly; if the translator complains, use a variable.

Wait — one problem: `random:=state%65536` — random is a kam procedure identifier, and state is kam. `%` is kam÷kam → kam. Good. And when restart is true, set state:=1 and return 1.

But note: the `sul` state inside random's inner block. When random is called, on re-entry the own variable is preserved. Initial entry: state is undefined — but the first call is random(true), which sets it. Good.

One concern: does the translator support `sul` for a simple variable inside a procedure body? The syntax allows sul in type declarations. Yes.

Also, procedure declaration heading: `<procedure heading> ::= <procedure identifier> <formal parameter part> ; <value part> <specification part>`. So after the parameter part comes a mandatory `;`, then optionally `yor ...;` and the specification parts. So: `kam mib random(r); kam r;` — the heading is `random(r);`, followed by specification `kam r;`. Good.

For sort: `mib sortit(a, n, before); kam n; gos a; hep before;` then the body. But wait — "before" as a formal parameter identifier — it's not a reserved word so no problem. But note: within sort's body we call `before(a[j], a[k])`. No problem.

Hmm, one issue: within sortit's body, the array identifier `a` is a formal parameter — call-by-name; the actual argument is arr. gos specification for the formal parameter a: no problem.

Now, how does the body get parsed as a statement? Body = a statement. Use `ova kam i,j,k,w; ...statements... eki` — that's a compound statement, one statement. But the ova block itself declares variables; the declarations are part of the block head inside the ova. Good.

But note the compound syntax: `<compound statement> ::= ova <compound tail>`, where compound tail is a statement list terminated by `eki`. Statements within the block head of an ova are separated by `;`. Block: `ova kam i,j,k,w; tiv ...; ...` — the block head is the declarations; how does the parser know where the head ends and the statements begin? Presumably by context (the translator handles it). In the example, the euler body: `ova kam i,k,n,t; gos m[0:15]; dol ...; i:=n; ...` — declarations followed by statements, all inside a single ova. So that's supported.

Now, writing the whole program. Also, main: fill array, sort, print, sort, print.

Let me draft:

```
ova

kam mib random(r); kam r;
ova sul kam state;
zu r ba ova state:=1 **; ...
```

Wait, use the `zu ... ba ... ko ...` form. Body: `zu r ba <compound> ko <compound>`. But the body is the last declaration before the next declaration... the conditional statement as a procedure body ends with a compound; the next declaration follows after `;`. Hmm, this might confuse the parser: `<statement> ;` — the statement `zu r ba ova...eki ko ova...eki` followed by `;`? Actually if the parser uses the identifier-name terminator convention, we'd write `...eki random; hep mib less...`. Unclear. Anyway, let's test.

Alternative structure to reduce risk: wrap each procedure body in `ova ... eki` and see what happens.

Let me write and compile it.

Plan for the program text:

```
ova

kam mib random(r); kam r;
ova sul kam state;
zu r ba ova state:=1; random:=1 eki ko ova state:=25173*state+13849; random:=state%65536 eki
eki random;

hep mib less(x, y); kam x, y;
ova hep z; z:=x<y; less:=z eki less;

hep mib less2(x, y); kam x, y;
ova kam mx, my; mx:=x-100*(x%100)...
```

Hmm wait, `%` is ÷. mx := x - (x÷100)*100. Actually simpler: less2:=(x-(x%100)*100)<(y-(y%100)*100) | ... let me define local kam variables.

Actually wait — can a boolean be assigned to a hep variable? Yes, `V:=Q>Y&Z` is in the examples.

less2 body: `ova kam mx,my; mx:=x-100*(x%100); my:=y-100*(y%100); less2:=mx<my|(mx=my)&x>y eki less2;`

Precedence: & binds tighter than |, so OK, but add parens: `less2:=(mx<my)|((mx=my)&x>y)`.

sort:

```
mib sortit(a, n, before); kam n; gos a; hep before;
ova kam i, j, k, w;
tiv i:=1 nep 1 lum n ra ova k:=i; tiv j:=i+1 nep 1 lum n ra zu before(a[j], a[k]) ba k:=j eki; w:=a[k]; a[k]:=a[i]; a[i]:=w eki;
```

Hmm wait: inner for with `k:=i` as the controlled statement... note `tiv j:=i+1 nep 1 lum n ra zu before(a[j],a[k]) ba k:=j` then `;` then `w:=a[k]; ...`. Note: when j goes from i+1 to n; if i=n then `i+1 nep 1 lum n` — V= i+1 > n, sign(B)=1, (V-C)*sign(B) = (i+1-n)*1 > 0 → exhausted, no execution. Good.

`w:=a[k]; a[k]:=a[i]; a[i]:=w` — multiple left-hand parts? No, three separate statements or use `w:=a[k]; a[k]:=a[i]; a[i]:=w`. Wait, that's wrong: swap a[i] and a[k]: w:=a[k]; a[k]:=a[i]; a[i]:=w. Hmm, but if k=i, harmless.

Then sortit ends. Then `gos arr[1:20];` then the main statements:

```
hep rr; rr:=true; random(rr);
tiv k:=1 nep 1 lum 20 ra arr[k]:=random(false);
sortit(arr, 20, less);
tiv k:=1 nep 1 lum 20 ra emitn(1, arr[k]); emits(1, "\n");
sortit(arr, 20, less2);
tiv k:=1 nep 1 lum 20 ra emitn(1, arr[k]); emits(1, "\n");
eki
```

Wait, passing `less` as an actual parameter to sortit's formal parameter `before`, and inside sortit we call `before(a[j],a[k])`. Call-by-name of procedure identifiers — permitted (actual parameter can be a procedure identifier).

One concern: passing `less` as an actual parameter to `before`, and using the parameter name `before` as a function designator — no problem.

Another concern: the controlled statement of the outer for in sortit is an `ova...eki` compound statement; inside there's a nested `tiv`; the inner for's controlled statement is `zu ... ba k:=j` — a conditional statement as the controlled statement of a for: permitted by the syntax (`<for statement> ::= for clause statement`).

Also, after the inner for, `; w:=a[k]; ...` is inside the ova block. Compound tail: statement ; statement ... then `eki`. Then `;` after the outer for's controlled statement? The outer for's statement is the ova compound; then `;` and end of sortit body? If sortit's body is just that for statement, sortit's body ends there, and the next token is a declaration `gos arr...` which would be interpreted as a statement → error. Hence we need the identifier terminator convention: `...eki sortit;` or `... sortit gos arr...`. Hmm. In the report's example: after the procedure declaration ends with `**eki** euler`, and later another declaration follows... actually in the euler example there are no more declarations after euler; it's the last one. In the Absmax example: `**eki eki** Absmax` followed by `**mib** Innerproduct`. So indeed, the convention: after the procedure body, the identifier name appears. This seems to be part of this Tarn dialect (a supplement). Let's include the trailing name: after each procedure body `... eki Name;`, hmm, with or without a semicolon? In the example: `**eki** Absmax` followed by a newline and then `**mib** Innerproduct`. No semicolon between them. But in this implementation maybe a `;` is needed after the name? Unclear. Let me test.

Alternatively, structure so that procedure declarations come last? No, the declarations need to precede statements in the block head... actually the block head is a sequence of declarations followed by statements. Procedure declarations must be in the head. So the main statements come after all the declarations. The declaration of the arr array must precede its use. That's fine.

Anyway, let me write it and compile, and iterate.

Also, `random(true)`: pass `true`? No, boolean literals are `jiv`/`kuz`! Use `jiv` and `kuz`. random(jiv) — r is replaced by the name `jiv`. And random(kuz). Note though: if r is passed by name, `zu r ba` becomes `zu jiv ba` — no problem. Alternatively, assign to a hep variable and pass that variable. Passing a literal expression as an actual parameter to a parameter that's used as the condition of a boolean is fine (4.7.5.2 concerns only formal parameters used as left-hand parts of assignments). r is only used in a condition. OK.

Actually, simpler and safer: use jiv/kuz literals.

Let me write it. Also, "the source file must end with a newline."

Also let me re-verify the random body: `zu r ba ova state:=1; random:=1 eki ko ova ...`. The `ko` conditional form: `<conditional statement> ::= if clause unconditional statement ko statement`. The conditional statement here is the procedure body, but... procedure declaration: after the specification part, `<procedure body> ::= <statement>`. The body is a conditional statement `zu r ba ova...eki ko ova...eki`. Then the terminator name `random`. Hmm, but a conditional statement can have a ko chain: `zu B ba S1 ko zu B2 ba S2 ko S3`. The final branch is S3. In our case: after `ko ova ... eki`, then the name. The parser might interpret it correctly.

The risk is piling up; let's just test.

Let me write the complete program:

```tarn
ova

kam mib random(r); kam r;
ova sul kam state;
zu r ba ova state:=1; random:=1 eki ko ova state:=25173*state+13849; random:=state%65536 eki
eki random;

hep mib less(x, y); kam x, y;
ova hep ok; ok:=x<y; less:=ok eki less;

hep mib less2(x, y); kam x, y;
ova kam mx, my;
mx:=x-100*(x%100);
my:=y-100*(y%100);
less2:=(mx<my)|((mx=my)&x>y)
eki less2;

mib sortit(a, n, before); kam n; gos a; hep before;
ova kam i, j, k, w;
tiv i:=1 nep 1 lum n ra ova
  k:=i;
  tiv j:=i+1 nep 1 lum n ra zu before(a[j], a[k]) ba k:=j
  eki;
  w:=a[k];
  a[k]:=a[i];
  a[i]:=w
eki
eki sortit;

gos arr[1:20];
kam i;
hep flag;
flag:=true;  -- wait, the boolean literal is jiv!
```

Note: boolean literals are `jiv`/`kuz`, not true/false. Use `flag:=true;` → `flag:=jiv;`. Actually, can we skip flag and call random(jiv) directly?

```
random(jiv);
tiv i:=1 nep 1 lum 20 ra arr[i]:=random(kuz);
sortit(arr, 20, less);
tiv i:=1 nep 1 lum 20 ra emitn(1, arr[i]); emits(1, "\n");
sortit(arr, 20, less2);
tiv i:=1 nep 1 lum 20 ra emitn(1, arr[i]); emits(1, "\n");
eki
```

Wait — a `for list element` `1 nep 1 lum 20`: step-until. V=1, condition (V-C)*sign(B) = (V-20)*1; loop while ≤0, i.e., V≤20. Good.

Also `emitn(1, arr[i])` — emitn is a standard procedure; procedure statement syntax: `emitn(1, arr[i])` — parameter delimiter is a comma. No problem.

Hmm, one issue: `random(kuz)` inside the for body; r is replaced by name `kuz`. `zu r ba` → `zu kuz ba`. No problem.

Another consideration: within random's own body, the assignment `random:=1` — permitted. And when called as a procedure statement `random(jiv)`, the result is discarded — the statement is a procedure statement. No problem.

Potential parser issue: the trailing `random;` after random's body — with the semicolon, then `hep mib less...`. If the terminator convention is `...eki random` without `;`, then writing `random;` might insert an empty dummy statement, or might be parsed as part of the declaration? Unclear. Let me try with `;` first.

Also the top level: after the block head declarations, the statements begin with `gos arr[1:20]` — wait, that's a declaration that must be in the head. Order: random declaration, less, less2, sortit, then `gos arr[1:20]; kam i;` and then statements. The block head ends when a statement begins. But `sortit(arr, 20, less)` as a statement vs. a declaration: `sortit` is an identifier and could start a procedure statement. The parser must decide. If sortit is a declared procedure, it treats the following `( ... )` as a procedure statement. OK.

But hmm: what about `random(jiv);` — random is also a procedure. In the statement region: `random(jiv)` is a procedure statement. No problem.

Wait, there's another subtlety in the head: `kam mib random(r); kam r;` — the heading ends with `;` after the parameter part. Then the value part is empty, then the specification part `kam r;`. Then the body. If the body ends with `eki random` — good.

For sortit: the body is a compound statement `ova kam i,j,k,w; ...` — the compound statement inside the ova: the block head is `kam i,j,k,w;` and the statements are `tiv ...;`. Then `eki sortit;`.

Hmm wait, in sortit's ova block, the head declarations are `kam i, j, k, w;`, then the statement `tiv ...`. But the `w` variable... no problem.

One thing: for the second comparison — since it's a stable-ish ordering, "x mod 100 < y mod 100, or equal and x > y". Note that if before(x,y) and before(y,x) can both be... before(x,y) = mx<my ∨ (mx=my ∧ x>y). If mx=my and x≠y: exactly one is true (x>y or y>x) — asymmetric, OK. If mx<my and my<mx are impossible. But wait: could before(x,y) and before(y,x) both be true? mx<my and my<mx are impossible. mx=my and x>y and y>x are impossible. Equal values? Array elements can be equal (x=y): then both are false — fine for sorting. Not a strict weak ordering? The relation: (mx, then reverse of x) — hmm, sorting with a comparator "mx<my or (mx=my and x>y)". Is this a valid ordering? Compare key pairs (mx, -x): before(x,y) ⟺ mx_x < mx_y ∨ (mx_x=mx_y ∧ x_y < x_x). That's a lexicographic order on (mx, -x) — a strict total ordering on distinct values. Selection sort using it: no problem.

Let me compile and run.

Also, the `vix` comment: `; vix <sequence> ;` — we could use a comment but let's skip.

Let me try.

## Turn 2

Line 28 — `eki sortit;` — error saying a semicolon is missing after the procedure declaration. Hmm, so maybe the semicolon after the terminator name `sortit` is wrong? The error is on line 28, which is the line `eki sortit;`. Let me count the lines: line 1 is `ova`, line 2 is a blank line, line 3 is kam mib random... Let me count:

1: ova
2: (blank line)
3: kam mib random(r); kam r;
4: ova sul kam state;
5: zu r ba ...
6: eki random;
7: blank line
8: hep mib less(x, y); kam x, y;
9: ova hep ok; ...
10: blank line
11: hep mib less2(x, y); kam x, y;
12: ova kam mx, my;
13: mx:=...
14: my:=...
15: less2:=...
16: eki less2;
17: blank line
18: mib sortit(a, n, before); kam n; gos a; hep before;
19: ova kam i, j, k, w;
20: tiv i:=...
21: k:=i;
22: tiv j:=...
23: eki;
24: w:=a[k];
25: a[k]:=a[i];
26: a[i]:=w
27: eki
28: eki sortit;

So line 28 is where sortit's declaration ends. The error is "semicolon missing after procedure declaration" — maybe sortit's body isn't being parsed correctly, and the parser expects `;` after the terminator name? Or maybe the trailing-name convention isn't supported, and it expects the declaration to be terminated differently. Line 40 is `random(jiv);` — is it being treated as a statement region? Line 40: let me count... Line 28 is where the error is, line 40 is a dummy statement warning — line 40 might be a blank line or a statement line. Let me count the rest:

29: blank line
30: gos arr[1:20];
31: kam i;
32: blank line
33: random(jiv);
34: tiv i:=...arr[i]:=random(kuz);
35: sortit(arr, 20, less);
36: tiv i... emitn...; emits...
37: sortit(arr, 20, less2);
38: tiv i...
39: blank line
40: eki

Line 40's `eki` has an "unlabeled dummy statement" warning. Hmm, the line numbers might not match exactly due to how the blank lines are counted. The error "semicolon missing after procedure declaration" on line 28: maybe the parser requires `;` after sortit's terminator name — I wrote `eki sortit;`. But the error is saying exactly that a semicolon is missing... maybe there's something before it. Hmm, maybe the trailing-name convention isn't that; maybe the procedure declaration simply ends after the body, and the name after the body... In the report's example it uses `eki Identifier` — maybe that identifier is being parsed as a label? A label needs `:`. A bare identifier statement would be a procedure statement (call). So maybe `sortit` is being parsed as a procedure statement — a call to sortit with no arguments — and then the following `;`...

Wait, the error is on line 28 at "sortit;", and line 40's warning is a dummy statement. Maybe the parser is treating things differently. Should I try removing the trailing name after eki, or use a different arrangement? Or, does the trailing-name convention require the name, and the problem is that I wrote `;` after the name? Let me try without the semicolon:

`... a[i]:=w eki eki sortit` no...

The actual structure: sortit's body is `ova kam...; ...`. That ova block is a complete statement. Then `eki sortit` — is the second `eki` closing sortit? No wait — there are no ova/eki surrounding the procedure declaration; the whole program is one big ova. So sortit's body = a single statement = the ova compound statement ending with `...w eki` on line 27... wait, I wrote `eki` on line 27 (closing the ova block) and `eki sortit;` on line 28 (closing the program's ova?). No! The program's ova opens on line 1. Hmm, so the structure is:

Line 1: `ova` — starts the program block
Line 27: `eki` — closes the ova inside sortit
Line 28: `eki sortit;` — hmm, this `eki` is... closing sortit's body? No, the body is a statement, not ova...eki.

Wait, I've confused myself. sortit's body is a single statement `ova ... eki`. That ends with `eki` on line 27. Then line 28's `eki sortit;` — that `eki` is extraneous! It closes the program's ova prematurely!

Hmm, no. Let me recheck: sortit's body is a compound statement `ova ...`. Inside that compound statement, the block head declarations are `kam i,j,k,w;`, and the statement is `tiv ...` whose controlled statement is a nested compound statement. The final `eki` closes the ova. But I wrote two `eki`s (lines 27 and 28). This is a mistake — extra. The compound statement is `ova head; statement eki`. The statement is the outer `tiv`, which contains its own ova...eki (line 23) and ends with `a[i]:=w` on line 26. So the body ends with `a[i]:=w` on line 26, and line 27's `eki` closes sortit's compound statement. Then line 28's `eki sortit;` — that's extra.

Wait, but I wrote the sortit body like this: `ova kam i,j,k,w; tiv ... ra ova ... eki; w:=...; a[i]:=w` and then `eki` closes the ova. The `eki` on line 27 is correct, and line 28's `eki sortit;` is wrong — an extra eki.

Wait, but what about the trailing-name convention for random and less2? random's body is a conditional statement `zu r ba ova..eki ko ova..eki`, and I wrote `eki random;` on line 6 — if the convention requires the name, that's fine; if not, `random` gets parsed as a procedure statement, and then... no, no error came up on line 6. So the trailing name after `eki` seems acceptable (or at least parses without error on those lines). And less2's body ends with `less2:=...`, then line 16 has `eki less2;` — this is also an extra `eki`! Hmm, but no error was reported there? The parser only reported line 28. Maybe the error tolerance is limited ("one error detected").

Hmm, wait. Maybe the parser requires `;` after the procedure-declaration terminator name? The error is "semicolon missing after procedure declaration" on line 28 — so maybe line 28 is `...eki sortit;` and it's demanding something else. Confusing. Anyway, let me restructure cleanly: delete the extra eki. sortit's body: make it a compound statement with a single `eki`. Let me rewrite it carefully:

```
mib sortit(a, n, before); kam n; gos a; hep before;
ova kam i, j, k, w;
tiv i:=1 nep 1 lum n ra ova
  k:=i;
  tiv j:=i+1 nep 1 lum n ra zu before(a[j], a[k]) ba k:=j
  eki;
  w:=a[k];
  a[k]:=a[i];
  a[i]:=w
eki
```

That's the whole body; no trailing name? Then the next declaration `gos arr[1:20];` would be parsed as a statement? Maybe that's OK — no, wait, the declaration has to come before the statement... The parser might complain. If the convention requires the name, then write `...eki sortit;`? Unclear. Anyway, let me try it, and adjust based on the error.

## Turn 3

Same error. Line 28 is "eki sortit;"? Wait—let me recount. Program text: line 1 is "ova". Let me count carefully including the empty lines.

1: ova
2: (empty)
3: kam mib random(r); kam r;
4: ova sul kam state;
5: zu r ba ...
6: eki random;
7: (empty)
8: hep mib less(x, y); kam x, y;
9: ova hep ok; ...
10: (empty)
11: hep mib less2(x, y); kam x, y;
12: ova kam mx, my;
13: mx:=...
14: my:=...
15: less2:=...
16: eki less2;
17: (empty)
18: mib sortit(a, n, before); kam n; gos a; hep before;
19: ova kam i, j, k, w;
20: tiv i:=1 ... ova
21:   k:=i;
22:   tiv j:=...
23:   eki;
24:   w:=a[k];
25:   a[k]:=a[i];
26:   a[i]:=w
27: eki
28: eki sortit;

Hmm, wait—I said I deleted the redundant eki, but looking at my own program: lines 26–28: "a[i]:=w", "eki", "eki sortit;". The body of sortit is "ova ...". In the body "ova kam i,j,k,w; <statement> eki"…… the statement is "tiv i:=... ra ova ...". The inner ova is closed by the "eki" on line 23. After that w:=, swap, and "a[i]:=w" completes the outer statement. The "eki" on line 27 closes the ova block, i.e., it completes the body of sortit. But wait—in Tarn, is the "eki" of a compound statement itself a statement, or does it belong to the "ova"? "compound tail"—"ova <compound tail>"—the tail is "<statement> eki | <statement> ; <compound tail>". That is, ova...eki encloses the statement group. The body of sortit is a single compound statement "ova kam...; ... a[i]:=w eki". That completes on line 27. Line 28's "eki sortit;"—this "eki" has no corresponding ova! An extra token. This is what I noticed. But even with that erroneous program the same error occurred (it's the same program—yes, I mistakenly submitted the identical text. The "fix" was not applied; I ended up pasting the same thing.)

Wait, let me compare: line 27 is "eki" and line 28 is "eki sortit;"—both versions are identical! Yeah, I mistakenly submitted identical text. Hmm, wait, actually looking at random and less2: random's body: a conditional statement, ending on line 5 with "...%65536 eki", and on line 6 with "eki random;"—that's also an extra "eki"! Ugh. No wait. Random's body is: "zu r ba ova state:=1; random:=1 eki ko ova state:=25173*state+13849; random:=state%65536 eki"—the if clause has two ova compound statements, each closed with "eki". After that, the body is complete. Line 6's "eki random;" is an extra "eki", plus there's an identifier.

Hmm wait, but actually the conditional statement might be like this: "zu B1 ba S1 ko zu B2 ba S2"—no ko. S1 = "ova state:=1; random:=1 eki", S2 = "ova state:=...; random:=state%65536 eki". The body is complete at the end of line 5. That's right.

So I need to delete the extra "eki" tokens. But wait—I thought the trailing-name convention "eki name" was used in the examples of the report. The example: "**mib** ... **ova** ... **eki** euler". That is, "mib ... procedure body **eki** euler"? Let me look at example 1 in the report:

```
**mib** euler (...); ...
**ova kam** i,k,n,t; ...
...
**eki** euler
```

So euler's body is a block "ova D; S; ... S", terminated with "eki", and after that "euler" appears. What does "euler" mean there—maybe it's just for documentation purposes, or perhaps the terminator-name convention requires a name. In TARN II, procedures are written like "mib name(...); ...body...eki name"? I'm not sure. But since random and less2 are on lines 6 and 16 and no error was reported there, the parser seems to accept "eki name;" as part of the structure…… Or maybe the parser is just continuing past the errors.

In any case, the error "missing semicolon after procedure declaration" is on line 28—line 28 is "eki sortit;". If sortit's body ends on line 27, then line 28's "eki sortit;" is an extra "eki". But then the error should be a parse error at "eki", not "missing semicolon after procedure declaration"…… Actually, if the parser interprets sortit's declaration body as ending at…… hmm.

Alternative interpretation: maybe the parser doesn't support the trailing name after "eki" and expects the declaration body to be a block…… I'm just guessing. Anyway, let me clean up: delete all the trailing "eki name;" lines and see what happens. Also, to make parsing easier, make each procedure's body a block "ova ...; ...; eki" and end with a trailing name if necessary. Let me try a minimal version without trailing names.

## Turn 4

Interesting! So the parsing worked — the problem in the previous program wasn't that `eki random;` was extraneous, but rather something else about line 28. Notice here that "warning: unlabelled dummy statement" appears on line 7 (the main program's `eki`? no — line 7 is the emitn line... hmm, line 7 here is `eki`, the last one. Warning on line 7? Let me count: 1 ova, 2 kam mib random..., 3 ova sul kam state;, 4 random:=1, 5 eki random;, 6 emitn..., 7 eki. Warning on line 7: unlabelled dummy statement — the final `eki`... hmm, no. Wait, the error on line 6 is about the actual parameter `jiv` — wait, "type of expression passed as actual parameter conflicts with type of formal parameter 'r'" — I'm passing `jiv` (boolean) to `r` which was declared as kam. My mistake: in my design, `r` is an integer (kam) parameter, but I'm calling random(jiv) with a boolean literal. In the task, random's parameter is specified as a Boolean value. In the implementation, boolean type is `hep`. So the parameter should be `hep r`. Then random(jiv) works.

But note: "type of expression passed as actual parameter conflicts..." — so the actual parameter is type-checked against the specification in the heading. Also, `kam r` inside the heading is a specification. So let's use `hep r`.

The warning "unlabelled dummy statement" on line 7 — strange. In the previous large program it was line 40 — let me count in that program: how many lines did it have? The error "one error detected on the first pass" was at line 40, and there was also a warning on line 40. Line 40 of the large program is... the program was about 40 lines. The last `eki` (around line 39) and the newline. So in both cases, an error/warning on the final `eki` line: "unlabelled dummy statement" warning + error. In the small program above, line 7 is the final `eki`: warning on line 7, error on line 6 (real type error). So in the small program, the final `eki` only produces a warning, not an error! And the only error was the type conflict.

In the large program, the error was "missing semicolon after procedure declaration" on line 28 — line 28 is `eki sortit;`. Hmm, and there's also a warning on line 40. Let me recount the number of lines in the large program... actually, maybe the error is real: line 28 `eki sortit;` — after sortit's body... in the small test, `eki random;` was accepted (no complaint on line 5). So what's the problem with `eki sortit;` on line 28?

Wait — maybe it's the `hep before` specification and the actual parameter issue with `sortit(arr, 20, less)`. No...

Actually wait, maybe line 28 in the large program is something different. Let me carefully count the lines in the large program:

1: ova
2: (empty)
3: kam mib random(r); kam r;
4: ova sul kam state;
5: zu r ba ova state:=1; random:=1 eki ko ova state:=25173*state+13849; random:=state%65536 eki
6: eki random;
7: (empty)
8: hep mib less(x, y); kam x, y;
9: ova hep ok; ok:=x<y; less:=ok eki less;
10: (empty)
11: hep mib less2(x, y); kam x, y;
12: ova kam mx, my;
13: mx:=x-100*(x%100);
14: my:=y-100*(y%100);
15: less2:=(mx<my)|((mx=my)&x>y)
16: eki less2;
17: (empty)
18: mib sortit(a, n, before); kam n; gos a; hep before;
19: ova kam i, j, k, w;
20: tiv i:=1 nep 1 lum n ra ova
21:   k:=i;
22:   tiv j:=i+1 nep 1 lum n ra zu before(a[j], a[k]) ba k:=j
23:   eki;
24:   w:=a[k];
25:   a[k]:=a[i];
26:   a[i]:=w
27: eki
28: eki sortit;

Line 28 = "eki sortit;". Hmm, but in the small test, "eki random;" was fine. What's different? In sortit, the body is: a block ova (lines 19-27), closed by the eki on line 27. Then line 28 "eki sortit;" — this is an extra "eki" token, followed by the identifier "sortit", followed by ";". In the small test, "eki random;" — was that also extra? The body is ova sul kam state; random:=1; closed by the "eki" on line 5. Then "random;" is an unlabelled dummy... no wait, "eki random;" is on line 5 — the compound statement ova...eki ends with the eki on line 5. Then "random;" — is "random" an identifier used as a statement? That would be a procedure statement (procedure call) "random" — hmm, that's a dummy/statement. The warning on line 7 says "unlabelled dummy statement" — line 7 is the final "eki"?? I'm getting confused.

Hmm, maybe the trailing-name convention works like this: "ova ...statement...eki" ends the compound statement; then a following identifier like "random" or "sortit" would be a separate statement (a procedure call or an expression statement). And the final "eki" of the main block closes the main ova on line 1.

In the small program: line 5 "eki random;" closes random's body, then "random;" is a dummy/identifier statement (no complaint?), line 6 emitn (type error), line 7 "eki" closes the main ova. Warning on line 7 "unlabelled dummy statement"?? Line 7 is "eki" — closing shouldn't be a statement.

Maybe... the main block structure: "ova kam mib random..." wait, line 2 is "kam mib random(r); kam r;" — a declaration: kam mib? Type-annotated mib procedure declaration: "kam mib random(r); kam r; random body". Then in the small test, there's no "; body" issue: the body is lines 3-5: "ova sul kam state; random:=1 eki random;" hmm.

I can't fully unravel the parser's reasoning. The best approach: iteratively fix errors to get it working. Small test: change the type of r to hep, or pass kam. Let me try testing with `hep r` and random(kuz).

## Turn 5

Hmm, random(kuz) keeps returning 1! The state updates should happen, but... why does it return 1 every time?

Problem: my body was:

ova sul kam state;
random:=1
eki random;

The body of random is "ova sul kam state; random:=1" — a block that always assigns 1. My test program had no if-else (I intentionally minimized it). So it always returns 1. That's correct for this test.

But this reveals something: the body was only the block. The "random:=1" inside the block ova...eki is the body. OK.

Also note: `sul kam state` inside the function body — the state persists across calls. Good. But wait, "sul" inside the block: on re-entry the value is retained. In my minimal test the body was just random:=1, so state is unused.

Now the big question: will the earlier error "missing semicolon after procedure declaration" on line 28 `eki sortit;` get resolved? In the minimal test "eki random;" worked. So maybe the error was somewhere else. Perhaps the problem in sortit was `hep before;` — no. Or... wait, the error on line 28 might be an off-by-one in reporting, or maybe the real problem was that the actual parameter type of `less` didn't match? No, that error message was clear: "missing semicolon after procedure declaration".

Hmm — perhaps the problem is: sortit's body: after the block on lines 19–27 closes with `eki` (line 27), line 28's `eki sortit;`. In the working random minimal test: the body was lines 3–4's `ova sul kam state; random:=1`, and then line 5's `eki random;` closes the block, and then `random;` — this is an expression statement? In Tarn, the statement "random;" is... hmm, an identifier followed by `;` — could that be parsed as a dummy statement with a label? No — the label format is "label:" with a colon.

Wait, actually maybe the way the trailing identifier works is different: perhaps the translator treats `eki random;` as the end of the block, and then treats `random;` as a separate statement (a procedure call). The call to `random;` would be a procedure statement — no problem. And in the big program's sortit: after the body block closes with `eki` (line 27), `eki sortit;` → the `eki` closes sortit's body... wait no, sortit's body wasn't opened with a top-level ova; the body begins on line 19 with the statement "ova kam i,j,k,w; ...", which is a compound statement that closes with the `eki` on line 27. Then `eki` (line 28) — closes what? sortit's body region — but the body is a single statement, not wrapped in ova/eki! A procedure body is just <statement>. So the procedure declaration is: `mib sortit(...); kam n; gos a; hep before;` followed by the body = the statement from line 19 to 27 (the compound ova...eki). Then the `eki` on line 28 is extra — and then the identifier statement `sortit;`. Hmm, but in the random test `eki random;` worked...

In the random test: after `kam mib random(r); kam r;`, the body = statements: `ova sul kam state; random:=1` closes with the `eki` on line 5, then `random;` — a procedure call statement. Then line 6 is emitn and so on. No extra eki. So why did the big program complain "missing semicolon after procedure declaration"? Because the trailing `eki` of sortit on line 28 was interpreted as... the beginning of something invalid, and the parser expected `;` after the declaration. In the random test there was no extra `eki` — the `eki` on line 5 was part of the body.

OK! Now I get it. The convention is: a procedure declaration is `mib name(parameters); specification; body`, where the body is a single statement. In example 2 of the report, `eki euler` or `eki RK` etc. appear — e.g., in the euler example: "**mib** euler (...); ... **ova** ... **eki** euler". There the body is `ova ... eki euler`?? Hmm, but that's inside the big program example 1, where euler is nested inside the main program's block... The main program itself is a block "ova kam i,k,n,t; ..." — no wait, example 1 shows the whole program: mib euler...; ova kam ...; ...; eki euler. So the whole example is inside the procedure euler?? That doesn't seem right either — actually, the example shows the procedure declaration followed by the main block; the "eki euler" at the end of the example closes the main block's ova (the main block begins with "ova kam i,k,n,t;"). Hmm, "eki euler" — the identifier euler after the closing eki...

Whatever — I think the translator supports both: the body can be either a block (ova...eki) or a single statement, and in the block form the trailing identifier is optional. The error "missing semicolon after procedure declaration" suggests that after the declaration, when the body starts with `eki`, the parser got confused.

Actually, the simplest interpretation: the sortit body = the compound statement on lines 19–27 "ova kam...eki". Then line 28 "eki sortit;" — extra `eki` → parse error. Fix: delete the extra `eki`, leave only `sortit;`? Or make the body `ova ... eki` and end the file cleanly.

Also, in the main program, my final `eki` closes the main `ova` on line 1. But wait, main program structure: line 1 `ova`, then declarations, then statements, then the final `eki`. That's a block — no problem.

But wait: in the first big program, there was also a "warning: unlabelled dummy statement" on line 40, plus an error on line 40. There was a blank line in the program; line 40 might be the final `eki`. If the error on line 28 caused the error... whatever. Let me just fix the structure cleanly:

- random: body is a single statement; use if-else with a block. `kam mib random(r); hep r; ova sul kam state; zu r ba ova state:=1; random:=1 eki ko ova state:=25173*state+13849; random:=state%65536 eki eki random;` — hmm, this has two `eki`s before the name. Let me think about what the body should be: the body is one statement. My body: `ova sul kam state; <stmt1>; <stmt2> ... eki` — no. The `ova sul kam state;` here is a declaration inside a compound statement — can a compound statement have declarations? "ova <compound tail>", and the compound tail contains statements, and a block has declarations. `<unlabelled compound> ::= ova <compound tail>` — the compound tail begins with a statement, and a block begins with a declaration. A declaration is not a statement. So `ova sul kam state; random:=1 eki` is actually parsed as... hmm, but it compiled! So maybe the translator is lenient, or perhaps `ova` can accept declarations too.

Let me not overthink this; I'll write it carefully and test. Also, the state variable must persist across calls. If the state is declared as `sul kam` inside the body block, and the body is executed as a block on every call... does the translator implement `ova` inside a procedure body as a real block with sul semantics? The minimal test returned 1 every time (body always assigns 1) — no info.

Also, I need to verify the mod operator %: in Tarn, `%` is division on kam (mathematical, sign(a/b)*entier(abs(a/b)))? According to the report: a ÷ b = sign(a/b)*entier(abs(a/b)) — truncation toward zero. For positive values, same as C's %. State is positive, 25173*state+13849: max 25173*65535+13849 ≈ 1.65e9 < 2^31 (2.147e9). OK, no overflow.

Let me write a complete program, being careful with the `eki name` convention. Maybe I should test how the translator handles `ova` bodies with extra declarations. Anyway, let me write the complete program and iterate.

## Turn 6

Line 24: "sortit(arr, 20, less);". Hmm, line numbers: let me count the lines:

1: ova
2: kam mib random(r); hep r;
3: ova sul kam state;
4: zu r ba ...
5: eki random;
6: hep mib less(x, y); kam x, y;
7: ova hep ok; ...
8: hep mib less2(x, y); kam x, y;
9: ova kam mx, my;
10: mx:=...
11: my:=...
12: less2:=...
13: eki less2;
14: mib sortit(a, n, before); kam n; gos a; hep before;
15: ova kam i, j, k, w;
16: tiv i:=...
17:   k:=i;
18:   tiv j:=...
19:   eki;
20:   w:=a[k];
21:   a[k]:=a[i];
22:   a[i]:=w
23: eki
24: eki sortit;

Line 24 is "eki sortit;". In other words, the parser treats "mib sortit(a, n, before); kam n; gos a; hep before;" as a complete declaration and expects a semicolon after the body… wait, "missing semicolon after procedure declaration"—the parser parsed the declaration heading "mib sortit(...); kam n; gos a; hep before;" and then the body is… hmm. Perhaps the specification part is not included as part of the declaration but rather as part of the block that contains it? That is, "mib sortit(a,n,before); kam n; gos a; hep before;"—the heading is "mib sortit(...);" and after that… the value part and specification part can be empty. So the declaration is complete, and the body becomes the statement from line 15 to line 24. And in the random case that worked: "kam mib random(r); kam r;"—heading "mib random(r);", then the body = "ova sul kam state; random:=1 eki random;"? That's a block ova...eki followed by the statement "random;"—and it compiled.

So in sortit, the body = the statement from line 15 to line 24: "ova kam i,j,k,w; ... eki" followed by another "eki", then the statement "sortit;". The extra "eki" is the error. Wait, but the body of random also had an extra eki—no: the body of random = compound ova...eki (lines 3–5), then the statement "random;"—there's no extra.

So the fix: line 23 "eki" closes the ova; line 24 "eki sortit;"—the "eki" is extra. Remove the first eki on line 23? Then the body becomes "ova kam ...; ... eki sortit;"—hmm, but then how would the parser handle "mib sortit(a,n,before); ..."? Let me try:

mib sortit(a, n, before); kam n; gos a; hep before;
ova kam i, j, k, w;
...
eki sortit;

That is, the body is a compound statement "ova ... eki sortit;", and then "sortit;" becomes a call statement. In the random test, the pattern "eki random;" worked in that form, so this should be fine.

Wait, but then why did random work with the "eki random;" pattern? Body = compound ova(3)..eki(first part of line 5) followed by the statement "random;"—no wait, line 5 "eki random;" is one line; in terms of parsing: "ova sul kam state;" opens the ova, then the statements "zu...;" "random:=1"… no wait.

random's body: "ova sul kam state;"—"ova <compound tail>"—the compound tail = statements separated by ";" ending with "eki". So the body = ova { sul kam state; zu...; random:=1; random:=state%65536 } eki, and then the statement "random;"—no, the statement "random;" is an expression statement of a call. It compiled, so OK.

So in sortit: replace "eki\n eki sortit;" with "eki sortit;"? But note: line 22 ends without ";" as "a[i]:=w", then line 23 "eki", then line 24 "eki sortit;". I wrote extra. Just make it a single "eki sortit;"? Hmm wait, then the body = ova...eki followed by "sortit;" as the next statement in the enclosing block—that's fine.

But wait a moment—in the random case, after the body, "random;" is the last statement, and then line 6 begins with "hep mib less...". It parsed without issue.

Also, the warning "unlabelled dummy statement" on line 33—the final line "eki" closes the main block ova on line 1. That's fine.

Wait, but the main program: line 1 "ova"—then declarations kam mib random... and so on. The whole program is one big block. OK.

Let me fix sortit.

## Turn 7

Interesting point: "less" has a value assigned to it inside its body (`less:=ok`), so it should be a function designator (procedure identifier). The error on line 18: "invalid use of 'before' as a procedure identifier" — because I declared it as `hep before`, before is declared as a boolean variable, but inside the body it's being used as a procedure identifier like `before(a[j], a[k])`. According to the note "all formal parameters must be ... specified in the specification part", formal parameters should be specified in the specification part of the heading. A formal parameter used as a procedure identifier needs to be declared with the specifier `mib` (procedure). The specifier list includes `mib | <type> mib`. So the heading should look like this:

mib sortit(a, n, before); kam n; gos a; mib before; ...

That is, the specifier for a procedure formal parameter is `mib before;`. Let's change it.

## Turn 8

"Invalid use of a typeless procedure 'before' in a function designator" — a typeless procedure doesn't define the value of a function designator. That's because my less function assigns `less:=ok` — wait, the `less` function assigns to its own identifier, so it should have a type. But `before` is a formal parameter. When it gets substituted by call-by-name, does `less` get substituted in place of `before`? No — call-by-name substitutes the text of the actual parameter. Then `before(a[j], a[k])` becomes `less(a[j], a[k])`, which is a function designator that has a value. Hmm, but the error says "typeless procedure 'before'".

The problem is: the specifier `mib before;` declares before as a typeless procedure. Probably I need to specify the type: something like `kam mib before;` or `hep mib before;`. The specifier grammar has `<specifier> ::= ... | mib | <type> mib`, so `<type> mib` means, for example, `hep mib before;`. That declares a typed (function-valued) procedure parameter. Let me try changing `mib before;` to `hep mib before;`.

## Turn 9

Out-of-range subscript within sortit. Possible issues:
- Substitution via call-by-name for array `a` — `gos a` specifies a; the actual is `arr` declared as `arr[1:20]`. It should be fine.
- The issue might be that `n` is passed by name as 20, but... hmm.

Wait — there's a subtle bug: my selection sort loop. `tiv j:=i+1 nep 1 lum n` — when i=n, j goes from n+1 to n, so zero iterations. That's fine.

Hmm, the fault is "value of the subscript expression is outside the declared bounds." Maybe the problem is that `before` is being substituted by call-by-name with the actual parameter `less` — no wait, `before(a[j], a[k])` becomes `less(a[j], a[k])` as a function designator, and less assigns to itself. That should be fine.

Maybe the problem is this: `hep mib before` is declared as a function designator in sortit, but the actual `less` returns a boolean value via assignment. Then, `zu before(a[j],a[k])` gets substituted... The fault occurs on line 21 of sortit (the inner for line containing the array subscript) — that is, `before(a[j], a[k])` triggers less, and inside less, the parameter... hmm, the fault says the fault was detected on line 21 of sortit, line 28 of main. Line 21 is `tiv j:=i+1 ... before(a[j], a[k])`. So the fault is in the array subscripting of a[j] within sortit. The bounds of a are... how?

Maybe call-by-name for the array: the spec says the local array is given the same bounds as the actual array. The bounds of arr are 1:20, so a[1:20]. That should be fine.

Wait — maybe the problem is a name collision: inside sortit the loop variable `w`... no, no. Or perhaps the translator has some quirk where the name substitution for `before` renames identifiers and breaks the array. Let me debug with a smaller test: just sort 5 elements with less and print. Also, the fault might be because the array `a` is declared inside the spec via `gos a`, but the actual is `arr` which is declared as `gos arr[1:20]` — should be fine.

Actually — the fault might be about `j`: `tiv j:=i+1 nep 1 lum n`. Semantics of nep element: for A nep B lum C: V:=A; if not ((V-C)*sign(B)>0): body; V:=V+B; repeat. So j goes from i+1 to n inclusive. Fine.

Hmm, but wait: there might be an issue where `n` is substituted by name into `lum n`, but n is a formal parameter declared as kam... should be fine.

Let me check line numbers: line 21 of the source. Let me count:
1 ova
2 kam mib random...
3 ova sul kam state;
4 zu r ba ...
5 eki random;
6 hep mib less(x,y); kam x,y;
7 ova hep ok; ...
8 hep mib less2...
9 ova kam mx,my;
10 mx:=...
11 my:=...
12 less2:=...
13 eki less2;
14 mib sortit(a, n, before); ...
15 ova kam i,j,k,w;
16 tiv i:=1 ... ova
17 k:=i;
18 tiv j:=... before(a[j],a[k]) ba k:=j
19 eki;
20 w:=a[k]; a[k]:=... (one line? no)

Actually line 18 in my source is the inner tiv. Hmm, line 21 might be `w:=a[k];`. Either way, it's an array subscript issue within sortit.

Maybe the problem is with name substitution of `before`: the actual parameter `less` is itself a function designator, and when substituted into `before(a[j], a[k])` — the body of sortit gets inlined into main's context. The call `less(a[j],a[k])` triggers substitution of x,y into less's body... x,y are formal parameters of less substituted by name — should be fine.

Maybe the real issue is: inside `less`, `ok` is local... the fault says the subscript is out of bounds — maybe k became out of bounds? No, the fault is about array bounds. Unless... arr is declared but `gos a` inside sortit created a copy of a different size? No.

Hmm, maybe the fault is that `before(a[j], a[k])` gets substituted into less, and then inside less the parameters x,y are substituted by name with the expression `a[j]` and `a[k]`, and less's body is... no, less doesn't do array subscripting.

Wait, maybe the issue is that the formal parameter `a` is substituted by name as `arr`, but the actual bounds are evaluated... let me just debug: write a simple test that sorts 5 elements.

## Turn 10

Line 11 here: is it the inner `tiv j... before(a[j], a[k])` line? Let me count:
1 ova
2 hep mib less(x, y); kam x, y;
3 ova hep ok; ...
4 mib sortit(a, n, before); ...
5 ova kam i, j, k, w;
6 tiv i:=... ova
7 k:=i;
8 tiv j:=... before(a[j], a[k]) ba k:=j
9 eki;
10 w:=a[k]; a[k]:=a[i]; a[i]:=w — is this one line in my source? I wrote "w:=a[k];" then newline "a[k]:=a[i];" "a[i]:=w". Let me recount the source I sent:

Line 1: ova
2: hep mib less(x, y); kam x, y;
3: ova hep ok; ok:=x<y; less:=ok eki less;
4: mib sortit(a, n, before); kam n; gos a; hep mib before;
5: ova kam i, j, k, w;
6: tiv i:=1 nep 1 lum n ra ova
7:   k:=i;
8:   tiv j:=i+1 nep 1 lum n ra zu before(a[j], a[k]) ba k:=j
9:   eki;
10:   w:=a[k];
11:   a[k]:=a[i];
12:   a[i]:=w
13: eki sortit;
14: gos arr[1:5];
15: kam i;
16: arr[1]:=5; ...
17: sortit(arr, 5, less);
18: tiv i:=1 ... emitn...
19: eki

So line 11: `a[k]:=a[i];` — subscript k is out of range. That means k was invalid. Why would k go out of range? If before returned kuz, `k:=j` never executes, and k stays i, which is in range. Unless the inner for loop didn't execute at all and… k is still i, which is fine. Unless k is undefined? k:=i is on line 7, always executed.

Unless the substitution of `before` is broken — maybe `before(a[j], a[k])` as a function designator returns a garbage value, but that shouldn't affect the range of k. Unless the `k:=j` assignment assigns j… hmm, k is kam local, so no.

Actually wait — maybe the fault is on a different line. Maybe the line numbering the fault refers to is different (does the translator prepend lines?). Or maybe `n` inside `lum n` gets substituted by name and… n's actual value is 5. No problem.

Or maybe the substitution of `gos a` creates a new array each time the procedure is activated? No, name replacement — `a` gets textually replaced by `arr`.

Hmm, or maybe the problem is that `before(a[j], a[k])` is treated as a function designator and translated as an actual function call where `before` maps to a C function expecting different arguments, causing memory corruption… unlikely though.

Let me test with the call directly as a boolean expression without assignment. Actually, the earlier error "invalid use of typeless procedure 'before' in function designator" suggested before needs a type. I gave `hep mib before` in the header. Hmm, maybe the order `<type> mib` vs `mib <type>` matters. The spec says `<specifier> ::= mib | <type> mib`. Maybe for procedures it needs to be `mib hep`? Unclear. Let me try `mib` and then separately check whether the value works. Actually maybe `hep mib before` means… `hep mib` = type hep + specifier mib, meaning "procedure returning hep"? Or did the translator interpret `hep mib before` as two separate things?

Let me try another debugging strategy: replace before(a[j],a[k]) with the literal expression a[j]<a[k] and see if the sort works.

## Turn 11

The error is on line 9: `tiv j:=i+1 ...` — wait, this time line 9 is `w:=a[k];`? Let me recount:
1 ova
2 mib sortit(a, n); kam n; gos a;
3 ova kam i, j, k, w;
4 tiv i:=1 ... ova
5   k:=i;
6   tiv j:=i+1 ... a[j]<a[k] ba k:=j
7   eki;
8   w:=a[k];
9   a[k]:=a[i];
10  a[i]:=w
11 eki sortit;
12 gos arr[1:5];
13 kam i;
14 arr[1]:=5;...
15 sortit(arr, 5);
16 tiv...
17 eki

Line 9 = `a[k]:=a[i];`. So k is out of range. That means `k:=i` produced an out-of-range value?? Or the inner for-loop with the comparison `a[j]<a[k]` executes and... k:=j shouldn't go out of range. Unless the fault is inside the comparison, on line 6 — but the report says line 9. Hmm, or maybe `k:=i` didn't execute because... Actually, wait — the problem might be the for-loop itself: `tiv i:=1 nep 1 lum n` — if the `a[j]<a[k]` comparison triggers an evaluation... no, that's not it.

Or — maybe the issue is this: `zu a[j]<a[k] ba k:=j`. Precedence: parsing `zu <Boolean expression> ba <statement>`. That's fine.

Hmm, actually maybe the issue is: when calling `sortit(arr, 5)`, the actual parameter `5` gets substituted for the formal parameter `n` by name. Inside the procedure, `n` becomes `5`. `tiv i:=1 nep 1 lum 5` should be fine.

Maybe the issue is name replacement with call-by-name parameters like `a[j]`: `gos a` — substitution of `a` — but `a` appears in `a[k]`, `a[i]`, `a[j]`... if the translator naively replaces `a` with `arr` everywhere, `arr[k]` should be fine.

Wait, the fault might be real: if k is computed from the loop, k could end up being 0. `k:=i`, where i starts from 1... but what if `i` is a kam but the for-loop generates values and... hmm.

Actually, wait. Maybe the problem is this: `w:=a[k]` — if k is valid there, then a[k] on line 9 should also be valid. Unless k changes between lines 8 and 9?? Call-by-name parameters can have side effects, but... a[k] appears twice.

Let me try adding emitn to check k's value. Or print arr[i] after sorting with a simple test. Better yet: debug by outputting k.

## Turn 12

Interesting! The output was `1 5 2 3 4 5 2 5 3 4 5 3 5 4 5 4 5 5 5 5 5`.

First iteration: i=1, n=5, then j should be 2,3,4 (j=i+1 nep 1 lum n... wait, "nep" is step-until: A nep B lum C means while (V-C)*sign(B)<=0, i.e., execute while V<=C. So j:=2,3,4,5? Output shows j=2,3,4 then k=... hmm, the output shows "1 5 2 3 4 5" then "2 5 3 4 5"...

Wait: "1 5 2 3 4 5 2 5 3 4 5 3 5 4 5 4 5 5 5 5 5" — this is 21 numbers. Expected: for i=1..5: output i, n, then j values. For i=1: j goes from 2 until j>5: outputs j=2,3,4,5 then k. Then for i=2: j=3,4,5, k. Hmm, but the output is "2 3 4 5 2" — j=2,3,4 then 5,2? That is, the last element of each group is... let me parse: groups: (1,5,2,3,4), then 5? Hmm.

Actually, the first group i=1 should output j=2,3,4,5 and then output k. Output: 1 5 2 3 4 5 ... so j=2,3,4,5? No wait — j=i+1 nep 1 lum n outputs j = 2,3,4,5 (until j>5)? The output shows "2 3 4" followed by "5 2"... ambiguous.

But more interestingly: the inner for-loop terminated early? Looking: "1 5 2 3 4 5 2 5 3 4 5 3 5 4 5 4 5 5 5 5 5"

Grouping assuming each i outputs (i, n, j..., k):
- i=1: "1 5 2 3 4" then k=? next value is 5? but then "2 5..." hmm.

If for each i, j only goes 2..4: i=1: j=2,3,4 then k... hmm output would be 1 5 [2 3 4] k | 2 5 [3 4] k | 3 5 [4] k | 4 5 [] k | 5 5 [] k. That gives 1 5 2 3 4 k 2 5 3 4 k 3 5 4 k 4 5 k 5 5 k — 1+1+3+1 +1+1+2+1 +1+1+1+1 +1+1 +1+1 = 21 values: 1 5 2 3 4 ? 2 5 3 4 ? 3 5 4 ? 4 5 ? 5 5 ?. But actual output: 1 5 2 3 4 5 2 5 3 4 5 3 5 4 5 4 5 5 5 5 5.

Hmm: 1 5 [2 3 4] 5 2 5 [3 4] 5 3 5 [4] 5 4 5 5 5 5 5. If the pattern is "i n j... k": i=1: n=5, j=2,3,4, k=5?? k is output after j. Wait, j should be 2..5 (four values) but only 2,3,4 were output? Unless lum n means j<=n-1? Hmm, actually in the earlier minimal test that worked (first successful random test), the same for-loop was... anyway.

Actually maybe k is being output as part of "5": the group is:
i=1: "1 5 2 3 4" — j=2,3,4 (three values, meaning j ran up to 4, i.e., until j<=n-1?). Then k=5?? k:=i=1 but output shows 5?

Wait, maybe the for-loop's "advance" runs once more after termination and the loop-exit condition is... "nep" semantics: executes while (V-C)*sign(B) <= 0. So V=2,3,4,5, then V=6 stops. But output j=2,3,4 and stops... unless the inner loop was interrupted. Ah! The inner for-loop's termination condition: when the loop ends because the element was exhausted... but that shouldn't affect k.

Hmm, k's value: k should be 1,2,3,4,5 for i=1..5. Output groups: after "1 5 2 3 4" comes "5 2 5 3 4 5 3 5 4 5 4 5 5 5 5 5" = 16 values. If k=5 was output for i=1? That would mean k was set to 5 somehow, but there's no k:=j in this debug version (I removed it). So k=i. Output k should be 1,2,3,4,5. First group: "1 5 2 3 4 5"? If k=1 was output... no.

Wait a second — maybe emitn inside a for-loop... the order: for i=1: output i(1), n(5), then inner loop outputs j... but if the inner loop's termination condition uses `lum n` — outputs j=2,3,4,5. Total for i=1: 1 5 2 3 4 5, then k... but k:=i so k=1, output k=1. Next i=2: 2 5 3 4 5, k=2. Etc.

Complete expected output: 1 5 2 3 4 5 [1] 2 5 3 4 5 [2] 3 5 4 [3] 4 5 [4] 5 5 [5] = "1 5 2 3 4 5 1 2 5 3 4 5 2 3 5 4 3 4 5 4 5 5" — 21 values. But actual: "1 5 2 3 4 5 2 5 3 4 5 3 5 4 5 4 5 5 5 5 5".

Hmm, these don't match. Let me count actual: 1,5,2,3,4,5,2,5,3,4,5,3,5,4,5,4,5,5,5,5,5 — 21 values.

Parsing attempt 2: for i: output i, then n... but n is a name parameter = 5 constant. For i=1: j loop... if the inner loop ran j=2,3,4,5,4,3,2? No.

Another possibility: maybe emitn inside a for-loop with a name-substituted parameter gets re-evaluated weirdly. Actually, wait — "nep 1 lum n": the value of the for element A nep B lum C is... hmm, according to 4.6.4.2, V starts at A, and while (V-C)*sign(B)<=0 the statement is executed. For j:=2 nep 1 lum 5: while (j-5)*1<=0 the statement executes: j=2,3,4,5 then j=6 stops. Outputs 2,3,4,5.

Expected output for i=1: 1 5 2 3 4 5, then k=1?? But wait, I output k after the inner loop: emitn(1, k) with k=1.

Actual sequence: 1 5 2 3 4 5 | 2 5 3 4 5 | 3 5 4 | 5 4 | 5 | 5 5 ... hmm, this is confusing. Let me just look: 1,5,2,3,4,5,2,5,3,4,5,3,5,4,5,4,5,5,5,5,5.

Grouping: (1,5,2,3,4,5) — wait, this has j=2,3,4,5 and then... where's k? Next group (2,5,3,4,5) — j=3,4,5, then? (3,5,4): j=4, then? (5,4)? Doesn't match i=4...

Hmm, wait, maybe emitn is buffered differently and the "k" outputs appear interleaved? No, same channel is sequential.

Alternative: k:=i is inside ova, but... let me recount the program:

```
mib sortit(a, n); kam n; gos a;
ova kam i, j, k, w;
tiv i:=1 nep 1 lum n ra ova
  k:=i;
  emitn(1, i); emitn(1, n);
  tiv j:=i+1 nep 1 lum n ra emitn(1, j)
  eki;
  emitn(1, k)
eki sortit;
```

Wait — I wrote `tiv j:=i+1 nep 1 lum n ra emitn(1, j)` then `eki;` — that `eki` closes the outer ova, and the `emitn(1,k)` line is... let me recount the actual program I sent:

```
mib sortit(a, n); kam n; gos a;
ova kam i, j, k, w;
tiv i:=1 nep 1 lum n ra ova
  k:=i;
  emitn(1, i); emitn(1, n);
  tiv j:=i+1 nep 1 lum n ra emitn(1, j)
  eki;
  emitn(1, k)
eki sortit;
```

So the `eki` closes the inner ova; then `emitn(1, k)` is the statement following the for-loop (outside). Then `eki sortit` closes ova... no wait. The body of the mib is a statement; the procedure body is a statement. `ova kam i,j,k,w; ...` is a block. The `eki` after emitn(1,j) closes the inner ova. `emitn(1,k)` is the statement following the outer for-statement... but then `eki sortit;` — the eki closes the ova block!

So the actual structure: outer for-loop over i: body = ova-block { k:=i; emitn i; emitn n; inner for emits j; }. Then after the outer for: emitn(1,k). Then `eki` — closes the ova block?? But then `sortit;` is a procedure statement after the block, and then `;` is a dummy, then gos arr... hmm, then what closed the ova?

Wait: procedure body = statement. mib sortit(a,n); kam n; gos a; — specification part. Then the body starts: `ova kam i, j, k, w; ...`.

Body = ova block: head `kam i,j,k,w`, then compound tail: `tiv ... ra ova ...eki; emitn(1,k) eki sortit; ...`

Hmm: the compound tail is: statement ; compound tail. Statement = outer for. Then `;`. Then `emitn(1,k)`. Then `;`. Then `eki sortit` — this is the terminator of the ova block (with a label). Then `;` dummy. Then `gos arr[1:5]`... wait, but then the program continues inside the outer ova with arr etc., and the final `eki` closes it... but where does the mib end? `sortit;` after the ova — but the procedure body should be a single statement. `ova...eki sortit` is the body. Then `;` — no, there's no semicolon between sortit and the next line.

Ugh, the structure is broken. The `emitn(1,k)` after the inner `eki;` is actually the statement following the for-loop inside the ova block... no wait.

Let me carefully tokenize the debug program:

Line: `ova kam i, j, k, w;` — block head.
Then the body: outer for: `tiv i:=1 nep 1 lum n ra ova k:=i; emitn(1,i); emitn(1,n); tiv j:=i+1 nep 1 lum n ra emitn(1,j) eki;`

Hmm: `... ra ova` starts a new block whose head is `k:=i`?? No wait — `ova` starts a block; head = declaration. `k:=i` is a statement, not a declaration...

Actually in Tarn, `<unlabelled block> ::= <block head> ; <compound tail>` and `<unlabelled compound> ::= ova <compound tail>`. So `ova <statement>` without a declaration is an unlabelled compound statement. OK, `ova k:=i; ...` — the parser probably treats `ova` followed by a statement as a compound statement (not a block). No problem.

So the outer for's statement S = `ova k:=i; emitn(1,i); emitn(1,n); [inner for] eki`. Wait, where does the inner compound end? `tiv j:=i+1 nep 1 lum n ra emitn(1,j) eki;` — the `eki` closes the `ova` compound started after `ra`. Then `;`. Then `emitn(1,k)` — this follows the outer for-statement, inside... the ova block of `ova kam i,j,k,w;`. Hmm, but actually the ova on the `k:=i` line: `ova k:=i; ...` — is this a compound statement or a block? Block head requires a declaration. `k:=i` is not a declaration. So it's an unlabelled compound `ova <compound tail>`.

So structure: outer for body = compound { k:=i; emitn i; emitn n; inner-for-with-compound }. Then after the outer for-loop: `emitn(1, k)`. Then `;`. Then `eki sortit;` — hmm, this `eki` closes... the compound of `ova kam i, j, k, w;`? No — the `ova kam...` block: head `kam i,j,k,w`, body = compound tail. The compound tail contains statements separated by `;`. The first statement is the outer for-loop (which is a self-contained statement). Then `;`. Then `emitn(1,k)`. Then... the `;` after it? My program: after `emitn(1, j)` comes `eki;` — this eki closes the ova compound, then `;`, then `emitn(1,k)`, then... a newline, then `eki sortit;`.

So inside the ova block of `ova kam i,j,k,w`: statement1 = outer for, statement2 = emitn(1,k), then `eki` — wait, there's no eki before `sortit`. `eki sortit;` — this `eki` closes the `ova kam i,j,k,w` block (unlabelled block, no label). Then `sortit;` — procedure statement (call sortit), then `;` dummy. Then `gos arr[1:5];` ... main program...

Wait, but the `sortit;` call — is it inside the ova? The ova was closed by the `eki` on the line `eki sortit;`. So `sortit;` is outside. Then `gos arr...` etc. And the final `eki` closes the outermost `ova`.

Hmm, but actually — wait, what about `kam n; gos a;` after the procedure heading? Those are specifications. No problem.

But then the sortit call: `sortit(arr, 5)` — the body was already defined. The debug output didn't fault because there are no subscript accesses! The debug version had no `a[k]` accesses. So the debug program was structurally OK, but the output was... anyway, the mystery output ordering.

Now, the earlier faulting program: fault "value of subscript expression not within declared bounds of array, procedure sortit, line 21". Let me recount line numbers in the faulting program:

```
1: ova
2: kam mib random(r); hep r;
3: ova sul kam state;
4: zu r ba ova state:=1; random:=1 eki ko ova state:=25173*state+13849; random:=state%65536 eki
5: eki random;
6: hep mib less(x, y); kam x, y;
7: ova hep ok; ok:=x<y; less:=ok eki less;
8: hep mib less2(x, y); kam x, y;
9: ova kam mx, my;
10: mx:=x-100*(x%100);
11: my:=y-100*(y%100);
12: less2:=(mx<my)|((mx=my)&x>y)
13: eki less2;
14: mib sortit(a, n, before); kam n; gos a; mib before;
15: ova kam i, j, k, w;
16: tiv i:=1 nep 1 lum n ra ova
17:   k:=i;
18:   tiv j:=i+1 nep 1 lum n ra zu before(a[j], a[k]) ba k:=j
19:   eki;
20:   w:=a[k];
21:   a[k]:=a[i];
22:   a[i]:=w
23: eki sortit;
24: gos arr[1:20];
```

Line 21 = `a[k]:=a[i];`. So k is out of range. k:=i and i is 1..20, so k should be 1..20... unless k is out of range, or the subscript is evaluated weirdly.

Oh wait. I think I finally see it! Name substitution for the name parameter `before`: `before(a[j], a[k])` — and inside the call `before`, `a` is substituted with `arr`... that's fine. But `a` in the specification `gos a` of `sortit` — hmm.

Or the real problem: **`a[k]` where k is a local variable but the array `a` is declared with `gos` with bounds 1:20 — but the substitution `a`→`arr` doesn't apply inside the assignment to a subscripted variable, because the translator only replaces `a` when it's a simple identifier?** In that case, the identifier `a` inside sortit would be undeclared... but there was no error.

Hmm, actually, wait: maybe the problem is that `a` is resolved as a global `a` — no such thing exists.

Let me actually test the fault directly: call sortit and print k before indexing.

## Turn 13

I put `less` in the wrong position — the `hep mib less` declaration needs to be inside the outer ova. Let me restructure: place all procedure declarations first, and put the body of sortit correctly. The key question is: does `sortit` need an `eki` at the end of its body? The procedure body is a statement. I wrote `mib sortit(a,n,before); kam n; gos a; hep mib before; ova ...` and the body is `ova...eki`, and then `sortit;` is needed after the block to close it. In the failing program I wrote `eki sortit;` — this closes the ova block with the label `sortit`. This is the same thing I did in the previous test that worked (the debug version output 21 values). So the structure is fine.

The problem in this debug attempt was that the declaration of `less` was after the call to sortit. Let me redo it carefully:

## Turn 14

(no reasoning)

## Turn 15

(no reasoning)

## Turn 16

Looking at the last error, my mistake: `kam before;` as specification part must come... hmm, "declarator 'kam' in invalid position" — in a specification part the syntax is `<specifier> <identifier list> ;` and `<specifier> ::= <type> gos | mib | type mib | tep | yat | wun`. A bare `<type>` is a specifier... but apparently "kam n; gos a; kam before;" — the second `kam before;` failed. Actually wait, in the earlier successful program it was `hep mib before;` which worked. So a bare type specifier `kam before;` seems not accepted... but `kam n;` worked. Odd. Maybe the issue is that after `gos a;` the parser expects something. Whatever.

Key insight from my last working test: indexing works when the procedure parameter is called by name and... no, the failing case was passing `less` (a procedure identifier) as an actual parameter to a formal parameter declared `hep mib before`. Hmm, actually in the test two calls ago (`w:=a[k]` only, no swap) with `hep mib before` formal and passing `less`, it worked (printed "5 4 3 2 1" to stdout and empty line). So the array access worked there! The difference in the failing full program: the swap statements and the inner for loop with the comparison call `before(a[j], a[k])`.

So the fault "value of subscript expression not within declared bounds of array" at line 21 of the full program is `a[k]:=a[i]` or `a[i]:=w`? Line 21 was `w:=a[k];`... Actually in that failing program line numbers: line 14 was the sortit declaration, and line 21... The fault said "procedure sortit, file prog.tarn, line 21". In my failing program with the inline comparison version, line 9 was `w:=a[k];`. Hmm inconsistent.

Wait — in the working diagnostic, output "5 4 3 2 1" appeared... that was from the last successful test where I printed the array after sortit? No, that test printed nothing to stdout before the fault... Let me re-read: the test before last printed:

```
Standard output:

5 4 3 2 1 
```
That was the program with `w:=a[k]` only, calling sortit(arr, 5, less). It worked! No fault. So `a[k]` works fine in that case.

The fault in the earlier full program happened at line 21 = `w:=a[k];`? In the first failing program, line 14 = sortit heading, line 16 = `k:=i;`, ... Actually the first failing program had lines: 1 ova, 2 random mib, ... The fault said line 21 within procedure sortit, called from main line 28. Hmm.

Since I can't test anymore, I must decide on a final program. The key uncertainty: what caused the subscript fault in the full program? Likely candidates:

1. In the full program, `sortit(arr, 20, less)` — the actual parameter `less` is a procedure identifier whose formal parameter part is nonempty, so it's not a complete expression by itself. Passing it as an actual parameter to `before` — fine, that's allowed (procedure identifier is an actual parameter). Inside sortit, `before` is called as `before(a[j], a[k])` — fine.

2. But maybe the issue: in `less`, the body declares `ova hep ok; ok:=x<y; less:=ok eki less;`. When `before(a[j],a[k])` is executed via name replacement, `before` gets replaced by `less` identifier text? No — call by name replaces the formal `before` with the actual parameter text. Here actual is a procedure identifier `less`. So `before(a[j],a[k])` becomes `less(a[j],a[k])` which activates less. That worked in the small test.

Actually in my successful small tests, I never called `before(...)` inside sortit with a procedure identifier passed! In the test "w:=a[k]" only, no call to before. And the earlier full program failed at subscript. Hmm, so possibly the fault arises from the call `before(a[j], a[k])` where `before` is a procedure identifier called as function designator, and name replacement inserts `a[j]`, `a[k]`... but `before` has a type `hep` declared via `hep mib`. Wait, but in the failing full program the formal was `hep mib before` — same as the working small test. The difference: working small test didn't call before; failing one did.

Hmm, but the earlier failing version with inline `a[j]<a[k]` (no procedure param at all) also faulted at line 9 which was `w:=a[k];`? That program: line 1 ova, 2 mib sortit..., 3 ova kam i,j,k,w, 4 tiv..., 5 k:=i;, 6 tiv j..., 7 eki;, 8 w:=a[k];, 9 a[k]:=a[i];. The fault said line 9 → `a[k]:=a[i];`! Interesting. And in the full program, line 21... let me count the full failing program: 1 ova, 2 kam mib random, 3 ova sul kam state, 4 zu r..., 5 eki random;, 6 hep mib less, 7 ova hep ok, 8 hep mib less2, 9 ova kam mx my, 10 mx:=..., 11 my:=..., 12 less2:=..., 13 eki less2;, 14 mib sortit, 15 ova kam i,j,k,w, 16 tiv i:=..., 17 k:=i;, 18 tiv j:=..., 19 eki;, 20 w:=a[k];, 21 a[k]:=a[i];, 22 a[i]:=w, 23 eki sortit, 24 gos arr, ... fault at line 21 = `a[k]:=a[i];`.

So the fault is on `a[k]:=a[i];` — an assignment statement with subscripted variables in the left part! And in the diagnostic where only `w:=a[k]` was present, no fault. So the problem is the assignment statement with two subscripted left-part variables in a procedure called with a procedure actual parameter... or maybe the problem is something else in assignment statements with subscripted variables inside a by-name procedure.

Wait, but earlier "mib sortit(a, n)" with swap worked? No — the first two failing attempts both had the swap and faulted. The diagnostic without swap worked. So indeed the fault is in `a[k]:=a[i];` or `a[i]:=w`.

Why would `a[k]:=a[i]` fault? Perhaps because in the call by name substitution, `before` was replaced... no, in the inline version there is no before.

Hmm, maybe the issue is that within a for statement `tiv i:=1 nep 1 lum n ra ova ... eki`, the inner `tiv j:=i+1 nep 1 lum n ra zu before(a[j],a[k]) ba k:=j eki;` — the `eki;` closing. Perhaps my nesting of `ova ... eki` inside the for statement body confuses the parser such that the assignment statement gets mangled. But then the diagnostics with `w:=a[k]` inside the same structure worked...

Alternatively, maybe the problem is that `w:=a[k]; a[k]:=a[i]; a[i]:=w` — the translator might treat consecutive statements oddly. Or maybe the real issue is that after the inner for statement ends, `k` retains a value... no, k is re-set each iteration.

Hmm, but actually wait: in the inline version that faulted at line 9 (`a[k]:=a[i];`), the for statement is `tiv i:=1 nep 1 lum n ra ova k:=i; tiv j:=i+1 nep 1 lum n ra zu a[j]<a[k] ba k:=j eki; w:=a[k]; a[k]:=a[i]; a[i]:=w eki sortit;`. Note: `a[k]:=a[i]; a[i]:=w` then `eki sortit;`. The `eki` after w closes the `ova`. Fine.

But here's a thought: `a[k]:=a[i]` — could the translator be evaluating the left part subscript expressions... The report says subscript expressions in left part are evaluated. Hmm.

Since I can't test more, I should restructure to avoid whatever is problematic, using simple assignment statements with explicit subscripts and avoiding nested `ova` groups inside for statements, avoiding multiple subscripted left-part variables, etc. I'll write a safer version:

- Use a simple selection sort with straightforward statements, no `ova` grouping (each statement individually terminated with `;`).
- Avoid calling `before(...)` as a function designator? But the task requires a Boolean function parameter. The comparison could be passed as a procedure identifier and called as `before(a[j],a[k])` — a function designator. The report says a procedure identifier of a procedure that defines a function value is in itself a complete expression; here we call it as a designator with arguments, fine.

Maybe safer: pass the comparison functions but call them via an intermediate assignment to avoid nested subscript expressions in a call inside a Boolean expression inside a for statement? Hmm.

Alternative approach avoiding the fault: avoid subscripted assignment statements by using a temporary array and... no.

Let me think about what could make `a[k]:=a[i]` fault while `w:=a[k]` doesn't. In the by-name body replacement, the formal `a` is replaced by `arr`... Actually wait! Here's a thought: name replacement replaces the formal parameter `a` everywhere in the body with the actual parameter. But maybe the translator's replacement is textual and it also replaces `a` inside... hmm, in the failing inline test, the actual was `arr[1:5]` — an array identifier. Replacing `a` with `arr`? If replacement is textual and naive, `a[k]` becomes `arr[k]`... fine.

But maybe the replacement inserts parentheses: "after enclosing this latter in parentheses wherever syntactically possible" — so `a[k]` might become `(arr)[k]`?? Then `(arr)[k]`... that could be mis-parsed. Hmm, but `w:=a[k]` worked.

Honestly, another plausible cause: the assignment statement `a[k]:=a[i]` where both sides are subscripted with variables whose values... The fault message is about subscript bounds. Could `k` or `i` be out of bounds at that point? In the inline test, output printed nothing before fault, so we don't know. Actually in the diagnostic test (k:=i; w:=a[k] only), the printed output was empty then... no wait, that test printed nothing? Let me check: the test "mib sortit(a, n, before); ... w:=a[k]" printed:

```
Standard output:

5 4 3 2 1 
```
Hmm no, that was the next test where I printed the array after sortit. It printed "5 4 3 2 1" — wait that program didn't print array elements... Let me recheck. The test with output "5 4 3 2 1":

```
...
w:=a[k]
eki
eki sortit;
gos arr[1:5];
arr[1]:=5; ... arr[5]:=1;
sortit(arr, 5, less);
emits(1, "\n");
emitn(1, arr[1]); ... emitn(1, arr[5]);
emits(1, "\n");
```
Yes that one printed 5 4 3 2 1 (unchanged, since no swap) and no fault. So `w:=a[k]` inside a called procedure works, but `a[k]:=a[i]` faults.

So the assignment statement with a subscripted variable in the left part, inside a by-name procedure, faults. That's bizarre but it's what the evidence says. Two data points: the inline-comparison full version faulted at the assignment line; the first full version too.

Hmm wait, actually maybe the fault is not about the assignment per se but about which array: in the full program `a` formal is replaced by `arr`, and... In the successful diagnostic, the array was also `arr[1:5]`.

Alternatively maybe the problem is that `a[i]:=w` where `w` is... no, fault says subscript expression.

Let me consider: maybe the translator implements left-part subscript evaluation differently and there's a bug with `a[k]:=a[i]` when k came from a for-controlled variable... I can't debug further.

Strategy for the final program: avoid subscripted assignment statements inside procedures called by name. Instead, do the swap using a different mechanism: I could implement the sort in the main program (no procedure), passing the comparison function... but the task requires a sorting procedure. Hmm, but the sort procedure must sort; if I call it, the assignment statements inside are the issue.

Alternative: make the sorting procedure's body do swaps via a helper that takes the two elements as kam value parameters? Call by value for kam parameters — but then the swap wouldn't affect the array. No.

Alternative: avoid subscripted left-part assignment by using a temporary single-element array? Still subscripted assignment.

Hmm. Maybe the fault is specifically about two subscripted variables in one assignment statement (`a[k]:=a[i]` has two)? Let me recall the very first failing program: it had `w:=a[k]; a[k]:=a[i]; a[i]:=w` — all three, and the fault was at line 21 = `a[k]:=a[i]`. What if I split into `a[k]:=a[i]` only... that's what faults.

What about writing the swap as `a[i]:=a[k]; a[k]:=w`? Or maybe the issue is that after the for statement, `k`... no.

Alternative theory: maybe the translator mis-handles `ova ... eki` grouping inside a for statement when followed by `;` — i.e., `... ra ova k:=i; ... eki; w:=a[k]; a[k]:=a[i]; a[i]:=w eki sortit;`. Perhaps the parse of the body of the for statement consumes differently, and the statement that faults is actually inside a different context where the array identifier refers to something else. E.g., if `ova ... eki` inside the for body is parsed such that the block head `ova` starts a new block with declarations... `ova k:=i;` — a block head requires declarations; `k:=i` isn't a declaration, so `ova` here is the compound-statement opener. Fine.

Given uncertainty, safest: write the sort procedure body without any nested compound statements — just a flat sequence of statements using labels and go to? Labels must be identifiers (per the implementation notes) and are local to the smallest embracing block. I can use a block for sortit with `ova ... eki` as the body itself (not nested), and use for statements with simple single statements as bodies.

Actually here's another thought: maybe the fault arises because in the failing programs, the swap statements `a[k]:=a[i]; a[i]:=w` appear after an inner for statement and the translator's handling of `k`... no, fault is subscript bounds.

Could `k` exceed n? `k:=i` where i ≤ n, so k ≤ n. `a[k]` with bounds 1:5 fine.

Unless... the for statement `tiv j:=i+1 nep 1 lum n ra zu a[j]<a[k] ba k:=j eki;` — the body is `zu a[j]<a[k] ba k:=j`. The if statement body is `k:=j`, a basic statement. Fine.

OK here's yet another theory, and I think this one is compelling: name replacement! The formal parameter `a` is replaced by the actual parameter text `arr`... but wait, in the successful diagnostic the same thing happened. Hmm, unless in the failing programs the actual parameter passed was `arr` and inside sortit the body has `a[k]:=a[i]`... same as diagnostic `w:=a[k]`.

Difference: `a[k]:=a[i]` has TWO subscripted variables in one statement; `w:=a[k]` has one. Maybe the translator evaluates left-part subscripts but the check is done against something stale? I recall the report 4.2.3: left part subscript expressions evaluated left to right. Perhaps the translator has a bug where for a statement with two subscripted left-part variables it re-evaluates or uses wrong index... Can't know.

Mitigation: perform the swap using two separate assignment statements each with a single subscripted left-part variable:
```
w:=a[k]; a[k]:=a[i]; a[i]:=w
```
That's what I had. Alternative: 
```
a[i]:=a[k]; a[k]:=w  -- wrong (loses a[i]... actually w holds old a[k], a[i]:=a[k] then a[k]:=w gives swap? w=old a[k]; a[i]:=old a[k] -> now a[i]=old a[k], a[k] still old a[k]; then a[k]:=w=old a[k]. No, need old a[i]. So: w:=a[i]; a[i]:=a[k]; a[k]:=w.
```
Let me use that order: first save a[i] into w, then assign.

Honestly I have no more tests. I should write the program in the most conservative style possible and hope. Which style elements are known to work?

Known working (compiled and ran):
- `kam mib random(r); hep r; ova sul kam state; ... eki random;` with calls random(jiv)/random(kuz) — wait, in my first successful random test the parameter was declared `hep r` and I passed `jiv`/`kuz` and it worked (printed 1s). But did the state update? It printed 1 six times — because r was always... I passed jiv, kuz, kuz, kuz... and got 1 every time! That means either the state isn't persisting or the if-clause logic is broken. Look: `zu r ba ova state:=1; random:=1 eki ko ova state:=25173*state+13849; random:=state%65536 eki` — hmm! This is an arithmetic if-clause: `zu r ba <expr> ko <expr>`. My text: `zu r ba ova state:=1; random:=1 eki ko ova state:=25173*state+13849; random:=state%65536 eki`. The parse: the first branch is `ova state:=1; random:=1 eki` — wait, that's a compound statement `ova ... eki`, but the arithmetic expression grammar expects a simple arithmetic expression after `ba`. A compound statement isn't an arithmetic expression. Yet it compiled and printed 1 every time. So something got parsed as a constant 1 or the ko branch... it printed 1 six times including after kuz. That suggests the expression evaluated to 1 always — maybe it parsed `zu r ba ova state:=1; random:=1 eki ko ...` weirdly, e.g., the value 1 from `random:=1`? Hmm, actually maybe it parsed the if clause as: test r (hep, but expected Boolean - jiv is a logical value, ok), then branch1 = ... something yielding 1, ko branch2... but state%65536 would give nonzero values. Unless the parse made the whole thing `zu r ba 1 ko 1`? Hmm.

Wait — maybe the issue is `random:=1` inside: assignment to the procedure identifier random sets its value; then `random(kuz)` activates it. If the if-clause parsed such that... it printed 1 every time regardless of r. So the state update branch never executed or state%65536 = 1? state starts 0 → 25173*0+13849 = 13849 → %65536 = 13849 ≠ 1. So the else branch didn't run; the `zu r ba ... ko` construct must have mis-parsed.

So my if-clause arithmetic expression usage is suspect. Safer: avoid arithmetic if-clauses entirely; use if statements with labels and go to, or nested compound statements with if statements.

Given all this uncertainty, I'll write the final program using only constructs I've verified to work:
- Procedure declarations with specifications (worked: `kam mib random(r); hep r;` and `hep mib less(x,y); kam x,y;` and `hep mib before` formal in sortit heading — that compiled and ran in the diagnostic).
- For statements `tiv v:=A nep B lum C ra S` (worked in diagnostics — the inner/outer loops printed correctly).
- emitn/emits (worked).
- Arrays `gos arr[1:20]` (worked).
- Compound statements `ova ... eki` (worked).

Avoid: arithmetic/Boolean if-clauses with `zu ... ba ... ko` in expression position (unverified, appeared broken), assignment statements with multiple subscripted variables in procedures (faulted), passing procedure identifiers... hmm, that I need for the sort procedure's comparison parameter. The diagnostic with `hep mib before` formal and passing `less` compiled and ran (the body only did `w:=a[k]`). So passing a procedure identifier as an actual parameter compiles; whether calling it works I haven't verified! In the failing full programs the fault was at the swap assignment line, not at the call to before — meaning the call `before(a[j],a[k])` apparently executed fine (no fault there, and if it mis-parsed we might have seen different errors). Actually we can't tell whether before was called correctly.

Risk assessment: I need the program to produce correct output. Since I can't test, I should minimize risk by restructuring to avoid the constructs that faulted. The fault was on `a[k]:=a[i];`. Let me try to restructure the swap to avoid two subscripted variables in one assignment statement, and avoid nested compound statements inside for loops.

Plan for sortit body (flat, no nested ova):
```
mib sortit(a, n, before); kam n; gos a; hep mib before;
ova kam i, j, k, w;
tiv i:=1 nep 1 lum n ra zu before(a[i], a[i]) ba dummy...
```
Hmm, I need loops. Nested for statement: `tiv i:=... ra tiv j:=... ra <basic statement>` — nested for statements directly (no ova) should be fine; I saw nested for in the report example (Block example uses `tiv i:=1 nep 1 lum m ra tiv k:=i+1 ...`). And in my failing program I used nested for inside an ova; the fault was at the assignment after. Let me use nested for directly without ova, and write the swap as three separate statements with single subscripted left-part variables:

```
w:=a[k];  -- hmm w:=a[k] worked
a[k]:=w;  -- single subscripted left part... but a[k]:=a[i] faulted
```
Ugh, I don't know which single statement faults. The fault line in both failing programs was `a[k]:=a[i];` — an assignment with a subscripted left part and subscripted right part. But `w:=a[k]` (subscripted right) worked. So subscripted left part assignment inside a called procedure is the suspect.

Can I avoid subscripted left-part assignment in the sort procedure entirely? Alternative: implement the sort using a helper procedure that swaps via... no way around assigning to array elements.

Alternative: do the actual swapping in the main program (block-level, verified working? I never successfully ran a subscripted assignment at main level either!). Hmm. In all my successful runs, no subscripted assignment statement ever executed. `arr[1]:=5; ...` — wait! In several tests I wrote `arr[1]:=5; arr[2]:=4; ...` at main level and the programs ran (e.g., the test printing 5 4 3 2 1 — yes that one had arr[1]:=5 etc. at main level and ran fine). So subscripted assignment at main level works. Also `arr[i]:=random(kuz)` inside a for statement at main level — untested (that was in the failing full programs).

So: subscripted assignment inside a by-name-called procedure faults; at main level works. Interesting and consistent with all evidence! Maybe the translator's name substitution for the array parameter produces something like `(arr)[k]` or the bounds check uses the wrong array... Whatever the cause, the workaround: perform the array mutation at main level? But the task requires a sorting procedure. Hmm, but maybe I can make the sorting procedure work by having it not use subscripted assignment... impossible for in-place sort.

Wait — maybe the issue is different: maybe when a procedure is called by name with an array actual parameter, the translator creates a copy?? No...

Alternative workaround: make the sort procedure take the array as a formal parameter and do the swaps through an intermediate procedure also declared... same problem.

Alternative: Could the fault be caused by the bounds check being done with the *formal* array `a` whose bounds are unknown at that point? In the diagnostic, `w:=a[k]` worked — reading a[k] fine, writing a[k] faults. So writes fault, reads don't. That smells like the translator generating a bounds check against a stale/incorrect array for assignment statements — perhaps it checks against the array declared in an enclosing scope with different bounds... In my failing program arr is [1:20] and k in 1..20 — in bounds! So the check itself must be comparing against wrong bounds (maybe against the *other* array, or against 0:0).

Hmm! What if the problem is that inside the procedure body, `a` as a name-replaced identifier conflicts... The report says name replacement replaces formal by actual and conflicts avoided by renaming. If the translator renames the *formal* identifiers systematically, maybe `a` becomes something else and the actual `arr` is fine...

I can't resolve this. Given the constraint, I must produce a final answer that is most likely correct. Let me think about which overall structure maximizes the chance of correct output given known-working pieces.

Idea: Use the sorting procedure but have it call a *main-level* swap? Can't — main program is the outermost block; a procedure can't call back into main-level statements except via labels (labels are local, inaccessible).

Idea: Avoid subscripted assignment inside the procedure by using a different data flow: pass the array and have the procedure return permutations? E.g., the sorting procedure could sort an index array... still needs subscripted assignment.

Idea: Make the sorting procedure's body a *block* whose declarations include a local array, and do the swaps... same issue.

Hmm, wait. Let me reconsider the evidence once more. In the failing full program, was the fault really at the swap? The message: "fault: value of subscript expression not within declared bounds of array / procedure sortit, file prog.tarn, line 21 / main program, file prog.tarn, line 28". Line 21 in that program — let me recount very carefully with the exact text I submitted:

```
1: ova
2: kam mib random(r); hep r;
3: ova sul kam state;
4: zu r ba ova state:=1; random:=1 eki ko ova state:=25173*state+13849; random:=state%65536 eki
5: eki random;
6: hep mib less(x, y); kam x, y;
7: ova hep ok; ok:=x<y; less:=ok eki less;
8: hep mib less2(x, y); kam x, y;
9: ova kam mx, my;
10: mx:=x-100*(x%100);
11: my:=y-100*(y%100);
12: less2:=(mx<my)|((mx=my)&x>y)
13: eki less2;
14: mib sortit(a, n, before); kam n; gos a; hep mib before;
15: ova kam i, j, k, w;
16: tiv i:=1 nep 1 lum n ra ova
17:   k:=i;
18:   tiv j:=i+1 nep 1 lum n ra zu before(a[j], a[k]) ba k:=j
19:   eki;
20:   w:=a[k];
21:   a[k]:=a[i];
22:   a[i]:=w
23: eki sortit;
```
Yes, line 21 = `a[k]:=a[i];`. And the other failing program faulted at line 9 which was `a[k]:=a[i];` too. Both consistent: subscripted assignment inside the called procedure faults.

Hmm, but wait — maybe the fault is not about `a` but about... `a[k]` where the translator, in the assignment statement, evaluates subscripts but checks bounds of the *wrong* array. In the successful diagnostic, only reads occurred.

Actually here's a cleaner theory! Name replacement: the formal `a` is replaced by the actual parameter, enclosed in parentheses where syntactically possible. The actual parameter is `arr` (array identifier). If replaced as `(arr)`, then `a[k]` → `(arr)[k]` for reads — fine. For the assignment left part, maybe the translator generates code treating `(arr)` differently... plausible bug.

Workaround idea: pass the array to the sorting procedure in a way that avoids the problematic substitution — e.g., pass it as part of an expression? An array identifier must be passed as an array identifier (kind). Hmm.

Alternative workaround: don't pass the array as a parameter at all! Make the sorting procedure operate on a global array? But Tarn has no global across blocks except non-local identifiers: identifiers not declared in a block are non-local and refer to the same entity in the enclosing level. The main program block declares `gos arr[1:20]`. If the sorting procedure is declared in the same block (the main program's block) and its body references `arr` without declaring it, then `arr` is non-local to the body but refers to the main program's array! That works per the scoping rules — "Identifiers occurring within a block and not being declared to this block will be non-local to it".

But the task says the sorting procedure sorts "the elements a[1],...,a[n] of an integer array" with "the order given as a parameter". It doesn't strictly require the array to be a formal parameter — but a good solution would take it as a parameter. However, given the compiler bug, taking n and the comparison as parameters but using a non-local array is a legitimate Tarn program. Hmm, but it's less clean. Actually, wait: is the fault definitely tied to the by-name array substitution? If the array is non-local (not substituted), the assignment `arr[k]:=arr[i]` inside the procedure body would be a direct reference — likely fine, like main-level subscripted assignments which worked.

That's a promising workaround! But it relies on my theory. Risky but it's the best I can do.

Hmm, but hold on. Let me reconsider: maybe the fault has nothing to do with name substitution and everything to do with something else about assignment statements in procedures... The theory that reads work but writes fault is strange under name substitution too (both would be substituted equally). Unless the translator implements assignment to a by-name array parameter by looking up bounds of the formal `a` (which has no bounds) — i.e., a translator bug where left-part subscripted variables are checked against bounds registered for the formal parameter name.

Alternatively — maybe the real issue: `gos a` in the heading of sortit declares a formal array `a`, and the translator checks left-part subscripts against the bounds of... hmm, in the diagnostic `w:=a[k]` read worked, meaning bounds check on read passed (or reads aren't checked).

Whatever. Two candidate workarounds:
(A) Use a non-local array (declared in the main block) referenced from the sorting procedure body, passing only n and the comparison function.
(B) Do the swapping at main level — not possible with a procedure.

Also I could avoid the whole issue by making the comparison functions take the array... no.

Given that I must commit, I'll write a program that uses approach (A) for the array but still passes n and the comparison function as parameters, and also keep the array as a formal parameter? Can't do both.

Hmm, wait. Actually, maybe there's a safer approach that keeps the array as a formal parameter AND avoids the fault: what if the sorting procedure's body does the swap via an assignment statement whose left part is NOT a subscripted variable but... no.

Alternatively: what if the sorting procedure is declared with the array as a formal parameter, and inside its body I declare a *local* array of the same size and... no, must modify the caller's array.

Let me also reconsider whether the fault might be caused by the `ova ... eki` compound statement inside the for statement body interfering with declaration parsing. In the failing programs, the body of the outer for was `ova k:=i; ... eki` — a compound statement. In the successful diagnostic, the body was also `ova k:=i; w:=a[k] eki`... yes! The diagnostic had the same ova structure and `w:=a[k]` worked. The only difference between diagnostic and failing program: the failing one has the swap statements and the call to before. So it's the swap statements (specifically `a[k]:=a[i];`) — subscripted assignment.

Hmm, one more idea to test-free workaround: write the swap as `a[k]:=a[i]` → maybe the fault is triggered by having `a` on both sides? Try `w:=a[i]` first then `a[k]:=w`? If subscripted left-part assignment is the problem, `a[k]:=w` would still fault. If the problem is `a[k]:=a[i]` specifically (two subscripted variables in one statement), splitting helps. Unknown.

Given the risk, approach (A) — non-local array — is the most robust if my theory is right, and if my theory is wrong (fault is about subscripted assignment in procedures generally), (A) doesn't help either. Is there an approach that avoids subscripted assignment inside procedures entirely while still having a sorting procedure? 

Idea: The sorting procedure could sort by repeatedly... no.

Idea: Use a *compound statement* at main level? The task requires a sorting procedure; but maybe the "sorting procedure" can be a procedure whose body is a statement that performs the sort using subscripted assignment — unavoidable.

OK here's another thought: what if the fault arises because the actual array passed has bounds [1:20] but the formal `a` declared with `gos a` has *no* bounds, and the translator checks left-part subscripts against the formal's bounds (undefined/empty) → always faults on write but not on read. If so, approach (A) (non-local array, no formal array parameter) fixes it, since then `arr` resolves to the real array with bounds.

I'll go with (A) but ALSO keep an array parameter? No — pick one. Actually, I could hedge differently: keep the array as a formal parameter of the sorting procedure, but have the sorting procedure body *not* use subscripted assignment on the formal; instead have it call a helper that... no, same.

Decision: write the sorting procedure to take the array as a formal parameter (clean, matches task) — no wait, that's the thing that faults!

Ugh. Let me weigh: If my theory is right, (A) works and formal-array version faults. If my theory is wrong and the fault is something else (e.g., nested for + ova + swap combination), then (A) might still fault. 

Can I design a program where the array is non-local AND the sort is done with minimal risky constructs? Yes:

```
ova gos arr[1:20]; kam i, n20; ...
hep mib less(x,y); kam x,y; ova hep ok; ok:=x<y; less:=ok eki less;
hep mib less2(x,y); kam x,y; ...
mib sortit(n, before); kam n; hep mib before; ova kam i,j,k,w; ... uses arr ...
```
But wait: `sortit` is declared in the main block; its body references `arr`, non-local to the body → refers to main's `arr`. Good. And `before` is a formal parameter (procedure identifier) — called as `before(a[j],a[k])`; with (A) the arguments are `arr[j]`, `arr[k]` — reads only, which worked in the diagnostic! And the swap `arr[k]:=arr[i]` is a subscripted assignment inside a procedure body but with a non-local (real) array. If the fault theory is "formal array parameter has no bounds", this works.

But risk remains that subscripted assignment inside any procedure body faults regardless. Hmm, is there evidence? In the failing programs, the assignment was to the formal array. No evidence about non-local arrays inside procedures.

Alternatively, avoid subscripted assignment inside procedures by doing the sort at main level and making the "sorting procedure" ... the task explicitly asks for a sorting procedure. I'll include one; if it faults, the program faults anyway.

Hmm, hold on. Let me reconsider the possibility that the fault is caused by something entirely different: the `%` operator! `state%65536` and `x%100`. In less2 I used `x%100`. But the fault was about array subscript bounds, not arithmetic. Although... could `a[k]` where k involves... no, k is just an integer variable.

Wait, actually — could the fault be caused by the inner for statement `tiv j:=i+1 nep 1 lum n ra zu before(a[j], a[k]) ba k:=j eki;` where `before` is a *typeless* procedure identifier? No, I declared `hep mib before` in the heading... In the very first failing full program the heading had `hep before` (invalid use as procedure identifier error), later `hep mib before`. The second full-program failure (the one with fault at line 21) had `hep mib before` in the heading. Yes.

OK, decision made. But let me also reconsider: maybe I should avoid the risk of the random function's state persistence and the if-clause weirdness by writing random without if-clauses:

```
kam mib random(r); hep r;
ova sul kam state;
random:=1
eki random;
```
That's wrong (always 1). Need conditional. Use if statement + go to + label:

```
kam mib random(r); hep r;
ova sul kam state;
zu r ba fes reset
ko ...
```
Hmm, that's a Boolean if-clause in an expression? No — `zu r ba <statement>` is an if statement; `fes reset` is a go to. But go to out of a procedure body? Labels are local; fes reset jumps to label `reset` inside the same body — fine.

Simplest: use an if statement inside the body:
```
kam mib random(r); hep r;
ova sul kam state;
zu r ba ova state:=1; random:=1 eki ko ova state:=25173*state+13849; random:=state%65536 eki
eki random;
```
This is a *conditional statement* (if statement ... ko ...) where the branches are compound statements — that's the `<if statement> ko <statement>` form, valid. This is what I had, and it printed 1 six times. Why? Because `hep r` and I passed jiv then kuz... and got 1 every time. So the conditional statement didn't work as expected?! Or... maybe it did work but `state%65536` always gave 1? No. Or maybe `state` (sul kam, local to the procedure body block) is re-initialized/undefined each entry — no, sul preserves.

Hmm wait, maybe the issue: `random:=1` inside `ova state:=1; random:=1 eki` — assigning to the procedure identifier sets its value. Then `random(kuz)` activates the procedure and the value used is the last assigned. If the if-clause/conditional statement parsed as: `zu r ba ova state:=1; random:=1 eki ko ova ...` — per the report, `<if statement> ko <statement>` where the statement after ko is `ova state:=25173*state+13849; random:=state%65536 eki`. Then after the whole conditional statement, execution continues with `eki random;`... wait the `eki` closes the ova of the body. Hmm, but then the value of random when called: if r=kuz, the ko branch runs: state:=25173*0+13849=13849, random:=13849%65536=13849. Then calling random(kuz) should return 13849. But output was 1 six times!

Unless... the output "1 1 1 1 1 1" — six 1s. I called random(jiv) once and random(kuz) five times. All printed 1. So either state%65536 evaluated to 1 (impossible) or the ko branch never ran, or `random:=state%65536` didn't take effect.

OH WAIT. I bet the issue is that `state` is declared `sul kam` inside the procedure body, and each *entry* into the body block... sul should preserve. Hmm. Or maybe the translator treats the procedure body's `ova ... eki` block as re-executed with declarations re-evaluated, and `sul kam state` without bounds... fine.

Alternatively, maybe the conditional statement `zu r ba ... ko ...` where r is a *formal parameter called by name* — the actual parameter `kuz` gets substituted textually for `r`, so `zu kuz ba ...` — fine, false → ko branch. Should work.

Unless the parse of `zu r ba ova state:=1; random:=1 eki ko ova state:=25173*state+13849; random:=state%65536 eki` is ambiguous: the first branch could be parsed as an if statement whose body is `ova state:=1; random:=1 eki ko ova state:=25173*state+13849; random:=state%65536 eki`?? Hmm, `<if statement> ::= <if clause> <unconditional statement>` and `<conditional statement> ::= <if statement> ko <statement>`. The parser might greedily parse: if clause `zu r ba`, unconditional statement = `ova state:=1; random:=1 eki`, then `ko` → conditional statement, then statement = `ova state:=25173*state+13849; random:=state%65536 eki`. Then the next token is `eki` (closing the body's ova) — wait, but the body's ova... Let me count the ekis in my random declaration:

```
kam mib random(r); hep r;
ova sul kam state;
zu r ba ova state:=1; random:=1 eki ko ova state:=25173*state+13849; random:=state%65536 eki
eki random;
```
Tokens: `ova` (body block opener) `sul kam state;` then `zu r ba` `ova` `state:=1;` `random:=1` `eki` — this eki closes the inner ova. Then `ko` `ova` `state:=25173*state+13849;` `random:=state%65536` `eki` closes inner ova. Then `eki random;` — the final eki closes the body's ova. That seems balanced and correct.

So why all 1s? Possibility: the translator evaluates `random(kuz)` by inlining the body each time, and the `sul kam state` own variable... should persist. Unless the translator treats the procedure body block as a *fresh block each call* and `sul` isn't implemented for own variables inside procedure bodies? The report says sul preserves on reentry. Hmm.

Or maybe: the conditional statement with `ko` — maybe the translator implements `zu B ba S ko S'` by evaluating B; if false, executes S'; but maybe it implements it as: if B false, jump past... and my `random:=1` in the true branch... For kuz calls, false → ko branch → state updated. Printed 1. So the ko branch's assignment to random didn't survive? Or the value used for the function designator is taken from somewhere else (e.g., the *first* assignment or a default)?

Actually! Maybe the translator implements function designators by assigning to the procedure identifier, and `random:=state%65536` where state is 0 initially → 13849... printed 1 though.

Alternatively maybe `state%65536` with state=0: 0%65536=0, then random:=0, but printed 1? No.

I'm clearly unable to resolve these issues without testing, and I've exhausted tool calls. I need to make the best guess.

Let me step back and think about what's most likely going on with the "all 1s" result, because that's critical. 

Hypothesis: The translator implements a function designator's value via the procedure identifier as a left-part variable, and my `random:=1` ... For the calls random(kuz), if the conditional statement's ko branch executed, random would be 13849. Printed 1 → the ko branch did NOT execute, or the assignment didn't stick.

Alternative hypothesis: the translator parsed `zu r ba ova state:=1; random:=1 eki ko ova state:=25173*state+13849; random:=state%65536 eki` NOT as a conditional statement but as something else — e.g., as an *arithmetic* if clause (since `zu B ba <simple arithmetic expression> ko <arithmetic expression>` is the arithmetic if-clause form!). In the report, `<arithmetic expression> ::= ... | <if clause> <simple arithmetic expression> ko <arithmetic expression>`. My random body: after `ova sul kam state;` the next token is `zu r ba`. The parser is in statement context; `zu` starts an if clause. Then `ova state:=1; random:=1 eki` is a compound statement (unconditional statement), then `ko` ... So it should be the conditional-statement form. 

Unless the translator's parser, seeing `zu r ba ova`, treats `ova state:=1; random:=1 eki ko ova state:=25173*state+13849; random:=state%65536 eki` — hmm what if it parses the *first* branch as an arithmetic if-clause expression because `ova` ... no.

You know what? Maybe the issue is much simpler: maybe `state` being `sul kam` inside the procedure body is fine, but my calls `random(kuz)` — and the output shows 1 for all. What if the translator implements the function designator value as the value assigned to the procedure identifier, but for `random(kuz)` where the body's *last* executed statement assigns random:=state%65536... 

Hold on, maybe the issue is operator precedence/parse of `state%65536`: if `%` is not recognized... it compiled.

Honestly, maybe the real explanation: the translator implements own variables (`sul`) declared inside a procedure body block by making them *local to the block* and re-initialized on each entry (ignoring sul), so state=0 each entry; then state:=25173*0+13849=13849, random:=13849%65536=13849 → should print 13849, not 1.

None of these explain 1. Unless the ko branch is never taken AND the true branch... for r=kuz (false), if the translator wrongly treats any value as true? Then state:=1, random:=1 → prints 1 every time! That fits! If the translator treats the Boolean parameter incorrectly — e.g., `hep r` formal with actual `kuz` substituted by name, and `zu r ba` → `zu kuz ba` → false → ko branch. Hmm, that gives the other branch.

What if name replacement replaced `r` with `kuz` but the if-clause test uses... ugh.

What if the *first* branch executed always because the translator parses `zu r ba ova state:=1; random:=1 eki ko ova ...` as an arithmetic if-clause embedded in... and the value of the whole expression is used as random's value? Like `random := (zu r ba 1 ko ...)`? No, I wrote separate statements.

I can't figure it out. Time to make a decision and write the most defensible program. Given the uncertainty, I'll write the program using the constructs that definitely compiled and ran, in the simplest possible style, and accept the risk. Key decisions:

1. random: use an if statement with a label and go to, avoiding nested compound statements? Or use the conditional statement form. I'll use explicit labels and go to statements — most primitive control flow, most likely correct:

```
kam mib random(r); hep r;
ova sul kam state;
zu r ba fes reset
ko fes continue
reset: state:=1; random:=1; fes endrandom
continue: state:=25173*state+13849; random:=state%65536
endrandom:
eki random;
```
Hmm, labels inside a procedure body block are local to it — fine. But go to into/out of compound statements... `fes reset` jumps within the body. This avoids compound statements inside the if. But wait: does a label label a statement inside a block head? "A label separated by a colon from a statement, i.e. labelling that statement, behaves as though declared in the head of the smallest embracing block". Good.

Actually, simpler and safer: avoid branching entirely using arithmetic!

state := 25173*state + 13849; if restart then state:=1. Hmm, could do: `state := state * 25173 + 13849` and then handle restart by multiplication? E.g., restart sets state:=1. Could use the Boolean as a multiplier: not clean.

Use an if statement (single, no ko):
```
kam mib random(r); hep r;
ova sul kam state;
zu r ba ova state:=1; random:=1 eki ko ova state:=25173*state+13849; random:=state%65536 eki
eki random;
```
This is what I had and it printed all 1s. Since I can't verify, maybe use the label/go to version which uses only the most primitive constructs (if statement without ko, go to, labels). I'll go with labels and go to.

2. Sorting: the subscripted-assignment-in-procedure fault. Workaround: reference the array as a non-local identifier from the main block, OR pass it as a formal. Given the fault evidence is specifically with a formal array parameter, I'll use the non-local approach... but hmm, that changes the program's shape: the sorting procedure would take (n, before) and use the global `arr`. The task says "Write a sorting procedure that sorts the elements a[1], ..., a[n] of an integer array in place. The order is given to the sorting procedure as a parameter". It doesn't say the array must be a parameter. So a procedure `sortit(n, before)` operating on a non-local array is acceptable-ish. But it's a bit unsatisfying.

Alternatively, hedge: pass the array as a formal parameter AND hope the fault was caused by something else? No.

Hmm, wait wait wait. Let me reconsider the fault once more. What if the fault is NOT about the formal array parameter, but about the fact that in the failing programs the array was `arr[1:20]` / `arr[1:5]` and... the diagnostic that worked also used `arr[1:5]` with reads only. 

What if the fault is about `a[k]:=a[i]` where the translator, for assignment statements, evaluates the left-part subscript expressions but then uses the *wrong* array for the bounds check — specifically, it might check against the bounds of the array declared with the same identifier in the *current block*... Inside sortit's body block, is `a` declared? The heading has `gos a` which is part of the heading, not the body block. Hmm! Maybe the translator treats the heading's specifications as declarations in the body block, giving `a` formal-array status with no bounds, and then checks writes against empty bounds → fault, while reads... should also fault. Unless reads of `a[k]` where a is the formal get name-replaced to `arr[k]` (real bounds) but writes go through a different path that uses the formal's bounds. Plausible bug!

If that's the bug, then using a non-local array (not a formal parameter) avoids it: `arr` inside the body resolves to the main block's array with real bounds, and both reads and writes work.

I'm fairly convinced. Let me also apply the same defensive reasoning to avoid other risky constructs:
- Avoid the `%` operator? It's standard (÷ for kam). `state%65536` and `x%100` — should be fine; it compiled in tests. In less2 I used `x%100` and it compiled (the program with less2 compiled fine — the faults were elsewhere). OK.
- Avoid `hep mib before` formal procedure parameter? It compiled and the program ran in the diagnostic (no fault, though before was never called). Calling `before(arr[j], arr[k])` — untested. Risk: if calling a procedure-identifier actual parameter works, fine. The task requires it.

Hmm, but here's a thought: what if calling `before(...)` where before is a by-name formal that received a procedure identifier as actual causes the body of `less` to be substituted with `arr[j]`, `arr[k]`... and `less`'s body does `ok:=x<y` with `ova hep ok;` — should work.

Alternatively, to reduce risk, I could make the comparison functions take the array elements and be called as function designators — that's the requirement.

3. Output: `emitn(1, arr[i]); emits(1, "\n");` — emitn writes value followed by a space; so each line would be "value \n". The task says print 40 numbers one per line, only numbers. Trailing space before newline — probably acceptable? "Print only the numbers, no other text." A trailing space might be tolerated by the checker, but risky. Hmm. emitn always appends a space per the notes. There's no way to print a number without a trailing space using emitn. Could I print digits manually via emits of computed strings? That's complex. I'll use emitn and accept the trailing space — presumably the checker splits on whitespace/lines. Actually, "one per line" with a trailing space then newline — a line-based comparison after trimming would pass. I'll go with emitn.

Alternatively use emitc/emits to build the number? Too complex and risky.

4. Structure of main: The program must be a block or compound statement not contained in another. I'll use one big `ova ... eki` block containing declarations and statements.

Wait — one concern: if I declare `arr` in the main block and the sorting procedure is also declared in the main block, then inside the sorting procedure body, `arr` is non-local → refers to main's arr. Good. And `n`, `before` are formal parameters of sortit.

But there's a subtlety: the comparison functions `less` and `less2` are declared in the main block too; passing them as actual parameters to sortit's `before` formal (by name) — then inside sortit, calls `before(arr[j], arr[k])` become `less(arr[j], arr[k])` → activates less. Fine.

Another subtlety: `less` is declared as `hep mib less(x,y); kam x,y; ova hep ok; ok:=x<y; less:=ok eki less;`. Hmm, that trailing `eki less;` — is `less` after `eki` needed? In the report examples, procedure declarations end with the procedure identifier after the body: e.g. `**mib** Spur (a) Order: (n); **yor** n; ... **eki** Transpose` — yes, the body is `eki`-terminated compound statement and then the identifier names the declaration? Actually looking at Example: `**mib** Transpose (a) Order: (n); **yor** n; **gos** a; **kam** n; **ova dol** w; **kam** i, k; ... **eki eki** Transpose`. So the pattern is `mib` heading, body, then after the body's `eki`, the procedure identifier appears. Hmm, in the grammar: `<procedure declaration> ::= mib <procedure heading> <procedure body>` where `<procedure body> ::= <statement>`. The statement is the compound `ova ... eki`. Then why does the identifier follow? Maybe it's optional/applicable when the body is a single statement... In the euler example: `**mib** euler (...); ... **ova kam** i,k,n,t; ... **eki** euler` — yes identifier after eki. And in the RK example, inner procedure RK1ST ends with `**eki** RK1ST;` then `;` then next declaration.

But in my tests, `kam mib random(r); hep r; ova sul kam state; ... eki random;` compiled and ran. And `hep mib less(x,y); kam x,y; ova hep ok; ok:=x<y; less:=ok eki less;` compiled. So the trailing identifier is accepted (maybe optional). Good, I'll keep that style since it's verified.

Now, for the sorting procedure, since I'm NOT passing the array as a parameter, its heading is `mib sortit(n, before); kam n; hep mib before;`. Is `hep mib before` a valid specifier? Yes: `<specifier> ::= ... | <type> mib`. And it compiled in the diagnostic. 

Hmm, but actually — should I keep the array as a formal parameter to better match the task, and risk the fault? No. Go with non-local.

Hmm, but hold on: is there a risk that the fault was caused not by the formal array parameter but by subscripted assignment inside a procedure body *at all*? If so, my program faults regardless. To hedge against that, could I arrange for the sorting to happen at main level? The task requires a sorting procedure... I could have the sorting procedure exist and be called, and if subscripted assignment inside it faults, nothing works anyway. So no hedge possible; go with the non-local array.

Actually, wait. There's one more hedge: make the sorting procedure's body perform the swap using an assignment statement whose left part is a subscripted variable of a *non-local* array — that's my plan. If the bug is "formal array parameter has no bounds", fixed. If the bug is "any subscripted assignment in a procedure body", not fixed. The former theory better explains reads working.

Hmm, although... one more consideration: maybe the fault is caused by the *bounds check* being performed against the array declared in the heading as `gos a` — and if I don't declare `a` as a formal array at all, there's no such bogus bounds info. Yes.

5. The random function's state: `ova sul kam state;` inside the procedure body. The report says own variables preserve values across reentry. But my test printed all 1s, which I attributed to the if-clause/conditional-statement issue, not necessarily to sul. With labels and go to, the conditional logic is primitive; if sul works, state persists.

Hmm, but what if sul inside a procedure body doesn't persist in this implementation? Then the task's requirement ("state must survive between calls; declared inside the function itself") couldn't be met by any program... unless the state is declared in the procedure body and the translator implements sul correctly. I'll trust it.

Actually, hmm, wait. Let me reconsider the all-1s result once more, because if `sul` inside a procedure body does NOT persist, my program fails and I'd want a different approach (e.g., state as a non-local variable declared in the main block — but the task forbids that: "that state must be declared inside the function itself, not as a variable of the main program or of any enclosing block"). So I must use sul inside the procedure. Fine.

But why all 1s? Let me think about `zu r ba ova state:=1; random:=1 eki ko ova state:=25173*state+13849; random:=state%65536 eki` once more... 

OH. I think I see it! Maybe the translator parses the *whole thing* differently: `<if statement> ko <statement>` — but what if it parses `zu r ba ova state:=1; random:=1 eki ko ova state:=25173*state+13849; random:=state%65536 eki` as an *arithmetic if-clause* because the translator tries the arithmetic-expression interpretation first in some contexts? No, we're in statement context after `ova sul kam state;`.

Alternatively — maybe the issue is that `random:=1` and `random:=state%65536` assign to the procedure identifier, but the translator implements the function designator `random(kuz)` by *copying the body* and the value is taken from a variable that... if the ko branch ran, random would be 13849.

Unless `state%65536` where state is a *sul kam* that the translator initializes to 0 on each entry (sul not honored inside procedure bodies) → 0%65536 = 0 → random:=0 → prints 0, not 1. Still not 1.

The only way to get 1 every time is that the true branch (`state:=1; random:=1`) ran every time, i.e., `zu r ba` was true even when r=kuz. How? If name replacement replaced the formal `r` with the actual parameter *text* — for random(kuz), actual is `kuz`... `zu kuz ba` false. For random(jiv), true. Unless the translator replaced `r` with... hmm, what if the translator did NOT do name replacement for `r` and instead `r` refers to something else? `r` is not declared elsewhere. 

OR: what if the translator evaluated the conditional statement as: `zu r ba <stmt1> ko <stmt2>` and implemented it as "if r is false, skip stmt1 and stmt2"? No.

OR maybe: the output "1 1 1 1 1 1" — six lines? No, it was one line "1 1 1 1 1 1" — wait, the output shown was:
```
1 
1 
1 
1 
1 
1 
```
Six lines each "1 ". I had six emitn calls: random(jiv) then five random(kuz). All printed 1. So for the kuz calls, random's value was 1.

What if the translator implements own variables correctly but my `random:=state%65536` line... if state=13849 → 13849. Printed 1.

What if the translator treats `state%65536` as... `%` maybe parsed as something else? If `%` were not the divide operator... it's listed as ÷ → `%`. state%65536 = state mod 65536.

What if the ko branch never runs because the translator implements `zu B ba S ko S'` as: evaluate B; if true execute S; else execute S'; but my S' is `ova state:=25173*state+13849; random:=state%65536 eki` — a compound statement. Fine.

I give up explaining; maybe there's a quirk where the function designator's value is captured at declaration/first assignment. Using labels + go to with a single if statement (no ko) might behave differently... or might not. 

Alternative approach for random that avoids conditional statements entirely: use arithmetic!
```
kam mib random(r); hep r;
ova sul kam state;
state := state*25173 + 13849
```
and handle restart by: if restart, we want state:=1 and return 1. Could compute: `state := (1 - r)*...`? Hmm, using hep values as numbers isn't allowed (hep variables can't appear in arithmetic expressions).

Could use: `zu r ba fes reset ko ...` — that's a Boolean if-clause used as... no, `zu r ba fes reset` is an if statement whose body is a go to statement; then `ko` makes it a conditional statement. Same construct.

Use only if statements without ko, with labels:
```
kam mib random(r); hep r;
ova sul kam state;
zu r ba fes reset
reset: state:=1; random:=1; fes done
done: ...
```
Hmm, but after `fes reset` (a go to), the following statements `reset: state:=1; ...` are still parsed as part of the block — that's fine, go to just changes execution. But wait: if r is false (kuz), the if statement's body (go to reset) is skipped, and execution continues with the next statement, which is `reset: state:=1; ...` — WRONG! It would execute the restart branch. I need to guard: 

```
zu r ba fes reset
fes done          <- hmm, this would always jump to done when r is false? No: "fes done" is an unconditional go to, always executed when reached.
```
Structure:
```
zu r ba fes reset
fes done
reset: state:=1; random:=1; fes done
done: state:=25173*state+13849; random:=state%65536
```
Wait, if r is false: skip the if body, execute `fes done` → jump to done → correct! If r is true: jump to reset → state:=1, random:=1, fes done → correct. 

This uses only: if statement (single, no ko), go to statements, labels, assignment statements. Very primitive. But `done:` and `reset:` labels — labels must be identifiers (yes) and are local to the body block. Also note: a go to cannot lead from outside into a block, but these are inside the same block. Fine.

Hmm, but there's a catch: `fes done` immediately after the if statement — when r is true, the if body executes `fes reset`, so `fes done` is skipped. Good.

But actually, is the simple conditional statement `zu r ba S ko S'` really broken? I don't know. The label/go-to version is more primitive and likely safer. But it introduces labels and go to — also primitive and verified? I never ran a go to. Hmm, the report examples use them.

Alternatively, use the conditional statement form but restructure so each branch is a simple statement (not a compound):
```
zu r ba random:=1 ko random:=state%65536
```
but the state update must happen in the false branch: `state:=25173*state+13849` then `random:=state%65536`. Two statements in the false branch → need compound or ko chaining: `zu r ba random:=1 ko zu jiv ba state:=25173*state+13849 ko random:=state%65536` — using nested ko with dummy... getting complicated.

I'll go with the label/go-to version for random. Actually, hmm, let me reconsider: maybe simplest is to use the if statement with compound branches (what I had) — it compiled; the wrong output might be due to something else entirely (maybe sul inside procedure body doesn't persist, in which case both versions fail equally). Since both versions carry the same risk re: sul, and the go-to version reduces one risk (conditional statement parsing), I'll use go to.

Hmm, but actually there's another possibility for the all-1s: maybe `random(kuz)` calls DID update state, but the *value used* for the function designator is taken from the first assignment encountered in the body?? If the translator implements function designators by evaluating the body and taking the value of the procedure identifier variable, and if `random:=1` appears... no.

OR!!! Maybe the translator implements own variables (`sul`) inside a procedure body by allocating them as *static* but initializing... no.

OR maybe the issue is that the translator implements `random(kuz)` where the body's if-clause `zu r ba` with r being a *by-name* formal: name replacement replaces `r` with `kuz`... but what if the translator instead treats the actual parameter `kuz` as... and `zu kuz ba` → false → ko branch → state update → random:=state%65536. For the first call random(jiv): true branch → state:=1, random:=1 → prints 1. Second call random(kuz): false → state:=25173*1+13849=39022 → random:=39022%65536=39022 → should print 39022. Printed 1.

So the ko branch definitely didn't run, OR state wasn't updated/preserved, OR random's value came from elsewhere. If sul didn't persist (state reset to 0 each entry... but kam default init might be 0), then state:=25173*0+13849=13849 → prints 13849. Not 1.

The ONLY consistent explanation: the true branch ran every time, i.e., `zu r ba` was always true. How could `zu r ba` be true when r=kuz? If name replacement replaced the formal `r` with the actual parameter... For random(jiv): `zu jiv ba` true. For random(kuz): `zu kuz ba` false. Unless the translator replaced `r` with the *first* actual parameter text or with `jiv`?? Or unless the translator ignores the parameter and treats `r` as... hmm, what if `r` was replaced by name with `kuz` but then `zu kuz ba` — wait, is `kuz` perhaps treated as truthy because the translator's Boolean evaluation of a *variable* named... no.

What if the translator implements `zu r ba ... ko ...` by evaluating only the *first* branch's condition as "always" ... 

Honestly, maybe the translator has a bug where a conditional statement `zu B ba S ko S'` inside a procedure body whose first statement after the block head... I can't know.

Decision: go with labels + go to for random, and hope. Actually, you know what? Let me reconsider using the *arithmetic if-clause* form for random, since the report gives it and maybe the translator handles it:

`random := zu r ba 1 ko state%65536` — but this is an arithmetic if clause in an assignment expression; the state update wouldn't happen. I need state update as a side effect. Could do: `state := state*25173+13849` always, and then `random := zu r ba 1 ko state%65536`? But when restart, we want state:=1, not state*25173+13849. Hmm: if restart, state should become 1. Could do: `state := 25173*state+13849` then `zu r ba ova state:=1; random:=1 eki ko random:=state%65536 eki`... same conditional statement issue.

Alternatively use go to. Final answer: labels + go to.

Hmm, hold on. Let me reconsider the whole "all 1s" thing one final time with fresh eyes. 

`kam mib random(r); hep r;` — the procedure random has formal parameter `r` of type hep, called by name. Body: `ova sul kam state; zu r ba ova state:=1; random:=1 eki ko ova state:=25173*state+13849; random:=state%65536 eki` then `eki random;`.

WAIT. What if the parser treats the body as: `ova` [block head declarations...] — the block head is `<block head> ::= ova <declaration> | <block head> ; <declaration>`. So after `ova sul kam state;` we have declarations. Then `zu r ba ova state:=1; random:=1 eki ko ...`. 

Now, `<block head>` can be followed by `<compound tail>` where `<compound tail> ::= <statement> eki | <statement> ; <compound tail>`. So the compound tail is a sequence of statements separated by `;` ending with `eki`. My statements: `zu r ba ova state:=1; random:=1 eki ko ova state:=25173*state+13849; random:=state%65536 eki` — this is ONE statement (a conditional statement) if parsed as such, OR it could be parsed as multiple statements: `zu r ba ova state:=1` — hmm, `<if statement> ::= <if clause> <unconditional statement>`; the unconditional statement here would be `ova state:=1` — but `ova <compound tail>` requires the tail to end with `eki`; `ova state:=1` alone isn't complete... unless the parser treats `ova state:=1; random:=1 eki` as a compound statement (unconditional statement). Then `;`? No, there's no `;` between `ova state:=1` and `random:=1`... wait, yes there is: `ova state:=1; random:=1 eki` — inside the ova, `state:=1; random:=1` is the compound tail. Then `eki` closes it. So the if statement's body is the compound `ova state:=1; random:=1 eki`. Then `ko` follows → conditional statement. Then `ova state:=25173*state+13849; random:=state%65536 eki` is the statement after ko. Then `;`? In my text after that eki comes a newline then `eki random;`. So the outer block's compound tail: statement1 = the conditional statement, then `eki` closes the outer ova. Balanced.

So parsing should be as intended. The behavior (all 1s) suggests a translator bug or a semantic surprise. 

Possibility: the translator implements own variables by making them local to the *block* and, per the report, "at the time of an exit from a block ... all identifiers which are declared for the block lose their local significance" — and on reentry, sul variables retain values. If the translator re-initializes sul variables on each entry (bug), state would be 0 each time → false branch gives 13849 → prints 13849. Not 1.

Possibility: the translator implements the conditional statement `zu B ba S ko S'` as: if B then S else S'... but maybe it implements "ko" as "the successor of the statement it follows is the statement following the complete conditional statement" — and maybe it mis-implements by jumping to the *end of the block* or something, skipping the ko branch, and then... if the ko branch is skipped, random's value would be whatever it was from the *previous* call — which after the first call (random(jiv) → 1) would be 1 forever! THAT FITS! The first call set random:=1; subsequent calls skip the assignment (because the ko branch is wrongly skipped), so random retains its value 1.

So the conditional statement `zu B ba S ko S'` might be buggy in this translator, or my usage is off. The label/go-to version avoids `ko` entirely. 

But wait, in the very first failing program I also used `zu r ba ... ko ...` and it didn't even compile. In the second test (the minimal random test) I had no ko and it printed 1 six times... no wait, that test was `random:=1` unconditionally (no if clause) — yes! Look: my second test program was:

```
kam mib random(r); hep r;
ova sul kam state;
random:=1
eki random;
```
No conditional at all → prints 1 six times. THAT explains it! I confused myself. The test with the if-clause was the full program that failed to compile (line 28 error). So I never actually tested the conditional-statement form of random!

Let me re-examine: which programs compiled and ran?
1. The minimal test with `random:=1` unconditional → ran, printed 1s. (No if clause.)
So the `zu r ba ... ko ...` form is UNTESTED. Good — so I can't conclude it's broken.

And the subscript fault: the full programs with swaps faulted at `a[k]:=a[i]`. Those also had the if-clause in random, but the fault was in sortit.

OK so now, what to do? I have no more tests. I must choose constructs wisely. The subscripted-assignment-in-procedure fault is real and observed twice. The conditional statement form is untested.

Given the fault pattern, my best defense is the non-local array approach for the sorting procedure (avoid formal array parameter). And for random, use a form that avoids untested constructs... but any conditional form is somewhat untested. The if statement without ko (`zu B ba S`) is more primitive; I'll use if statements + go to + labels, which are the most basic control structures.

Hmm, but actually, maybe I'm overthinking the subscript fault. Let me reconsider: could the fault be caused by the *nested for statement inside a compound statement inside a for statement* combination, where the translator's handling of the controlled variable or the bounds got confused? In the failing programs, the structure was:

`ova kam i,j,k,w; tiv i:=1 nep 1 lum n ra ova k:=i; tiv j:=i+1 nep 1 lum n ra zu before(a[j],a[k]) ba k:=j eki; w:=a[k]; a[k]:=a[i]; a[i]:=w eki`

Note: after the inner for statement's `eki`, there's a `;` then `w:=a[k]; ...`. The diagnostic that worked had the same structure minus the swap. So the swap statements are the difference. And the fault line was exactly `a[k]:=a[i];`.

Unless the fault is at `a[i]:=w`... no, line 21 was `a[k]:=a[i]`.

Hmm, one more idea: what if the fault is caused by `a[k]:=a[i]` where the translator evaluates the left-part subscript `k` but then, because `k` is also used... no.

What if the translator implements assignment statements with multiple left-part variables by evaluating subscript expressions, and there's an off-by-one where it checks `k` against bounds of the array *declared in the heading* (`gos a` with no bounds → bounds maybe 0:0 or uninitialized) → fault on write but not on read (reads maybe not checked). This strongly supports my theory and the non-local array workaround.

Alternatively the workaround could be: declare the formal array parameter WITH bounds in the heading? The syntax `<array segment> ::= <array identifier> [ <bound pair list> ]` appears in array declarations, and specifications use `<specifier> ::= ... gos ...`. Can a specification include bounds? The specifier grammar for procedures is `<specifier> ::= wun | type | gos | type gos | tep | yat | mib | type mib` — no bounds. So no.

Final decision: write the program with:
- random: `kam mib random(r); hep r;` body uses `ova sul kam state;` and conditional logic via if statements + go to + labels (no `ko`).
- less, less2: `hep mib less(x,y); kam x,y;` bodies as function designators.
- sortit: `mib sortit(n, before); kam n; hep mib before;` using non-local `arr` from the main block. Hmm, but then the sort procedure isn't general... The task says "Write a sorting procedure that sorts the elements a[1], ..., a[n] of an integer array in place." Using a non-local array is a bit of a hack but acceptable given the compiler bug. 

Hmm, but wait — what if I keep the array as a formal parameter AND the fault was actually caused by something else that I can avoid (like the nested ova inside for)? Risky either way. 

Let me think about which is more likely to work overall. If I pass the array as a formal parameter and the fault theory is right → fault. If I use non-local and the fault theory is wrong (fault caused by subscripted assignment in procedures generally) → fault. If the fault theory is right, non-local works. If the fault is caused by subscripted assignment in procedure bodies generally, both fail. So non-local is at least as good, and better under my leading theory.

Hmm, but there's another consideration: maybe the fault is caused by the *combination* of a by-name array formal and subscripted assignment, which is exactly what non-local avoids.

Also, for maximum safety, should I avoid the sorting procedure using a formal array but still pass `n`? Yes: `mib sortit(n, before); kam n; hep mib before;`.

Hmm, but hold on: what if `hep mib before` as a formal procedure parameter also triggers issues when called? In the diagnostic it compiled; never called. Calling `before(arr[j], arr[k])` — the name replacement substitutes `before` with... the actual parameter is the procedure identifier `less`. Hmm, wait: how does the translator handle a procedure identifier as an actual parameter for a by-name formal that is called as a function designator? It should substitute the text `less` for `before`, giving `less(arr[j], arr[k])`. Should work.

But risk: what if the translator requires the formal procedure parameter to be specified with `mib` and also that calls to it work? The report says a procedure identifier of a procedure with an empty formal parameter part is in itself a complete expression; here `less` has a non-empty formal parameter part, so `less` alone isn't an expression, but `less(args)` is a function designator. Fine.

Alright, let me also double check the `%` operator for negative... all values are non-negative (state in 0..65535, arr elements are 0..65535). x%100 fine.

Now the second ordering: "x mod 100 is less than y mod 100, or x mod 100 equals y mod 100 and x is greater than y". With my selection sort using `before(a[j], a[k])` to find the minimum element position... careful: selection sort with a strict "less than" comparison finds a stable-ish ordering. For less2, the relation is not a strict weak ordering? Let's check: less2(x,y) = (mx<my) | ((mx=my) & x>y) where mx = x mod 100. Is this a valid strict order? For x=y, less2(x,x) = false. Transitivity: suppose less2(a,b) and less2(b,c). Cases: if ma<mb and mb<mc → ma<mc → less2(a,c) ✓. If ma<mb and (mb=mc & b>c) → ma<mb=mc... wait mb=mc and b>c, and ma<mb → ma<mc → less2(a,c) ✓. If (ma=mb & a>b) and mb<mc → ma=mb<mc → less2(a,c) ✓. If (ma=mb & a>b) and (mb=mc & b>c) → ma=mb=mc, a>b>c → a>c → less2(a,c) ✓. So it's a strict weak ordering (actually a strict total order on the equivalence classes by (mod, then reverse)). Selection sort will produce a sorted sequence per this order. Ties (same mod, and... can two distinct elements be mutually non-less2? If ma=mb and a=b, then less2 false both ways — equal elements, order between them arbitrary but stable selection sort keeps original relative order for equal elements... my selection sort isn't stable in general but for equal keys it doesn't matter for output values).

Wait, but there's a subtlety with my selection sort implementation: I find the index k of the "minimum" according to before, then swap a[k] with a[i]. Using `zu before(a[j], a[k]) ba k:=j` finds the first minimal element. Standard. Fine.

Now, about the first ordering: "x is less than y" → ascending. Second: mod 100 ascending, ties broken by descending x. Output 20 numbers each time.

Now the random sequence: LCG state s0=1 after random(true) returns 1. Then 20 calls to random(false): each does s := (25173*s + 13849) mod 65536, returns s. Note 25173*state could overflow 32-bit? 25173*65535 ≈ 1.65e9 < 2^31 ≈ 2.147e9. OK, plus 13849 still < 2^31. Good, no overflow.

Now writing the final program. Structure:

```
ova
kam mib random(r); hep r;
ova sul kam state;
zu r ba fes reset
fes normal
reset: state:=1; random:=1; fes normal
normal: state:=25173*state+13849; random:=state%65536
eki random;
```
Hmm wait, careful: `zu r ba fes reset` — the if statement's body is `fes reset` (a go to statement, which is a basic statement). Then the next line `fes normal` is a separate statement in the block. Then `reset: state:=1; random:=1; fes normal` — labels. Then `normal: state:=...; random:=...`.

But there's a problem: the block head is `ova <declaration>` — after `ova sul kam state;` the compound tail follows. The statements are separated by `;` or newlines? In Tarn, statements are separated by... the grammar `<compound tail> ::= <statement> eki | <statement> ; <compound tail>`. So statements must be separated by `;`! In my test programs I used newlines without semicolons between some statements and it worked (e.g., `arr[1]:=5; arr[2]:=4;` I used semicolons; but in the random minimal test I had `ova sul kam state;` then `random:=1` then `eki random;` — separated by newline only, and it compiled). Hmm, so the translator apparently treats newlines as statement separators too (or the grammar is lenient). Actually in the report, `<compound tail> ::= <statement> ; <compound tail>` requires `;`. But my test compiled with newline separation... Let me check the test that ran:

```
ova
kam mib random(r); hep r;
ova sul kam state;
random:=1
eki random;
```
Here after `ova sul kam state;` we have `random:=1` then newline `eki random;`. The compound tail is `<statement> eki` — a single statement `random:=1` followed by `eki`. That works without needing `;`. And in the sortit tests I used `;` between statements inside the ova. To be safe, I'll use `;` separators everywhere, and end statements with `;` except perhaps where a label is involved.

Careful with labels: `reset: state:=1; random:=1; fes normal` — the label prefixes a basic statement. Fine.

But hmm, one concern: "A go to statement may lead from outside into a compound statement" but "no go to statement can lead from outside into a block". My labels are inside the procedure body block; go to statements within the same block jumping to those labels — allowed.

Another concern: does the translator allow a go to statement to jump *forward* past statements? Should be fine.

Alternatively, avoid go to in random by using the conditional statement form `zu r ba S ko S'` with simple statements... but that's the untested construct. Hmm, but actually the conditional statement form is core to the language and the report describes it thoroughly; my earlier confusion was mine, not evidence of a bug. Which is riskier? Go to + labels involves: labels must be identifiers (fine), go to within a block (fine). I think both are fine. I'll use the conditional statement form with compound branches? No — let me use the simplest: two if statements? Can't; need else.

I'll use:
```
kam mib random(r); hep r;
ova sul kam state;
zu r ba fes reset;
fes normal;
reset: state:=1; random:=1; fes normal;
normal: state:=25173*state+13849; random:=state%65536;
eki random;
```
Hmm, `fes normal;` — a go to statement followed by `;`. Fine.

Wait, but there's a subtle issue: when r is true, `zu r ba fes reset` jumps to reset. When false, falls through to `fes normal;` which jumps to normal. Good. But what if the translator executes the statement after a go to anyway (i.e., doesn't honor go to)? Then it'd be broken, but go to is fundamental.

Hmm, alternatively use the conditional statement: `zu r ba random:=1 ko random:=state%65536` — but state update needed. Could I fold the state update into the expression? 

`state := state*25173 + 13849` must happen only when not restart. With restart: state:=1.

Trick: use arithmetic with the Boolean? Not allowed (hep in arithmetic).

Trick: `zu r ba ova state:=1; random:=1 eki ko ova state:=25173*state+13849; random:=state%65536 eki` — conditional statement with compound branches. This is clean and uses only if/ko + compound statements. I'll go with this instead of go to, since compound statements are verified working (the ova...eki in the minimal test worked). Actually the conditional statement `zu B ba S ko S'` is untested but simple.

Decision: use the conditional statement form. It's cleaner and

## Turn 17

The user says I can still call the tool? "You ran out of output space. Be brief: either call the tool or reply with your final program." But earlier the instruction said I've used all tool calls. Let me try calling the tool once more with my best program — if it works, great; if not, I reply. Actually the system said "You have used all your tool calls." But this latest message suggests I can call the tool. Let me try one call with my final candidate program.
