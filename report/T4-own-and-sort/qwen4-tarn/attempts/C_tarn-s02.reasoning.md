# Reasoning of qwen4:35b-a3b · C_tarn · T4 · sample 2

The model's thinking, as returned by Ollama, unedited.

## Round 0

We need to write a Tarn program following the reference language (Tarn) with the implementation notes.

Key challenges:
1. An integer function `random` with one Boolean parameter `restart`. It keeps an integer state that must survive between calls; state declared inside the function itself (own, i.e., `sul kam state` inside the procedure body — but wait, the state must survive between calls, so it needs `sul` (own) declaration inside the function body). The function returns an integer, so the procedure declaration must begin with a type declarator: `kam mib random (restart);` — the type declarator as very first symbol, and the procedure identifier assigned in the body: `random := ...`.

Note: implementation notes say every formal parameter must be specified in the heading's specification part.

Also: "The bounds of an own array (an array declared with sul) must be constants." Our state is a scalar own variable, fine. Actually, is `sul kam state` allowed as a type declaration inside the body? The body is a statement, and declarations must be in the block head... Hmm. In Tarn, declarations appear in block heads: `ova <declaration>; ... eki`. The procedure body is treated as a block: "In this context a procedure body must be considered as if it were enclosed by ova and eki and treated as a block." And identifiers declared within the body — "Identifiers in the procedure body which are not formal will be either local or non-local to the body depending on whether they are declared within the body or not."

So we can write the body as a block: `ova sul kam state; ...; eki` inside the procedure body. Like in the examples:

```
**mib** euler (fct,sum,eps,tim); **yor** eps,tim; **kam** tim;
**dol mib** fct; **dol** sum,eps;
...
**ova kam** i,k,n,t; **gos** m[0:15]; ...
...
**eki** euler
```

Wait — in Example 1, the procedure declaration is `mib euler (fct,sum,eps,tim); yor eps,tim; kam tim; dol mib fct; dol sum,eps;` then comment, then `ova kam i,k,n,t; gos m[0:15]; dol mn,mp,ds;` ... `eki euler`.

Hmm, interesting: so after the heading there's a comment (vix ... ; which is equivalent to ; per comment conventions), then the body which is an ova...eki compound. Then `eki` and then the procedure identifier `euler` as... hmm, that trailing `euler`? Actually at the end: `**eki** euler` — the `eki` closes the ova block, and then `euler` is a procedure statement? Hmm, that's a weird bit. Actually looking at the structure: the block head is `ova kam i,k,n,t; gos m[0:15]; dol mn,mp,ds;` then statements... then `eki` ends the compound, and then `euler`... Hmm. Actually I think the trailing `euler` after `eki` is part of the main program (a procedure statement calling euler)? No wait, in example 1 euler has 4 parameters. Hmm, the examples are somewhat sloppy. Let's not worry.

Let's look at Example 2's structure:

```
mib RK (x,y,n,FKT,eps,eta,xE,yE,fi); yor x,y; kam n;
hep fi; dol x,eps,eta,xE; gos y,yE; mib FKT;
vix comment;
ova gos z,y1,y2,y3[1:n]; ...
   mib RK1ST (...); ...; eki RK1ST;
... (statements)
eki RK
```

So the pattern: after the procedure declaration heading, the body starts with `ova ...; declarations; statements ...; eki` and then finally `eki` ... wait no. Let me carefully re-read Example 2.

```
**ova gos** z,y1,y2,y3[1:n]; **dol** x1,x2,x3,H; **hep** out;
    **kam** k,j; **sul dol** s,Hs;
    **mib** RK1ST (x,y,h,xe,ye); **dol** x,h,xe; **gos** y,ye;
        **vix** comment;
        **ova gos** w[1:n], a[1:5]; **kam** k,j;
            ...
        **eki** k
    **eki** j
**eki** RK1ST;
```

Hmm, so `ova` declarations ... then `mib RK1ST (...); ...` — wait, the procedure declaration heading is `mib RK1ST (x,y,h,xe,ye); dol x,h,xe; gos y,ye;` and then `vix comment;` then `ova gos w[1:n], a[1:5]; kam k,j; ...` the body, then `eki` closes the ova compound of the body, then... hmm, then `eki RK1ST;`.

Actually hold on. Let me count. In the RK1ST procedure body there are nested fors with `ova ... eki` pairs. Then:

```
                        w[k]:=y[k]+a[j]*z[k];
                        ye[k]:=ye[k]+a[j+1]*z[k]/3
                    eki k
                eki j
        eki RK1ST;
```

Hmm `eki k` closes the `ova` inside the k for loop? Actually there is one `ova` before those statements. Hmm, `eki k` and `eki j` — the labels k and j... Hmm, this is Example 2 which is known to be a bit sloppy/erroneous (the report notes typos). Anyway.

Then the top-level:

```
Begin of program:
    zu fi ba ova H:=xE-x; s:=0; eki ko H:=Hs;
    ...
    DD: tiv k:=1 nep 1 lum n ra yE[k]:=y3[k]
eki RK
```

So the outer structure: `mib RK (...); <specifications>;` then the body which is `ova ... ; declarations; ...; statements; eki` and then `eki RK`?? That doesn't parse cleanly either. It seems the report's examples have the procedure body as a block `ova ...; ...; eki` and then a trailing `procedure identifier` which is... maybe intended as a dummy? Actually maybe the trailing `eki` closes an implicit block created for the procedure body: i.e., the procedure body is treated as enclosed by ova and eki, and the writer wrote the body as `ova ...; ...; eki` where the final `eki` closes... no.

Whatever. The important thing is to write a program that compiles with the described translator. I need to be careful and produce something robust.

Let me now think about what the translator accepts. It's presumably an interpreter/compiler implementing this language with reasonable leniency. The safest approach: write a program with structure very similar to the examples in the report, using explicit declarations for everything, blocks for procedure bodies, etc.

Let me design the program.

### random function

```
kam mib random (restart);
    hep restart;
    ova sul kam state;
    ...
```

Hmm, wait. The problem: for a function designator, the value is defined by an assignment to the procedure identifier within the body. The assignment statement: `random := <arithmetic expression>`. But `random` as a left part variable requires that the type declarator appear as the very first symbol of the procedure declaration: `kam mib random (restart); ...`. Good.

But careful: the parameter `restart` is Boolean (hep). We need: if restart then state := 1, return 1; else state := (25173*state + 13849) mod 65536, return state.

Now, the state must survive between calls: declare `sul kam state` inside the function body. Per section 5, `sul` marks own quantities: "upon a reentry into the block, the values of own quantities will be unchanged from their values at the last exit, while the values of declared variables which are not marked as own are undefined."

But there's a subtlety: on first entry, the value of an own variable is undefined. The task says: "If restart is true, random sets the state to 1 and returns 1." So we always call random(true) first to initialize the state. Good.

Body:

```
kam mib random (restart);
    hep restart;
    ova sul kam state;
    zu restart ba ova state := 1; random := 1; eki ko ova state := (25173*state+13849)%65536; random := state; eki
eki random
```

Hmm, but how does the translator handle the procedure body? The body is a `<statement>`. If the body is a block `ova ...; declarations; statements; eki`, that's fine.

But wait: the assignment `random := 1` — the type of `random` as a procedure identifier: "The type associated with a procedure identifier is given by the declarator which appears as the first symbol of the corresponding procedure declaration". So `kam mib random(...)`. Good.

Also: assignment to a procedure identifier may only occur within the body of the procedure defining the value of a function designator. Good.

Now: does the translator implement `own` (sul) scalars in procedures correctly? Presumably. The task explicitly requires it, so presumably yes.

Hmm, but there's a catch: the `sul` declaration of state — is `sul kam state` valid as a type declaration in a block head? Syntax: `<type declaration> ::= <local or own type> <type list>`, `<local or own type> ::= <type> | sul <type>`. Yes.

Alternatively I could use the own declaration as `kam mib random(...)` with an own... no, the state must be inside the function.

Another approach: declare state as an own variable via `sul kam state` in the block head inside the body. That's the way.

Actually wait — there's a subtlety about how the body of a procedure with `ova ... eki` interacts. In the report's examples the procedure body is written as an ova...eki block whose head contains declarations, and the body's statements. Then after the `eki`, is there anything? In example 1: `... **eki** euler`. Hmm the trailing `euler` after the closing `eki`. Maybe that trailing identifier is intended as a "procedure statement" at top level? But it has 4 formal parameters (fct,sum,eps,tim), so it'd be a call with no actual parameter part. Hmm, `<procedure statement> ::= <procedure identifier> <actual parameter part>` with empty part — allowed. But calling euler with no parameters would be wrong. Maybe the report just has stray text. Let me check example 2's ending: `DD: tiv k:=1 nep 1 lum n ra yE[k]:=y3[k]\n**eki** RK`. Same pattern: `eki RK`. Hmm. So both examples end with `eki <procid>`. 

Maybe the intended reading: the procedure body is the block `ova D; D; ... S; S ...; eki` and then the procedure identifier following serves as a marker (like an "end procedure" label), similar to how some ALGOL 60 reports ended procedures. Actually in ALGOL 60, `procedure P; ...body...; P` — hmm, not standard. But maybe in Tarn the trailing identifier after the body block terminates the procedure declaration? Actually, thinking about it more: maybe the structure is:

`mib RK (...); specs; vix comment; ova gos z,...; ... statements ...; eki RK`

Hmm here `ova gos z,...` is the head of a block that is the procedure body; the block's last statement is `eki RK`?? That would be a dummy statement with label... no, `eki RK` — the `eki` closes and `RK` is a procedure statement.

I think it's just sloppiness in the original report (the examples in the actual report do have such quirks; e.g., in example 2 there's `H:=0.5*X` where X is undefined, and `zu (x+2.01*H-xE)>0)` with an extra paren). I'll not imitate that.

Let me write clean code. I'll structure each procedure as:

```
kam mib random (restart);
    hep restart;
    ova sul kam state;
        zu restart ba ova state:=1; random:=1; eki ko ova state:=(25173*state+13849)%65536; random:=state; eki
    eki random
eki
```

Hmm, wait: careful with the block structure. Let's define the procedure body as a block:

Block head: `ova sul kam state;` — then `<compound tail>` which is `<statement> ; <compound tail>` or `<statement> eki`.

So the body block is: `ova sul kam state; <statements> eki`.

Within, I want a conditional statement. Let me just write:

```
ova sul kam state;
    zu restart ba
        ova state := 1; random := 1; eki
    ko
        ova state := (25173*state+13849)%65536; random := state; eki
    eki
eki random
```

Hmm, wait: `<conditional statement> ::= <if statement> | <if statement> ko <statement> | ...`. So `zu B ba S1 ko S2` — is that valid? Yes: `<conditional statement> ::= <if statement> ko <statement>`.

But careful: the `ko` after S1 defines the successor. Fine.

But: is the block inside `zu ... ba ova ...; ...; eki ko ova ...; ...; eki` unambiguous for a simple recursive-descent parser? The statement `zu restart ba ova state:=1; random:=1; eki` — the compound statement `ova state:=1; random:=1; eki` is a statement. Then `ko` follows. OK.

Actually, there's a risk with `zu restart ba ova ...` : the `<if clause>` is `zu <Boolean expression> ba`. Parsing the Boolean expression `restart` then `ba`. Fine.

However, one concern: after the `ova` block head, we need at least one declaration followed by `;`. `ova state := 1; ...` — hmm! `ova state := 1;` would be parsed as a block head with declaration `state := 1`?? The block head syntax is `ova <declaration>` where `<block head> ::= ova <declaration> | <block head> ; <declaration>`. A type declaration `state := 1` is not a valid declaration, but a naive parser might try to parse `state` as a type... Hmm, this could be ambiguous. `ova` followed by something that's not a declaration is not in the grammar, so a parser would need backtracking. Risky!

Let's avoid a block whose head is not a declaration list. So instead of using `ova` for grouping statements, I should use parentheses or restructure. Hmm, but Tarn has no way to group statements other than ova...eki (compound) or blocks. Hmm.

Alternative: use if-then-else without blocks:

```
zu restart ba random := 1 ko random := state
```
Wait, but we need to set state first. Let's think:

If restart: state := 1; return 1.
Else: state := (25173*state+13849)%65536; return state.

Can we unify? If restart: we want state to become 1 and return 1. Note if state were 0, then 25173*0+13849 = 13849, mod 65536 = 13849. Not 1.

Alternative approach: use a conditional for state and then a common return:

```
ova sul kam state;
    zu restart ba state := 1 ko state := (25173*state+13849)%65536;
    random := state
eki random
```

Wait but when restart is true, state := 1 and random := 1 = state. When restart is false, state := new value and random := state. So `random := state` works in both cases! 

So the body is simply:

```
ova sul kam state;
    zu restart ba state := 1 ko state := (25173*state+13849)%65536;
    random := state
eki random
```

Hmm, but careful: `<conditional statement> ::= <if statement> ko <statement>`. Here `zu restart ba state := 1 ko state := (25173*state+13849)%65536`. Is this parsed as: if clause, then `state := 1` as unconditional statement, `ko`, then `state := (...)` as the statement S2? Yes. But wait, there's an ambiguity: `<if clause> ::= zu <Boolean expression> ba`. Boolean expression is `restart`, and `ba` terminates. Then S1 = `state := 1`? An assignment statement `<left part list> <arithmetic expression>`. `state := 1` then `ko`. Then S2 = `state := (25173*state+13849)%65536`. Then `;` then `random := state`. Then `eki`.

Hmm, but there's a possible parsing ambiguity in the Boolean expression: `zu restart ba state := 1 ko ...`. The Boolean expression is `restart` and then `ba` — since `ba` is a reserved word, the parser knows the Boolean expression ends there. Good.

But hold on: what about the possibility that `state := 1` where 1 is integer and state is kam — fine.

