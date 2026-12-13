# Reasoning of qwen4:35b-a3b · C_tarn · T4 · sample 3

The model's thinking, as returned by Ollama, unedited.

## Round 0

We need to write a Tarn program.

Key challenges:

1. An integer function `random` with one Boolean parameter `restart`, where the state must be declared inside the function itself, not as a variable of the main program or of any enclosing block. In Tarn, a procedure body acts like a block. Identifiers declared within the procedure body are local to it. But we need state that survives between calls. Hmm — local variables of a procedure body: are they re-initialized each call? In Tarn, a declaration can be marked with `sul` (own). "A declaration may be marked with the additional declarator sul. This has the following effect: upon a reentry into the block, the values of own quantities will be unchanged from their values at the last exit, while the values of declared variables which are not marked as own are undefined."

So for a procedure body acting as a block, a non-own local declaration is undefined on each entry — so we need `sul kam state;` inside the procedure body. Actually wait, the procedure heading specifications: every formal parameter must be specified. The state must be declared inside the function body, using `sul kam state` (own integer) — declared inside the body block. Since the body of a procedure is treated as a block, declarations inside `ova ... eki` are local to the body. And with `sul`, values persist between calls. 

But hold on: the procedure body — for a procedure declaration, the body is a `<statement>`, which may be a block. So:

```
kam mib random (restart);
hep restart;
sul kam state;  -- hmm, can we declare in the procedure heading specification part? The specification part gives kinds/types of formal parameters, not local declarations.
```

Let me think about how to declare `state` inside the body. The procedure body must be a statement. We can make the body a block:

```
kam mib random(restart); hep restart;
ova sul kam state; state := 0;
...
eki random
```

But wait: own quantities — the first entry initializes? "at the time of an entry into a block ... all identifiers declared for the block assume the significance implied by the nature of the declarations given." For own quantities, on first entry, they're... undefined? Actually "upon a reentry into the block, the values of own quantities will be unchanged from their values at the last exit, while the values of declared variables which are not marked as own are undefined." Hmm, this doesn't say what happens on first entry. Probably own variables are initialized to zero (in most implementations, like ALGOL 60 own variables). Risky. But task 1 says: "If restart is true, random sets the state to 1 and returns 1. Otherwise it replaces the state by ...". So on the first call, we call random(true) which sets state := 1. So the initial value of the state doesn't matter. 

But wait — the function returns a value by assignment to the procedure identifier in a left part. So:

```
kam mib random(restart); hep restart;
ova sul kam state;
  zu restart ba ova state := 1; random := 1 eki ko ova state := (25173*state+13849)%65536; random := state eki
```

Hmm, careful with the semantics of if clause in arithmetic expressions: `zu B ba expr ko expr`. Let's use if statements instead for clarity.

Actually careful: assignments to `state` — since `state` is own, and the procedure body acts like a block. On exit via `eki`, own values persist. Good.

But is `random := 1` allowed inside the body — yes, "Assignment to a procedure identifier may only occur within the body of a procedure defining the value of a function designator".

Now, the tricky bit: name conflicts. The formal parameter `restart` is of type hep. In the specification part: `hep restart;`.

Let me write:

```
kam mib random (restart); hep restart;
ova sul kam state;
    zu restart ba ova state := 1; random := 1 eki ko ova state := (25173*state + 13849) % 65536; random := state eki
```

Hmm, but can the procedure body be an `ova ... eki` block directly? `<procedure body> ::= <statement> | <code>` and `<statement>` includes block. So `ova sul kam state; ... eki` — the block head is `ova <declaration>;` — but `sul kam state;` is a type declaration, then the next thing should be a declaration or a statement. Actually `<block head> ::= ova <declaration> | <block head> ; <declaration>`, and `<unlabelled block> ::= <block head> ; <compound tail>`. So the block is `ova D; D; ... D; S; ... S eki`. So after the last declaration, we have `;` then statements. So:

```
ova sul kam state; state := 0; ... 
```

Hmm, but wait: is `sul kam state;` recognized as a type declaration with own? `<local or own type> ::= <type> | sul <type>`. Yes.

Hmm, but there's a subtlety: could the translator treat `state := 0;` as part of the declaration list? No, `state := 0` isn't a declaration.

Actually, there's a risk: the block head parsing might be ambiguous with things. Let's just write it clearly.

Alternative approach to avoid ambiguity issues: write the body as a compound statement `ova ... eki`. That's a `<compound statement>` = `ova <compound tail>` where compound tail is `<statement> eki`. So `ova sul kam state; ... statements ... eki` where the first "statement" in the compound tail is actually... hmm, a compound statement's tail is just statements, no declarations! `<compound tail> ::= <statement> eki | <statement> ; <compound tail>`. So a compound statement cannot contain declarations directly. Only a block can. So the procedure body must be a block: `ova D; D; S; S ... eki`.

Wait, but is `ova sul kam state; random := 1; ...` parsed as a block (block head = declarations, then statements)? Yes: `<unlabelled block> ::= <block head> ; <compound tail>`. Block head is `ova <declaration>` = `ova sul kam state`, then `;`, then compound tail which is statements ending with `eki`. Good.

Now: does the `sul` declaration inside a procedure body work as expected in this implementation? The task explicitly demands the state be declared inside the function, so presumably the implementation supports `sul` inside a procedure body. Let's do it.

Hmm, but one concern: will the implementation treat the procedure body as a block with own variables properly initialized? We set state on the first call via restart=true, so fine.

2. Sorting procedure with a Boolean function parameter `before`. The procedure needs:

```
mib sort(a, n, before); kam n; gos a; hep before;
ova kam i, j; dol tmp;  -- hmm, swapping
```

We need a swap of two array elements. We can use a simple temporary: but assignment statements can have multiple left parts... Actually we can do `tmp := a[i]; a[i] := a[j]; a[j] := tmp;`.

Wait, but there's the "call by name" issue: `before(x, y)` — the formal parameter `before` is a procedure identifier (call by name), and we replace it by the actual parameter. The actual parameter would be a function designator or procedure identifier. If we pass a function designator like `less(x,y)`, then the body replacement substitutes the text.

Hmm, this is the classic tricky part of Tarn-like languages (like ALGOL 60 procedure parameters). Let's think about what the translator likely does: "Any formal parameter not quoted in the value list is replaced, throughout the procedure body, by the corresponding actual parameter, after enclosing this latter in parentheses wherever syntactically possible."

So if the actual parameter is a procedure identifier `less`, and formal parameter is `before`, then in the body every occurrence of `before` is replaced by `(less)`. Then a call `before(x,y)` becomes `(less)(x,y)` which is a function designator with procedure identifier `(less)`. Hmm, that may or may not parse. Presumably the translator handles it.

Alternatively, maybe it's safer to pass the comparison function as a procedure identifier and call it as `before(x,y)`. Let me think about how the translator implements this. Since we can't test, we should write something robust and idiomatic.

Consider what happens with call-by-name for a Boolean function parameter. In ALGOL 60 this is standard: you can pass a procedure identifier as an actual parameter to a procedure formal parameter, and call it. E.g., ALGOL 60:

```
procedure sort(a, n, before); ...
procedure less(x, y); ...
```

Hmm. Actually in the report, `<actual parameter> ::= <string> | <expression> | <array identifier> | <switch identifier> | <procedure identifier>`. And `<function designator> ::= <procedure identifier> <actual parameter part>`. A procedure identifier is also a valid expression (as in the case of a procedure that returns a value with no parameters). So `before(x,y)` as an actual parameter would be parsed as a function designator — evaluated to a Boolean value. That would be wrong for passing the function itself. So we must pass the bare procedure identifier `less` as the actual parameter, so that it's treated as a procedure identifier. But ambiguity: a procedure identifier without a parameter part could be parsed as an expression. Since `less` has no value (it's declared without a type as the first symbol... in the report, `<procedure declaration> ::= mib <procedure heading> <procedure body> | <type> mib ...`), a procedure without a leading type doesn't define a function value. So the translator must resolve `less` as a procedure identifier (not a value) when used as an actual parameter, and the correspondence kind must match: formal `before` is of kind procedure, actual must be a procedure identifier.

OK. I think the intended solution is:

```
hep mib less(x, y); kam x, y;  -- hmm, careful: less is a function designator with Boolean value
```

Hmm wait. If `less` is declared as `hep mib less(x,y); kam x,y; less := x < y` — hmm, that's a function whose value is Boolean. The report says "the type associated with the procedure identifier must be declared through the appearance of a type declarator as the very first symbol of the procedure declaration". So `hep mib less(x,y); kam x,y;` declares less as a Boolean function.

But careful: if we pass `less` as an actual parameter to a formal `before` which is used as `before(x,y)` in the body, and the replacement is done by name: body occurrence `before(x,y)` → `(less)(x,y)`. Hmm. Whether the translator handles `(less)(x,y)` as a function designator... Risky.

Alternative approach: make the formal parameter usage in the body be exactly `before(x,y)`, and hope the translator does a textual replacement producing `less(x,y)` or handles parentheses. The implementation notes say the translator implements name replacement; presumably it's well-tested for such cases. Since the task explicitly requires passing a Boolean function as a parameter, the implementation must support it.

Another approach that avoids all ambiguity: instead of passing the procedure as a parameter by name, pass it... but the task says "The order is given to the sorting procedure as a parameter: a Boolean function before(x, y)". So we need a parameter.

Hmm, but here's an alternative: we could define the sort procedure to take a Boolean function formal parameter, and in the main program pass one of two named Boolean functions. To reduce risk, define the Boolean functions with explicit parameters and specify them.

Let me now think about the overall program structure. Also note: "Every formal parameter of a procedure must be specified in the procedure heading's specification part, including parameters called by name." So we must specify `hep before;`? Hmm — what specifier for a procedure identifier? `<specifier> ::= wun | <type> | gos | <type> gos | tep | yat | mib | <type> mib`. So `mib before` specifies that `before` is a procedure identifier, and `hep mib before`... hmm, is `<type> mib` valid — yes: `<specifier> ::= ... | mib | <type> mib`. So `hep mib before;` means before is a Boolean procedure. That seems right.

Hmm, but careful: does specifying `hep mib before` conflict? In example 1 of the report: `**dol mib** fct;` — yes! `dol mib fct;` is used in the euler example. Great, so `hep mib before;` is the analogous form.

Now, the sorting procedure: insertion sort with the `before` comparison.

```
mib sort(a, n, before); gos a; kam n; hep mib before;
ova kam i, j, tmp;
  i := 2;
  zu i > n ba fes done;   -- hmm, careful with for statement semantics
  ...
```

Let's write a straightforward insertion sort:

```
mib sort(a, n, before); gos a; kam n; hep mib before;
ova kam i, j, tmp;
    i := 2;
L: zu i <= n ba ova
       tmp := a[i];
       j := i - 1;
       -- find position
       zu (j >= 1) & before(a[j], tmp) ba fes M;  -- loop
       ...
   eki
```

Hmm, let's write it more carefully with nested loops and labels. Since labels are local to the smallest enclosing block, and the procedure body acts like a block, labels inside the body are fine.

Careful with go to leading into a for statement being undefined. Let's avoid.

Insertion sort written with go to labels:

```
mib sort (a, n, before); gos a; kam n; hep mib before;
ova kam i, j, tmp;
    i := 2;
outer: zu i <= n ba ova
        tmp := a[i];
        j := i - 1;
        inner: zu j >= 1 & before(a[j], tmp) ba fes pass;
        j := j - 1; fes inner;
        pass: a[j+1] := tmp;
        i := i + 1;
    eki
eki
```

Hmm wait, there's a subtlety: `zu j >= 1 & before(a[j], tmp) ba fes pass;` — then `j := j-1; fes inner;` — this loops back to `inner` which is a labelled basic statement (the if statement). Wait, but if I label the if statement `inner:` and jump to it via `fes inner`, that's fine — the if statement is re-evaluated. But careful: the conditional statement/if statement semantics with `ko`. Here `zu B ba fes pass` is an if statement (unconditional statement = go to statement). If B is false, execution continues with the next statement, which is `j := j-1; fes inner;`. Good.

But there's an issue: jumping backwards to a label inside a block — fine. And `fes pass` — `pass:` labels a basic statement. Fine.

Wait, but there's a subtlety about labels: "A label separated by a colon from a statement, i.e. labelling that statement, behaves as though declared in the head of the smallest embracing block". Fine.