Now, is `random := state` a valid assignment to a procedure identifier? `<left part> ::= <variable> := | <procedure identifier> :=`. Yes. And it must occur within the body of the procedure. Yes.

Now, the type of the function: `kam mib random (restart);` with the type declarator as the very first symbol. Good.

Now the specification part: `hep restart;`. Per the implementation notes, every formal parameter must be specified. Good.

Now the question of whether the translator handles `sul kam state` inside the procedure body. The task says the state must be declared inside the function itself, so presumably the translator handles it.

Hmm, but wait. There's a subtlety with own variables and the body-as-block model. The report says "A declaration of an identifier is valid for one block... at the time of an entry into a block... all identifiers declared for the block assume the significance implied..." And `sul`: "upon a reentry into the block, the values of own quantities will be unchanged from their values at the last exit". So `sul kam state` in the body block: first entry state undefined (probably 0), subsequent entries keep last value. Since we call random(true) first, state := 1. Good.

Actually hmm, one risk: what if the translator treats a procedure body as a block that is entered/exited, and `sul` works. Let's trust it.

Another consideration: The type declaration syntax is `<type declaration> ::= <local or own type> <type list>`, and `<local or own type> ::= <type> | sul <type>`. So `sul kam state` works. Good.

### Sorting procedure

```
mib sort (a, n, before);
    kam n;
    gos a[?];  -- hmm
```

Problem: The array `a` is an actual parameter, which may be an array identifier or a procedure identifier. A procedure identifier is a quantity of kind "procedure". The report says: "A formal parameter which is used within the procedure body as an array identifier can only correspond to an actual parameter which is an array identifier of an array of the same dimensions." So we can specify `gos a` in the heading. But what about bounds? If we specify `gos a[1:n]`? The specification part: `<specifier> ::= wun | <type> | gos | <type> gos | tep | yat | mib | <type> mib`. So `gos a` — no bounds in the specifier. Bounds come from the actual array. Hmm, but for call by name, the actual array `a` has bounds given in the main program's array declaration, e.g. `gos a[1:20]`, so `a[k]` accesses work.

Hmm, but there's a subtlety with call-by-name for arrays: "Any formal parameter not quoted in the value list is replaced, throughout the procedure body, by the corresponding actual parameter, after enclosing this latter in parentheses wherever syntactically possible." So `a` in the body gets replaced by `(a)` — hmm, then `(a)[k]`? That would be weird but presumably the translator handles array name substitution or does proper binding. Let's just write it naturally: declare the formal as `gos a` and use `a[k]` in the body.

Hmm, but if the translator implements call by name textually, then the formal `a` in the body is replaced by the actual `a` which is an array identifier declared in the main program with bounds `[1:20]`. Then `a[k]` works. Good.

Actually, maybe simpler and safer: use the array as a call-by-name parameter and just index it. But what about bounds? The sorting procedure needs to know bounds. We pass `n` as the number of elements and sort a[1..n]. The main program's array will be declared `gos a[1:20]` so indices 1..20 valid.

Hmm, but a concern: if the translator requires actual arrays' bounds to be checked... Let's declare the main array as `gos a[1:20]` and pass it. Inside sort we use `a[i]` for i in 1..n. Good.

Now, the comparison: "a Boolean function before(x, y) that is true when x must come before y". So `before` is a procedure identifier formal parameter, specified as `hep mib before`? The specifier includes `mib` and `<type> mib`. So `hep mib before;` would specify that `before` is a Boolean function. Let's use that.

Hmm, careful: how does the translator handle a procedure identifier as an actual parameter passed by name and then called? In Tarn, `before(x,y)` in the body is a function designator with formal parameter list. Under call-by-name substitution, `before` in the body would be replaced by the actual procedure identifier, e.g., `less`. Then `less(x,y)` in the body becomes a call to the procedure `less`. But `less` is a procedure whose formal parameters are (x,y) — and here we'd be calling it with actual parameters (i,j) i.e., indices... Hmm, that's the tricky part.

This is the classic problem: passing a Boolean function as a procedure parameter. In Tarn, the actual parameter is a procedure identifier; when the sort body does `before(p,q)` where p,q are indices/values, that call is bound to the procedure `less` defined in the main program with formal parameters (x,y) of type kam, and then the call substitutes the values of p and q by name. That works under Tarn's call-by-name model.

So in the main program I need to define:

```
hep mib less (x, y); kam x, y;
    less := x < y
eki less
```

Hmm, wait: `hep mib less (x,y); kam x,y; <body>` — the type declarator for the function is `hep` (first symbol). Good.

And a second comparison function for the second sort:

```
hep mib modless (x, y); kam x, y;
    modless := (x%100 < y%100) | (x%100 == y%100 & x > y)
eki modless
```

Hmm, careful about operator precedence: `<` binds tighter than `&` which binds tighter than `|`. Per 3.4.6.1: first relational, then ¬, then ∧, then ∨, then ⊃, then ≡. So `x%100 < y%100 | x%100 == y%100 & x > y` parses correctly. But I'll add parentheses for clarity.

Note: `%` is the Tarn integer division operator (typed as `%`), and `÷` in report is `%`. Integer mod. Good, both operands kam type.

Hmm, but careful: `%` in C is the modulo operator; in Tarn, `a % b` = sign(a/b)*entier(abs(a/b)) truncated division. For positive values, same as C. Values from random are in [0, 65535], non-negative, so fine.

Now, about passing a procedure identifier as an actual parameter to a procedure: `<actual parameter> ::= ... | <procedure identifier>`. Good.

But here's a big concern: does the translator support passing a procedure identifier by name and calling it? The task explicitly asks for this design ("The order is given to the sorting procedure as a parameter: a Boolean function before(x,y)"), so presumably yes. The translator likely implements call-by-name via substitution (as in the report), which makes this work naturally.

Hmm, but there might be an issue: if the translator implements call-by-name by textual substitution, then inside `sort`, occurrences of `before` get replaced by the actual procedure identifier (e.g., `less` or `modless`). Then `before(p,q)` becomes `less(p,q)` where p, q are the sort's local variables (kam). Then the call to `less` substitutes p and q by name into `less := x < y`. Fine.

But another concern: recursion / nested procedure declarations. The sort procedure body contains `before(p,q)` calls; if `before` is replaced by `less`, and `less` is defined in the main program... under name substitution, that works.

Alternatively, maybe the translator implements procedures as closures/functions with environment binding. Either way, writing it naturally should work.

Now, a critical question: how does the translator know the number of parameters of a procedure passed as a procedure identifier? Under textual name replacement it doesn't matter — we write calls with the right number of arguments.

Let me now write the sorting algorithm. A simple selection sort:

```
mib sort (a, n, before);
    kam n; hep mib before; gos a;
    ova kam i, j, min, t;
        tiv i := 1 nep 1 lum n - 1 ra
            min := i;
            tiv j := i+1 nep 1 lum n ra zu before(a[j], a[min]) ba min := j ko 0;
            ...
```

Hmm, need to swap. Let's write:

```
mib sort (a, n, before);
    kam n;
    hep mib before;
    gos a;
    ova kam i, j, m, t;
        tiv i := 1 nep 1 lum n - 1 ra
            ova m := i;
                tiv j := i + 1 nep 1 lum n ra
                    zu before(a[j], a[m]) ba m := j ko 0
                eki j;
                t := a[i]; a[i] := a[m]; a[m] := t
            eki m
        eki i
eki sort
```

Hmm, wait: `tiv i := 1 nep 1 lum n-1 ra ova m := i; ...` — the block `ova m := i;` — here `ova` is followed by `m := i` which is an assignment statement, not a declaration. As discussed, this could be ambiguous for a parser expecting a block head. Let me avoid using `ova` for non-declaration grouping. Instead, declare all variables in one block head at the top and use plain statements separated by `;`.

But then, careful with the semantics of assignment to multiple left parts etc. Let's write it plainly:

```
mib sort (a, n, before);
    kam n;
    hep mib before;
    gos a;
    ova kam i, j, m, t;
        tiv i := 1 nep 1 lum n - 1 ra
            m := i;
            tiv j := i + 1 nep 1 lum n ra
                zu before(a[j], a[m]) ba m := j ko 0
            eki j;
            t := a[i]; a[i] := a[m]; a[m] := t
        eki i
    eki sort
```

Wait, but there's an issue: the outer block `ova kam i,j,m,t;` contains the for statement and then `eki`. And where does the `before` call go? `zu before(a[j], a[m]) ba ...` — the Boolean expression is `before(a[j], a[m])`, a function designator. Good.

Hmm, but here's a thought: if the translator implements call-by-name substitution, `before(a[j], a[m])` becomes e.g. `less(a[j], a[m])` — and `less` is a procedure defined in the main program with formal parameters (x,y) of type kam. Fine.

Hmm, but wait: is there a risk that the sort procedure's formal `before` gets replaced by `less` and then the call `less(a[j], a[m])` — under nested substitution `less`'s body does `less := x < y`, and now `less` refers to... hmm! The report says: "Any occurrence of the procedure identifier within the body of the procedure other than in a left part in an assignment statement denotes activation of the procedure." So in `less := x < y`, the left part `less` is an assignment target, not an activation. Good, no infinite recursion.

But hmm, if substitution is textual and `before` → `less`, and the body of sort contains `before(a[j],a[m])` → `less(a[j],a[m])`, that's an activation of procedure `less`. And `less`'s body is `less := x < y` where x,y replaced by name by `a[j]`, `a[m]`. So it evaluates `a[j] < a[m]`. 

Now, what about the sort being called twice with different comparison functions — fine.

Now the main program. Let's think about the overall structure:

```
<program> ::= <block> | <compound statement>
```

A block: `ova <declaration>; ... ; <statements> eki`.

The main program needs:
- procedures: random, sort, less, modless (function designators).
- array a[1:20] of integers.
- a loop to fill with random(false), then sort, print, sort again, print.

Printing: `emitr(1, x)` or `emitn(1, i)` writes value followed by space; `emits(1, "\n")` writes a newline. The task says "Print the 40 numbers in this order, one per line. Print only the numbers, no other text."

So for each number: `emitn(1, a[k]); emits(1, "\n")`. Since emitn writes value followed by a space, then a newline follows: "5 \n". Hmm, that would put a trailing space before each newline. Is that acceptable? Probably the checker trims or compares line by line. Risky but probably fine. Alternatively... hmm, can we avoid the space? `emitn` always writes value + space. So output lines would be "value \n". I think that's acceptable — most such tasks compare numerically or after trimming. But to be safe... there's no way to avoid the space with the given I/O procedures. Actually, could use `emitc`? No, that writes a character of a string, not a number.

So each line will have a trailing space. I'll accept it. Alternatively, I could print all numbers with emitn on one channel and newline via emits. That's what I'll do.

Hmm, one thought: maybe output "5 \n" vs "5\n" — the checker likely normalizes whitespace. Let's go.

Now the main program structure. Let's write:

```
kam mib random (restart);
    hep restart;
    ova sul kam state;
        zu restart ba state := 1 ko state := (25173*state+13849)%65536;
        random := state
    eki random;

hep mib less (x, y);
    kam x, y;
    less := x < y
eki less;

hep mib modless (x, y);
    kam x, y;
    modless := (x%100 < y%100) | (x%100 == y%100 & x > y)
eki modless;

mib sort (a, n, before);
    kam n;
    hep mib before;
    gos a;
    ova kam i, j, m, t;
        ...
    eki sort;

ova kam k, n;
    gos a[1:20];
    random(true);   -- hmm, do we need to call it? The task says "call random(true) once"
    tiv k := 1 nep 1 lum 20 ra a[k] := random(false);
    n := 20;
    sort(a, n, less);
    tiv k := 1 nep 1 lum 20 ra emitn(1, a[k]); emits(1, "\n");
    sort(a, n, modless);
    tiv k := 1 nep 1 lum 20 ra emitn(1, a[k]); emits(1, "\n")
eki
```

Wait, careful: `random(true)` as a procedure statement. The procedure `random` has a formal parameter `restart` of type hep, specified `hep restart`. The actual parameter `true`? No — in Tarn, logical values are `jiv` and `kuz`. So `random(jiv)`.

Hmm, and `random(jiv)` as a procedure statement: `<procedure statement> ::= <procedure identifier> <actual parameter part>`. That's fine, and the function value assigned to `random` is discarded (it's a procedure statement not a function designator). But careful: the report says assignment to a procedure identifier may only occur within the body. And using `random` as a procedure statement just calls it. Fine.

Now the declaration structure of the main program: a `<program>` is a `<block>`, whose head is a declaration list separated by `;` and ending with `;` before the first statement? Let's check the syntax:

```
<unlabelled block> ::= <block head> ; <compound tail>
<block head> ::= ova <declaration> | <block head> ; <declaration>
<compound tail> ::= <statement> eki | <statement> ; <compound tail>
```

So: `ova D1; D2; D3; S1; S2; ... S ekI`. Note that after the last declaration there's a `;` (from the block head rule requiring `<block head> ;`), then the compound tail.

Now, a big issue: in Tarn, procedure declarations are part of the declaration list in the block head. So the main program's block head contains: `kam mib random(restart); hep restart;` then `hep mib less(x,y); kam x,y;` etc. Each procedure declaration is `<procedure identifier> <formal parameter part> ; <value part> <specification part>` and then the body follows as a statement. So in the declaration list, a procedure declaration's body is a statement — which means the declaration list and the statement list interleave! Like in the examples: `mib RK (...); specs; <body>` where the body is the statement `ova ...; ...; eki`.

Hmm, so the block head parse: after `ova`, parse a declaration. The procedure declaration `kam mib random(restart); hep restart;` — but wait, the declaration `kam mib random (restart);` — the `<procedure declaration> ::= <type> mib <procedure heading> <procedure body>`. The heading is `<procedure identifier> <formal parameter part> ; <value part> <specification part>`. The value part is empty here, and the specification part is `hep restart;`. So the declaration is `kam mib random(restart); hep restart;` followed by the body.

So in the block head list, we have procedure declarations interleaved with their bodies. And `<block head> ::= <block head> ; <declaration>` — so declarations are separated by `;`. The procedure declaration itself contains `;` internally (after the formal parameter part and after each specifier line).

This is where the grammar gets messy for a parser, but presumably the translator handles it. To be safest, maybe I should structure the main program to minimize ambiguity: put procedure declarations first, each with its body being an `ova ...; ...; eki` block? Hmm, but then the body block's closing `eki` — would the parser confuse it with the main block's `eki`? Let's see: main block head: `ova <proc decl 1> ; <proc decl 2>; ... ; <statements> eki`. Each proc decl ends with its body. If the body is `ova ...; D; S; ...; eki`, that's balanced. Then after the last proc decl body, a `;`? Hmm, `<block head> ::= <block head> ; <declaration>` requires a `;` between declarations. But a procedure declaration doesn't end with `;` (the body is a statement, and `<compound tail> ::= <statement> ; <compound tail> | <statement> eki` — statements are separated by `;`).

So actually within a block: `ova D1; D2; ...; Dn; S1; S2; ...; Sk eki` where the D's and S's are all just separated by `;`. Procedure declarations are "declarations" but their bodies are statements, so in effect the sequence is just a flat list of items separated by `;`, ending with `eki`. That's a lenient grammar. A recursive-descent parser with backtracking could handle it.

Given the report's examples put procedure declarations at the start of a block and then statements, I'll follow that pattern.

To reduce risk, I could put each procedure's body as an `ova ...; ...; eki` block, making the structure explicit and balanced. Like:

```
ova kam mib random (restart); hep restart;
    ova sul kam state;
        ...
    eki random;
hep mib less (x,y); kam x,y;
    ova less := ...
```

Hmm, no. Let me think about what's cleanest.

Option: Write the main program as a block:

```
ova kam mib random(restart); hep restart;
   <body>
   eki random;
...
```

Hmm, actually let's reconsider: is the body of a procedure declaration necessarily a statement that could be an `ova ...; ...; eki` block? Yes: `<procedure body> ::= <statement> | <code>`, and a block is a statement. So:

```
kam mib random (restart);
    hep restart;
    ova sul kam state;
        zu restart ba state:=1 ko state:=(25173*state+13849)%65536;
        random:=state
    eki random
```

Wait — careful! Here the body block is `ova sul kam state; <statements> eki`. Then the last statement inside is `random := state`. Then `eki`. Then... do we need a `;` after? The block head rule `<block head> ::= <block head> ; <declaration>` suggests declarations separated by `;`, and `<compound tail> ::= <statement> ; <compound tail>`.

If the parser is lenient (just reads items separated by `;` and stops at `eki` for the block end), then it's fine.

Hmm, but there's a real risk: after `random := state` inside the body block, we have `eki` closing the body block, and then the parser needs to know that the procedure declaration is complete and the next item follows. If the parser treats the whole thing as a flat list, then it just continues.

I think the cleanest is to follow the report's examples closely: procedures declared in the block head of the main program, bodies as statements.

Let me consider how a typical implementation of Tarn (this is from the 1977 report "Tarn" by H.B. Rimrott? Actually this is a well-known obscure language) — there is an actual implementation? I recall "Tarn" by M. J. L. ... Hmm. Actually, I believe this is from a 1976/1977 report by ... The task seems generated to test code writing in a spec'd language, with an actual translator implementation possibly written by the benchmark author. Let's just write clean, conventional code.

Let me now write the full program carefully.

```
kam mib random (restart);
    hep restart;
    ova sul kam state;
        zu restart ba state := 1 ko state := (25173 * state + 13849) % 65536;
        random := state
    eki random;

hep mib less (x, y);
    kam x, y;
    ova hep p;   -- no, unnecessary
```

Hmm, for `less`, the body is just `less := x < y`. But wait: the body of a procedure is a `<statement>`. `less := x < y` is an assignment statement whose expression is Boolean: `<assignment statement> ::= <left part list> <arithmetic expression> | <left part list> <Boolean expression>`. Yes, allowed.

But careful: `less := x < y` — the assignment's Boolean expression is `x < y`, a relation. Good.

Hmm, but is there a parsing ambiguity: `less := x < y` — could `< y` be... no. Fine.

But hold on: for `less`, should the formal parameters be called by value? The task says nothing; the report says specification of formal parameters called by value must be supplied, and by name may be omitted. But the implementation notes say "Every formal parameter of a procedure must be specified in the procedure heading's specification part, including parameters called by name." So we must specify all.

For `less`, I'd specify `kam x, y;` (by name). Fine.

Now, when we call `before(p, q)` inside sort where `before` is bound to `less`, we call less with two arguments. Under by-name, x→p, y→q (or the actual args). Fine.

Now let me think about whether the translator implements procedure parameters at all... Let's assume it does something reasonable (likely textual substitution or a symbol table with environments).

Now `sort`:

```
mib sort (a, n, before);
    kam n;
    hep mib before;
    gos a;
    ova kam i, j, m, t;
        tiv i := 1 nep 1 lum n - 1 ra
            m := i;
            tiv j := i + 1 nep 1 lum n ra
                zu before(a[j], a[m]) ba m := j ko 0
            eki j;
            t := a[i]; a[i] := a[m]; a[m] := t
        eki i
    eki sort
```

Hmm, wait: `zu before(a[j], a[m]) ba m := j ko 0` — the `ko 0` gives the "else" branch as a dummy statement `0`? Hmm, `0` as a statement — a dummy statement is `<empty>`, but `0` would be... hmm, an assignment statement requires a left part. `0` is not a valid statement. Actually, a label can be an unsigned integer in the report, but the implementation notes say labels must be identifiers. So `ko 0` would be invalid. Let me use a dummy statement properly.

The `<conditional statement> ::= <if statement> ko <statement>` where the last alternative is `<statement>` — S3. If I write `ko` followed by nothing (empty statement), that works since `<dummy statement> ::= <empty>`. But the parser might struggle. Alternatively, use `ko` followed by a dummy statement like a label: `ko skip;` hmm.

Alternative: avoid the if-then-else in the inner loop by using an arithmetic if-clause? Hmm.

Alternative approach: restructure the selection sort to avoid the conditional-with-ko. E.g., use an arithmetic if:

```
tiv j := i+1 nep 1 lum n ra m := m zu before(a[j],a[m]) ba j ko m
```

Hmm, arithmetic if clause: `<arithmetic expression> ::= <if clause> <simple arithmetic expression> ko <arithmetic expression>`. So `m := m zu b ba j ko m`. That's an assignment with an arithmetic expression being `zu b ba j ko m`. Hmm, but that's ambiguous: `zu b ba j ko m` as arithmetic expression — `j` would be a simple arithmetic expression (a variable) and then `ko m`. Yes valid.

But careful with the assignment statement parse: `m := m zu before(a[j],a[m]) ba j ko m`. The left part list is `m :=`, then the expression. The expression is an arithmetic if-clause expression. That should parse.

Hmm, but actually, maybe simpler: use a Boolean assignment with a conditional inside? Let's think differently.

Actually, we could write the inner loop differently, using the "for" statement with a dap element:

```
tiv j := i+1 dap j <= n ra m := m zu before(a[j], a[m]) ba j ko m
```

Hmm. That's a for loop over values i+1, i+2, ... while j <= n. Wait, the `dap` element: `E dap F` — it assigns V := E, then tests ¬F to exit, then executes S, then repeats. So `tiv j := i+1 dap j <= n ra S` gives j = i+1, i+2, ... while j <= n. 

Hmm, but careful: `<for list element> ::= <arithmetic expression> dap <Boolean expression>` — E is an arithmetic expression, F is Boolean. So `i+1 dap j<=n`. Good.

Then S = `m := m zu before(a[j],a[m]) ba j ko m`.

Hmm, this is getting complex. Let me consider a simpler formulation that's robust.

Alternative: use `nep`/`lum` step-until element: `tiv j := i+1 nep 1 lum n ra ...` — this gives j = i+1, i+2, ..., up to n. Let's verify with the semantics in 4.6.4.2: `A nep B lum C` with A=i+1, B=1, C=n: the equivalent code is:

```
V := A;
L1: zu (V-C)*sign(B) > 0 ba fes "exhausted";
    S;
    V := V+B;
    fes L1;
```

So it executes S while (V-C)*sign(B) ≤ 0, i.e., while V ≤ C (for B=1 positive): V = i+1, ..., V ≤ n. So S executes for V = i+1 through n. Correct.

So `tiv j := i+1 nep 1 lum n ra S` executes S with j = i+1, ..., n. 

Now inside S, I need: if before(a[j], a[m]) then m := j. Using conditional statement: `zu before(a[j],a[m]) ba m := j ko <dummy>`. The issue is the `<dummy>` after `ko`. Since `<dummy statement> ::= <empty>`, and `<statement>` includes dummy. If I write `ko` followed by `;`... hmm, in the block/compound tail: `<compound tail> ::= <statement> ; <compound tail>`. So `zu B ba S1 ko S2; next statement` — the `ko` needs a statement S2, and then a `;` separates it from the next.

If S2 is empty, then we'd have `ko` immediately followed by `;` — the parser reading a statement after `ko` would read the empty statement (dummy), then see `;`. That should work if the parser handles the empty statement. Alternatively I can put a label: `ko skip` where `skip` is a label... but a label must be attached to a statement: `L: <statement>`. Hmm, `ko skip;` — hmm, then `skip` needs to be a label used as a designational expression in a go-to... no wait. In the conditional statement `zu B ba S1 ko S2`, S2 is a statement. If S2 is `skip` and `skip` is a label identifier, then `skip` alone would be parsed as... an expression? A designational expression? A statement can't be just a label — a dummy statement is empty. Hmm, `skip` as a standalone statement: it could be a procedure statement (calling procedure `skip`)! If `skip` is declared as a procedure... ugh.

Simplest: make the empty statement explicit by using a label-less empty: just `ko` and then `;`. Let me think about whether a typical parser handles this. The statement parser: for a conditional statement, parse if clause, then unconditional statement S1, then check for `ko`. If `ko` present, parse a statement S2. Parsing a statement that starts with `;`: the parser would try `<unconditional statement>`: `<basic statement>` (empty dummy), `<compound statement>` (starts with ova — no), `<block>` (ova — no). So basic statement: unlabelled basic statement = assignment | go to | dummy | procedure statement. Dummy is empty. So yes, an empty statement is parsed, then `;` follows.

But there's a subtlety: an empty assignment/procedure-statement parse... The parser must decide. `;` — it's not `fes`, not an identifier, so it's a dummy statement. OK.

Alternatively, I can restructure to avoid needing the else-branch: use the assignment-with-arithmetic-if trick: `m := m zu before(a[j], a[m]) ba j ko m`. Hmm, but that has its own risk: parsing `m := m zu ...` — after `m :=`, parse an arithmetic expression. The arithmetic expression starts with `zu` (an if clause). Grammar: `<arithmetic expression> ::= <simple arithmetic expression> | <if clause> <simple arithmetic expression> ko <arithmetic expression>`. So after `zu B ba`, parse a simple arithmetic expression: `j`, then `ko`, then arithmetic expression `m`. Good.

Hmm, but wait: is `m := m zu b ba j ko m` ambiguous with something? The `<left part list>` = `m :=`. Fine.

I think I'll use the form with `ko` and an explicit empty statement... Actually, hmm, let me think about which is safer overall. Both rely on parser leniency. Let me use a formulation that avoids both: 

How about using the conditional statement where the else branch is a genuine statement:

```
zu before(a[j], a[m]) ba m := j ko m := m
```

Here S2 = `m := m`, a valid assignment statement (self-assignment, harmless). That avoids the empty statement issue entirely! Nice.

Hmm, but `m := m` when `m` is an integer variable — fine.

But careful: the for statement S is `zu before(...) ba m:=j ko m:=m`, and then the for statement ends and `;` follows. Fine.

Actually, hold on. Let me reconsider: maybe simpler to write the whole sort using a straightforward insertion sort or bubble sort to minimize nested constructs. Selection sort is fine.

Let me write the sort as:

```
mib sort (a, n, before);
    kam n;
    hep mib before;
    gos a;
    ova kam i, j, m, t;
        tiv i := 1 nep 1 lum n - 1 ra
            m := i;
            tiv j := i + 1 nep 1 lum n ra zu before(a[j], a[m]) ba m := j ko m := m;
            t := a[i]; a[i] := a[m]; a[m] := t
        eki i
    eki sort
```

Wait: `tiv j := i+1 nep 1 lum n ra zu before(a[j],a[m]) ba m:=j ko m:=m;` — the for statement's controlled statement is `zu before(a[j],a[m]) ba m:=j ko m:=m` and then `;` then the next statement `t := a[i]; ...`.

Hmm, but here's an issue: after the for statement, the parser reads `;` then next statement. Fine.

Hmm, but what about `n - 1` in `tiv i := 1 nep 1 lum n - 1 ra`. The for list element is an arithmetic expression `1`, then `nep`, then `1`, then `lum`, then arithmetic expression `n - 1`. Careful: could `n - 1` be misparsed? The for list element A = `1`, and `lum` follows. Then `<for list element> ::= <arithmetic expression>` = `n - 1`. Then `ra`. Hmm, but when parsing the arithmetic expression `n - 1`, we need to stop at `ra`. Since `ra` is a reserved word, fine.

Hmm, but there's a potential issue: for list elements are separated by `,`. `tiv i := 1 nep 1 lum n - 1 ra` — the parser needs to parse `1` then see `nep`... Since `nep` is reserved, fine.

Now, is `n-1` OK as a for list upper bound? Yes, arithmetic expression.

Wait, actually there's a subtlety in the for statement semantics: does `tiv i:=1 nep 1 lum n-1 ra` execute S for i = 1, 2, ..., n-1? Using the equivalent code: V := 1; while (V - C)*sign(B) ≤ 0 with C = n-1, B = 1: V ≤ n-1. So S executes for V = 1..n-1. Correct.