Now, careful about a subtle problem: `before(a[j], tmp)` — the actual parameters to the call-by-name formal parameters `x` and `y` of `less`. Since `less` is called by name, the body replacement inserts `a[j]` and `tmp` in place of `x` and `y`. Then `less := x < y` becomes `less := a[j] < tmp`. Fine. But hmm — `tmp` in `less`'s body... the formal parameter `tmp` is replaced by the actual parameter `tmp`, which is a variable of the sort block. That works since names match.

Hmm, but there's a subtlety with the second sort: the comparison function `mod100less(x,y)` uses `x % 100` etc. That's fine.

Now another consideration: the second comparison is "x mod 100 is less than y mod 100, or x mod 100 equals y mod 100 and x is greater than y". Note this is not a strict order (it's not antisymmetric: if x and y have the same mod 100 value, then both x<y and y<x are... no wait: `before(x,y)` when x%100 == y%100 and x > y. And `before(y,x)` would require y > x, false. So it is a strict order actually. Fine — it's a valid strict ordering: compare by (x%100, -x). Good, insertion sort works.

Note: negative values mod? All values are non-negative here since random returns values mod 65536 (0..65535) — well, the LCG: (25173*state+13849) mod 65536 gives 0..65535. Non-negative. So `%` behaves the same.

Now: the main program.

```
ova ... ; ... eki  -- whole program is a block or compound statement
```

A program is a block or compound statement not contained within another statement.

Main:

```
**ova** -- no, typed as ova.

ova kam i, n, k;
gos a[1:20];
random(true);
tiv i := 1 nep 1 lum 20 ra a[i] := random(false);
sort(a, n, less);
...
```

Wait — but `random` is used before its declaration? In Tarn/ALGOL, declarations can be in any order within a block head. So the main block head would contain the declarations of `less`, `greater`-ish function, `sort`, `random`, plus array and variable declarations. Order of declarations in the block head shouldn't matter (in ALGOL 60 they're order-independent except for forward references... actually in ALGOL 60, order does matter for some cases but generally declarations are order-independent within a block). Hmm, in ALGOL 60, procedure declarations may be in any order; but there's a subtlety: a procedure's body is treated as a block, so non-local identifiers in the body refer to the enclosing block. If `sort`'s body references `before` (a formal parameter), no problem.

But careful: in the main program, if we declare `random` after using... no, declarations come first, statements after. So all fine.

Hmm, but here's a potential issue: does the implementation require non-local references in a procedure body to resolve to the immediately enclosing block? Yes: "Identifiers occurring within a block and not being declared to this block will be non-local to it, i.e. will represent the same entity inside the block and in the level immediately outside it."

So a procedure body's non-local identifiers refer to the enclosing block's declarations. If an identifier isn't declared anywhere, presumably a compile error. Note in example 2 the comment says "A procedure comp enters as a non-local identifier" — but comp is not declared... interesting (that example is buggy in the original). Anyway, we should declare everything.

So in the main block head, I need:
- `gos a[1:20];` (array)
- `kam n;` (array size) — or just use 20 directly.
- `kam mib random;`? Hmm. How to specify a procedure declaration for a function returning kam: `<procedure declaration> ::= mib <procedure heading> <procedure body> | <type> mib <procedure heading> <procedure body>`. So `kam mib random (restart); hep restart;` — the type `kam` precedes `mib`. And the specification part follows the `;` after the formal parameter part: `<procedure heading> ::= <procedure identifier> <formal parameter part> ; <value part> <specification part>`.

So: `kam mib random (restart); hep restart;` — the `hep restart;` is the specification part (with empty value part). 

Then `hep mib less(x,y); kam x, y;` — wait, the specification part consists of `<specifier> <identifier list> ;`. So `hep mib less(x,y); kam x, y;` gives specification part = `kam x, y;` and `hep mib` is the leading type. Wait, but then the formal `x` and `y` are specified as `kam`. And the value type of `less` is `hep`. Good.

Hmm, but careful about `<specifier> ::= <type> mib` — `hep mib` would then be ambiguous with the leading type in the procedure declaration `hep mib less(...)`. Let's see: `<procedure declaration> ::= <type> mib <procedure heading> <procedure body>` where heading = `less(x,y);` then value part (empty) then specification part = `kam x,y;`. So `hep mib less(x,y); kam x, y;` parses as procedure declaration with type hep. There's no ambiguity issue since after `mib` must come a procedure identifier (or `(`). In `hep mib less(x,y)`, after mib comes `less`, an identifier. In a specification part `<specifier> ::= <type> mib` followed by an identifier list — `hep mib before` would be a specifier. Since we're inside a heading's specification part, that's the parse. Fine.

Now: the sort procedure declaration:

`mib sort(a, n, before); gos a; kam n; hep mib before;`

Note: no leading type since sort doesn't return a value. Good.

Now the question of whether the specification part can specify a procedure identifier kind. `<specifier> ::= ... | mib | <type> mib`. Yes.

Now, about the delimiter issue: In the report, `<parameter delimiter> ::= , | ) <letter string> : (`. In the implementation, presumably just `,` is used. The examples use both forms. I'll use plain commas.

Now let me think about potential parsing pitfalls in the translator. The translator implements a 1976 revision of the report with a supplement. Likely a straightforward recursive-descent parser. Let's be careful and write clean, simple code.

Potential pitfall 1: the if-clause in arithmetic expressions and `zu ... ba ... ko ...`. I'll avoid using if clauses entirely, using if statements and go tos.

Potential pitfall 2: `random(true)` — passing a Boolean value as an actual parameter to a formal called by name. In the body, `restart` appears in `zu restart ba ...`. Textual replacement gives `zu (true) ba ...` presumably fine, or `zu true ba`. Fine. Hmm, but the report says the actual parameter is enclosed in parentheses "wherever syntactically possible". `true` is a Boolean primary, `(true)` is `( <Boolean expression> )`. Fine.

Potential pitfall 3: passing `less` as an actual parameter to `before`. The actual parameter must be recognized as a procedure identifier. In the sort procedure body, `before` is used as `before(a[j], tmp)` — a function designator. After name replacement, `before` → `(less)` gives `(less)(a[j],tmp)`. Hmm, would the translator handle that? If it naively does textual replacement of the identifier `before` with the parenthesized actual parameter text `(less)`, we get `(less)(a[j],tmp)`. If the parser then parses `(less)` as a parenthesized Boolean expression, followed by `(a[j],tmp)`, that could be a parse error.

Hmm, risky. Let me think about alternatives to reduce risk.