Edge case: if n = 1, then C = 0, V=1: (1-0)*1 = 1 > 0 → exhausted immediately, S executed 0 times. Good.

Now, what about the swap: `t := a[i]; a[i] := a[m]; a[m] := t`. Note when m = i, this is a no-op-ish (t := a[i]; a[i] := a[i]; a[i] := t). Fine.

Hmm, careful: assignment statement with multiple left parts? I wrote them as separate statements separated by `;`. Good.

Now, about `gos a` in the sort heading: is `gos a` a valid specifier? `<specifier> ::= wun | <type> | gos | <type> gos | tep | yat | mib | <type> mib`. Yes, `gos a` means "a is an array". Then in the body `a[j]` works because the actual array has bounds.

Hmm, but under call-by-name substitution, the formal `a` is replaced by `(a)` "wherever syntactically possible" — so `a[j]` becomes `(a)[j]`?? That would be weird. Presumably the translator is smarter (it knows arrays). Let's hope. Actually, a sensible implementation would bind formal array parameters to actual array identifiers. I'll write `gos a` and use `a[j]`.

Hmm, alternatively, I could avoid the array parameter issue by declaring the array in the main program and... no, the task requires sorting via a procedure that takes the array.

Hmm, what if the translator requires the array bounds to be declared for the formal? The specifier syntax has no bounds, so no.

Another consideration: maybe I should pass the array with explicit bounds in the procedure heading via the specification part... The specifier grammar doesn't allow bounds. So `gos a` it is.

### The comparison functions and passing procedure identifiers

Main program defines `less` and `modless` as procedures that define values of function designators. They must be declared with the type declarator first: `hep mib less (x,y); kam x, y; ...`.

Now in sort, `before` is a formal procedure identifier. Under call-by-name replacement, `before(a[j], a[m])` → `less(a[j], a[m])` or `modless(a[j],a[m])`. Good.

But here's a concern: what if the translator instead treats procedure parameters as function pointers and requires the call to match the formal parameter list of the actual procedure? Either way, calling `before(a[j], a[m])` with two arguments matches `less(x,y)` / `modless(x,y)` which have two formal parameters. Good.

Now, another concern: the specification `hep mib before;`. Is `hep mib` a valid specifier? `<specifier> ::= ... | mib | <type> mib`. Yes, `hep mib before` means "before is a Boolean function". Good.

Hmm, wait. Is `mib` in a specifier ambiguous with a procedure declaration? In the heading, after the formal parameter part and `;`, we have `<value part> <specification part>`, and specifications are `specifier identifier list ;`. So `hep mib before;` reads as specifier `hep mib` applied to `before`. Good.

### Main program

```
ova kam k, n, dummy;
    gos a[1:20];
    ...
```

Hmm, wait. Order matters: the procedures `random`, `less`, `modless`, `sort` must be declared before use? In Tarn, declarations are valid in the block; the block head is a declaration list followed by statements. But procedure declarations interleaved with statements... Since the language treats procedure bodies as blocks and the declarations must appear in the block head, the convention in the examples is procedures first.

Let me structure the main program as:

```
ova kam mib random (restart); hep restart;
    ova sul kam state;
        zu restart ba state := 1 ko state := (25173*state+13849)%65536;
        random := state
    eki random;
hep mib less (x,y); kam x,y;
    less := x < y
eki less;
...
```

Hmm no. The issue: the main block head is `ova D1; D2; ...`. If D1 is a procedure declaration whose body is `ova ...; ...; eki`, then the structure is:

`ova` `kam mib random (restart);` `hep restart;` `<body>` `;` `hep mib less(x,y);` ...

Hmm, but wait: the procedure declaration is `kam mib random(restart); hep restart; <body>` — here `<body>` is the statement `ova sul kam state; ...; eki`. But hmm, actually is the body an ova-block that itself has a head with declarations? `ova sul kam state;` then statements then `eki`. Yes.

So the whole main program:

```
ova kam mib random (restart); hep restart;
        ova sul kam state;
            ...
        eki random;
    hep mib less (x,y); kam x,y;
        ...
    eki less;
    ...
    <main statements>
eki
```

Hmm, this is getting confusing with the `;` separators. Let me think about whether a straightforward implementation would parse this.

Actually, maybe I'm overcomplicating. Let me look at the report's examples again for the shape:

Example 1:
```
mib euler (fct,sum,eps,tim); yor eps,tim; kam tim;
dol mib fct; dol sum,eps;
vix comment ;
ova kam i,k,n,t; gos m[0:15]; dol mn,mp,ds;
i:=n; t:=0; m[0]:=fct(0); sum:=m[0]/2;
nextterm: i:=i+1; mn:=fct(i);
...
eki euler
```

Here: procedure heading with specs, comment (equivalent to `;`), then `ova` block as the body... and then `eki euler` at the end. Hmm, so the body block is `ova kam i,k,n,t; ...; eki` and then `euler`. 

Hmm! Maybe the trailing `euler` is the beginning of the next thing... but the example ends there. In example 2, the trailing `eki RK` similarly.

Ohh, I wonder: maybe the intended reading is that the procedure body is a compound statement `ova ...; ...; eki` and then the trailing identifier is a "procedure statement" that is the last statement... no.

Alternatively, maybe in Tarn a procedure declaration ends with the procedure identifier itself (like an "end" marker), i.e., the grammar in the report is incomplete/sloppy and real implementations required `mib P(...); specs; body P`. Hmm, that's like Pascal's `procedure P; ...; end;`? Not quite.

Hmm, in Example 2, the inner procedure RK1ST is declared inside a block, and it ends with `eki RK1ST;`. If `eki` closes the ova-block of RK1ST's body, then `RK1ST` follows, then `;`. Then the next item is a statement `Begin of program:` ... hmm, "Begin of program:" is a label! And then `zu fi ba ova H:=xE-x; s:=0; eki ko H:=Hs;`.

Hmm interesting. So after the procedure declaration for RK1ST ends with `eki RK1ST;`, the block continues with statements. So maybe the pattern is: `<procedure declaration> ::= ... <procedure body> <procedure identifier>` — i.e., terminated by repeating the identifier? That's not in the report's grammar though. Hmm, but both examples end procedures with `eki <id>` or `;` then `<id>`...

Example 1's euler: `... **zu** t<tim **ba fes** nextterm\n**eki** euler`. Here `eki` closes the `ova kam i,k,n,t;` block which is euler's body, and then `euler` appears. If `euler` is not part of the declaration, then it's a stray procedure statement.

Example 2's RK: `... **eki** RK` at the very end of the program.

Both examples are the last thing in the document, so the trailing identifier is dangling. It's plausible that the report's examples are just loosely written and the trailing identifier is a typo/artifact. Or it's meaningful (an "end" marker). 

Since I don't know, I should write code that works either way? That's hard. Let's think about what an implementer would do. The task says "Write a complete Tarn program that solves the task and can be compiled by the implementation described above." The implementation is presumably a real translator written for this benchmark. Given the report's grammar is the authority (with the listed supplements), I'd write code conforming to the report's grammar strictly: procedure declarations as in `<procedure declaration> ::= <type> mib <procedure heading> <procedure body>`, with the body a statement, and no trailing identifier marker.

Hmm, but risk: if the implementation requires the trailing identifier... I doubt it; the grammar is the spec. I'll follow the grammar. Actually, wait. Let me reconsider — maybe the safest is to write the procedure bodies in the style of the examples but without the trailing marker, since the trailing marker isn't in the grammar.

Hmm, but what if the implementation follows the examples? Ugh. Let's think about which is more likely. The task description mentions "the report with an official supplement applied" with 4 differences listed. Those differences are all grammar-ish restrictions (formal params must be specified, labels must be identifiers, own array bounds must be constants, file must end with newline). Nothing about procedure termination markers. So the implementation follows the report's grammar. I'll go with the grammar.

Now let me be careful about the structure to minimize parser ambiguity. A key ambiguity: in the block head, declarations are separated by `;`. A procedure declaration is `<procedure identifier> <formal parameter part> ; <value part> <specification part>` followed by a body. The body is a statement. If the body is a compound statement `ova ...; ...; eki`, then after the `eki` we need a `;` before the next declaration/statement... but actually, statements in a compound tail are separated by `;` too, and a dummy statement is empty. So the parser would see `eki` then `;` then next.

Hmm, actually wait. There's a subtlety: `<compound tail> ::= <statement> eki | <statement> ; <compound tail>`. So the last statement is followed directly by `eki`, and other statements are followed by `;`.

For the main program block, the structure is `<block head> ; <compound tail>`, where block head is `ova D; D; ...` and then a `;`, then the compound tail: statements separated by `;`, ending with `eki`.

So a valid main program:

```
ova kam mib random(restart); hep restart; <body1>;
    hep mib less(x,y); kam x,y; <body2>;
    ...
    <statements>
eki
```

Hmm, but the procedure declaration is followed by the body, and the body might itself be an `ova...eki` block containing declarations. Let me simplify by making all procedure bodies compound statements (ova...eki blocks) whose heads contain their own local declarations. This makes nesting explicit and matches the examples.

Actually, hmm, here's a thought: to be maximally safe with parsing, maybe make the procedure bodies simple single statements without nesting where possible? E.g., `less`'s body could be just `less := x < y` (a single assignment statement, no block). That's simplest. But then, in the main block head, after `hep mib less(x,y); kam x,y;` we have the body `less := x < y`, then `;`, then the next declaration. Would the parser get confused? It would parse the body as a statement `less := x < y` and then continue. Since `x < y` is a complete expression terminated by `;`, fine.

But for `less := x < y`, hmm: is there an ambiguity where the parser reads the Boolean expression `x < y` — fine.

OK. Let me now decide on the overall program layout:

```
ova kam mib random (restart); hep restart;
    ova sul kam state;
        zu restart ba state := 1 ko state := (25173 * state + 13849) % 65536;
        random := state
    eki random;
hep mib less (x, y); kam x, y;
    less := x < y;
hep mib modless (x, y); kam x, y;
    modless := (x % 100 < y % 100) | (x % 100 == y % 100 & x > y);
mib sort (a, n, before); kam n; hep mib before; gos a;
    ova kam i, j, m, t;
        ...
    eki sort;
kam k;
gos a[1:20];
random(jiv);
tiv k := 1 nep 1 lum 20 ra a[k] := random(kuz);
tiv k := 1 nep 1 lum 20 ra ova sort(a, k, less); emits(1, "\n") eki ...
```

Hmm wait, careful: the main program needs the array declared as `gos a[1:20]` in the block head. But hold on — the sort procedure declares its formal `a` as an array; when it's replaced by the actual array identifier `a` from the main program, that's fine.

Hmm, but there's a scoping subtlety! If the translator implements call-by-name by textual substitution, then inside `sort`, the identifier `a` refers to the main program's `a`, which is declared in the main block head. Good. But if the translator instead uses closures/environments, also fine.

But here's a potential problem: what if the translator implements the sort procedure body as a block, and the formal `a` is replaced by the actual array identifier... under a closure implementation, the actual array identifier `a` from main is captured. Fine.

Now let's think about the for loop calling sort:

```
tiv k := 1 nep 1 lum 20 ra a[k] := random(kuz);
```

Hmm — `random(kuz)` is a function designator. Note: `<actual parameter> ::= <string> | <expression> | ...`. Is a function designator an `<expression>`? Yes, function designators are primaries in arithmetic expressions. So `random(kuz)` is an expression. Good.

Hmm, but wait: does the grammar distinguish? `<function designator>` appears as a `<primary>` in arithmetic expressions. And `kuz` is a logical value which is a Boolean primary. `random(kuz)` — the actual parameter is the Boolean expression `kuz`. Fine.

Now, the assignment `a[k] := random(kuz)`. Since a is kam array and random returns kam, fine.

Then sort and print.

Now, printing: `emitn(1, a[k])` writes the integer followed by a space. Then `emits(1, "\n")`. 

Hmm, is `emitn` a procedure identifier that we can call as a function/statement? The notes say these are available without declaration. `emitn(channel, i)` — a procedure statement. And `emits(channel, s)` where s is a string. Strings are typed with `"` quotes (per the implementation notes: `"` and `"`). The example strings in the notes use `"` on both sides apparently (the markdown rendering lost the distinction). So strings use double quotes: `"..."`. And escape sequences `\n`, `\t`, `\"`, `\\`.

So `emits(1, "\n")` writes a newline. Good.

Hmm, one concern: is `emits` a procedure that takes a string parameter, and string parameters require the procedure to be a "non-Tarn code" procedure? Section 4.7.5.1: "If a string is supplied as an actual parameter in a procedure statement or function designator, whose defining procedure body is a Tarn statement, then this string can only be used within the procedure body as an actual parameter in further procedure calls." Since emits is a built-in (non-Tarn code), it's fine.

Now, ordering: print 20 numbers after first sort, then 20 after second sort. 

Let me write:

```
sort(a, n, less);
tiv k := 1 nep 1 lum 20 ra emitn(1, a[k]); emits(1, "\n")
```

Hmm, careful: `tiv k := ... ra emitn(1,a[k]); emits(1,"\n")` — the for statement's controlled statement is the first statement of the compound... Hmm! The for statement's body is `<statement>`, and here after `ra` we have `emitn(1,a[k])` then `;` then `emits(1,"\n")`. The `;` would separate them at the enclosing level, so only `emitn(1,a[k])` is controlled by the for loop! That's wrong.

Wait, no. Let's re-read: `<for statement> ::= <for clause> <statement> | <label>: <for statement>`. The controlled statement is a single statement. If I write `tiv k:=1 nep 1 lum 20 ra S1; S2`, then S2 is outside the loop. Hmm, actually is that right? Let's check the example in 4.6.2:

```
tiv k:=1, V1×2 dap V1<N ra tiv j:=I+G,L,1 nep 1 lum N, C+D ra A[k,j]:=B[k,j]
```

Here the inner for statement's controlled statement is `A[k,j]:=B[k,j]` and then the outer for statement ends. Yes, so a for statement controls exactly one statement.

So I need to group: use a compound statement. But grouping statements requires `ova ...; D; ...; eki` (a block) or `ova <compound tail> eki` (a compound statement, where the head is `ova` with no declarations — `<unlabelled compound> ::= ova <compound tail>`).

Hmm! `<unlabelled compound> ::= ova <compound tail>`. So `ova S1; S2 eki` is a compound statement with no declarations in the head. Interesting. But would a parser confuse `ova S1` with a block head? A block head must be a declaration. If S1 = `emitn(1,a[k])`, that's not a declaration, so the parser must choose the compound interpretation. A parser with backtracking or LL(1) with lookahead on declarations vs statements could handle it (declarations start with a type keyword dol/kam/hep, sul, gos, yat, mib, wun, tep; statements start with an identifier or `fes`/`ova`/etc.). Hmm, `ova <compound tail>` where the first statement is a procedure statement starting with an identifier — that's distinguishable from a declaration head unless a declaration can start with an identifier. Type declarations start with a type keyword (dol/kam/hep) or sul. So it's distinguishable if the parser does LL(1) on the first token... but a procedure declaration starts with an identifier or type keyword! E.g. `kam mib random(...)`. Hmm, `kam mib` — starts with `kam` which is also a type keyword for type declarations. So the parser must look ahead further. A decent parser handles this.

To be safe, let me avoid `ova` used as a pure compound statement and instead declare the loop variables in the enclosing block head, and structure loops so each for statement controls exactly one statement, using nested for statements or a block.

Hmm, but I need to print two things per number (number and newline). Options:
1. Use a nested compound: make the controlled statement a compound statement `ova emitn(1,a[k]); emits(1,"\n") eki`. Hmm, but that uses `ova` as compound with an empty declaration head... Actually `ova` followed by an emission statement — as discussed, ambiguous but probably fine.

2. Alternative: make the for statement control a single statement that does both? Not possible with the given primitives... unless... hmm.

3. Use a block with declarations: `ova kam q; emitn(1,a[k]); emits(1,"\n"); q:=0 eki` — ugly but unambiguous.

4. Restructure: print numbers in one loop and... no, each number needs a newline after it. Actually, we could print the 20 numbers with trailing spaces (emitn writes value + space), then emit a newline at the end... but we need one number per line, so we need 40 lines.

Hmm, alternatively: put the newline *before* each number except... no, the last line would lack a newline. Actually the requirement is "one per line". If we emit "\n" before each number except we need the last to end with a newline or not. Let's not over-think; simplest is `emitn(1, a[k]); emits(1, "\n")` inside the loop.

I could avoid the compound by using a for statement whose controlled statement is a compound statement in the form of a block with a declaration in the head:

```
tiv k := 1 nep 1 lum 20 ra ova kam z; emitn(1, a[k]); emits(1, "\n"); z := 0 eki
```

Hmm, wait: the block is `ova kam z; emitn(1,a[k]); emits(1,"\n"); z:=0 eki`. Hmm, that requires the dummy `z := 0` as the last statement before `eki`. Actually `<compound tail> ::= <statement> ; <compound tail> | <statement> eki`, so the block is: head `ova kam z;` then compound tail `emitn(...); emits(...); z:=0` then `eki`. Wait no: `emitn(1,a[k])` and `emits(1,"\n")` and `z:=0` are three statements separated by `;` with the last followed by `eki`. So `ova kam z; emitn(1,a[k]); emits(1,"\n"); z:=0 eki`. Hmm, but then `z` is unused... Actually I could use `z` for something. Or use `kam z` declaration and just have the last statement be `emitn(...)`. Wait, order: I want emitn then emits. So last statement is `emits(1,"\n")` then `eki`. And the head is `ova kam z;`. But then `z` is declared and unused — that's fine (maybe a warning?).

Hmm, actually simpler: declare `z` in the main block head (with k), and use the compound statement form `ova ...`. Ugh.

Hmm, hold on. Let me reconsider: maybe the cleanest approach is to write a helper procedure that prints a number followed by a newline:

```
mib printn (v); kam v;
    ova kam z; emitn(1, v); emits(1, "\n"); z:=0 eki
```

That still has the same nesting issue.

Alternative approach: define a procedure `newline()` ... 

Hmm, what about making the controlled statement of the for loop a *block* (which is a statement) with declarations? That's clean per the grammar: `<statement> ::= ... | <block>`. So:

```
tiv k := 1 nep 1 lum 20 ra ova kam q; emitn(1, a[k]); emits(1, "\n"); q := 0 eki
```

Hmm, but that creates a block inside a for loop inside a block — fine semantically.

Hmm, but actually, wait. Is there a simpler way? What about using the for statement's control over a compound statement that is a *labelled* compound... no.

Alternatively — what if the controlled statement is an `if` statement with the then-branch being a compound? Same nesting issue.

OK here's another thought: What if I use a compound statement `ova S1; S2 eki` (the `<unlabelled compound>` form) — I think most parsers would handle it fine because after `ova` they'd try to parse declarations; if the first token is an identifier that isn't a type/declarator keyword... hmm, but wait: an identifier could start a type declaration? No — type declarations are `<local or own type> <type list>` where type ∈ {dol, kam, hep} and sul. Array declarations start with `gos` or a type. Switch declarations start with `yat`. Procedure declarations start with `<procedure identifier>` or a type keyword.

So in a block head, after `ova`, we could have: `dol`/`kam`/`hep`/`sul` (type declarations), `gos`/type (array declaration), `yat` (switch), or a procedure identifier (procedure declaration). Since procedure identifiers are arbitrary identifiers, `ova` followed by an identifier is ambiguous between a compound statement and a procedure declaration. But `ova emitn(1, a[k]); ...` — the parser would try to parse a procedure declaration `emitn (1, a[k])`... hmm, `<formal parameter part> ::= <empty> | ( <formal parameter list> )` and `<parameter delimiter> ::= , | ) <letter string> : (`. So `emitn(1, a[k])` as a procedure heading would be `emitn` `(` then formal parameter list: `1` is not an identifier... so it fails and backtracks. Then `a[k]` — `a` is an identifier, `[` is not a parameter delimiter... fails. So a backtracking parser would fail on the declaration interpretation and fall back to compound statement. A robust parser handles it; a naive one might error.

To be safe, avoid this: use the block form with a declaration in the head, where the head is unambiguously a declaration (`kam q;`).

Hmm, but `ova kam q;` followed by statements — unambiguous since `kam` starts a type declaration. But wait, `kam q;` — could `q` be... no. Fine. But hmm, `kam q` then `;` then statements. The parser: after `ova`, sees `kam`, tries type declaration `kam <type list>` = `kam q`, then `;`, then continues the block head with the next item, which is `emitn(1,a[k])` — not a declaration → parse as statement. Good, that's the standard situation which the parser must handle anyway (blocks in the examples: `ova kam i,k,n,t; gos m[0:15]; dol mn,mp,ds; i:=n; t:=0; ...`). 

So in the examples, the block head has declarations followed by statements, and the parser must handle the transition. Fine, that's normal.

So the plan for the print loop:

```
tiv k := 1 nep 1 lum 20 ra ova kam q; emitn(1, a[k]); emits(1, "\n"); q := 0 eki
```

Hmm, but hold on — is `q := 0` needed? The compound tail after the head is `<statement> ; <compound tail>` ... ending with `<statement> eki`. So `emitn(1,a[k]); emits(1,"\n")` could be the whole tail: `emitn(...)` ; `emits(...)` then `eki`. Wait: `<compound tail> ::= <statement> eki | <statement> ; <compound tail>`. So `emitn(1,a[k])` is a statement, then `;`, then compound tail = `emits(1,"\n")` followed by `eki`. Yes! So `ova kam q; emitn(1, a[k]); emits(1, "\n") eki` works: head = `ova kam q;`, tail = `emitn(...); emits(...) eki`. 

So: `tiv k := 1 nep 1 lum 20 ra ova kam q; emitn(1, a[k]); emits(1, "\n") eki`.

Hmm, but there's an issue: does the for statement's controlled statement get parsed as the block `ova kam q; ... eki`? Yes.

Alternatively, I realize there might be an even simpler approach: since `emitn` writes value + space, and I need one number per line, what if instead of emitting a newline separately, I emit the number and then... no.

OK, let me also double check: is it valid to have a block as the controlled statement of a for statement where the block declares a new variable each iteration? Semantically fine.

Actually, here's yet another idea to avoid nesting weirdness: declare a "print" procedure in the main block:

```
mib printit (v); kam v;
    ova kam z; emitn(1, v); emits(1, "\n"); z := 0 eki
```

Meh. Let's just use the inline block.

Hmm, hold on. Let me reconsider the whole thing: maybe I'm overengineering. Let me reconsider whether a for statement can control a compound statement built with `ova ... eki`. Yes, `<statement>` includes `<compound statement>` and `<block>`.

Alright. Now, let me reconsider the main program as a whole and write it out.

```tarn
ova kam mib random (restart);
    hep restart;
    ova sul kam state;
        zu restart ba state := 1 ko state := (25173 * state + 13849) % 65536;
        random := state
    eki random;
hep mib less (x, y);
    kam x, y;
    less := x < y;
hep mib modless (x, y);
    kam x, y;
    modless := (x % 100 < y % 100) | ((x % 100 == y % 100) & (x > y));
mib sort (a, n, before);
    kam n;
    hep mib before;
    gos a;
    ova kam i, j, m, t;
        tiv i := 1 nep 1 lum n - 1 ra
            m := i;
            tiv j := i + 1 nep 1 lum n ra zu before(a[j], a[m]) ba m := j ko m := m;
            t := a[i]; a[i] := a[m]; a[m] := t
        eki i;
    ...
```

Wait, careful. The sort procedure declaration: `mib sort (a, n, before);` — hmm, but this is a procedure declaration without a type declarator (a procedure statement, not a function designator). That's allowed: `<procedure declaration> ::= mib <procedure heading> <procedure body> | <type> mib <procedure heading> <procedure body>`. Good.

But hmm, in the main block head, the item `mib sort (a, n, before); kam n; hep mib before; gos a;` — here the heading is `sort (a,n,before);` then value part (empty) then specification part `kam n; hep mib before; gos a;`. Then the body follows as a statement.

Hmm, careful: the specification `hep mib before;` — could `mib before` be confused? The specifier list is `<specifier> <identifier list> ;`, so `hep mib before ;` = specifier `hep mib`, identifier `before`. Fine.

But: does `gos a;` conflict with an array declaration in the main block? No, it's within the procedure heading.

Then the sort body: `ova kam i,j,m,t; ...statement... eki` — hmm, then after `eki` we need a `;` before the next declaration or statement in the main block. Let me put `;` after each procedure's body. Actually, wait: in the main block, the sequence is: `ova` [declaration list separated by `;`] ... [statements separated by `;`] `eki`. The procedure declarations are part of the head; the parser transitions to statements. The `;` after a procedure body — hmm, if the parser is parsing the declaration list and just finished a procedure declaration (body = ova...eki), then it sees `;` and expects another declaration; it would then try to parse the next item. If the next item is `hep mib less(x,y); kam x,y; less := x < y`, that parses as a procedure declaration. Fine. Then after the last procedure, `;` then the first statement `kam k; gos a[1:20]; ...` hmm, those are declarations too (type declaration `kam k` and array declaration `gos a[1:20]`).

So the main program: after all procedures, declare `kam k; gos a[1:20];` then statements. Since these are all declarations in the head, fine, then statements, then `eki`.

Hmm, but there's a subtlety with `kam k;` as a type declaration followed by `gos a[1:20];`: the array declaration syntax is `gos <array list>` and `<array segment> ::= <array identifier> [ <bound pair list> ]`. So `gos a[1:20]` — good. But careful: could `gos a[1:20]` be parsed ambiguously? No.

Hmm, one thing: `kam k;` and then... let me just declare `kam k;` as a type declaration.