Alternative: pass the comparison as a parameter but structure it so the call appears naturally. Actually, hmm. How would the translator implement name replacement for a procedure identifier actual parameter? Presumably it handles this case (it's the standard ALGOL 60 mechanism, and the task requires it, so the implementation must support it). The notes say the translator enforces that every formal parameter must be specified, which suggests the author has thought about parameters carefully.

Also there might be a subtlety: maybe the translator's name replacement is syntactic at the level of the formal parameter list — replacing occurrences of the identifier `before` in the body with the actual parameter's syntactic form. If the actual parameter is a procedure identifier `less`, then `(less)` inserted... Actually, maybe the translator is smart: when the actual parameter is a procedure identifier, it might not add parentheses, or handle it. We can't know.

Hmm, let's consider another possibility: maybe the safest is to pass the comparison function as a procedure identifier and hope. Or... could we avoid the problem by making the sort procedure take the comparison function as a parameter of kind "procedure" but call it via a different form? Not really.

Alternative trick: Use a switch? No, the task says the order is given as a parameter.

Let me consider: could we make `before` be used in the body as `before(x,y)` and pass `less`? I think yes, that's the intended solution. Let me just also make `less` and `less100` declared as functions returning hep with a type declarator, so they're clearly function designators.

Hmm, wait. Actually, there might be a cleverer approach that's robust: instead of passing a procedure identifier, note that in Tarn a "procedure identifier" actual parameter... Hmm.

Actually hold on. Let me reconsider. What if the implementation resolves the formal parameter `before` and the actual parameter `less` and just does substitution where `before` → `less` (unparenthesized) since it's a procedure identifier used in a function designator position? The report says "after enclosing this latter in parentheses wherever syntactically possible". If the translator is naive-textual, it produces `(less)(a[j],tmp)`. A parser for `<function designator> ::= <procedure identifier> <actual parameter part>` where `<procedure identifier> ::= <identifier>` would fail on `(less)`. But a more careful implementation would handle it.

Given uncertainty, maybe I can write the body so that `before` appears in a position where both `(before)(...)` and `before(...)` parse? That's impossible.

Alternatively... hmm, what if the actual parameter I pass is a function designator call rather than a procedure identifier? Like passing... no.

OK here's another thought. What if instead of a procedure-identifier parameter, we could pass the comparison in a way that... The task statement says "The order is given to the sorting procedure as a parameter: a Boolean function before(x, y) that is true when x must come before y." This is just describing the design; the grader presumably compiles our program. So I must choose something the implementation accepts. The most natural reading is the procedure identifier parameter. I'll go with that.

Let me write it in the most natural ALGOL/Tarn style, mirroring the report's examples: e.g., `Innerproduct (A[t,P,u], B[P], 10, P, Y)`. In the examples, procedure identifiers used as actual parameters: In example 2, `FKT` is passed as an actual parameter to RK: `mib RK (x,y,n,FKT,eps,...)` and then `FKT(xe,w,n,z)` is called inside. So the report itself shows passing a procedure identifier as an actual parameter and calling it as `FKT(...)`. Good — this confirms the mechanism is expected to work. The translator surely handles this.

So: `sort(a, 20, less)` where `less` is a Boolean procedure.

Now, one more consideration: in the sort procedure body, `before` is used as `before(a[j], tmp)`. Since the formal parameter `before` is specified as a procedure (`mib`), the correspondence is procedure-to-procedure. Fine.

Now let's also double check: will the name replacement of the actual parameter `less` into the sort body cause any conflict? The body of `less` is `less := x < y` — after replacement of `x`→`a[j]`, `y`→`tmp`, we get `less := a[j] < tmp`. Wait, but the actual parameters `a[j]` and `tmp` refer to identifiers in the sort procedure's block: `a` is the formal array parameter of sort, `tmp` is local to sort's body block. Both accessible. Fine.

But careful: what if the translator replaces `x` in `less`'s body with `a[j]` — and `a[j]` contains `j` which is a local of sort's block, and sort's block is the enclosing block of `less`'s body-as-block... Actually the procedure body of `less` acts like a block nested inside the enclosing block (the main program block? or inside sort's body?). Hmm — in the expansion model, `less`'s body is inserted at the place of the call, which is inside `sort`'s body, which is inside the main block. So non-local identifiers in `less`'s body resolve to the immediately enclosing level, which after expansion is wherever the call appears. That's the ALGOL 60 model and it works here.

Hmm, this is where things can go wrong: if the translator implements expansion literally (macro-like), then `a[j]` inside `less` refers to `a` and `j` — `j` is declared as kam in sort's block (ova kam i, j, tmp). But wait: `j` is also a formal parameter name of `less`! We're replacing `x` and `y`, not `j`. Hmm, but if `less` were declared as `hep mib less(x,y); kam x,y;` then the formal parameters are `x` and `y`. When we substitute `a[j]` for `x`, the `j` inside refers to... In sort's block, `j` is declared kam. And in less's body, after replacement, there's no `j` declaration issue since `less`'s specification part declares `x, y` as kam, not `j`. So `j` resolves to sort's `j`. Good.

But hmm — careful about the "systematic changes of identifiers" mentioned in the report: "Possible conflicts between identifiers inserted through this process and other identifiers already present within the procedure body will be avoided by suitable systematic changes of the formal or local identifiers involved." This renaming could cause issues if the inserted identifiers collide. E.g., if the actual parameter contains an identifier that collides with a local of the procedure body being expanded, the translator renames. Since we use distinct names, hopefully fine. But there's a risk: when we substitute `a[j]` for `x`, and `less`'s body contains `a`? It doesn't. OK.

To be safer, maybe use very distinct names: use local names in sort like `ii, jj, tt`? Hmm, but the actual parameter passed to `before` includes `a` and `j`. If `less`'s body only mentions x and y, and we replace, then `less`'s body has `a[j]` and `tmp`. Fine.

For the second comparison: `mib modless(x,y); kam x,y; modless := (x%100 < y%100) | ((x%100 == y%100) & (x > y));`

Careful about operator precedence: `<` binds tighter than `&` and `|` per the report's precedence list: second relational, third ¬, fourth ∧, fifth ∨, sixth ⊃, seventh ≡. And note: `==` is ≡ (equivalence), which has the LOWEST precedence (seventh)! So `x%100 == y%100 & x > y` would parse as... `≡` is lowest precedence: `<simple Boolean> ::= <implication> | <simple Boolean> ≡ <implication>`. So `A == B & C` parses as `A == (B & C)` where B&C is a Boolean term. That's wrong! We need parentheses: `(x%100 == y%100) & (x > y)`.

Wait, but the task says "x mod 100 equals y mod 100 and x is greater than y". With `==` as equivalence having lowest precedence, we must parenthesize. Yes, I'll write `((x % 100) == (y % 100)) & (x > y)`. Hmm, but wait — is `==` really typed as ≡ per the notes? Yes: `≡ | ==`. So `==` is the equivalence operator with lowest precedence. I'll use parentheses.

Hmm, actually, this is an important insight: the translator maps `==` to equivalence, not equality. So I must be careful. Let me use parentheses everywhere in Boolean expressions.

Also note the arithmetic expression `%` is integer division with sign semantics: `a ÷ b = sign(a/b) × entier(abs(a/b))`. For non-negative operands it's the standard remainder. Values are 0..65535, non-negative, so fine.

Now, let's think about the main program output. We need to print 40 numbers, one per line. Using `emitn(1, a[i])` then `emits(1, "\n")`. 

"Print only the numbers, no other text." Newlines are fine (one per line). emitn writes value followed by a space; so each line will be "value \n" — a trailing space before newline. Hmm, "Print the 40 numbers in this order, one per line. Print only the numbers, no other text." A trailing space is probably fine; but to be safe, could we avoid the trailing space? There's no way to avoid emitn's trailing space except using `emits` with a formatted number, which isn't available. Alternatively, we could print the number and then the newline. The trailing space is unavoidable with emitn. That's presumably acceptable (the expected output likely accounts for it, or comparison ignores trailing whitespace).

Hmm, but maybe I should be careful — maybe the checker does exact comparison. Since we can only use the given procedures, emitn is the intended way. The output would be "num \nnum \n...". Presumably the expected solution also uses emitn and emits("\n"). So trailing spaces exist in expected output too. Fine.

Now let me think about whether to print using a loop:

```
tiv i := 1 nep 1 lum 20 ra ova emitn(1, a[i]); emits(1, "\n") eki
```

Hmm, `ova emitn(1,a[i]); emits(1,"\n") eki` — a compound statement containing two procedure statements. That should be fine. Actually, careful: `ova <compound tail>` — compound tail is `<statement> eki` or `<statement> ; <compound tail>`. So `ova S; S eki` — but wait, could the parser interpret `ova emitn(1, a[i]);` as a block head with declaration? No, `emitn(1,a[i])` isn't a declaration.

Hmm, but there IS a real ambiguity: a block is `ova D; D; S; ...; S eki` and a compound statement is `ova S; S; ...; S eki`. The parser must decide whether the first item after `ova` is a declaration or a statement. Declarations start with declarators/type keywords: `sul`, `kam`, `dol`, `hep`, `gos`, `yat`, `mib`. So if it starts with one of those words it's a declaration. Fine.

To reduce risk, maybe avoid `ova ... eki` for the printing loop, and just write two statements:

```
tiv i := 1 nep 1 lum 20 ra emitn(1, a[i]);
tiv i := 1 nep 1 lum 20 ra emits(1, "\n");
```

Wait no! We need one number per line: number then newline. Two separate loops would print all 20 numbers on one line, then 20 newlines → 19 blank lines then... Actually: first loop prints "n1 n2 ... n20 " then second loop prints "\n\n\n...". That gives all numbers on line 1. Bad.

So we need them interleaved. Use a compound statement, or use a labelled go-to loop:

```
i := 1;
line: emitn(1, a[i]); emits(1, "\n"); i := i + 1; zu i <= 20 ba fes line
```

Hmm, careful with the if-statement + go to. `zu i <= 20 ba fes line` is an if statement with a go-to as the unconditional statement. That works.

Or use a compound statement `ova emitn(1,a[i]); emits(1,"\n") eki`. I think compound statements are fine and simpler. Let me use the for statement with a compound body:

`tiv i := 1 nep 1 lum 20 ra ova emitn(1, a[i]); emits(1, "\n") eki`

Hmm, this is exactly the pattern in the report's example 4.1.2:
```
**ova** x:=0; **tiv** y:=1 **nep** 1 **lum** n **ra** x:=x+A[y]; ... **eki**
```
Yes, and:
```
**tiv** i:=1 **nep** 1 **lum** m **ra ova** w:=A[i,k]; A[i,k]:=A[k,i]; A[k,i]:=w **eki**
```
Good, this pattern is in the report. Safe.

Now, the whole program is a block:

```
ova <declarations>; <statements> eki
```

Let me draft the program.

```
ova kam i, n;
gos a[1:20];

kam mib random (restart); hep restart;
ova sul kam state;
    zu restart ba ova state := 1; random := 1 eki ko ova state := (25173 * state + 13849) % 65536; random := state eki;

hep mib less (x, y); kam x, y;
ova less := x < y eki;
```

Hmm wait — a procedure body that is a compound statement `ova S eki`. That's fine (`<compound statement> ::= ova <compound tail>`). But careful: is the body `ova less := x < y eki` parsed as a compound statement (statements: `less := x<y`) or as a block? Since `less := x < y` is not a declaration, it must be a compound statement. OK. But it's simpler to just write the body without ova/eki: `hep mib less(x,y); kam x,y; less := x < y` — hmm, but then how does the parser know where the body ends and the next declaration begins? The body is a single statement; `less := x < y` is an assignment statement ending at... the parser must know where the expression ends. `x < y` then the next token is a newline then `hep mib ...`. Assignment statement expression: `x < y` — after `y` comes `hep` which is not an operator, so the expression ends. Good. But to be safe and explicit, wrap bodies in `ova ... eki`.

Hmm, but wait: if the body is `ova ... eki` (a compound statement), then a following declaration starts with `hep mib ...`. Fine.

Careful with a subtle issue: `less := x < y` where less is Boolean and the expression is Boolean. Type check ok.

Now, there's a question about whether the body of a procedure can be an assignment statement to the procedure identifier when the body is wrapped in ova/eki. Yes.

Now the sort procedure:

```
mib sort (a, n, before); gos a; kam n; hep mib before;
ova kam p, q, tmp;
    p := 2;
    out: zu p <= n ba ova
        tmp := a[p];
        q := p - 1;
        in: zu q >= 1 & before (a[q], tmp) ba fes put;
        q := q - 1; fes in;
        put: a[q+1] := tmp;
        p := p + 1;
    eki
eki sort
```

Hmm, careful: after the sort procedure declaration ends, the next token must start a new declaration or statement. I wrote `eki sort` in the report's example (a trailing identifier after eki?). In example 2 of the report's 4.1.2: `**eki eki** for i and k ... **eki** for i and k block Q` — those trailing words are comments in the report (the report uses `; vix ...;` comment convention, but here they seem to be annotations). Hmm, actually in the report's block example the trailing text "for i and k", "block Q", "for statement" are just annotations by the author, not part of the language. But they could be interpreted via the comment convention `; vix <any sequence not containing ;>;`. Actually the comment convention: `; vix <seq>;` is equivalent to `;`. And `; ova vix <seq>;` ≡ `;`, and `; eki <seq>` ≡ `; ova eki`. Interesting. Anyway, I won't add annotations.

So how does the parser know the sort procedure declaration ends? After `... p := p+1; eki` — the block ends with eki. Then the next declaration begins. Fine.

Hmm, one concern: labels `out:`, `in:`, `put:` inside the sort body block. `in:` — is `in` an identifier? Yes, letters only. But careful — is there any keyword conflict? No, keywords are ova, eki, zu, ba, ko, tiv, ra, nep, lum, dap, fes, vix, sul, kam, dol, hep, gos, yat, mib, wun, tep, yor, jiv, kuz. `in` is fine but let me use safer names: `outerlab:`, `innerlab:`, `putit:`. Hmm, identifiers are letter+letter/digit sequences, so multi-letter names are fine.

Wait, careful: "A word is recognized as a basic symbol only if no letter or digit immediately precedes or follows it." So `xouter` contains... hmm, `outer` — does the word `out` ... no keyword `out`. Fine. But careful with names containing keywords: e.g., identifier `kamal` contains `kam` but is followed by letters so it's one identifier — and the identifier rule is that identifiers are maximal letter/digit sequences, so `kamal` is a single identifier, not `kam` + `al`. The rule about words being recognized only if no letter/digit precedes/follows means `kamal` is a single identifier. Good.

Let me now also double check the `zu ... ba ... ko ...` if statements. I'm using simple if statements: `zu B ba fes label` and `zu B ba ova ... eki`.

Careful: `<conditional statement> ::= <if statement> | <if statement> ko <statement> | <if clause> <for statement> | <label>: <conditional statement>`. And `<statement> ::= <unconditional statement> | <conditional statement> | <for statement>`. Hmm! Note that `<if statement>` is NOT in `<statement>`?? Let's re-read:

```
<statement> ::= <unconditional statement> | <conditional statement> | <for statement>
<conditional statement> ::= <if statement> | <if statement> ko <statement> | <if clause> <for statement> | <label>: <conditional statement>
```

OK so `<if statement>` is included via `<conditional statement>`. Fine.

Now `zu B ba ova ... eki` — the if statement's unconditional statement is a compound statement or block. `zu p <= n ba ova ... eki` — here `ova ... eki` could be a compound statement or a block (a block with no declarations: `<block head> ::= ova <declaration> | ...` requires at least one declaration, so `ova` followed by a non-declaration is a compound statement). Since after `ova` comes `tmp := a[p];` which is not a declaration, it's a compound statement. Good.

Now: potential issue with the compound statement's tail: `<compound tail> ::= <statement> eki | <statement> ; <compound tail>`. Inside, we have:

```
tmp := a[p];
q := p - 1;
innerlab: zu q >= 1 & before(a[q], tmp) ba fes putit;
q := q - 1;
fes innerlab;
putit: a[q+1] := tmp;
p := p + 1
```
then `eki`.

Hmm, wait. `fes innerlab` — is a go to to a label inside the same block. Fine. But there's a subtlety: the label `innerlab:` labels an if statement, and jumping back to it re-evaluates. Good.

Hmm, but careful with the semantics of `fes innerlab` inside the compound statement: the go to jumps to the labelled statement; then execution proceeds normally with subsequent statements until `eki`, which exits the compound statement — continuing with whatever follows the compound statement. Since the compound statement is the body of the if statement, after it execution continues with `p := p + 1;` — which is the next statement in the sort body block. Good, that's what we want.

Hmm wait, actually there's a subtle issue: when we `fes innerlab` and then the if statement's condition is false, execution continues with `q := q-1; fes innerlab; putit: ...`. But if the condition is true, we jump to `putit`. Either way we continue sequentially. Fine.

Now the main statements:

```
random(true);   -- hmm, as a procedure statement
```

Wait: `random(true)` is a procedure statement (calling a procedure that happens to be a function). The report says function designators have no parameter part optionally empty: `<function designator> ::= <procedure identifier> <actual parameter part>` and `<procedure statement> ::= <procedure identifier> <actual parameter part>`. Ambiguity is resolved by context (statement position). It's fine to write `random(true);` as a statement, but maybe cleaner to write a dummy assignment: hmm, assignment requires a left part. Let's just write `random(true)` as a procedure statement. Actually, is `random(true)` a valid `<procedure statement>`? `<actual parameter part> ::= <empty> | ( <actual parameter list> )`, so `random(true)` → procedure identifier `random` with parameter part `(true)`. And `<actual parameter> ::= <expression>`, `true` is a Boolean expression. But hold on — is the parsing ambiguous? In statement position, `<procedure statement>` and also `<unconditional statement>`... no, an expression alone isn't a statement. So it's a procedure statement. Fine.

Hmm, but one thing: is `true` parsed correctly as a Boolean primary? `true` is a variable identifier (simple variable) of type hep, presumably declared as `hep true;`. But the implementation notes don't list `true` and `false` as standard! The logical values are `jiv` and `kuz`. Hmm! The notes say basic symbols word symbols include `jiv`, `kuz`. The typed symbols list doesn't mention `true`/`false`. So I should use `jiv` and `kuz` for Boolean values!

Yes: "<logical value> ::= jiv | kuz" and the notes say these are typed as lowercase words `jiv`, `kuz`. So Boolean literals are `jiv` and `kuz`. I'll use `jiv` for the restart argument.

So main: `random(jiv);`.

Hmm, but then within the sort procedure, `before` returns jiv/kuz. Fine.

Now, filling the array: `tiv i := 1 nep 1 lum 20 ra a[i] := random(kuz);`

Careful: for list element `1 nep 20 lum 20`? The step-until element is A nep B lum C where C is the increment. In the report examples: `tiv k:=1 nep 1 lum n ra ...` — so it's `start nep step lum limit`. So `tiv i := 1 nep 1 lum 20 ra a[i] := random(kuz);` iterates i = 1, 2, ..., 20. Good.

Semantics check for step-until: "V := A; L1: zu (V-C)×sign(B) > 0 ba fes exhausted; S; V := V+B; fes L1". So with V=1, C=20, B=1: condition (V-20)*1 > 0 → V>20. So it runs for V=1..20. Yes.

Now sorting: `sort(a, 20, less)`.

Hmm — but wait. There's a potential name conflict: the formal parameter `a` of sort vs. the actual array `a` in main. With call by name, `a` is replaced by `a` — same name, no conflict. Fine. But the formal `n` of sort: we pass `20`. Fine.

Hmm, actually, careful: sort's formal parameter `n` is specified `kam`. We pass the literal 20, which is kam type. Good.

Hmm, one concern: with call by name, `n` gets replaced by `20` everywhere. Fine.

Now — a subtle but important issue: call by name with the array parameter `a`. Report 4.7.5.3: "A formal parameter which is used within the procedure body as an array identifier can only correspond to an actual parameter which is an array identifier of the same dimensions." We use `a[p]`, `a[q]`, `a[q+1]` — so `a` is used as an array identifier. Actual parameter `a` is an array identifier. Good.

Now, let me reconsider whether to use `gos a[1:20]` in main. Yes.

Now: about declaring `random` as `kam mib random(restart); hep restart;`. Hmm, there's a subtlety: `<procedure declaration> ::= <type> mib <procedure heading> <procedure body>`. And the type is `kam`, meaning the function designator has kam type. Good.

Now, the body of `random`: `ova sul kam state; ...`.

Hmm, careful! Inside the body of random, there's a block with declaration `sul kam state`. The statement part follows. But here's the thing: how does the parser know where the random declaration ends and the `less` declaration begins? The random body is a block `ova sul kam state; S; S; S eki`. After `eki`, the next declaration `hep mib less(x,y); kam x,y; ova ... eki`.

Now inside random's body:
```
ova sul kam state;
zu restart ba ova state := 1; random := 1 eki ko ova state := (25173*state+13849) % 65536; random := state eki
```

Hmm — careful! `zu restart ba ova state := 1; random := 1 eki ko ova ...`. This uses the arithmetic if-clause?? No — I want an if statement with `ko`. Let's think: `zu B ba S1 ko S2` — `<conditional statement> ::= <if statement> ko <statement>`. So `zu restart ba ova state := 1; random := 1 eki ko ova state := ...; random := state eki`.

Hmm, this is getting confusing with nested ova/eki. Let me instead use go to statements or a simpler structure to avoid deep nesting ambiguity.

Simpler: 
```
ova sul kam state;
    zu restart ba fes reset;
    state := (25173 * state + 13849) % 65536;
    random := state;
    fes done;
reset: random := 1;
done:
```
Hmm, but a dummy statement at the end followed by `eki`. `done: eki`? Hmm, `<dummy statement> ::= <empty>` and examples show `**ova** ....; John: **eki**`. So a label at the end of a block followed by eki is fine (as in the report's example).

Hmm, but is it cleaner to use if statements without go tos? Let's see:

```
ova sul kam state;
    zu restart ba ova state := 1; random := 1 eki ko ova state := (25173 * state + 13849) % 65536; random := state eki
```

Parsing: the conditional statement is `zu restart ba <S1> ko <S2>` where S1 = `ova state := 1; random := 1 eki` (compound statement) and S2 = `ova state := ...; random := state eki`. Wait, but `ko <statement>`: after `ko` comes `ova state := ...; random := state eki` which is a compound statement. Then the conditional statement ends. Then the block ends with... hmm, then we need `eki` for the outer ova. Wait no — let me recount.

The structure is: `ova sul kam state; <statement> eki` where `<statement>` = the conditional statement. So:

`ova sul kam state; zu restart ba ova state := 1; random := 1 eki ko ova state := ...; random := state eki eki`

Two ekis at the end — one for the inner compound statements... hmm wait. Let's count: the conditional statement has TWO compound statements in it, each needing its own `ova ... eki`. Plus the outer block's ova/eki. So:

`ova sul kam state;` (block head)
`zu restart ba ova state := 1; random := 1 eki ko ova state := expr; random := state eki` (the conditional statement)
then the outer `eki` to close the block.

So the full text: `ova sul kam state; zu restart ba ova state := 1; random := 1 eki ko ova state := (25173*state+13849)%65536; random := state eki eki`

That's ugly and error-prone (a parser might mis-associate). Also, the conditional statement's second alternative semantics: "The construction `ko <unconditional statement>` is equivalent to `ko zu jiv ba <unconditional statement>`" — fine.

But actually, using the if-statement with `ko` here: `zu B ba S1 ko S2`. Per the syntax `<conditional statement> ::= <if statement> ko <statement>`, so it's fine semantically. But there's ambiguity risk in parsing. Let me avoid and use go tos with labels, which is clearer:

```
ova sul kam state;
    zu restart ba fes restartlabel;
    state := (25173 * state + 13849) % 65536;
    random := state;
    fes endlabel;
restartlabel: random := 1;
endlabel:
eki
```

Hmm, wait: `fes endlabel;` followed by `restartlabel: random := 1;` — fine.

But there's a catch: does `fes restartlabel` inside the block work when the label is defined in the same block? Yes.

Hmm, but here's a concern about the if statement `zu restart ba fes restartlabel;` — the unconditional statement is a go to statement. If the condition is jiv, jump to restartlabel, else fall through to the next statement. That's what we want.

Hmm, but wait: another concern — is a label inside a procedure body allowed to be jumped to from within the same body? Yes.

Actually, hmm, hold on. Let me reconsider the `sul` declaration inside a procedure body. The implementation notes say: "The bounds of an own array (an array declared with `sul`) must be constants." That mentions own arrays specifically. Own simple variables — `sul kam state` — is that allowed? The report's syntax `<local or own type> ::= <type> | sul <type>` and `<type declaration> ::= <local or own type> <type list>`. So `sul kam state` is a valid own type declaration. The notes only restrict own arrays' bounds, implying own scalars are fine.

But will an own variable retain its value across calls to the procedure? In ALGOL 60 semantics, `own` variables in a procedure body persist. The task explicitly requires the state to be declared inside the function and survive between calls, so the implementation must support `sul` in a procedure body. Good.

Hmm, one more thought: maybe the implementation implements own variables by making them static. And on first entry, own variables are initialized to... whatever the C runtime gives (probably 0 for static). Doesn't matter since the first call is random(jiv) setting state := 1.

Now, what about `random` being called as a function designator: `a[i] := random(kuz)`. The value assigned is the value last assigned to `random` in the body. Good.

Now let me think about the type of the expression `(25173 * state + 13849) % 65536`. `state` is kam, so the arithmetic is kam. `%` requires two kam operands and yields kam. `random := state` — assignment to a procedure identifier of type kam from a kam expression. Good.

Now, potential issue: `25173 * state` — integers are 32-bit, and 25173 * 65535 = 1,649,571,  let's compute: 25173*65535 = 25173*65536 - 25173 = 1,649,692,... let me compute precisely: 25173 * 65536 = 1,649,688,  25173 * 65536 = 25173 * 65000 = 1,636,245,000; plus 25173*536 = 13,492,728 → total 1,649,737,728. Minus 25173 → 1,649,712,555. Then + 13849 → 1,649,726,404. That's less than 2^31-1 = 2,147,483,647. Good, no overflow. Then % 65536 gives 0..65535. Good.

Now the main program:

```
ova kam i, n;
gos a[1:20];
kam mib random(restart); hep restart;
ova sul kam state; ... eki
hep mib less(x, y); kam x, y; ...
hep mib modless(x, y); kam x, y; ...
mib sort(a, n, before); gos a; kam n; hep mib before; ...
random(jiv);
tiv i := 1 nep 1 lum 20 ra a[i] := random(kuz);
sort(a, 20, less);
tiv i := 1 nep 1 lum 20 ra emitn(1, a[i]); emits(1, "\n")  -- hmm need compound
...
```

Wait, careful: if I declare `kam mib random(restart); hep restart;` inside the main block head, and the main block head is parsed as a sequence of declarations, that's fine.

But hmm — there's an ordering/forward-reference concern: `sort(a, 20, less)` is a statement; declarations come first. Fine.

Now, about `n`: I use `n` in main? Only if I want to pass `n` to sort. I'll just pass 20. Let me not declare `n` then. Actually the sort procedure has a formal `n`; passing literal 20 works.

Hmm, wait: careful about the formal parameter name `n` in sort conflicting with anything. No.

Now, printing: after sorting with `less`, print the array; then sort again with `modless`, print again.

```
sort(a, 20, less);
tiv i := 1 nep 1 lum 20 ra ova emitn(1, a[i]); emits(1, "\n") eki
sort(a, 20, modless);
tiv i := 1 nep 1 lum 20 ra ova emitn(1, a[i]); emits(1, "\n") eki
```

Hmm, `sort(a, 20, less)` — passing `less` as an actual parameter for formal `before`. Note: `less` is a procedure identifier with a non-empty formal parameter part. As an actual parameter it's a procedure identifier. Good.

Hmm, wait. There's a potential problem: `sort(a, 20, less)` as a statement. The parser sees `sort` identifier followed by `(`. Could it be parsed as a function designator? In statement position, `<procedure statement> ::= <procedure identifier> <actual parameter part>`. A function designator is not a statement, so it must be a procedure statement. But what if the parser is greedy and tries... whatever, the parser handles it.

But here's a subtle danger: `sort(a, 20, less)` — after expansion, `before` in the sort body is replaced by `(less)` or `less`. Then `before(a[q], tmp)` becomes `less(a[q], tmp)` or `(less)(a[q], tmp)`. Hmm.

If it becomes `(less)(a[q], tmp)`, would that parse as a function designator? `<function designator> ::= <procedure identifier> <actual parameter part>` where `<procedure identifier> ::= <identifier>`. `(less)` is not an identifier. So it would be parsed as a Boolean primary `( <Boolean expression> )` followed by junk → error. Unless the translator special-cases.

Hmm, this is a real risk. Let me think about how to minimize it.

Option: Instead of relying on the translator's parenthesization, note the report says "after enclosing this latter in parentheses wherever syntactically possible". "Wherever syntactically possible" — a careful implementation would recognize that parenthesizing a procedure identifier is not syntactically possible in a designator position, so it wouldn't add parentheses. I think the implementation (written by someone who set this task) handles the standard cases. The task explicitly asks for a Boolean function parameter, so it must work.

Let me also consider: maybe the implementation's name replacement replaces the formal parameter identifier token-by-token, so `before` in `before(a[q], tmp)` is replaced by the actual parameter's text. If the actual parameter is written as `less` in the call, the replacement gives `less(a[q], tmp)` if no parens added, or `(less)(...)` if parens added. Either way, if the translator then parses the expanded body, `(less)(...)` fails. Since the task designer would have tested a similar program, presumably it works.

Alternatively, I could avoid the issue by using a different mechanism: pass the comparison as a formal parameter of kind "procedure" but never call it as a function designator with the parenthesized form... impossible.

OK, another thought: maybe I should double-check by considering how such an implementation (this looks like it's from a specific project — "Tarn" by... hmm, this might be from a real repository) handles it. The notes mention "The Tarn translator translates a Tarn program to C". So the translator parses Tarn, expands procedures, and generates C. For call-by-name procedure parameters, a common approach: represent the actual procedure identifier as a function pointer in C. Then a call `before(x,y)` in the expanded body... but with text substitution to `(less)`, the C generator would need to handle `(less)(args)`. Hmm.

Actually, maybe a smarter approach: many such implementations treat a procedure identifier used as an actual parameter by generating the body expansion textually and then re-parsing. If the identifier substitution produces `(less)` and the parser fails... 

Let me hedge differently: I could write the sort procedure so that the call to `before` appears in a context where parentheses don't matter? No.

Alternatively: define the comparison functions as procedures and pass them, but ALSO structure the program so that there's a fallback... no, we submit one program.

I'll go with the natural approach. It's the intended one.

Hmm, but one more consideration on the `<parameter delimiter> ::= , | ) <letter string> : (`. Not needed.

Let me now also think about whether the sort procedure's own local declarations `ova kam p, q, tmp` will be re-created each call — yes, and non-own locals are undefined on entry, which is fine since we initialize them.

Now let me write the final program carefully.

```
ova kam i;
gos a[1:20];

kam mib random (restart); hep restart;
ova sul kam state;
    zu restart ba fes rset;
    state := (25173 * state + 13849) % 65536;
    random := state;
    fes rdone;
rset: random := 1;
rdone:
eki

hep mib less (x, y); kam x, y;
ova less := x < y eki
```

Hmm wait, careful: after `ova less := x < y eki` the next declaration follows. Fine.

Hmm, but careful: inside `less`'s body, we use the procedure identifier `less` in a left part. That's the assignment defining the function value. But hold on: `less` is declared as `hep mib less(x,y)` — the leading type declarator `hep` before `mib`. Good.

Now, hmm, there's a potential problem: within the body of `less`, the identifier `less` refers to the procedure identifier itself. And the body is a block; is `less` accessible inside its own body? "Identifiers occurring within a block and not being declared to this block will be non-local to it, i.e. will represent the same entity inside the block and in the level immediately outside it." So `less` inside the body resolves to the procedure identifier declared in the enclosing block. Good.

Now, another consideration: the sort procedure's formal parameter `before` — after expansion, the body references `less`, which resolves to the procedure identifier in the enclosing block (main). Good.

Let me write the second comparison function:

```
hep mib modless (x, y); kam x, y;
ova modless := (x % 100 < y % 100) | ((x % 100 == y % 100) & (x > y)) eki
```

Careful with precedence: `x % 100 < y % 100` — arithmetic `%` binds tighter than relational. Fine. `(x % 100 == y % 100) & (x > y)` — with explicit parens, fine. Then `|` combines. But careful: `A | B` where A and B are Boolean terms... precedence: ∧ (fourth) tighter than ∨ (fifth). So `P | (Q & R)` — same as `(P) | (Q&R)`. With explicit parens anyway. Good.

Hmm, one thing: is `%` defined for kam only? Yes, "The operator ÷ is defined only for two operands of type kam". Both are kam. Good.

Now, sort:

```
mib sort (a, n, before); gos a; kam n; hep mib before;
ova kam p, q, tmp;
    p := 2;
    outer: zu p <= n ba ova
        tmp := a[p];
        q := p - 1;
        inner: zu q >= 1 & before (a[q], tmp) ba fes placed;
        q := q - 1;
        fes inner;
        placed: a[q+1] := tmp;
        p := p + 1
    eki
eki
```

Wait — the inner loop: after `fes inner`, execution goes back to the `inner:` labelled if statement. When the condition fails, we continue to `q := q-1; fes inner;`. Good. When q becomes 0, condition `q >= 1 & ...` is false, so we fall through to `q := q - 1` making q = -1, then `fes inner` → condition false again → infinite loop!

Bug! Let me redo: The loop should be:

```
inner: zu q >= 1 & !before(a[q], tmp) ba fes shift;   -- hmm
```

Let me restructure. Standard insertion sort inner loop:

```
q := p - 1;
inner: zu (q >= 1) & before(a[q], tmp) ba ova q := q - 1; fes inner;  -- hmm
```

Let me write:
```
inner: zu q >= 1 & before (a[q], tmp) ba fes shift;
       fes done_inner;    -- wait no
```

Cleaner formulation:

```
q := p - 1;
inner: zu (q >= 1) & before(a[q], tmp) ba ova q := q - 1; fes inner; eki
placed: a[q+1] := tmp;
```

Here the inner loop: if condition true, execute `ova q := q-1; fes inner; eki` (compound statement) which decrements and jumps back to `inner:`; if false, fall through to `placed:`. Correct.

But careful: `fes inner` jumps to the label `inner:` which labels the if statement. When the if condition is false, execution continues after the if statement, i.e., at `placed:`. Good.

Hmm, but there's the go-to-into-a-conditional-statement subtlety: "The effect of a go to statement leading into a conditional statement follows directly from the above explanation of the effect of ko." We're jumping to the head of an if statement, which is fine.

Alternatively avoid the compound statement:
```
inner: zu !(q >= 1 & before(a[q], tmp)) ba fes placed;
       q := q - 1; fes inner;
placed: ...
```
Wait: if the condition is true (i.e., NOT(q>=1 & before)), jump to placed. Otherwise fall through: q := q-1; fes inner. That works and avoids nesting. But `!(...)` uses `!` which is ¬. Precedence: ¬ is third, tighter than ∧. So `!(q>=1 & before(...))` — with explicit parens, fine.

Hmm, but `zu !B ba fes placed; q := q-1; fes inner;` — hmm, careful: this is an if statement whose unconditional statement is `fes placed`. Then the next statement `q := q-1` executes when the condition is false. Good.

I like this version better. But hmm, one concern: when the if condition is true we jump to `placed`, skipping `q := q-1; fes inner`. When false we do them. Correct.

Now, about `before(a[q], tmp)` where `a[q]` might be out of bounds when q = 0? No: the condition `q >= 1 & before(a[q], tmp)` — does Tarn guarantee short-circuit evaluation of `∧`? Hmm! This is important. In ALGOL 60-like languages, Boolean expressions are fully evaluated (no short-circuit guarantee) — actually ALGOL 60 had no short-circuit; the value functions were computed for all operands. The report's function table gives logical operators with truth values, but evaluation order/short-circuit isn't specified. If the translator generates C code with `&&`, short-circuit happens; if it generates `&` on values, then `before(a[q], tmp)` is evaluated even when q=0, causing an out-of-bounds read.

Hmm. With call by name, `before(a[q], tmp)` expands to `less := a[q] < tmp` — wait, that's an assignment statement to the procedure identifier `less`! So `before(a[q], tmp)` in an expression position expands to the body of less, which contains the statement `less := x < y` → `less := a[q] < tmp`. Evaluating `a[0]` when the array is declared `a[1:20]` is out of bounds — undefined behavior. The report says "The value of the subscripted variable is defined only if the value of the subscript expression is within the subscript bounds". So relying on evaluation of a[0] is UB — in C it'd read a[0] which is within the array allocation? Actually a[0] would be before the allocated region (if allocated 1..20) — could read garbage or crash (probably just reads memory, maybe fine, maybe not).

To be safe, I should structure the loops to avoid out-of-bounds subscript evaluation. Let me guard the index within the condition properly:

```
inner: zu q >= 1 & before(a[q], tmp) ba fes placed;
```

If no short-circuit, `before(a[q], tmp)` with q=0 → evaluates a[0]. Risky. Let's restructure to avoid ever evaluating before with q<1... but the condition itself contains before(a[q],tmp) as a subexpression. Hmm.

Alternative: use an explicit index computation to avoid out-of-bounds:

```
inner: zu q < 1 | !before(a[q], tmp) ba fes placed;
```
Same problem.

Alternative: clamp the index. Define the array with bounds [1:20] and ensure we only index 1..20. We can restructure:

```
q := p - 1;
inner: zu q >= 1 & before(a[q], tmp) ba fes placed;
```

Option: make the array bounds [0:20] and use a[0] as a sentinel? Hmm, but we must print only a[1..20]. We could declare `gos a[0:20]` and use a[0] as a sentinel with value less than everything... but the sentinel value must compare less than all elements under both orderings. Under the mod-100 ordering, "less than" isn't a simple ordering, so a single sentinel doesn't work for both. Hmm: for the mod-ordering, before(x,y) is (x%100 < y%100) or (x%100 == y%100 and x > y). A sentinel s such that before(s, y) is true for all y? We'd need s%100 < min of y%100 values, or (s%100 == y%100 and s > y). Not reliable.

Better: avoid the out-of-bounds evaluation entirely by restructuring the loop to use only in-bounds indices in the condition. E.g., use a "found position" variable computed via a loop that stops.

Alternative structure: use the while-element of a for statement:

```
tiv q := p-1 dap q >= 1 & ... 
```
Same issue.

Hmm. What if the comparison function itself is safe for out-of-range indices? The problem is evaluating `a[q]` with q=0, not the comparison function. So we need to avoid indexing a[0].

Idea: Use a separate variable to hold the candidate. Restructure the inner loop:

```
q := p - 1;
inner: zu q < 1 ba fes placed;
       zu before(a[q], tmp) ba ova q := q - 1; fes inner; eki
placed: ...
```

Wait: first statement: `zu q < 1 ba fes placed;` — if q < 1, jump to placed; otherwise fall through. Then `zu before(a[q], tmp) ba ova q := q-1; fes inner; eki` — here `before(a[q],tmp)` is evaluated only when q >= 1... but only if the translator doesn't do something weird. Yes! Because we've already exited (via go to) when q < 1. 

But careful: when q < 1 we jump away, so the second if statement is never reached with q<1. But wait — is the evaluation of the Boolean expression of the second if statement done? No, we jumped past it. 

Hmm, but hold on: `zu before(a[q], tmp) ba ova q := q - 1; fes inner; eki` — if the condition is true, we execute the compound statement `q := q-1; fes inner` and then continue after the `eki`, which is `placed:`. Hmm! Careful: after the compound statement ends with `eki`, control flows to the next statement, which is `placed: ...`. But wait, that's exactly the problem: we want to jump back to `inner` and re-test. But if we jump to `inner`, and eventually q becomes 0, we come back to `inner:` and the first statement `zu q < 1 ba fes placed` sends us to placed. 

So flow: inner: check q<1 → jump to placed if done. Otherwise check before(a[q],tmp); if true, decrement and loop back to inner. When the before test fails, fall through to `placed`. Correct!

Wait, but if we `fes inner` from inside the compound statement, does execution after the compound statement matter? No, because we jumped away. Good.

Alternatively, simpler: use a while-element in a for statement:

`tiv q := p-1 dap q >= 1 & before(a[q],tmp) ra ...` — still the same evaluation concern.

OK so the two-statement structure solves it. But hmm, what about the outer loop and p = n+1? The outer loop: `zu p <= n ba ova ...`. We only enter the body when p <= n, so a[p] is in bounds. Good.

Actually hold on, there's still the concern about whether the translator generates short-circuit evaluation or not — but with the restructured version we never evaluate a[0] regardless. 

But wait, another concern: `before(a[q], tmp)` when q >= 1: fine.

Hmm, but what about the expansion of `before(a[q], tmp)` by name: it becomes `less := a[q] < tmp` as a statement inside the expression context?? In ALGOL 60/Tarn semantics, a procedure body is a statement; when the procedure is called as a function designator, the value is obtained via the assignment to the procedure identifier. So evaluating the expression `before(a[q], tmp)` triggers the body `ova less := x < y eki` → after replacement `ova less := a[q] < tmp eki`, which assigns to the global-ish procedure identifier `less`, and the expression value is `less`'s value. That works.

Now — a subtlety: `less` is a procedure identifier in the main block. When expanded inside the sort body which is inside the main block, all consistent.

Hmm, but here's a thought: what about nested expansion — `sort(a, 20, less)` expands the sort body in place, and within it `before(a[q],tmp)` expands the less body in place. The `less` identifier inside the less body then refers to... the procedure identifier `less` in main. Fine. And `x`, `y` are replaced by `a[q]`, `tmp`. And `tmp` is local to sort's body block. Since sort's body block encloses the less expansion, non-local resolution works. 

OK. Now let's also consider: is there any issue with the `hep mib before` specification and the actual parameter being a procedure identifier? Report 4.7.5.4 says a formal called by value cannot correspond to a procedure identifier — but ours is called by name, so fine.

Now let me write out the whole program.

```
ova kam i;
gos a[1:20];

kam mib random (restart); hep restart;
ova sul kam state;
zu restart ba fes rst;
state := (25173 * state + 13849) % 65536;
random := state;
fes endr;
rst: random := 1;
endr:
eki

hep mib less (x, y); kam x, y;
ova less := x < y eki

hep mib modless (x, y); kam x, y;
ova modless := (x % 100 < y % 100) | ((x % 100 == y % 100) & (x > y)) eki

mib sort (a, n, before); gos a; kam n; hep mib before;
ova kam p, q, tmp;
p := 2;
outer:
zu p <= n ba ova
tmp := a[p];
q := p - 1;
inner:
zu q < 1 ba fes placed;
zu before (a[q], tmp) ba ova q := q - 1; fes inner; eki
placed:
a[q+1] := tmp;
p := p + 1
eki
eki
```

Hmm wait, there's an issue with the sort body: after the outer compound statement `ova ... eki`, we have `eki` closing the sort body block. But then the next thing in the main block must be a statement. If the sort declaration is the last declaration and then main statements follow, fine. But careful: how does the parser know the sort declaration ends? The sort body is `ova kam p,q,tmp; S; S; ...; S eki` — the block's `eki`. After that comes a main statement. OK.

But wait — there's a potential ambiguity: could the main statement following be absorbed into the sort's block? No: the block is `ova <block head>; <compound tail>` and the compound tail ends at the first `eki` that matches... The compound tail is `<statement> eki | <statement> ; <compound tail>` — the parser consumes statements until it finds an `eki` at the right nesting depth. Since inner compound statements have their own ova/eki pairs, the nesting is balanced. So the sort block ends at its `eki`, and then the next token begins a main statement. Good.

Now main statements:

```
random(jiv);
tiv i := 1 nep 1 lum 20 ra a[i] := random(kuz);
sort(a, 20, less);
tiv i := 1 nep 1 lum 20 ra ova emitn(1, a[i]); emits(1, "\n") eki
sort(a, 20, modless);
tiv i := 1 nep 1 lum 20 ra ova emitn(1, a[i]); emits(1, "\n") eki
```

Hmm — `random(jiv)` as a statement: it's a procedure statement. But note: `random` is also a function designator name. `random(jiv)` in statement position is a procedure statement. Fine. Hmm, but maybe the parser would complain? No.

Hmm, one thought: should I worry that `random(jiv);` as a bare procedure statement might be parsed oddly because the statement could also be interpreted as... no.

Wait, actually there's a subtle issue with `a[i] := random(kuz)`. The assignment statement's right side is an arithmetic expression containing the function designator `random(kuz)`. Fine.

Now let me double check the for statement: `tiv i := 1 nep 1 lum 20 ra a[i] := random(kuz);`. The for clause: `tiv i := 1 nep 1 lum 20 ra`. Hmm — is `20 ra` ambiguous? The for list element is `<arithmetic expression> nep <arithmetic expression> lum <arithmetic expression>`. So `1 nep 1 lum 20` then `ra`. Then the statement follows. Since `ra` is a distinct keyword, fine.

Then the statement: `a[i] := random(kuz)` then `;` ends it. Good.

Now, one concern about the second printing loop being after the second sort — order of output: 20 numbers sorted by `<`, then 20 numbers sorted by mod-order. Good.

Let me now double check the insertion sort correctness.

Array a[1..n], n=20.
- p from 2 to n.
- tmp := a[p]; q := p-1.
- inner loop: while q >= 1 and before(a[q], tmp): q := q-1.
- placed: a[q+1] := tmp.

Standard insertion sort: we insert tmp into the sorted prefix a[1..p-1]. The loop finds the first position (from the right) where a[q] should come at or after tmp... Let's verify: we decrement q while before(a[q], tmp) — i.e., while a[q] must precede tmp. When before(a[q], tmp) is false (or q<1), we stop. Then we place tmp at q+1. The elements a[q+1..p-1] were all > tmp (in the order), and they need shifting! 

Wait — I forgot the shifting! In my loop I only decrement q; I don't move elements. That's a bug. Let me fix: the standard insertion sort with shifting:

```
tmp := a[p];
q := p - 1;
inner:
zu q < 1 | ... ba fes placed;   -- need shifting
```

Let me restructure properly. Classic:

```
for p := 2 step 1 until n do
begin
  tmp := a[p];
  q := p - 1;
  inner: while q >= 1 & before(a[q], tmp) do
           begin a[q+1] := a[q]; q := q - 1 end;
  a[q+1] := tmp;
end
```

So inside the loop body we must shift a[q] to a[q+1]. Let me write:

```
inner:
zu q < 1 ba fes placed;
zu !before (a[q], tmp) ba fes placed;
a[q+1] := a[q];
q := q - 1;
fes inner;
placed:
a[q+1] := tmp;
```

This is clean: 
- If q < 1, jump to placed.
- Else if !before(a[q],tmp), jump to placed.
- Else shift a[q] into a[q+1], decrement q, loop.

At `placed`, a[q+1] := tmp. Let's verify: suppose the loop exits because q < 1 (q=0), then a[1] := tmp. Correct. Suppose it exits because before(a[q],tmp) is false, then a[q+1] := tmp, and elements a[1..q] are all before tmp and in order, and a[q+2..p-1]... hmm wait. Let's trace.

Initially a[1..p-1] sorted. tmp = a[p]. q = p-1.
Case: before(a[p-1], tmp) false → exit with q = p-1 → a[p] := tmp. Correct (unchanged).
Case: before(a[p-1], tmp) true → a[p] := a[p-1], q := p-2, loop. Etc.

Yes, this is correct insertion sort. And it maintains stability? For the `<` ordering, equal elements: before(a[q],tmp) is false when equal, so we stop — the new element goes after equal elements → stable. For mod ordering with equal mod-100 values, before(x,y) = (x>y) when mods equal — so it's the reverse order for ties. Stable in that ordering sense. Doesn't matter.

Great, this version also avoids the compound statement nesting. Let me use it.

Now, `zu !before (a[q], tmp) ba fes placed;` — hmm, is `!` applied to a function designator fine? `¬ <Boolean primary>` and `<Boolean primary> ::= ... | <function designator> | ...`. Yes.

Hmm, but here's a subtlety: the expansion by name of `before(a[q], tmp)`. If the translator wraps it as `(less)(a[q],tmp)`, the parse of `!(less)(a[q],tmp)`... we discussed. Let's go with it.

Alternatively, to hedge, I could avoid using `!` and instead write `zu before(a[q],tmp) ba <shift statements>; fes inner;` — hmm, that reintroduces the compound statement. Let me think about which is safer for parsing: 

Version A: `zu !before (a[q], tmp) ba fes placed;`
Version B: 
```
inner:
zu q < 1 ba fes placed;
zu before (a[q], tmp) ba ova a[q+1] := a[q]; q := q - 1; fes inner; eki
fes placed;   -- hmm, then placed: follows
placed:
a[q+1] := tmp;
```
Wait, if the condition is true we jump back to inner, so the `fes placed` after wouldn't be needed... Actually if the condition is false, we fall through to the next statement. In version B, after the if statement (condition false), execution continues with the next statement. If I write nothing after, the next statement would be `placed: a[q+1] := tmp;` — good, no need for `fes placed`. But careful: when the condition is TRUE, we execute `ova a[q+1] := a[q]; q := q-1; fes inner; eki` — and the `fes inner` jumps back, so the flow after the eki is never reached in that branch. Good.

Both work. Version A is more compact and avoids compound statements. I'll use A but let me reconsider the `!` operator. Actually, hmm, one more consideration for version A: `zu ! before(a[q], tmp) ba fes placed;` — could the parser have trouble with `!` followed by an identifier then `(`? `¬ <Boolean primary>` where Boolean primary is a function designator `before(a[q],tmp)`. Fine.

Alternatively I could use the for statement's while-element to make it prettier, but let's keep it explicit with labels.

Hmm, hold on. Let me reconsider something important: the label scoping. Labels behave as though declared in the head of the smallest embracing block. In the sort procedure body, the labels `outer:`, `inner:`, `placed:` are declared in the sort body block (which acts like a block). But careful: the report says "In this context a procedure body must be considered as if it were enclosed by ova and eki and treated as a block." So labels inside the procedure body are local to the body. But what about labels inside the `ova ... eki` compound statement within the body? The compound statement isn't a block, so labels there belong to the body block. Fine either way.

Now, there's another consideration: the sort procedure is called twice. Each call re-enters the body block; locals p, q, tmp are re-initialized (undefined then assigned). Fine.

Now — a big question: does the implementation handle recursive/double expansion of a procedure with the same body correctly? Yes presumably.

Another potential issue: `mib sort (a, n, before); gos a; kam n; hep mib before;` — the specification part lists `gos a`, `kam n`, `hep mib before`. Each specifier followed by an identifier list and `;`. Good.

Now let me think again about whether specifying a procedure formal parameter as `hep mib before` might cause an issue with the translator: `<specifier> ::= ... | <type> mib`. Should be supported (the report's example uses `dol mib fct`).

Hmm, in the report example 1: `**mib** euler (fct,sum,eps,tim); **yor** eps,tim; **kam** tim; **dol mib** fct; **dol** sum,eps;`. Note `fct` is used as `fct(0)` and `fct(i)` inside euler. Exactly analogous to our `before`. 

Now, let's think about the `random` function and `sul`. Is there a risk the translator doesn't support `sul` for simple variables inside a procedure body? The notes mention own arrays' bounds must be constants, implying `sul` is supported generally. I'll use `sul kam state`.

Hmm, wait. Actually, there might be an issue: what if the translator treats a procedure body as a block and the own variable declaration is inside it, but the translator implements own variables as static storage — fine.

But here's a thought: what if the translator requires own declarations to appear in the block head and treats `ova sul kam state;` correctly? Yes, `ova sul kam state; ...` is a block head with one declaration.

Alternatively, I could avoid `sul` by... hmm, there's no other way to have persistent state declared inside the function. Unless: use a dummy/label trick? No. `sul` is the way. The task explicitly says the state must be declared inside the function itself, which suggests `sul`.

Hmm, wait. Actually, maybe the intended approach is different: maybe the implementation makes ALL locals in a procedure body persist? No — the report says non-own declared variables are undefined on re-entry. So `sul` is required.

Let me now also double check: the task says "It keeps an integer state that must survive between calls; that state must be declared inside the function itself, not as a variable of the main program or of any enclosing block." Yes → `ova sul kam state;` inside the body.

Now let me write the final program text carefully, with the file ending with a newline.

One more consideration: should the main program be a block (`ova ... eki`) or could it be plain statements? "A program is a block or compound statement which is not contained within another statement". So the program must be a block or compound statement — we can't just have bare declarations and statements at top level. So wrap everything: `ova <declarations>; <statements> eki`.

Let me write it:

```tarn
ova kam i;
gos a[1:20];

kam mib random (restart); hep restart;
ova sul kam state;
    zu restart ba fes restartstate;
    state := (25173 * state + 13849) % 65536;
    random := state;
    fes randomend;
restartstate: random := 1;
randomend:
eki

hep mib less (x, y); kam x, y;
ova less := x < y eki

hep mib modless (x, y); kam x, y;
ova modless := (x % 100 < y % 100) | ((x % 100 == y % 100) & (x > y)) eki

mib sort (a, n, before); gos a; kam n; hep mib before;
ova kam p, q, tmp;
    p := 2;
    outer: zu p <= n ba ova
        tmp := a[p];
        q := p - 1;
        inner: zu q < 1 ba fes placed;
        zu !before (a[q], tmp) ba fes placed;
        a[q+1] := a[q];
        q := q - 1;
        fes inner
    eki
    placed: a[q+1] := tmp;
    p := p + 1
eki

random (jiv);
tiv i := 1 nep 1 lum 20 ra a[i] := random (kuz);
sort (a, 20, less);
tiv i := 1 nep 1 lum 20 ra ova emitn (1, a[i]); emits (1, "\n") eki
sort (a, 20, modless);
tiv i := 1 nep 1 lum 20 ra ova emitn (1, a[i]); emits (1, "\n") eki
```

Wait, there's a problem in the sort body: after the outer compound statement `ova ... eki`, I have `placed: a[q+1] := tmp;` and `p := p + 1` and then `eki`. But the `outer:` label labels the if statement whose unconditional statement is the compound statement. After the compound statement, execution continues with `placed: ...`. Good. And the compound statement ends with `fes inner` as its last statement — but since we always jump away from it (fes inner), the `eki` is just a syntactic terminator. Fine.

Hmm, but hold on: what if `before` is such that... no, the loop always eventually terminates since q decreases.

Hmm, wait. There's an issue: after the inner loop's `fes inner`, we jump to `inner:` which is the label of the first if statement inside the compound statement. But `inner:` labels a statement inside the compound statement `ova ... eki`. Jumping into a compound statement is allowed (go to can lead into a compound statement: "A go to statement may, however, lead from outside into a compound statement" — and within the same block, obviously).

Now, let me reconsider: is it OK that the labels `outer`, `inner`, `placed` are inside the compound statement which is inside the procedure body? Yes.

Hmm, but here's a concern: `outer:` and `inner:` and `placed:` — these are identifiers. Could `outer` be problematic? No keywords match.

Now let me reconsider a potential parsing issue: `zu q < 1 ba fes placed;` — hmm, `zu <Boolean expression> ba`. The Boolean expression is `q < 1`. Then `ba`. Fine.

Now `zu !before (a[q], tmp) ba fes placed;` — fine.

Now, another important check: the assignment `a[q+1] := a[q]`. Left part variable, right part variable of type kam. Fine.

Next: `random (jiv);` — the procedure statement. Fine.

Next: `tiv i := 1 nep 1 lum 20 ra a[i] := random (kuz);` — the for clause controls `i` of type kam (must `i` be declared? "Apart from labels and formal parameters of procedure declarations and with the possible exception of those for standard functions, all identifiers of a program must be declared." So `i` must be declared — yes, `ova kam i;` in the block head. And `a` declared as gos. Good.

Do the standard functions and standard procedures (emitn, etc.) need declaration? No: "Available without declaration".

Now, one thing I should double check: `emitn (1, a[i])` — is `emitn` a procedure identifier with formal parameters? As an actual parameter it's an expression. Fine. Note that emitn is presumably declared with empty formal parameter part? Doesn't matter; the standard procedures are predeclared.

Hmm, but here's a thought: what if the standard procedures are predeclared in an outer scope such that our block's declarations shadow... no issue.

Now, another consideration about `emits (1, "\n")`: the notes say strings use C-style escapes and `"` quotes. `"\n"` is a proper string. Good.

Now let's reconsider the risk with `==`. In the notes: `≡` typed as `==`. So `x % 100 == y % 100` is an equivalence relation. Since ≡ has the lowest precedence, I've parenthesized. Good.

Wait, but actually there's another subtlety with ≡: the function table for b1 ≡ b2 is standard equivalence. Fine.

Hmm, but what about using `=` instead? The notes table doesn't list `=` mapping to anything special; `<relational operator> ::= < | ≤ | = | ≥ | > | ≠` — `=` is equality, and in the Boolean expression syntax, `<relation> ::= <simple arithmetic expression> <relational operator> <simple arithmetic expression>`. So `=` is a relational operator with the second-highest precedence (after arithmetic). Using `=` would be safer precedence-wise but `==` is fine with parens. Hmm, which one does the implementation use for equality? The notes say `≡` is typed as `==`. And `=` typed as itself: "All other symbols (+ - / < = > , . : ; := ( ) [ ]) are typed as they appear in the report." So `=` is the relational equality. Both work. I'll use `=` for equality inside the modless function — hmm, but wait: is there a risk that the translator treats `==` differently... The notes explicitly map `==` to ≡. Either is fine; I'll use `=` since it has higher precedence and reads as "equals". Hmm, but hold on: is there any risk that `x % 100 = y % 100` gets confused with something? No.

Actually, let me use `==`? Hmm. Let me think about which is less risky. If the translator maps `=` to relational equality, then `x % 100 = y % 100 & x > y` parses as `(x%100 = y%100) & (x>y)`? Precedence: relational (second) is looser than arithmetic but tighter than ¬, ∧, ∨. So `A = B & C` → `(A = B) & C`. That works without parens. But I'll add parens anyway for clarity and safety. I'll use `=` with explicit parentheses.

Hmm, hmm. But wait: what if the translator, following the notes, treats `==` as ≡ — and someone reviewing... whatever. Both are valid. Let me use `==` since it's the "equivalence" and wrap in parens, OR use `=`. I'll go with `=` — no wait. Let me think once more.

Actually there's a subtle danger with `=`: in the notes' table of typed symbols, `=` appears both as a relational operator and as part of `:=`. The parser handles `:=` for assignment. In `modless := (x % 100 = y % 100) & ...`, we have `modless := (...)` then `&`. Fine.

I'll use `=` for equality in the Boolean expression. Hmm, but the task statement says "x mod 100 equals y mod 100" — equality. Both `=` and `==` express it (equivalence of two Booleans is the same as equality here since both operands are Booleans... wait no, `x%100 == y%100` — the operands are integers, not Booleans. If `==` is ≡ (equivalence), does it apply to integer operands? The report says the ≡ operator is a logical operator whose operands are Boolean terms (`<implication> ::= <Boolean term> | <implication> ⊃ <Boolean term>`, `<Boolean term> ::= <Boolean factor> | ...`, `<Boolean factor> ::= <Boolean secondary> | <Boolean factor> ∧ <Boolean secondary>`, `<Boolean secondary> ::= <Boolean primary> | ¬<Boolean primary>`, `<Boolean primary> ::= <logical value> | <variable> | <function designator> | <relation> | (<Boolean expression>)`).

So the operands of ≡ must be Boolean primaries — but a `<variable>` is a Boolean primary, and if the variable is an integer variable, then... "Variables and function designators entered as Boolean primaries must be declared hep". So using `==` (≡) on integer variables would violate the type rules! The translator might reject `(x % 100 == y % 100)` because x%100 is not hep.

Hmm, is `(x%100 == y%100)` even syntactically a valid Boolean expression? `<Boolean primary> ::= ( <Boolean expression> )`, and `<Boolean expression> ::= <simple Boolean> | ...`, `<simple Boolean> ::= <implication> | ...`, down to `<Boolean factor> ::= <Boolean secondary> ::= <Boolean primary> ::= <relation>`, and `<relation> ::= <simple arithmetic expression> <relational operator> <simple arithmetic expression>`. The relational operators include `=` but NOT `≡`. So `==` cannot appear as a relation. Therefore `(x%100 == y%100)` would be parsed as `( <Boolean expression> )` where the Boolean expression is `x%100 == y%100`... and the innermost would need to be a Boolean primary = variable or relation. `x % 100 == y % 100` is not a relation (since `==` isn't a relational operator) — so it'd be a parse error, or the translator might treat `==` as a relation anyway if lenient.

Conclusion: use `=` for integer equality. 

So: `modless := (x % 100 < y % 100) | ((x % 100 = y % 100) & (x > y))`.

Wait, but careful — is `(x % 100 = y % 100)` parsed as a Boolean primary `( <Boolean expression> )`? Yes, since it contains a relation. Good.

Great catch. Use `=`.

Similarly, in `less`, `x < y` is a relation. Good.

Now, let me reconsider the `!` operator: `<Boolean secondary> ::= <Boolean primary> | ¬ <Boolean primary>`. `!before(a[q],tmp)` — `¬ <Boolean primary>` where the primary is a function designator. Good.

Now let me reconsider: could there be an issue with `zu !before (a[q], tmp) ba fes placed;` if the translator's if-clause parsing... no, `zu <Boolean expression> ba`.

Now let me think about whether the translator would have trouble with the `random` procedure being both a function designator name and used as a statement. Also, the name `random` — is it a reserved word in the translator's C output generation? Hmm! The translator translates to C. If it generates C code, `random` might collide with the C library function `random()`! That could cause a compile error or conflict... Hmm. In C, `random()` is a POSIX function. If the translator generates a C function named `random`, it might conflict with the system declaration (implicit declaration conflict → warning or error). Hmm, this is a real risk but I can't control it entirely — the task says "Write an integer function random". So the task explicitly requires the function to be named `random`. The implementation presumably handles it (maybe by prefixing user identifiers). Since the task demands the name `random`, I'll use it.

Similarly `less` — not a C library function. `modless` fine. `sort` — hmm! `sort` could conflict with... in C there's no standard `sort` (qsort is). `sort` is fine. But wait, if the translator generates C functions named `sort`, no conflict with the standard library. OK.

Now, one more consideration: the translator might require that identifiers used as procedure names are distinct from C keywords etc. Fine.

Let me now double check the declaration ordering issue: In the main block head, I declare `kam i; gos a[1:20];` then the procedure declarations. But `sort`'s body references `before` (formal) and... does it reference anything non-local? Let's check: `a`, `n`, `before` are formals; `p`, `q`, `tmp` are locals. No non-local references. 

`less`'s body references `x`, `y` (formals) and `less` (non-local: the procedure identifier in the main block). Good — `less` must be declared, which it is.

`random`'s body references `restart` (formal) and `state` (local, own). Good.

The main statements reference `i`, `a`, `random`, `less`, `modless`, `sort`, and standard `emitn`, `emits`. All declared/available.

Hmm, one issue: in the main block, the identifier `less` is declared as a procedure. And `sort`'s body uses `before` which gets replaced by `less`. Fine.

Now, what about the "systematic renaming" the report mentions for conflicts? E.g., when expanding `sort`, the formal `a` is replaced by the actual `a`; no conflict. When expanding `less` inside sort's body, the formals `x`, `y` are replaced by `a[q]`, `tmp`. Wait — actually the replacement is the other way: in less's body, `x` → `a[q]` and `y` → `tmp`. There are no other `x` or `y` in less's body. Good.

Hmm, but careful: what if the translator, when doing name replacement, renames identifiers... "Possible conflicts between identifiers inserted through this process and other identifiers already present within the procedure body will be avoided by suitable systematic changes of the formal or local identifiers involved." Fine.

Now let me think about whether the translator handles the case where a procedure with formal parameters is expanded twice with different actual parameters. Standard. Fine.

Now, let me reconsider one thing: the task says "call random(true) once". In Tarn, `true` isn't a keyword, so I use `jiv`. Right.

Another thought: should I use a variable to hold the result instead of calling random(jiv) as a bare statement? `random(jiv);` as a procedure statement is fine. But hmm — could the translator complain that a procedure statement's procedure has a value... no.

Hmm, one more consideration: what if the translator requires that function designators with a value be used only in expressions, and a bare procedure statement call is fine anyway? Yes fine.

Let me also consider: does the translator perhaps require the `sort` procedure's formal `n` to be specified? Yes, and I did: `kam n`.

Let me now write the final code neatly, and double check every token.

Also: I should double check the for statement's controlled variable type. `i` is kam. For list `1 nep 1 lum 20`. The step-until element semantics: V := A (1); test `(V-C)*sign(B) > 0` i.e. (V-20)*1 > 0. So loops for V=1..20, with the statement executed 20 times. Good.

Final check on output format: "Print the 40 numbers in this order, one per line." Our output: for each number, `emitn` writes "num " then we write "\n". So each line has the number followed by a space. Acceptable.

Let me write it out.

Actually, hold on. Let me reconsider one thing about `emitn (1, a[i])`. What if the translator's predeclared standard procedures are declared in an implicit outer block, and our main block declares... no conflict.

But here's a thought: what if the translator predeclares `emitn` etc. as procedures with a specific number of formal parameters, and requires... fine.

One more: what if the translator requires a `stop` at the end? Not required; the program terminates when the block ends.

Let me write the final answer.

Actually, let me reconsider the structure of `random`'s body once more. An alternative that avoids labels: use the arithmetic if-clause or just:

```
kam mib random (restart); hep restart;
ova sul kam state;
    zu restart ba fes rst;
    ...
```

I'll keep the labeled version.

Hmm, but one thing: is it OK to have a dummy statement at the very end of a block, i.e., `rndend:` followed by `eki`? The report's dummy statement example: `**ova** ....; John: **eki**` — shows a label at the end of a block before eki. So yes.

Also `outer:` followed by the if statement on the next line — a label labelling the following statement. Fine.

Let me also think: should I worry that the translator might not allow a go to that jumps forward out of a compound statement into the enclosing block (from `fes placed` inside the `ova...eki` to `placed:` outside)? "A go to statement may, however, lead from outside into a compound statement" — and within the same block, jumping between statements is always allowed. The report's restriction is only about going into blocks. Fine.

Hmm, but wait: there's a subtlety. `fes placed` inside the compound statement jumps to a label in the enclosing procedure-body block. That's a normal jump within the same block. Fine.

Now, let me reconsider: is the compound statement `ova ... eki` inside the if statement being a `<compound statement>` or could it be parsed as a `<block>`? A block requires at least one declaration in the head: `ova kam p,q,tmp; ...` — that's the outer one. The inner `ova tmp := a[p]; ...` starts with an assignment, so it's a compound statement. Good.

Final answer below. Let me write out the complete program carefully with consistent indentation.

One more paranoid check on `hep mib less (x, y); kam x, y;` — the specifier list: `kam x, y;` where `<type list> ::= <simple variable> | <simple variable> , <type list>`. Good.

And for `mib sort (a, n, before); gos a; kam n; hep mib before;` — `<array declaration> ::= gos <array list>` where `<array list> ::= <array segment> | <array list> , <array segment>`, and `<array segment> ::= <array identifier> [ <bound pair list> ] | <array identifier> , <array segment>`. Hmm! Interesting: the array segment can be just an identifier without bounds: `<array identifier> , <array segment>` — so `gos a, b, c[7:n, 2:m]` means a, b, c... hmm, wait: `gos a, b, c [7:n, 2:m], s[-2:10]` — this declares a, b, c[...] as arrays? Per the syntax: `<array segment> ::= <array identifier> [ <bound pair list> ] | <array identifier> , <array segment>`. So `gos a, b, c[7:n, 2:m], s[-2:10]` parses as array list = `a` , ( `b` , `c[7:n,2:m]` ) , `s[-2:10]`? Since `<array list> ::= <array segment> | <array list> , <array segment>`, we have segments: `a`, then `b , c[7:n,2:m]` is one array segment? Hmm, ambiguous: `a` could be a segment with no bounds. Hmm, this is the ALGOL 60 convention where an array segment without bounds means a 1-dimensional array with unspecified bounds?? Actually in ALGOL 60, array declarations require bounds. Here the report's syntax allows `<array identifier>` alone as an array segment — maybe meaning an array with no bounds given (deferred?). That's odd but it's what the syntax says. Anyway, I always give bounds. `gos a[1:20];` and `gos a;` — I'll use `gos a;` in the sort heading (no bounds, as in the report's examples like `**gos** a;` in the procedure headings). Since the report's own examples do that, the translator supports it. Good.

OK also: in the sort heading, should the array formal be `gos a;`? Report examples: `**gos** a;` in procedure headings — yes (e.g., Transpose). Good.

Write final.

Let me write the program text:

```tarn
ova kam i;
gos a[1:20];

kam mib random (restart); hep restart;
ova sul kam state;
    zu restart ba fes rndset;
    state := (25173 * state + 13849) % 65536;
    random := state;
    fes rndend;
rndset: random := 1;
rndend:
eki

hep mib less (x, y); kam x, y;
ova less := x < y eki

hep mib modless (x, y); kam x, y;
ova modless := (x % 100 < y % 100) | ((x % 100 = y % 100) & (x > y)) eki

mib sort (a, n, before); gos a; kam n; hep mib before;
ova kam p, q, tmp;
    p := 2;
outer: zu p <= n ba ova
        tmp := a[p];
        q := p - 1;
    inner: zu q < 1 ba fes placed;
        zu !before (a[q], tmp) ba fes placed;
        a[q+1] := a[q];
        q := q - 1;
        fes inner
    eki
placed: a[q+1] := tmp;
    p := p + 1
eki

random (jiv);
tiv i := 1 nep 1 lum 20 ra a[i] := random (kuz);
sort (a, 20, less);
tiv i := 1 nep 1 lum 20 ra ova emitn (1, a[i]); emits (1, "\n") eki
sort (a, 20, modless);
tiv i := 1 nep 1 lum 20 ra ova emitn (1, a[i]); emits (1, "\n") eki
```

Hmm, wait. I need to double check the `inner:` label placement. `inner:` labels the statement `zu q < 1 ba fes placed;` — an if statement. And `fes inner` jumps there. Good.

Hmm, but hold on: `<label>: <basic statement>` — labels can prefix basic statements. And within a compound statement, statements can be labelled. Fine.

Now, another consideration: does the translator support labels that are followed by a newline before the statement? "Typographical features such as blank space or change to a new line have no significance." Fine.

Let me reconsider the possibility that the translator might be strict about a label being immediately adjacent... no.

Now let me think about whether `sort (a, 20, less)` might be ambiguous with a function designator in a way that breaks. In statement position, the parser sees identifier `sort` then `(`. It should parse as a procedure statement. But hmm — what if the parser first parses `<assignment statement>` requiring `:=`? It would backtrack. Standard implementations handle this.

One more paranoid thought about `random (jiv);` — since `random` is declared as `kam mib`, a function designator. As a procedure statement, it's fine.

Hmm, but what if the translator's statement parser requires a procedure statement's procedure to be a "procedure" (declared with `mib` without a type)? No, it should be fine.

Alternatively, to be extra safe, I could write `random (jiv)` in a way that's definitely a procedure statement... it already is.

Now let me reconsider: is there any chance the translator complains about the identifier `state` being own and used... no.

Let me reconsider the possibility that the translator doesn't support `sul` on simple variables and instead... no, I'll trust it.

Actually, hmm, wait. Let me reconsider the own variable semantics once more. The report: "A declaration may be marked with the additional declarator sul. This has the following effect: upon a reentry into the block, the values of own quantities will be unchanged from their values at the last exit, while the values of declared variables which are not marked as own are undefined."

So own quantities keep their values. Good — that's exactly what we need for `state`.

One risk: what if the translator implements own variables as static C variables and initializes them to 0 — fine.

Another risk: what if the translator treats a procedure body as a block that is re-created on each call, and own variables inside get... static. Fine.

I'm fairly confident. Let me also think about whether to add a `vix` comment or notes. Not needed. Actually, maybe I should keep the program free of comments to minimize risk. Yes.

Final formatting: the file must end with a newline. The fenced code block will include a trailing newline before the closing fence.

Let me do one final review of token-level details:

- `25173 * state + 13849` — fine.
- `%` for integer division.
- `65536`.

Also, hmm: `state := (25173 * state + 13849) % 65536;` — assignment of kam expression to kam procedure... no, to `state` (kam). Fine.

- `random := state;` — procedure identifier in left part; type kam; expression kam. Good.

Let me reconsider: `<left part> ::= <variable> := | <procedure identifier> :=`. And `<left part list> ::= <left part> | <left part list> <left part>` — interesting, multiple left parts are juxtaposed?! `s:=p[0]:=n:=n+1+s` in the examples. So `random := state` is fine.

Hmm, careful: `<left part list> ::= <left part list> <left part>` with juxtaposition — this means `random := state` could be ambiguous?? `<left part> = <procedure identifier> :=` then the expression `state`. But could the parser try to see `state` as another left part? It needs `:=` after it. No. Fine.

But here's a real worry: in `random := state;` the parser must decide whether `random` starts a left part list. Yes.

OK. One more: in `less := x < y` — left part `less :=`, then Boolean expression `x < y`. Good.

Final answer. Actually, let me reconsider whether to write `a[i] := random (kuz)` inside the for statement — the for statement's controlled variable is `i`, and inside the statement we also index `a[i]`. Fine.

Let me also double check: could `tiv i := 1 nep 1 lum 20 ra a[i] := random (kuz);` be misparsed? The for list element is `1 nep 1 lum 20` (step-until). Then `ra`. Then the statement. Good.

I'm also wondering whether I should declare `n` in main and pass it, but no.

One more thought on the second sort: since it's the same array `a`, after the first sort it's in ascending order; the second sort re-sorts by the mod-100 criterion. Insertion sort works on any strict order. Good.

Final program. Let me write it with clean indentation.

Actually, one more consideration about the label `rndend:` being at the end of the random body block, followed by `eki`. Then the next token is `hep mib less...`. The parser: after the dummy statement (empty), it sees `eki` ending the block, then a new declaration. Good.

Hmm, but there's a subtle issue: could the parser interpret `rndend:` + `eki` differently — e.g., as a labelled dummy statement? Yes, that's what it is. Fine.

Actually, let me remove the trailing label to be safe? If I write:

```
    state := ...;
    random := state;
    fes rndend
rndset: random := 1
eki
```

Then the body ends after `random := 1` and `eki` closes the block. This removes the empty-statement edge case. Let me do that — cleaner. So:

```
kam mib random (restart); hep restart;
ova sul kam state;
    zu restart ba fes rndset;
    state := (25173 * state + 13849) % 65536;
    random := state;
    fes rndend
rndset: random := 1
eki
```

Here `fes rndend` jumps to the end of the block (exiting via eki). Good. And the last statement of the block is `random := 1` (an assignment), no trailing `;`. 

Wait — careful: `fes rndend` as the last statement before the block ends. When we jump to rndend, we're at the end of the block, so `eki` exits. Good.

Hmm, but is it weird that the block's last statement is followed directly by `eki` without a `;`? `<compound tail> ::= <statement> eki` — yes, allowed. Good.

Let me finalize.

Also, in the main block, the last statement is the for statement ending with `;` then `eki`. Fine.

Double-check the sort block ends: `... p := p + 1` then `eki`. Good.

Final answer:

```tarn
ova kam i;
gos a[1:20];

kam mib random (restart); hep restart;
ova sul kam state;
zu restart ba fes rndset;
state := (25173 * state + 13849) % 65536;
random := state;
fes rndend;
rndset: random := 1
eki

hep mib less (x, y); kam x, y;
ova less := x < y eki

hep mib modless (x, y); kam x, y;
ova modless := (x % 100 < y % 100) | ((x % 100 = y % 100) & (x > y)) eki

mib sort (a, n, before); gos a; kam n; hep mib before;
ova kam p, q, tmp;
p := 2;
outer: zu p <= n ba ova
tmp := a[p];
q := p - 1;
inner: zu q < 1 ba fes placed;
zu !before (a[q], tmp) ba fes placed;
a[q+1] := a[q];
q := q - 1;
fes inner
eki
placed: a[q+1] := tmp;
p := p + 1
eki

random (jiv);
tiv i := 1 nep 1 lum 20 ra a[i] := random (kuz);
sort (a, 20, less);
tiv i := 1 nep 1 lum 20 ra ova emitn (1, a[i]); emits (1, "\n") eki
sort (a, 20, modless);
tiv i := 1 nep 1 lum 20 ra ova emitn (1, a[i]); emits (1, "\n") eki
```

Hmm, `fes rndend;` — I have a semicolon after it, then `rndset: random := 1` then `eki`. That's fine (`fes rndend; rndset: random := 1`).

Wait, is there a problem: `fes rndend;` followed by `rndset: ...`. The jump to rndend exits the block. Fine.

Hmm, but hold on: what about `<compound tail> ::= <statement> ; <compound tail>` — so after `fes rndend;` we have `rndset: random := 1` then `eki`. The compound tail = `fes rndend ; (rndset: random := 1 eki)`. Yes: `<statement> ; <compound tail>` where the final part is `<statement> eki`. Good.

Now let me reconsider the label indentation — irrelevant.

I'm a bit worried about one thing: the `inner:` and `outer:` labels are used once each; `placed:` once. Fine.

Let me reconsider whether `zu !before (a[q], tmp) ba fes placed;` could have an issue if the translator expands `before` → `(less)` making `(less) (a[q], tmp)`. We discussed. Moving on.

Hmm, actually — wait. Let me reconsider a potentially significant issue: the translation of `!before (a[q], tmp)`. If the translator expands by name and produces `(less) (a[q], tmp)`, and if the C generator treats `(less)` as a parenthesized expression... Let me consider an alternative that might be more robust: use the comparison function parameter in a form where the actual parameter passed is a procedure identifier and the call is written identically to the report's examples. In the report's Example 2 (RK), `FKT(xe,w,n,z)` — FKT is passed as an actual parameter and called with `FKT(...)`. So the pattern I use matches the report exactly. If the translator implements the report, it handles it. Good.

Final answer. Let me write it out one more time, cleanly formatted, with reasonable indentation.

Actually one more consideration on `emits (1, "\n")`: the notes say string quotes are typed as `"` and `"`. And inside strings, C-style escapes. So `"\n"` is a string with a newline. Good.

Done. Let me write the final answer.