Now let me also think: does the main program need `n`? I used `sort(a, n, less)`. I could just pass `20` directly: `sort(a, 20, less)`. But then the actual parameter `20` is an expression; the formal `n` is specified `kam`. Under by-name, `n` in the body would be replaced by `(20)`. Then `tiv i := 1 nep 1 lum (20)-1 ra` — fine. Hmm, but by-name substitution of an expression used as a controlled variable... wait, `n` is not the controlled variable; the controlled variable is `i`. `n` is used in bound expressions. By-name substitution of `20` is fine. But to be safe, let me use a variable: declare `kam n;` in the main program and pass `n`. Hmm, but with by-name, the formal `n` gets replaced textually by the actual `n` (the main program's variable) — then `sort` modifies the main program's `n`? The sort procedure doesn't modify `n`, so fine.

Actually hmm, one concern with by-name: the formal parameter `n` is specified as `kam` in the heading. Under by-name replacement, `n` → the actual `n`, which is declared kam in the main program. Consistent.

Now, potential issue: does the translator implement by-name at all, or by-value for scalars? Either works here.

Let me now think again about the `random` function's own state. Concern: if the translator implements `sul` (own) variables, then `sul kam state` inside the procedure body block retains its value across calls. 

But wait — there's a catch! What if the translator implements the procedure body as a block that is entered each call, and own variables are static. Should be fine.

But another catch: the first call `random(jiv)` sets state := 1 and returns 1. Then `random(kuz)` calls: state := (25173*1 + 13849) % 65536 = 39022. Then next: (25173*39022 + 13849) % 65536...

Let me verify: 25173 * 39022 = ?

25173 * 39022 = 25173 * 39000 + 25173 * 22 = 981,747,000 + 553,806 = 982,300,806. Plus 13849 = 982,314,655. mod 65536: 982,314,655 / 65536 ≈ 14988.0... Let's compute 65536 * 14988 = 65536*15000 - 65536*12 = 983,040,000 - 786,432 = 982,253,568. 982,314,655 - 982,253,568 = 61,087. So 61087. Fine, doesn't matter — the LCG behavior isn't specified beyond that formula.

Hmm, wait. Should I be careful about integer overflow? 25173 * state where state < 65536: max 25173*65535 ≈ 1.649e9 < 2^31-1 = 2.147e9. Plus 13849 → ~1.649e9, still fits in 32-bit signed. Good. So `%` on positive values works.

Now: "It keeps an integer state that must survive between calls; that state must be declared inside the function itself, not as a variable of the main program or of any enclosing block." — So `sul kam state` inside the function. Good.

Now let me reconsider: is `sul kam state` in the body block going to be reset on each entry? The report says own quantities keep their values. The implementation notes don't contradict. Good.

Hmm, one more consideration on `random`: the task says "Write an integer function random with one Boolean parameter restart." So `kam mib random(restart); hep restart; ...`. Good.

Now let me think about whether the assignment `random := state` inside the body works when the body is a block. The assignment to the procedure identifier must occur "within the body of a procedure defining the value of a function designator". Yes.

Now the trickier question: how does the translator handle a call to `random(kuz)` used as an expression? It evaluates the procedure and takes the value assigned to `random`. Fine.

Now, let me write the sort procedure body fully:

```
mib sort (a, n, before);
    kam n;
    hep mib before;
    gos a;
    ova kam i, j, m, t;
        tiv i := 1 nep 1 lum n - 1 ra m := i;
            tiv j := i + 1 nep 1 lum n ra zu before(a[j], a[m]) ba m := j ko m := m;
            t := a[i]; a[i] := a[m]; a[m] := t
        eki i
    eki sort
```

Hmm, wait: the for statement `tiv i := 1 nep 1 lum n - 1 ra m := i;` — the controlled statement is `m := i`? No! I want the for statement to control the whole body of the loop (the three statements: `m := i`, the inner for, and the swap). So I need to group them. 

Ugh, right. The for statement controls one statement. So I need the inner block/compound for i's body.

Options:
- Make the controlled statement a block: `tiv i := ... ra ova kam q; <statements>; q:=0 eki` — hmm, but then the block head `ova kam q;` where q is declared per iteration. That's fine but adds noise. Actually, I can declare `i, j, m, t` in that block head instead of the enclosing one... Hmm, but then the enclosing block would have nothing.

Wait, actually! Here's a cleaner idea: put the whole sort body inside a block whose head declares the variables, and use a for statement controlling a nested compound. Let me restructure:

```
mib sort (a, n, before);
    kam n;
    hep mib before;
    gos a;
    ova kam i, j, m, t;
        tiv i := 1 nep 1 lum n - 1 ra ova kam q;
            m := i;
            tiv j := i + 1 nep 1 lum n ra zu before(a[j], a[m]) ba m := j ko m := m;
            t := a[i]; a[i] := a[m]; a[m] := t
        eki q
    eki sort
```

Hmm, but then `j` is used both in the inner for's controlled variable (declared in the outer block) and... that's fine. But wait, there's an issue: the inner block declares `q` but never uses it. Also `j` in the inner for statement is the outer block's `j`. Fine.

Hmm, but actually, why not declare everything in the inner block? Let me restructure to:

```
mib sort (a, n, before);
    kam n;
    hep mib before;
    gos a;
    ova kam i, j, m, t;
        tiv i := 1 nep 1 lum n - 1 ra m := i; tiv j := i+1 nep 1 lum n ra zu before(a[j],a[m]) ba m := j ko m := m;
        ...
```

No, that doesn't group properly either: `tiv i := ... ra m := i;` controls only `m := i`.

OK so I definitely need grouping. Let me use a compound statement via `ova ...; <declaration>; ...`? The problem was ambiguity. Alternatively use a block with a declaration in the head — unambiguous. I'll use a dummy variable.

Hmm, alternatively: restructure the selection sort so that the i-loop body is a single statement. Can I? The swap needs 3 assignments... unless I use the multiple-left-part assignment feature! `<assignment statement> ::= <left part list> <arithmetic expression>` where `<left part list> ::= <left part> | <left part list> <left part>`. 

Interesting: the semantics 4.2.3: "Any subscript expression occurring in the left part variables are evaluated in sequence from left to right. The expression of the statement is evaluated. The value of the expression is assigned to all the left part variables."

So `a[i] := a[m] := ...`? No — multiple left parts all get the *same* value of the expression. So `a[i], a[m] := t` would set both to t. Not a swap.

But hmm! A swap could be done as: hmm. We need t := a[i]; a[i] := a[m]; a[m] := t. 

Alternatively use a different sorting network approach? A bubble sort would also need swaps.

What about: since we can assign multiple left parts the same value, could we do a swap with fewer statements? `a[i], a[m] := <expr>` sets both to the same value — no.

OK, let's just use the grouping block. Or... 

Alternative approach: use a compound statement in the form `ova <compound tail>`. As discussed, this is ambiguous with a block head. Let me avoid.

Alternative: Could the for statement control a compound statement written as `<label>: <compound statement>`? No, that just labels it.

OK, using a block with a dummy declaration is fine. But hmm, one concern: declaring variables inside a loop body — for an own... no, not own, so they're undefined each entry, which is fine.

Actually wait. Hmm, let me reconsider: maybe simpler — declare `i, j, m, t` all in the *inner* block? No, `i` is the controlled variable of the outer for; it must exist. It can be declared in the enclosing block. The inner block declares a dummy.

Alternatively, the inner grouping block could be avoided if I reverse: make the *outer* structure such that the for loop's controlled statement is itself a for statement... Let's see: selection sort:

```
tiv i := 1 nep 1 lum n-1 ra
   ova kam dummy;  -- grouping
      ...
```

Alternatively, I can write the selection sort as a single nested for loop where the outer for controls an inner for statement, and the inner for controls the conditional... but the swap `t := a[i]; a[i] := a[m]; a[m] := t` is outside the inner for but inside the outer for's body. Hmm.

What if I restructure to avoid the swap being a separate statement: Combine the swap into... Hmm, what if I do the swap using the multiple left part assignment in a clever way?

Swap a[i] and a[m]: I need temp. What if: `a[i] := a[m]` then `a[m] := t` where t holds old a[i]. Two statements + the temp save.

Alternative: Could I use an array element as the temp? Hmm.

What about: `t := a[i]; a[i] := a[m]; a[m] := t` — what if I write it as a single assignment statement using the if-clause trick? No.

OK: I'll just use a grouping block with a dummy declaration. Actually, you know what — here's a cleaner idea: make the grouping "block" contain the real declarations! I.e.:

```
mib sort (a, n, before);
    kam n;
    hep mib before;
    gos a;
    ova kam q;
        q := 0;
        tiv i := 1 ...  -- no, i must be declared
```

Hmm.

Let me think about it differently. The sort procedure body could be a block whose head declares i, j, m, t, and then the statements. The issue is only the for-loop grouping. So:

```
mib sort (a, n, before);
    kam n;
    hep mib before;
    gos a;
    ova kam i, j, m, t;
        tiv i := 1 nep 1 lum n - 1 ra ova kam s;
            m := i;
            tiv j := i + 1 nep 1 lum n ra m := m zu before(a[j], a[m]) ba j ko m;
            t := a[i]; a[i] := a[m]; a[m] := t
        eki s
    eki sort
```

Hmm, `m := m zu before(a[j],a[m]) ba j ko m` — wait, I changed the inner conditional to an arithmetic if-clause inside an assignment. Let me reconsider which form is less risky:

Form A: `zu before(a[j], a[m]) ba m := j ko m := m` (conditional statement with else).
Form B: `m := m zu before(a[j], a[m]) ba j ko m` (assignment with arithmetic if).

Both should parse. Form A: the conditional statement's S2 = `m := m`. I'll go with Form A? Hmm, but there's a subtlety in Form A: the `ko` in a conditional statement... Let me double check the grammar: `<conditional statement> ::= <if statement> | <if statement> ko <statement> | <if clause> <for statement> | <label>: <conditional statement>`. Yes, Form A is fine.

But careful with Form A and the following `;`: In the block tail, statements are separated by `;`. So `zu B ba m := j ko m := m;` then next statement. Good.

Hmm, wait, actually there's a subtle parsing issue with Form A: after `zu B ba m := j ko m := m`, the parser must decide that the conditional statement ends at the `;`. The S2 = `m := m` is a complete assignment statement (the expression `m` ends at `;`). Good.

Now, in Form A, is the conditional statement a valid controlled statement for the inner for? Yes, `<for statement> ::= <for clause> <statement>` and `<statement>` includes `<conditional statement>`.

OK. And for the outer for loop, the controlled statement is the block `ova kam s; ...; ... ; ... eki`. Hmm, wait: the block is `ova kam s;` + compound tail `m := i; tiv j := ...; t := a[i]; a[i] := a[m]; a[m] := t` + `eki`. 

Hmm, but `s` is unused → maybe a warning but fine. Alternatively use a name that suggests purpose. Actually, I could avoid the dummy by declaring something useful... nah.

Hmm, hold on. Wait. What if instead of the dummy-variable block, I declare the variables in the outer block head and make the grouping block a *labelled* block? No.

Alternatively — what about using the `<compound statement>` form `ova <compound tail>` but making the first statement unambiguously not a declaration? For instance, if the compound statement starts with `fes` (a go to statement)... no, I can't have stray gotos.

I'll use the dummy variable block. Actually, hmm, wait. Let me reconsider using a *procedure* for the loop body? No.

Hmm, actually here's another thought: what if I make the sort procedure body a block whose head declares i,j,m,t and then have the outer for control a compound... 

You know what, there's an even simpler structural approach that avoids nested grouping: implement selection sort where the outer loop is expressed via a `dap` for element and... no, still need grouping.

Fine. Dummy variable block it is.

Actually hold on, let me reconsider. What about making the outer for statement control a *block* whose head declares the variables — i.e., move all declarations into the block that is the for body? Like:

```
mib sort (a, n, before);
    kam n;
    hep mib before;
    gos a;
    ova kam z; z := 0; tiv i := ...  -- no, i needs declaring
```

Whatever, same thing.

Let me write it as:

```
mib sort (a, n, before);
    kam n;
    hep mib before;
    gos a;
    ova kam i, j, m, t, s;
        tiv i := 1 nep 1 lum n - 1 ra ova kam s;
            ...
        eki s
    eki sort
```

No, can't declare `s` twice. Just declare `s` in the inner block head.

Hmm, actually, here's a cleaner idea!!! What if the inner block declares the variables that are only used inside it, and the outer block declares the controlled variables? Like:

sort body:
```
ova kam i;
    tiv i := 1 nep 1 lum n-1 ra ova kam j, m, t;
        m := i;
        tiv j := i+1 nep 1 lum n ra zu before(a[j], a[m]) ba m := j ko m := m;
        t := a[i]; a[i] := a[m]; a[m] := t
    eki i
eki sort
```

Wait, but the outer block's head is `ova kam i;` and then the compound tail is the for statement followed by `eki`. And the for statement controls the inner block `ova kam j,m,t; ... eki`. This works and every block head is unambiguously a declaration list. But then `i` is declared in the outer block, and the inner block declares j, m, t. 

Hmm, but hold on: the inner block is the controlled statement of the for statement, and it's re-entered each iteration — its variables j,m,t are undefined each entry, which is fine since they're assigned before use... `m := i` yes; `j` is the controlled variable of the inner for (assigned in the for clause); `t` assigned. Fine.

Hmm, wait, is there an issue with the inner for statement's controlled variable `j` being declared in the enclosing block (the inner block) rather than the for statement itself? The for clause assigns to `j` which must be a `<variable>` — declared kam in the block head. Fine.

OK good, this structure works. Let me apply the same pattern to the main program.

Actually hold on, I realize there might be an issue with the outer for statement in sort being the controlled... no. Let me re-examine: `ova kam i; tiv i := 1 nep 1 lum n-1 ra <block> eki sort`? Hmm, then after `eki` (closing the block that is the for body), we have `eki` closing the outer block, then the procedure declaration ends. Then in the main program, a `;` follows.

Wait, but I wrote `ova kam i;` as the sort body — a block that is the entire procedure body. Then the procedure declaration is `mib sort (a,n,before); kam n; hep mib before; gos a; ova kam i; ...`. Hmm, careful: the specification part is `kam n; hep mib before; gos a;` and then the body is `ova kam i; ...; eki`. But the body block's head is `ova kam i;` — hmm! Is there ambiguity here for the parser: after the procedure heading's specification part `gos a;`, the parser expects the body (a statement). `ova kam i;` could be a block (statement) — fine.

But hmm, wait: in the main block head, we have a sequence of items. After the sort procedure declaration's body ends with `eki`, the parser continues. 

OK. Now let me also handle: does the translator care that the procedure `sort` has no type declarator (it's a procedure statement, not a function designator)? Should be fine.

Now, let me write the complete program.

```tarn
ova kam mib random (restart);
    hep restart;
    ova sul kam state;
        zu restart ba state := 1 ko state := (25173 * state + 13849) % 65536;
        random := state
    eki random;
hep mib less (x, y);
    kam x, y;
    less := x < y;
hep mib modless (x, y);
    kam x, y;
    modless := (x % 100 < y % 100) | (x % 100 == y % 100 & x > y);
mib sort (a, n, before);
    kam n;
    hep mib before;
    gos a;
    ova kam i;
        tiv i := 1 nep 1 lum n - 1 ra ova kam j, m, t;
            m := i;
            tiv j := i + 1 nep 1 lum n ra zu before(a[j], a[m]) ba m := j ko m := m;
            t := a[i]; a[i] := a[m]; a[m] := t
        eki i
    eki sort;
kam k, n;
gos a[1:20];
random(jiv);
tiv k := 1 nep 1 lum 20 ra a[k] := random(kuz);
sort(a, n := 20, less);   -- hmm, no! 
```

Careful! The actual parameter is just an expression `n`; writing `n := 20` would be a left part. I need to set `n := 20` as a separate statement, then call `sort(a, n, less)`.

Let me write:

```
kam k, n;
gos a[1:20];
n := 20;
random(jiv);
tiv k := 1 nep 1 lum 20 ra a[k] := random(kuz);
sort(a, n, less);
tiv k := 1 nep 1 lum 20 ra ova kam q; emitn(1, a[k]); emits(1, "\n") eki q;
sort(a, n, modless);
tiv k := 1 nep 1 lum 20 ra ova kam q; emitn(1, a[k]); emits(1, "\n") eki q
```

Hmm, wait: `ova kam q; emitn(1,a[k]); emits(1,"\n") eki` — here the block head is `ova kam q;` and the compound tail is `emitn(1,a[k]); emits(1,"\n")` then `eki`. Hmm, careful: the compound tail syntax `<compound tail> ::= <statement> ; <compound tail>` — so `emitn(1,a[k])` ; `emits(1,"\n")` `eki`. Yes.

Then after the block, we have `q` — no wait, I wrote `eki q;` — no, remove the `q`. The block ends with `eki`, then `;`, then next statement.

Hmm, but hold on: `ova kam q;` declares q but q is unused. Might the translator complain about... no.

Hmm, alternatively I can use the for statement's controlled variable as the only declaration needed... Let me simplify by declaring `q` (or reuse) in the main head. Actually, better: declare everything needed in the main block head, and use `ova` compound statements... no, ambiguity.

Hmm, hmm. Wait. Let me reconsider: maybe I'm being too paranoid about the `ova <compound tail>` form. Let me think about what a real implementation would do. The report explicitly gives `<unlabelled compound> ::= ova <compound tail>` as distinct from `<unlabelled block> ::= <block head> ; <compound tail>` (which the report notes is "missing in original paper"). The report even notes that this production is missing from the original paper. So the implementation likely has both productions and disambiguates.

But a simple recursive descent parser without backtracking can't easily disambiguate `ova` + identifier-starting statement vs procedure declaration. Most implementations of such a task would probably handle it with backtracking or by requiring the block head to have at least one declaration... Honestly, using a block with a declaration head (`ova kam q;`) is safe under both interpretations. I'll do that.

Hmm, but there's still a subtle issue: if the parser sees `ova` then `kam` and parses a type declaration `kam q` then `;` and continues the block head — then the next item `emitn(1, a[k])` must be parsed as a statement. A parser handling the block head would try to parse a declaration, fail, and switch to statements. Standard implementations handle this (since the report's examples do exactly this: `ova kam i,k,n,t; gos m[0:15]; dol mn,mp,ds; i:=n; t:=0; ...`).

OK good.

Now, let me reconsider the main program structure once more. Actually, hmm, wait. There's a question about whether the main program must be a single block `ova ...; ...; eki`, and whether the procedure declarations must come first. In my layout:

```
ova kam mib random (restart); hep restart; <body>;
    hep mib less (x,y); kam x,y; <body>;
    ...
```

Hmm, here the first item after `ova` is `kam mib random (restart);` — the parser sees `kam` and must decide: type declaration `kam <type list>` (i.e., `kam mib`?? — `mib` is not an identifier, it's a reserved word) or procedure declaration `<type> mib <heading>`. With backtracking/lookahead it's fine.

To reduce risk further, could I avoid starting the block with a type-keyword-initiated procedure declaration? The `random` function must be `kam mib ...`. Hmm, unavoidable for an integer function.

Alternatively, I could put the procedures at the top level in a different arrangement... The main program must be a block or compound statement. If I use a compound statement `ova <compound tail> eki` at the top... same ambiguity issue but different: `ova kam mib ...` — the compound tail interpretation would parse `kam` as... a statement? No, `kam` is a reserved word and can't start a statement. So the parser would go the declaration route.

OK, I think any reasonable implementation handles this. Let's proceed.

Actually, hmm, wait. Let me reconsider the overall layout to be more like the report's examples, which the implementer surely tested against. In the examples, the procedure declaration is at the very start without an enclosing `ova`... but the report requires `<program> ::= <block> | <compound statement>` and a block requires `ova`. So a complete program needs `ova ... eki` (or `ova ...; ...; eki`).

Hmm, in example 1, the whole file is:
```
mib euler (...); yor eps,tim; kam tim; dol mib fct; dol sum,eps; vix comment;
ova kam i,k,n,t; gos m[0:15]; dol mn,mp,ds;
... statements ...
eki euler
```
So the procedure declaration is outside any block?! That would be at the top level, which the grammar says must be a block. So the examples are indeed loose. The trailing `euler` / `RK` might be intended as... hmm.

Whatever. I'll write a well-formed program per the grammar:

`ova <declarations...>; <statements...> eki` with procedures declared first in the head.

Wait, one important consideration: in the grammar, the block head is a sequence of declarations separated by `;`, and then a `;` then the compound tail. But procedure declarations contain their bodies (statements) inline. So effectively, in the head, we have: proc decl (which ends with its body statement), then `;`, then next decl... The parser must handle a mix.

I'm fairly confident. Let's also double check the `vix` comment convention — I'll use comments? The task says print only numbers; comments in the source are fine. I might include a couple of `vix` comments... Actually, the comment convention: `; vix <any sequence not containing ;>;` is equivalent to `;`. Risky if I get it wrong. I'll avoid comments entirely, or use them carefully. Let me avoid them to be safe. Actually, a `vix` comment could be nice for readability but adds risk. Skip.

Now let me reconsider the `less` and `modless` procedures:

```
hep mib less (x, y);
    kam x, y;
    less := x < y
```

Hmm, is `less := x < y` valid? `<assignment statement> ::= <left part list> <Boolean expression>`. Left part: `<procedure identifier> :=`. So `less := x < y`. The Boolean expression is `x < y` (a relation). Good.

But hmm — could the parser misparse? `less := x < y` then `;` then next. Fine.

Now, `modless := (x % 100 < y % 100) | (x % 100 == y % 100 & x > y)`.

Careful with precedence: `==` (≡) has the *lowest* precedence (seventh), lower than `&` (fourth) and `|` (fifth) and `->`. So `x%100 == y%100 & x > y` — hmm! With ≡ at seventh (lowest) precedence, the expression `A == B & C` would parse as... Let's look at the grammar:

```
<Boolean factor> ::= <Boolean secondary> | <Boolean factor> ∧ <Boolean secondary>
<Boolean term> ::= <Boolean factor> | <Boolean term> ∨ <Boolean factor>
<implication> ::= <Boolean term> | <implication> ⊃ <Boolean term>
<simple Boolean> ::= <implication> | <simple Boolean> ≡ <implication>
```

So `≡` is at the top level (lowest precedence), with operands being `<implication>` which contains `∨` which contains `∧`. So `A == B & C` parses as `A == (B & C)`?? Let's see: `<simple Boolean> ::= <simple Boolean> ≡ <implication>`. Parsing `A ≡ B & C`: parse first `<simple Boolean>`. Start: `<implication>` → `<Boolean term>` → `<Boolean factor>` → `<Boolean secondary>` → `<Boolean primary>` = A. Then after A comes `≡`, so we're in the `≡` production: `<simple Boolean> ≡ <implication>` where the second operand is `B & C` = `B ∧ C`. So yes, it parses as `A == (B & C)`.

Hmm! That means `(x%100 == y%100) & (x > y)` written without parens would be wrong: `x%100 == (y%100 & x > y)`?? Let's parse `x%100 == y%100 & x > y` precisely: top-level `<simple Boolean>`; first `<implication>`... the parser parses `<simple Boolean>`, and the first item is an `<implication>`. An implication is a Boolean term = factor = secondary = primary. The primary is `x%100 < ...` hmm, wait. Let me redo.

The expression: `x%100 == y%100 & x > y`. The tokens: rel(x%100, ==, y%100) `==` `&` rel(x, >, y).

Parsing as `<simple Boolean> ::= <simple Boolean> ≡ <implication>`: The parser first parses a `<simple Boolean>`; but to decide between `<implication>` and `<simple Boolean> ≡ <implication>`, it's left-recursive: parse `<simple Boolean>` → `<implication>` → ... → `<Boolean primary>` = `x%100 == y%100` (a relation). Then it sees `&`. Hmm, but `&` is consumed at the `<Boolean factor>` level: `<Boolean factor> ::= <Boolean factor> ∧ <Boolean secondary>`. So the parse tree is built bottom-up as: primary = `x%100 == y%100`, then factor = primary, then `<Boolean factor> ::= <Boolean factor> ∧ <Boolean secondary>` where the secondary is `x > y`. So we get `(x%100 == y%100) & (x > y)`. Then term, implication, simple Boolean. Then the top-level `<simple Boolean>` is that. 

Hmm wait, but I need to re-examine: the whole expression is `(x%100==y%100) & (x>y)` — there's no top-level `==`. Right! I confused myself. The `==` here is inside the first factor. So the parse is: factor1 = `x%100 == y%100`, then `&`, then factor2 = `x > y`. Result: `(x%100 == y%100) & (x>y)`. Correct!

And then I want to OR with `x%100 < y%100`: `(x%100 < y%100) | ((x%100 == y%100) & (x>y))`. Since `|` (∨) is at a higher level (fifth) than `==`? No wait — the precedence list says: second relational, third ¬, fourth ∧, fifth ∨, sixth ⊃, seventh ≡. But the grammar has `≡` at the TOP level (simple Boolean), which is the *lowest* precedence. Hmm, but the list says "seventh: ≡" meaning lowest. OK consistent: `≡` lowest.

So with `|` (∨) at fifth and `==` (≡) at seventh: `A | B == C & D` parses as... top-level: `<simple Boolean> ::= <simple Boolean> ≡ <implication>`. The first `<simple Boolean>` would parse `A | (B == ...)` hmm. Let's carefully parse `p | q == r & s` where the tokens are: p, |, q, ==, r, &, s.

Grammar-driven recursive descent: parse simple Boolean. It's left-recursive: parse the first `<implication>` → `<Boolean term>` → `<Boolean factor>` → ... → primary `p`. Then back up: `<Boolean factor> ::= <Boolean factor> ∧ <Boolean secondary>` — next token is `|`, not `&`, so factor = p. `<Boolean term> ::= <Boolean term> ∨ <Boolean factor>` — next is `|`, so consume it and parse a `<Boolean factor>`: secondary → primary = `q` (relation `q == r`? hmm!).

Wait, here's the thing: a `<Boolean primary>` can be a `<relation>`, and the relation is `<simple arithmetic expression> <relational operator> <simple arithmetic expression>`. The `<simple arithmetic expression>` is parsed greedily? In `q == r & s`, the primary parse: is `q == r & s` a relation? The relation is `q == r`, and then `& s` is at the factor level. But could the parser try to parse `q == r & s` where the second arithmetic expression is `r & s`? No, because `&` is not an arithmetic operator. So relation = `q == r`. Good.

So: factor1 = `p`, then `|`, then factor2 = `q == r`, giving term `p | (q==r)`. Then... next token is `&`, but we're already past the factor level (term level sees `&` and doesn't consume it; implication level doesn't; simple Boolean ≡ level doesn't). Then the statement ends? But `& s` remains → parse error!

Hmm! So `p | q == r & s` is ambiguous/erroneous: after parsing `p | (q==r)` as a term, the parser encounters `&` which cannot be consumed at the term level (only at factor level). So it would be a syntax error... unless the parser is smarter.

Hmm, actually, a recursive descent parser for this grammar: parse `<Boolean expression>` → parse `<simple Boolean>` → parse `<implication>` → parse `<Boolean term>` → parse `<Boolean factor>` → primary `p`; then loop: while next is `∧`: consume, parse factor. Next is `|`, so factor done. Then term loop: while next is `∨`: consume, parse factor → `q==r`; then next is `&`, stop. Term done. Implication: while next is `⊃`. Next is `&`, stop. Simple Boolean: while next is `≡`. Next is `&`, stop. Boolean expression done. Then the caller expects `;` or something but finds `&` → error.

So I MUST use parentheses! The problem statement itself uses "or ... and ..." phrasing. To be safe, I'll write explicit parentheses:

`modless := ((x % 100 < y % 100) | ((x % 100 == y % 100) & (x > y)))`

With explicit parens, the parse is unambiguous: `<Boolean primary> ::= ( <Boolean expression> )`.

Hmm, but careful: `(x % 100 == y % 100) & (x > y)` — inside the parens, `x%100 == y%100` is a Boolean expression = simple Boolean = implication = term = factor = secondary = primary = relation. Good.

Great, use parens everywhere.

Now, another concern: `x % 100` where `%` is a multiplying operator; `<term> ::= <factor> | <term> <multiplying operator> <factor>`. Fine.

Now let's double check the semantics of the second sort order: "x mod 100 is less than y mod 100, or x mod 100 equals y mod 100 and x is greater than y". So before(x,y) = (x%100 < y%100) OR ((x%100 == y%100) AND (x > y)). Yes, that's what I wrote.

Note: this is not a strict weak ordering, but selection sort will still produce some order; the expected output depends on the algorithm?! Hmm. This is a concern: the expected output for the second sort depends on the sorting algorithm used, since the comparator isn't transitive/antisymmetric in a proper way... Actually let's think: is it a strict weak order? 

Define before(x,y) as: let mx = x mod 100, my = y mod 100. before(x,y) = (mx < my) OR (mx == my AND x > y).

Is this a strict weak ordering? Check irreflexivity: before(x,x) = (mx<mx) OR (mx==mx AND x>x) = false. Good. Antisymmetry: before(x,y) and before(y,x)? If mx<my then not(my<mx) and not(my==mx...) so before(y,x) false. If mx==my and x>y, then before(y,x) requires my==mx and y>x, false. So no both. Transitivity of "equivalence"? Define x ~ y iff ¬before(x,y) ∧ ¬before(y,x): that's mx>my... no: ¬before(x,y) means (mx ≥ my) and not(mx==my and x>y) → mx>my or (mx==my and x≤y). Combined with ¬before(y,x): (my ≥ mx) and not(my==mx and y>x). If mx > my then ¬before(y,x) requires my ≥ mx — contradiction. So mx == my and x ≤ y and y ≤ x → x == y. So x ~ y iff x == y. So the "equivalence classes" are singletons, and the ordering... is it a strict weak order? For a strict weak order we need: if before(x,y) and before(y,z) then before(x,z) — transitivity of the strict order.

Check: before(x,y) means mx < my or (mx==my and x>y). Suppose mx < my and my < mz → mx < mz → before(x,z). ✓. mx < my, my == mz and y > z → mx < mz ✓. mx == my and x > y, then my < mz → mx < mz ✓. mx==my, x>y, my==mz, y>z → x > z ✓ (so mx < mz? No! mx == mz here). Hmm: x==y mod 100, z==y mod 100, all same residue, and x > y > z. Then before(x,z) = (mx<mz false) OR (mx==mz AND x>z true) → true ✓.

Also need: ¬before(x,y) ∧ ¬before(y,z) → ¬before(x,z)? That follows from trichotomy... Let's verify: if ¬before(x,y): either mx>my, or mx==my and x≤y. Similarly ¬before(y,z). Cases: if mx>my>mz → mx>mz → ¬before(x,z) ✓. mx>my, my==mz → mx>mz ✓. mx==my, x≤y; my>mz → mx>mz ✓; mx==my==mz and x≤y≤z → ¬before(x,z) ✓. 

Great, so it IS a strict weak ordering. The sorted result is uniquely determined: it's sorting by the key (x mod 100, -x). So any correct sorting algorithm produces the same output. 

Since the order is by (residue ascending, x descending), the result is deterministic. 

Now, similarly for the first sort: standard ascending. Deterministic.

Now let me double check the first sort produces ascending order — yes, selection sort with before = less.

Now, let me reconsider the print format. "Print the 40 numbers in this order, one per line. Print only the numbers, no other text." With emitn writing "value " then emits "\n", lines are "value \n". Hopefully the checker trims trailing spaces. There's no alternative given the standard procedures... 

Hmm, actually — could I avoid the trailing space? What if I emit the newline first for all but... no. emitn always appends a space. Unless... hmm, `emits(1, "\n")` writes the string. There's no way to remove the space. So every line will be "N \n". I'll accept.

Hmm, one more thought: maybe the checker compares exactly and expects no trailing space. Risky, but there's literally no alternative. Actually... hmm, is there? `emitc(channel, s, i)` writes the i-th character of string s. Could I convert a number to its decimal string myself using takc/length? No — I'd need to extract digits from an integer, which requires arithmetic. I could do: for a number v, repeatedly divide by 10 and build a string... but Tarn strings can be built via concatenation? Strings are immutable values (a value is an ordered set of numbers/logicals/label — no array of characters). Hmm, string parameters... Actually in Tarn, a string is a value; can I build it? The only string operations are as actual parameters. `emits(channel, s)` writes s. There's no concatenation operator. So I can't build a string from digits. So the trailing space is unavoidable. Fine.

Now, let's reconsider: does the task expect the output to have 40 lines? "Print the 40 numbers in this order, one per line." Yes.

Now let me reconsider the `random` calls: "call random(true) once, then fill an integer array of 20 elements with the next 20 values returned by random(false)". So call random(jiv) once (discarding the result? It returns 1, and sets state to 1). Then 20 calls to random(kuz).

Hmm, but `random(jiv)` as a procedure statement — will the translator accept a procedure statement calling a procedure that's declared as a function? Yes; the function value is just not used. But hmm — will the translator warn "assignment to procedure identifier" ... no.

Hmm, wait. Actually there's a subtlety: `<procedure statement> ::= <procedure identifier> <actual parameter part>`. If I write `random(jiv);` as a statement, the parser might parse it as a function designator within an expression context... Since it's in a statement position, the parser tries `<unconditional statement>` → basic statement → unlabelled basic statement: assignment statement (needs `<variable> :=` or `<procedure identifier> :=`), go to, dummy, procedure statement. So `random(jiv)` matches the procedure statement production (procedure identifier + actual parameter part). Good.

Hmm, but ambiguity with assignment: `random(jiv)` — after parsing procedure identifier `random`, the next token is `(`, which is not `:=`, so it's a procedure statement. Good.

Now, in the fill loop: `a[k] := random(kuz)`. Left part is `<subscripted variable>` `a[k]` then `:=`. Good. Hmm, `<subscripted value> ::= <array identifier> [ <subscripted list> ]` — the report writes `<subscripted value>` in one place and `<subscripted variable>` in another (sloppy). Fine.

Now let me think about whether `a[k] := random(kuz)` triggers the "subscript expression evaluated as assignment to fictitious variable" — fine.

Now let me think about the sort call: `sort(a, n, less)`. Here `a` is an actual parameter of kind array identifier, `n` is an expression (variable), `less` is a procedure identifier. Good.

Hmm, wait: `<actual parameter> ::= <string> | <expression> | <array identifier> | <switch identifier> | <procedure identifier>`. And `<actual parameter list>` items are separated by `<parameter delimiter> ::= , | ) <letter string> : (`. So plain commas work. Good.

Now, is there any issue with `less` being passed as a procedure identifier and the sort's formal `before` being called with 2 arguments? Under by-name, fine.

Now let me think about a potential problem: what if the translator implements call-by-name substitution but the substitution of `before` inside sort by `less` requires `less` to be visible? Under textual substitution into the body of sort, which is a block inside the main block, `less` (declared in the main block head) is in scope. Good.

But careful: the report says "Possible conflicts between identifiers inserted through this process and other identifiers already present within the procedure body will be avoided by suitable systematic changes of the formal or local identifiers involved." So the implementation might rename. Fine.

Now, another consideration: `sort` declares a formal `a` which is an array. Under by-name, `a[j]` in the body becomes indexing the actual array. Fine.

Now, what about the possibility that the translator implements procedures as first-class with by-value semantics for scalars? Then `n` would be copied — fine.

OK. Now let me reconsider one risky point: the `hep mib before;` specifier and calling `before(a[j], a[m])` in the body. Under a by-name textual substitution implementation, `before` → `less`, so we get `less(a[j], a[m])`. But then this is a call to procedure `less` — but wait, `less` is defined in the main block, and inside the sort body which is inside the main block — fine, `less` is in scope.

Hmm, but here's a thought: what if the implementation binds procedure parameters via a symbol table where `before` is an alias for the procedure `less`? Then `before(a[j], a[m])` calls `less` with actual parameters (a[j], a[m]) which by name substitute x→a[j], y→a[m]. Fine.

Alright.

One more consideration: the recursion/activation semantics of `random`. Since `random` has own state, and each call updates it. Fine.

Now let me think about whether to use `emitn` for the values. The values are integers in [0,65535]. emitn writes them as integers. Good.

Let me now also double check the LCG: "it replaces the state by (25173 * state + 13849) mod 65536 and returns the new state". My code: `state := (25173*state + 13849) % 65536; random := state`. Good.

And "If restart is true, random sets the state to 1 and returns 1": `state := 1; random := state` → random := 1. Good.

Now, the conditional: `zu restart ba state := 1 ko state := (25173*state+13849)%65536;`. 

Hmm, careful with the operator precedence of `%` vs `*` and `+`: both `*` and `%` are multiplying operators (second level), `+` third. So `(25173*state+13849)%65536` — I need parentheses to ensure the addition happens before the mod! Let's check: `<term> ::= <factor> | <term> <multiplying operator> <factor>`. So `(25173*state+13849)%65536` would parse as: term = factor `(25173*state+13849)` (parenthesized) then `%` then factor `65536`. Since I have explicit parentheses around `25173*state+13849`, it's fine. But if I wrote `25173*state+13849%65536` it would parse as `(25173*state) + (13849%65536)` = wrong. So keep the parens. ✓.

Now, let me write out the final program carefully, making sure every block is properly closed and the file ends with a newline.

Let me think about the top-level structure once more:

```
ova kam mib random (restart);
    hep restart;
    ova sul kam state;
        zu restart ba state := 1 ko state := (25173 * state + 13849) % 65536;
        random := state
    eki random;
hep mib less (x, y);
    kam x, y;
    less := x < y;
hep mib modless (x, y);
    kam x, y;
    modless := ((x % 100 < y % 100) | ((x % 100 == y % 100) & (x > y)));
mib sort (a, n, before);
    kam n;
    hep mib before;
    gos a;
    ova kam i;
        tiv i := 1 nep 1 lum n - 1 ra ova kam j, m, t;
            m := i;
            tiv j := i + 1 nep 1 lum n ra zu before(a[j], a[m]) ba m := j ko m := m;
            t := a[i]; a[i] := a[m]; a[m] := t
        eki i
    eki sort;
kam k;
gos a[1:20];
n := 20;   -- hmm, I removed n; use 20 directly? Let me keep a variable.
...
eki
```

Hmm, wait: after `eki sort;` we have `kam k;` — this is a type declaration in the main block head. Then `gos a[1:20];` then statements. But wait, where is `n` declared? Let me declare `kam k, n;` hmm, but then `n` is a main-program variable. But hold on — the sort procedure's formal parameter is also named `n`. Under by-name substitution, the formal `n` is replaced by the actual identifier `n`, so inside sort, `n` refers to the main program's variable. That works. But if the implementation uses a different mechanism (e.g., creating new scope entries), also fine.

Hmm, but here's a potential subtlety: what if the implementation renames the formal to avoid conflicts... whatever.

Actually, maybe simpler: pass `20` directly as the actual parameter: `sort(a, 20, less)`. Then no `n` variable needed in main. But under by-name substitution, `n` → `(20)`. Then in the body, `n - 1` → `(20) - 1`, and `tiv i := 1 nep 1 lum (20)-1 ra` — hmm, `lum (20)-1 ra`: the for list element is the arithmetic expression `(20)-1`. Then `ra`. Fine.

Hmm, but what if the implementation treats actual parameters passed to a formal declared `kam` by copying (by value)? Then it's fine too.

But there's a subtle risk with by-name substitution of an expression: if `n` appears in the body in a context where an expression like `(20)` breaks... it doesn't here.

I'll use a variable `n` in the main program to be more conventional. Actually hmm, wait: if the implementation implements by-name and the sort procedure *modifies* `n`, the main's `n` changes. It doesn't modify it. OK.

Hmm, but here's another thought: what if the implementation requires the actual parameter for a formal specified as `kam` to be... an expression of type kam. `n` is declared kam in main. Fine.

Let me now think about whether to declare `kam k, n;` — one type declaration with two identifiers. Fine.

Now, the main statements:

```
random(jiv);
tiv k := 1 nep 1 lum 20 ra a[k] := random(kuz);
sort(a, n, less);
tiv k := 1 nep 1 lum 20 ra ova kam q; emitn(1, a[k]); emits(1, "\n") eki;
sort(a, n, modless);
tiv k := 1 nep 1 lum 20 ra ova kam q; emitn(1, a[k]); emits(1, "\n") eki
```

Hmm, wait: `ova kam q; emitn(1,a[k]); emits(1,"\n") eki` — the block head is `ova kam q;` and then the compound tail. Hmm, but hold on! Is `emitn(1, a[k])` ambiguous as a procedure declaration? No, `emitn` is an identifier, but the parser would first try... ugh, the parser is in a block head context and sees identifier `emitn`. It could try a procedure declaration `emitn (1, a[k])` — the formal parameter list `(1, a[k])` fails to parse (1 is not an identifier). So backtracking needed. If the parser has committed to "block head = declaration list" without backtracking, it would error!

Hmm. This is a real risk. How would a typical implementation handle a block head `ova kam q; emitn(...); ...`? 

Think about how one would implement it: A block head parser that loops parsing declarations until it encounters something that's not a declaration. To decide, it would need lookahead/backtracking. Since the language mixes declarations and statements in the block head (as the report's examples show: `ova kam i,k,n,t; gos m[0:15]; dol mn,mp,ds; i:=n; t:=0; ...`), the parser must handle "declaration list, then statement list". The natural implementation: try to parse a declaration; if it fails (or if a lookahead test says it's a statement), parse a statement.

A common trick: check if the token sequence starts with a declaration keyword (dol, kam, hep, sul, gos, yat, mib, wun, tep) — but a procedure declaration can start with an arbitrary identifier! Hmm. E.g. in example 2: `mib RK1ST (...)` starts with `mib`. And in example 1: `mib euler`. So all the examples use `mib` at the start of procedure declarations without a type... and the type-forms start with a type keyword.

So a heuristic parser: in a block head, if the next token is `ova`, parse a block head; if it's a type keyword, dol/kam/hep/sul → type declaration; `gos` → array; `yat` → switch; `mib` or `<type> mib` → procedure; otherwise if it's an identifier → could be a procedure declaration or a statement. Ambiguity only for identifier-initial declarations.

In my program, do I have any procedure declaration starting with a plain identifier? `mib sort (a, n, before);` — starts with `mib`, good. `kam mib random(...)` starts with `kam`. `hep mib less(...)` starts with `hep`. So all my procedure declarations start with a keyword. 

But the issue remains: after `ova kam q;` (a type declaration), the next item is `emitn(1, a[k])` which starts with an identifier. If the parser is in "declaration mode" and sees an identifier, it might try to parse a procedure declaration and fail. Hmm. But the same situation arises in the report's examples: `ova kam i,k,n,t; gos m[0:15]; dol mn,mp,ds; i:=n; t:=0; ...`. Here after the declarations comes `i:=n` — an identifier followed by `:=`. So the
