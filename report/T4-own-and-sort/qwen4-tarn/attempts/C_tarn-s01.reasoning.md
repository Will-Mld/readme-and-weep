# Reasoning of qwen4:35b-a3b · C_tarn · T4 · sample 1

The model's thinking, as returned by Ollama, unedited.

## Round 0

We need to write a Tarn program. Key constraints:

1. Integer function `random` with one Boolean parameter, state must be declared inside the function itself (own state persisting between calls). In Tarn, a procedure declaration's body acts like a block. To have state survive between calls, we need... hmm. A procedure body block: each entry into the block re-declares identifiers. If declared with `sul` (own), the values survive between calls? Let's read: "A declaration may be marked with the additional declarator **sul**. This has the following effect: upon a reentry into the block, the values of own quantities will be unchanged from their values at the last exit, while the values of declared variables which are not marked as own are undefined."

So yes, `sul kam` inside the procedure body gives persistent storage. But wait: the procedure body is a block, and "At the time of an exit from a block ... all identifiers which are declared for the block lose their local significance." Own variables retain values. This is the classic Fortran SAVE. So we can write:

```
kam mib random(restart); hep restart;
    sul kam st;
    ...
```

Hmm, but the specification part must specify formal parameters, and the type declarator must be the very first symbol for a function designator value. Procedure declaration syntax: `<procedure declaration> ::= **mib** <procedure heading> <procedure body> | <type> **mib** <procedure heading> <procedure body>`.

So for a function returning integer: `kam mib random(restart); hep restart; sul kam st; ...`.

Wait — but there's a subtlety: "If the identifier of a formal parameter is declared anew within the procedure body ... it is thereby given a local significance". Here we declare `st` as own inside the body, which is fine.

But careful: the procedure body is a statement. The body would be e.g. a compound statement `ova ... eki`. Since the body acts like a block anyway, we can just write declarations followed by statements? Actually the procedure body is `<statement>`; a block is a statement, and a compound statement is a statement. So the body can be `ova sul kam st; st:=...; ... eki` — but wait, can a block body directly contain assignments after declarations without ova? The block syntax: `<unlabelled block> ::= <block head> ; <compound tail>`, where `<compound tail> ::= <statement> eki | <statement> ; <compound tail>`. Hmm, `<block head> ::= ova <declaration> | <block head> ; <declaration>`. So block head must begin with `ova`. So a block is `ova D; D; ... S; ... S eki`. Actually a compound tail is a statement followed by eki — so the last statement could be another block or compound. So the body of random would be:

```
ova sul kam st; ... statements ... eki
```

Wait but is `ova sul kam st; stmt; ... eki` a valid block? Block head = `ova sul kam st` (declaration is `<local or own type> <type list>` = `sul kam st`), then `;` then compound tail = statement `;` compound tail... and terminated with `eki`. Yes.

Hmm, but there's a subtlety about own variables and re-entry: within a single call, the statements execute; at exit (via `eki`) the identifiers lose local significance but own values persist. Good.

Actually careful: does the implementation treat the procedure body's own variables as persisting? The notes say `sul` works as described. Since the task says the state must be declared inside the function itself, we use `sul kam`.

Hmm, but actually, there might be a problem: is the state initialized? At first entry, own variables' values — "upon a reentry into the block, the values of own quantities will be unchanged from their values at the last exit, while the values of declared variables which are not marked as own are undefined." On first entry, presumably own variables are... undefined? Probably initialized to 0 by the C implementation. But we handle that with restart(true) first anyway.

Now, task 1 says random(true) sets the state to 1 and returns 1. So the state after restart is 1. Then random(false) computes state = (25173*state + 13849) mod 65536 and returns it.

Note 25173*state with state up to 65535 → about 1.6e9 which fits in 32-bit signed int (max ~2.147e9). 25173*65535 = 1,649,732,... let's compute: 25173*65535 = 25173*65536 - 25173 = 1,649,746,944 - 25,173 = 1,649,721,771. Plus 13849 = 1,649,735,620. That's less than 2^31-1 = 2,147,483,647. So no overflow. Good. But to be safe, we could compute using integers anyway; 1,649,735,620 fits. Fine.

mod: use `%` operator which for kam yields sign(a/b)*entier(abs(a/b)) — truncated division. Since both nonneg, fine.

Task 2: sorting procedure with order given as a Boolean function parameter. In Tarn, formal parameters not in value list are replaced by name. So `before` as a formal parameter which is a procedure identifier used as a function designator in the body: `before(x,y)`. The implementation must accept a procedure identifier as an actual parameter of kind `mib`. The specification part must specify all formal parameters (implementation note). The specifier for a procedure identifier is `mib` per the specifier syntax: `<specifier> ::= wun | <type> | gos | <type> gos | tep | yat | mib | <type> mib`.

Hmm, what does `<type> mib` mean — probably a procedure returning a value of that type. So `kam mib before;` in the specification part? Let's just specify: `mib before;` and `gos a; kam n;`.

Actually, the specifier for arrays: `gos a` — a is an array of integers? The type of the array elements is given by the array declaration inside; but the specifier `gos` declares the actual parameter is an array identifier. The element type... For the sorting procedure, the actual array is of integers. We need the specifier to convey that. Hmm. In the report, specifier options: `gos` alone (array identifier, no type), or `<type> gos` (array of that type). Since the actual array in main is integer array declared via `gos a[1:20]` — with what type? The array declaration inside the main program: `kam gos a[1:20]`? The array declaration syntax: `<array declaration> ::= gos <array list> | <local or own type> gos <array list>`. So `kam gos a[1:20]` declares an integer array. Then in the sort procedure, specifier for a could be `kam gos a;`. Hmm, but the actual-formal correspondence just requires the kinds match. Whether the implementation checks the element type — the notes say every formal parameter must be specified. Let's specify `kam gos a; kam n; mib before;` Hmm, but wait: within the sorting procedure body, the formal parameter `a` is used as an array identifier with subscripts a[i]. The formal parameter `a` is not declared inside the body — so it's non-local; it's replaced by name by the actual parameter, which is the actual array identifier `a` in main, declared with bounds [1:20]. Since it's name replacement, the subscripts used in the sort procedure must be within the actual bounds. Since we sort a[1..n] and n ≤ 20, fine.

Careful with name replacement: the formal parameter `n` in the sort procedure is replaced by the actual parameter expression (e.g., 20) everywhere in the body. So we must not declare `n` inside the sort body, and must not use an identifier name colliding. Actually name replacement: "Any formal parameter not quoted in the value list is replaced, throughout the procedure body, by the corresponding actual parameter, after enclosing this latter in parentheses wherever syntactically possible." So the actual parameter for n is `20` → replaced by `(20)`. Then loops `tiv i:=1 nep 1 lum n ra` become `tiv i:=1 nep 1 lum (20) ra`. Fine.

Potential trap: If the actual parameter is a simple identifier that's replaced by name, and inside the procedure body we also have local identifiers... The implementation should handle.

Also careful: name replacement of `n` might interfere with words like `nep` and `n` — "A word is recognized as a basic symbol only if no letter or digit immediately precedes or follows it." So if the actual parameter is the identifier `n` and it's replaced textually into the body, we could get issues like `n` followed by letters? No — replacement is of a formal parameter token by the actual parameter text. If the actual is `N` (capital) or `nn`, fine. But if actual parameter is `n` and the body has `nep`, replacing formal `n` in `nep`? Well, a decent implementation tokenizes; but a naive textual replacement could corrupt. The implementation presumably parses Tarn into a tree/token stream and does the substitution properly. To be safe, use identifiers for actual parameters that can't be prefixes of reserved words. Let's avoid actual parameter names that are prefixes of reserved words: avoid `n`, `s`, ... hmm, `s` isn't a reserved word but many reserved words start with s: `sul`. So using an actual identifier `n` in the main program and substituting into a body containing `sul` — if the replacement were naive textual, `sul` → `sul` contains 'n'... e.g., body text "sul" with formal `n` replaced... would become "sul"? No: replacing the character 'n' inside "sul" would give "sul"→ unchanged? "sul" has no 'n'. OK but consider body containing `nep`: replacing token `n` inside `nep` would break. A careful implementation tokenizes. But to be safe, name actual parameters distinctly, e.g. `sz` for size? Hmm, `sz` is fine (s,z not forming a reserved word). Actually let's use quite distinctive identifiers for actuals to avoid any risk: e.g. `Arr`, `Sz`, `Ord`... but wait, also name replacement of `a` (formal) by actual `a`: if the body has identifier `a` and actual is also `a`, no problem. Let's just use different names to be safe: sort procedure formal parameters `arr`, `nn`, `pred`? Hmm.

Let's think: what identifiers does the implementation allow? Identifiers: letter followed by letters/digits. Reserved words cannot be used as identifiers. Let me pick:

Main program array: `A[1:20]` — capital A. Sorting procedure formal: `a`? Then replacement inserts `A` — hmm, but the formal `a` in the body: replaced by name by actual `A`. Fine. But then careful: if I write the sort procedure with formal names `a`, `n`, `before`, and main passes `A`, `Sz`, `Less`, then all fine.

Actually there's another subtlety: inside the sort procedure body, do I declare local variables? Yes, e.g. `ova kam i, j, tmp;` — but wait, if the procedure body is itself a block with `ova`, and the actual parameters are replaced by name... Then the array bounds expressions in local array declarations must only depend on non-local identifiers. We don't need arrays in sort.

But careful: if inside the sort body I declare a local variable named the same as a formal parameter, that would shadow. Avoid.

Now, how does the sort procedure get called? A procedure statement: `Sort(A, Sz, Less)` — but the procedure statement syntax uses parameter delimiters `,` or `) letterstring : (`. With `,` delimiter it's `Sort(A, Sz, Less)`.

Hmm wait — but there's a catch: the implementation requires every formal parameter to be specified in the specification part, including by-name ones. So heading: `mib Sort(arr, nn, pred); kam gos arr; kam nn; mib pred;` Hmm — for the by-name procedure parameter `pred`, the specifier `mib` denotes a procedure identifier. `<type> mib` would denote a procedure returning a value of that type. Let me use `mib pred;` — hmm, could the parser misread `mib pred` as a procedure declaration? No, in the specification part, the specifier is followed by an identifier list.

Actually, careful: `<specification part> ::= <empty> | <specifier> <identifier list> ; | <specification part> <specifier> <identifier list> ;`. And `<specifier> ::= ... | mib | <type> mib`. Ambiguity: if I write `kam mib pred;`, could it be parsed as specifier `<type> mib` followed by identifier list `pred`? Or specifier `kam` + identifier list `mib`... no, `mib` can't be an identifier (reserved word). So `kam mib pred;` parses as `<type> mib` specifier with list `pred`. Both `mib pred;` and `kam mib pred;` should work. I'll use `mib pred;`.

Hmm, but is `mib pred` allowed given that the actual is a function designator procedure returning kam? Probably fine. To be safest maybe just `mib pred;`.

Actually, let me reconsider: maybe I should avoid depending on the specifier matching exactly and just write plausible specifications.

Now, what about the boolean function `before(x,y)` used in the sort body as `pred(a[i], a[j])`? After name replacement, `pred` becomes `Less` (the actual procedure identifier). Then `Less(a[i], a[j])` — as a function designator, `Less(A[(1)], ...)`. Fine.

Wait, name replacement: formal `pred` replaced by actual parameter `Less`, "after enclosing this latter in parentheses wherever syntactically possible" — hmm, "enclosing this latter in parentheses" — for a procedure identifier actual parameter, it's syntactically possible to enclose in parens? That'd give `(Less)(a[i],a[j])` which is nonsense. Presumably the implementation only encloses expressions. I'll trust the implementation. Risky though. Hmm. Well, the task explicitly requires passing a Boolean function as a parameter, so the implementation must support it.

Alternatively, I could avoid a procedure-parameter approach... but the task requires the order to be given as a parameter to the sorting procedure. So we do it.

Now the algorithm: insertion sort or bubble sort using `pred` as the strict "before" relation. The second comparison is a strict total order? "x mod 100 is less than y mod 100, or x mod 100 equals y mod 100 and x is greater than y". This is a strict weak order (ties possible when x mod 100 == y mod 100 and x <= y... hmm, if x mod 100 == y mod 100 and x != y, then either x<y or x>y, so it's a strict total order actually? For x,y distinct with same mod 100, exactly one of x<y, x>y holds, so pred(x,y) or pred(y,x) exactly one holds. For x,y with different mods, one of x mod100 < y mod 100 or > holds. So it's a strict total order (irreflexive, and for distinct elements exactly one direction). Good, so sorting is well-defined regardless of stability.

Insertion sort with `pred`:

```
mib Sort(a, n, pred); kam gos a; kam n; mib pred;
  ova kam i, j, v;
  tiv i:=2 nep 1 lum n ra ova
      v:=a[i];
      j:=i;
      zu pred(v, a[j-1]) ba ... 
```

Hmm, need a loop: while j>1 and pred(v, a[j-1]) do a[j]:=a[j-1]; j:=j-1; then a[j]:=v.

Using for loop with while-element: `tiv j:=i-1, 1 dap ...`? The for list element `E dap F` form: `V := E; zu ¬F ba fes ...; S; fes L3`. So the test happens after assignment each time. Careful: while-element evaluates E (arithmetic) assigned to V, then tests F. If F false, exit. So:

```
tiv j:=i-1, 1 dap j>1 ∧ pred(v,a[j]) ... 
```

No wait, that's wrong: the condition F is tested after the assignment, and if true the statement executes and then V := E again. So the loop body would be executed while the condition holds, and V is re-assigned each iteration. We want: while (j>1 ∧ pred(v,a[j-1])) do a[j]:=a[j-1]; j:=j-1. Using the while-element with V=j: assign j:=i-1, then test `j>1 ∧ pred(v, a[j])`, then body `a[j+1]:=a[j]; j:=j-1`... wait but then next iteration j:=i-1 again! The while-element reassigns V:=E each time. So the while-element can't be used for a loop where the controlled variable is modified in the body. Actually the while-element: `L3: V:=E; zu ¬F ba fes exhausted; S; fes L3;` — V is reset to E each iteration. So V must not be modified in S in a way we want to keep. So better use a labeled loop with `fes`.

Let's write insertion sort with explicit labels:

```
mib Sort(a, n, pred); kam gos a; kam n; mib pred;
    ova kam i, j, v;
    tiv i:=2 nep 1 lum n ra ova
        v:=a[i];
        j:=i;
      Louter? ...
```

Hmm, need a nested loop. Nested for loops with exit via fes... Let's structure:

```
tiv i:=2 nep 1 lum n ra ova
    v:=a[i];
    j:=i;
  outer: ...
```

Let's write:

```
tiv i:=2 nep 1 lum n ra ova
    v:=a[i];
    j:=i;
    zu j>1 ∧ pred(v,a[j-1]) ba ova
        a[j]:=a[j-1];
        j:=j-1;
        fes inner ...
```

Hmm, getting complicated. Alternative: use a while-style structure via labels:

```
mib Sort(a,n,pred); kam gos a; kam n; mib pred;
    ova kam i,j,v;
    tiv i:=2 nep 1 lum n ra ova
        v:=a[i]; j:=i;
      L1: zu j>1 ∧ pred(v,a[j-1]) ba ova
            a[j]:=a[j-1]; j:=j-1
          eki;
        fes L1;   <-- no, that would loop forever after inner ends
```

Better: use a label for the inner loop:

```
    tiv i:=2 nep 1 lum n ra ova
        v:=a[i]; j:=i;
      L2: zu (j>1) ∧ pred(v,a[j-1]) ba ova
            a[j]:=a[j-1]; j:=j-1
          eki;
        fes L2;
      L3: ... 
```

Hmm, `fes L2` unconditional after inner loop exits: the inner loop is `zu cond ba ova ... eki; fes L2;` — after the compound statement (if statement) executes, control continues to `fes L2` which jumps back to L2, re-tests the condition. If condition false now, the if statement does nothing and we go to `fes L2` again → infinite loop. Oops.

So I need the test to be a for-while element or a conditional structure. Let's use the while-element form of for properly: The while-element `E dap F` expands to:

```
L3: V := E
    zu ¬F ba fes "element exhausted";
    S;
    fes L3;
```

Here V is the controlled variable, assigned E each time. If S modifies V, then the next iteration resets V to E. So use a different controlled variable: use for-list element to control an auxiliary loop variable, not the one being modified. E.g., use while-element over a dummy counter? The while element assigns V := E where E is an arithmetic expression, so V must be an integer variable and E must be an integer expression. We could do:

```
tiv k:=1 dap (j>1 ∧ pred(v,a[j-1])) ra ova a[j]:=a[j-1]; j:=j-1 eki
```

Here the controlled variable is k, set to 1 each iteration, and j is modified in the body. That works! The while-element: k:=1; test `j>1 ∧ pred(v,a[j-1])`; if false exit inner loop (proceed to next for-list element / next statement); else execute body; loop. 

But careful with the expansion: `L3: V:=E; zu ¬F ba fes exhausted; S; fes L3;` where S is "the statement following the for clause". If S is a compound statement `ova ... eki`, then it works fine. Note that `¬F` where F is a Boolean expression — we write `(j>1) & pred(v,a[j-1])`, and the for element form is `E dap F` where E is arithmetic and F Boolean. Parsing: `tiv k:=1 dap (j>1)&pred(v,a[j-1]) ra ova ... eki`. Hmm, is there a parsing ambiguity? `<for list element> ::= <arithmetic expression> | <arithmetic expression> nep <arithmetic expression> lum <arithmetic expression> | <arithmetic expression> dap <Boolean expression>`. The `dap` is a separator (reserved word) so unambiguous. Fine.

Alternatively simpler: use a plain for loop over j with a conditional... Actually classic insertion sort can be done as:

for i := 2 step 1 until n do
  v := a[i]; j := i-1;
  while j>=1 & pred(v, a[j+1]) ... 

Hmm the "while" element as controlled by another variable. Let me just use a nested for with while-element:

```
tiv i:=2 nep 1 lum n ra ova
    v:=a[i]; j:=i;
    tiv k:=0 dap j>1 ∧ pred(v,a[j-1]) ra ova
        a[j]:=a[j-1];
        j:=j-1
      eki
  eki
```

Wait, careful: the inner while element's condition is evaluated as `¬F` where F = `j>1 ∧ pred(v,a[j-1])`. Since the condition refers to j which is modified in the body, it's re-evaluated each iteration. Good. But: does the condition get evaluated with the current values of variables each iteration? Yes, F is evaluated at each test.

Hmm, but there's a subtlety with the while-element expansion and `pred(v,a[j-1])` — name replacement substitutes `pred`→`Less`, `j`→? No, j is local, not a formal. Only formals a, n, pred are replaced. Fine.

Now one concern: after the inner while loop exits because the condition is false, the controlled variable k's value is undefined (per 4.6.5, exit due to exhaustion of for list leaves controlled variable undefined). We don't use k afterwards. Good.

Another concern: 4.6.6 says a go to from outside a for statement into it is undefined — we don't do that.

Also `tiv i:=2 nep 1 lum n ra ova ... eki` — the inner statement is a compound statement; upon exiting the compound via eki, does the for loop continue? Yes, the compound statement's `eki` is its terminator; then control goes to the next for-list element / next iteration.

Hmm wait, but there's a subtlety in 4.6.5: "Upon exit out of the statement S (supposed to be compound) through a go to statement the value of the controlled variable will be the same as it was immediately preceding the execution of the go to statement." We don't go to. Fine.

Now, does the outer for loop's step-until element `2 nep 1 lum n` work with n replaced by actual parameter (e.g. `(20)`)? Fine.

Now main program:

```
kam mib random(restart); hep restart;
    sul kam st;
    zu restart ba ova st:=1; 1?? 
```

Hmm, the function must return a value by assigning to the procedure identifier `random` in a left part. Syntax: `<left part> ::= <variable> := | <procedure identifier> :=`. So `random:=1` or `random:=st`.

```
kam mib random(restart); hep restart;
    sul kam st;
    zu restart ba random:=1 ko random:=...
```

Hmm, the arithmetic if-clause form: `zu restart ba ... ko ...`. But `restart` is hep; can it be used as the Boolean expression directly? Yes, Boolean primaries include `<variable>` of type hep.

Let's write random:

```
kam mib random(restart); hep restart;
    sul kam st;
    ova? 
```

Careful: the procedure body must be a single statement. If I write the body as `ova sul kam st; ...; ... eki`, that's the block. Actually can the body be written without the enclosing ova...eki? The body is a statement; a sequence of declarations then statement is not a statement. So the body must be a block: `ova sul kam st; stmts eki`. Hmm, but then the declarations inside the block are for the block, and the block acts as the procedure body block. That should be fine: own variable st declared inside the block, persisting across calls.

Wait — but does the implementation's `sul` handling work for own variables inside a procedure body block? The implementation notes say the report's 1976 revision with supplement. The report says sul works: on reentry values unchanged. So presumably yes, in a block. But careful: does the implementation reset own variables at each block entry for non-reentrant blocks? The semantics say own values persist.

Hmm, but a risk: maybe the implementation only supports `sul` in the outermost program or something. Let's just trust.

Alternative safer approach: declare the state as own inside the procedure body — that's what the task requires ("must be declared inside the function itself"). So `sul kam st;` inside the body.

Now the body of random:

```
kam mib random(restart); hep restart;
    sul kam st;
    zu restart ba ova st:=1 **eki** ...
```

Let's write it as:

```
kam mib random(restart); hep restart;
    sul kam st;
    zu restart ba random:=1 ko random:=st;
    zu !restart ba ova st:=(25173*st+13849)%65536; random:=st **? 
```

Hmm, simpler: use an if-then-else statement:

```
kam mib random(restart); hep restart;
    sul kam st;
    zu restart ba ova st:=1 **eki** ko ova st:=(25173*st+13849)%65536 **eki**;
    random:=st
```

Wait, but `random:=st` — the assignment to procedure identifier. But hold on: "Any occurrence of the procedure identifier within the body of the procedure other than in a left part in an assignment statement denotes activation of the procedure." So `random:=st` assigns the value. Good.

But careful about the last statement being an assignment to the procedure identifier and the body being a block whose last statement is... The block is `ova decl; S; S; ... S eki`. The last statement before eki is `random:=st` which is an assignment statement — fine.

Hmm, but wait: is the conditional statement with ko forms parsed correctly? `zu restart ba ova st:=1 eki ko ova st:=...%65536 eki; random:=st`. Conditional statement syntax: `<conditional statement> ::= <if statement> | <if statement> ko <statement> | ...`. The statement after `ko` is `random:=st` followed by `;`? Hmm, then what follows? The compound tail: `<compound tail> ::= <statement> eki | <statement> ; <compound tail>`. So after `random:=st` we need `;` then a statement then `eki`, or `eki` directly. So:

```
ova sul kam st;
zu restart ba ova st:=1 eki ko ova st:=(25173*st+13849)%65536 eki;
random:=st
eki
```

Hmm, that's a block: block head `ova sul kam st`, then `;`, then compound tail = `zu restart ba ... ko ...;` `random:=st` then `eki`. Wait, compound tail: `<statement> ; <compound tail>` where the first statement is the conditional statement, then `random:=st` and then `eki`. Yes valid.

But hold on: is there ambiguity with `zu ... ba <statement> ko <statement>`? The if statement's consequent is an unconditional statement — here `ova st:=1 eki` (a block). Fine.

Now, another concern: assignment `random:=1` and `random:=st`: types — random's type is kam (from the leading type declarator). Assignment to a kam left part from an arithmetic expression → integer transfer function entier(E+0.5). Fine.

Now, is `25173*st` safe with 32-bit ints? Yes as computed.

But careful with `%`: kam % kam → kam, truncated. Both nonnegative → fine.

Now the main program:

```
Begin of program:
```

The main program is a block: `ova declarations; statements eki`. But labels: "A label separated by a colon from a statement ... behaves as though declared in the head of the smallest embracing block". Labels must be identifiers (implementation note).

Main program structure:

```
ova kam gos A[1:20]; hep...; 
```

Wait, do I need to declare the Boolean functions Less, GreaterOrEqualMod etc. in main? They're procedures; declared via `mib` declarations in main's block head. Also the state variable of random is own inside random's body.

Main program:

```
ova kam gos A[1:20];
    kam mib Less(x,y); kam x,y; Less:=x<y **???**
```

Hmm, the procedure body for Less: it's a function designator returning hep. Type declarator must be the very first symbol: `hep mib Less(x,y); hep x, y; Less:=x<y`. Wait, but the specification part must specify all formal parameters. Body: `Less:=x<y`. Can the body just be a single basic statement `Less:=x<y`? Yes — `<procedure body> ::= <statement>`. So:

```
hep mib Less(x,y); hep x,y; Less:=x<y
```

Hmm, careful: `hep x,y` is a type declaration `hep x, y`. And the heading is `Less(x,y);` followed by value part (empty) and specification part `hep x,y;`. Then body `Less:=x<y`. So the whole declaration: `hep mib Less(x,y); hep x, y; Less:=x<y`.

Wait — but there's a parsing ambiguity issue: after the procedure heading `Less(x,y);`, the value part is `<empty>`, then the specification part `<specifier> <identifier list> ;`. Writing `hep x, y;` is the spec part. Then the body. But the body `Less:=x<y` is an assignment statement. Then the next declaration follows. Since the procedure declaration in the block head is separated by `;` from the next declaration: block head `<block head> ::= ova <declaration> | <block head> ; <declaration>`. So declarations separated by `;`.

So: `ova kam gos A[1:20]; hep mib Less(x,y); hep x,y; Less:=x<y; ...`

Uh oh — ambiguity: the declaration `hep mib Less(x,y); hep x,y; Less:=x<y` and then `;` then the next declaration. The parser must know where the procedure declaration ends. Since the body is a statement, and the next thing is `;` which could be a compound tail separator... Hmm. If the next declaration begins with a declarator like `kam`, the parser can figure it out? This could be genuinely ambiguous for a naive parser. The examples in the report do exactly this:

```
**kam mib** Step (u); **dol** u;
Step:=**zu** 0≤u∧u≤1 **ba** 1 **ko** 0

**mib** Absmax (a) Size: (n, m) Result: (y) Subscripts: (i, k);
**vix** ...
**gos** a; **kam** n, m, i, k; **dol** y;
**ova kam** p, q;
...
**eki** Absmax
```

So after `Step:=...` there's a blank line and then the next declaration. So in the reference language, declarations in a block head are separated by `;`. Hmm, but in the Absmax example, the declarations are separated by `;` and the body ends with `**eki** Absmax` — the body being a block ending with `eki`, then the procedure identifier `Absmax`? Interesting — in the examples the procedure declaration seems to end with the procedure identifier itself as a terminator?? Like `**eki** Absmax`. Hmm, that's odd. Actually in these examples, the pattern `ova ... eki` is the body and then `Absmax` appears... which would be a label? Hmm, `**eki** Absmax` — that looks like `eki` followed by `Absmax`. Maybe it's a stylistic thing where the identifier terminates. Actually maybe in these examples, the body is `ova ...eki` and then the trailing identifier is... hmm, it's ambiguous. I'll avoid it.

To reduce parsing ambiguity risk, I'll make procedure bodies compound blocks with `ova ... eki`, and separate declarations with `;`. Since a block is `ova D; D; ... S ... eki`, and the body ends with `eki`, the parser can then see `;` and continue.

Hmm, but there's still potential ambiguity: the last statement of the block body could be followed by `;` and then more statements which could be parsed as more declarations... but declarations start with declarators (sul, kam, dol, hep, gos, yat, mib, wun, tep) — a statement starting with `kam`? No, statements can't start with those words except... `kam` is not a statement starter. So the parser distinguishes declarations from statements by first token. Good.

So plan: main program as a single block, with procedure declarations in the head, then statements.

Let me now write the whole program:

```
ova kam gos A[1:20];
hep mib Less(x,y); hep x,y; Less:=x<y;
hep mib ModOrd(x,y); kam x,y; ModOrd:= ...;
...
```

Hmm, the second comparison: "x mod 100 is less than y mod 100, or x mod 100 equals y mod 100 and x is greater than y". In Tarn: `x%100<y%100 | x%100==y%100 & x>y`.

Careful about operator precedence: `==` is ≡ (lowest precedence, seventh), `&` is ∧ (fourth), `|` is ∨ (fifth). So `x%100<y%100 | x%100==y%100 & x>y` parses as `(x%100<y%100) | ((x%100==y%100) & (x>y))`? Precedence: relational (second) binds tightest, then ¬, ∧, ∨, ⊃, ≡. So `a<b | c==d & e>f` → relations grouped first: (a<b), (c==d), (e>f); then ∧ between (c==d) and (e>f) since ∧ binds tighter than ∨; then ∨. Yes: `(a<b) | ((c==d) & (e>f))`. Good, matches intent. But I'll add parentheses for clarity anyway.

Now, careful: `%` operator requires kam operands. x, y are kam formal parameters. Good.

Now the main program statements:

```
    random(true);   <-- procedure statement calling random as a procedure? 
```

Hmm. Task 1 says "call random(true) once" — as a statement. random is a function designator procedure; calling it as a procedure statement would be allowed syntactically (procedure statement = procedure identifier + actual parameter part). But "Not every procedure declaration defines the value of a function designator" — this one does. Calling as a statement is harmless. Or I could write a dummy assignment `x:=random(true)`. But that requires declaring x. Let's use a procedure statement `random(true)` — hmm, but the statement would be `<procedure statement>` which is an unlabelled basic statement. Fine. Actually, would the implementation complain about using a function designator as a statement? Syntactically allowed. But maybe safer: use it in an expression, e.g. `A[1]:=random(true)` — no, we need the next 20 values from random(false), and the first call random(true) returns 1 but the state is 1, then the first random(false) gives 25173*1+13849. Fine either way.

Let's do: `random(true);` as a statement, then loop `tiv k:=1 nep 1 lum 20 ra A[k]:=random(false)`.

Hmm, but wait: name replacement! `random(false)` as an actual parameter: the formal `restart` is replaced by name by `false`. Fine.

Hmm, careful: in the for statement `tiv k:=1 nep 1 lum 20 ra A[k]:=random(false)`, the formal parameters of random are not involved (random is called as a procedure statement, its body is inserted... hmm, actually how does the implementation handle procedure statements for procedures with by-name parameters? The body is inserted in place. Fine.)

Then sort: `Sort(A, 20, Less)` — the formal `n` replaced by name with actual `20`. Hmm, "after enclosing this latter in parentheses wherever syntactically possible" → `(20)`. Then `tiv i:=2 nep 1 lum (20) ra`. Fine.

But careful: name replacement of `a` → `A`: in the sort body, `a[i]` becomes `A[(i)]`? Hmm, enclosing in parens where syntactically possible — for an array identifier actual parameter, parenthesizing would be wrong. The implementation should handle. But there's a real risk: if the implementation naively parenthesizes actual parameters, `Sort((A), (20), (Less))` could break. Hmm. We can't control that. But the task says the implementation compiles our program; presumably it handles by-name replacement of procedure identifiers and array identifiers reasonably. Since the task explicitly asks for a sorting procedure with a Boolean function parameter, the implementation must support it.

Hmm, but here's a thought: maybe I should reduce risk by passing an array identifier vs. something else. The sort must sort in place, so the array must be passed by name (or by value, but then sorting wouldn't affect the original). So `gos` kind parameter. OK.

Another risk: what if the implementation requires the array specifier type to match? `kam gos a` should be fine.

Now, about "Every formal parameter of a procedure must be specified in the procedure heading's specification part, including parameters called by name." So for Sort: `kam gos a; kam n; mib pred;`. Hmm, wait: does the specifier `kam gos a` mean "array of kam"? Yes: `<specifier> ::= ... | gos | <type> gos | ...`. Fine.

Now about printing: "Print the 40 numbers in this order, one per line. Print only the numbers, no other text." So use `emitn(1, A[k])` then `emits(1, "\n")` for each. One per line: after each number, a newline. emitn writes the value followed by a space. So the line would be "12345 \n" — a trailing space. Is that acceptable? "Print only the numbers, no other text." A trailing space per line is probably fine for the checker (most likely token-based comparison). Alternatively, use emitsep? No, emitsep writes a space. There's no way to avoid the trailing space from emitn. That's fine.

So:

```
tiv k:=1 nep 1 lum 20 ra ova emitn(1,A[k]); emits(1,"\n") **? 
```

Hmm, `emitn(1,A[k]); emits(1,"\n")` as two statements separated by `;` inside a for clause: the for statement's statement is `<statement>`; a single basic statement. Two basic statements separated by `;` isn't a single statement unless we make it a compound. Use `ova emitn(1,A[k]); emits(1,"\n") eki`. Hmm, but the compound statement `ova ... eki` — that works. Or use a single statement: could combine into one assignment? Not needed; use ova...eki.

Hmm, but careful: inside a for statement body, using a block whose declarations... no declarations needed, `ova` with empty block head? `<block head> ::= ova <declaration> | <block head> ; <declaration>` — requires at least one declaration! So `ova S; S eki` is not a valid block per this syntax. But it IS a valid compound statement: `<unlabelled compound> ::= ova <compound tail>` and `<compound tail> ::= <statement> eki`. So `ova emitn(1,A[k]); emits(1,"\n") eki` is a compound statement. 

Wait, careful: is `ova emitn(1,A[k]); emits(1,"\n") eki` ambiguous as a block with declarations? `emitn` is an identifier, not a declarator, so it must be a statement. The compound statement interpretation: `ova` followed by compound tail = `emitn(1,A[k]) ; emits(1,"\n") ; ... ` hmm, `<compound tail> ::= <statement> eki | <statement> ; <compound tail>`. So `emitn(1,A[k])` `;` `emits(1,"\n")` `eki` — matches the second alternative with `<compound tail> ::= <statement> eki`. Good.

Actually, simpler: avoid compound and just write two separate statements after the for loop? No, we need them inside the loop. Let's write:

```
tiv k:=1 nep 1 lum 20 ra ova emitn(1,A[k]); emits(1,"\n") eki
```

That works.

Alternatively use a labeled loop with fes to avoid nesting issues. Let's keep it.

Now let's think about the string literal: `"\n"`. The implementation says C-style escape sequences inside strings, `\n` = newline. Good.

Now about the sort call twice with different comparison functions. Fine.

Now, let's think about whether `Less` and `ModOrd` as procedure identifiers can be passed as actual parameters of kind `mib`. The report says actual parameters may be procedure identifiers. Good.

One issue: in the sort procedure, the by-name parameter `pred` is used as `pred(v, a[j-1])` — a function designator. After replacement, `Less(v, A[(j-1)])`. Fine.

Another potential issue: the sort procedure's body has a local block with `ova kam i,j,v,k;`. And the formal parameter `a` is replaced by `A`. But wait: within the sort procedure body, the identifier `A` refers to the main program's array — but is the main program's array in scope? The main program block declares `A`; the sort procedure declaration appears in the main block's head; when Sort is called from within the main block, `A` is non-local to the body but valid at the call site. "If the procedure is called from a place outside the scope of any non-local quantity of the procedure body the conflicts ... will be avoided through suitable systematic changes." Here it's called from inside the main block where A is declared, so fine.

Also the formal parameter `n` replaced by the actual parameter expression. If I call `Sort(A, 20, Less)`, then `n` → `(20)`. Fine. Alternatively pass a named variable. Let's use a literal 20 or a declared integer in main. Let me declare `kam Sz;` and set Sz:=20, then pass Sz. Hmm, name replacement with identifier `Sz` → each occurrence of formal `n` in the body becomes `Sz`, and `Sz` must be in scope at the call site — it is (declared in main block). But then `n` in the body used in loop bounds becomes `Sz`, fine. Using literal 20 is simpler and avoids scope issues. But careful: if the actual parameter is the constant `20` and it's replaced textually, then things like... nothing bad. I'll use 20.

Hmm, wait. Actually there's a subtle issue with by-name replacement of a constant: `n` appears in `tiv i:=2 nep 1 lum n ra`. After replacement: `tiv i:=2 nep 1 lum (20) ra`. Fine.

Now, let's also double check the "step-until" semantics with a non-constant... fine.

Now, one more consideration: does the implementation support `%` for kam? Yes: "÷ | %" typed as `%`.

Now the `random` function and the `sul` own variable. Let's double check the semantics: "upon a reentry into the block, the values of own quantities will be unchanged from their values at the last exit". The procedure body acts like a block. So st persists. 

But hmm — one concern: will the implementation treat the `ova sul kam st; ...` block inside the procedure body such that st is a static variable? Presumably the translator compiles `sul` declarations to static storage. Yes.

Let me now also double check that `random` can be used both as a function designator and a procedure statement. I'll use it as a function designator in an expression to be safe: e.g., `dummy:=random(true);` Hmm, but that requires declaring `dummy`. Or I can write the assignment to a kam variable. Let's declare `kam junk;` in the main block head, and write `junk:=random(true)`. Hmm, but wait: assignment to a left part where the right side is a function designator of type kam assigned to kam variable — fine.

Actually simpler: just use the procedure statement `random(true)`. The report's grammar allows procedure statements for any procedure. And 4.7.5 restrictions concern parameter kinds. It's fine. But hmm, will the implementation complain "procedure statement used for a function"? Unlikely. But to be maximally safe, I'll write it as an expression: `junk:=random(true)`. Hmm, that introduces an unused variable. That's fine and safe.

Hmm, wait: there's another consideration. If `random(true)` appears as a function designator in an expression, the value assignment happens: the procedure body assigns `random:=1`. Then the expression value is 1. Good.

Let me now write the full program carefully.

```
ova kam gos A[1:20];
kam junk;
kam mib random(restart); hep restart;
    sul kam st;
    zu restart ba ova st:=1 **eki** ko ova st:=(25173*st+13849)%65536 **eki**;
    random:=st
```

Hmm wait, in typed form the reserved words are lowercase words: ova, eki, zu, ba, ko, etc. So:

```
ova kam gos A[1:20];
kam junk;
kam mib random(restart); hep restart;
    sul kam st;
    zu restart ba ova st:=1 eki ko ova st:=(25173*st+13849)%65536 eki;
    random:=st;
hep mib Less(x,y); hep x,y; Less:=x<y;
...
```

Hmm, wait. There's an ambiguity problem: after the random declaration body `random:=st`, I put `;` then the next declaration `hep mib Less(...)`. The parser sees: procedure declaration for random: heading `random(restart);` value part empty, spec part `hep restart;`, body = statement. The body statement: `zu restart ba ova st:=1 eki ko ova st:=...%65536 eki; random:=st`. Then `;` and then next declaration.

Wait, but the body being just `zu ... ko ...; random:=st` — that's not a single statement! The conditional statement followed by `; random:=st` is a sequence. Since the body must be a statement, `zu restart ba ova st:=1 eki ko ova ... eki; random:=st` — hmm, is `<if statement> ko <statement>` where the statement is `random:=st`? Yes! Conditional statement: `zu B ba S1 ko S2` where S2 = `random:=st`. So the whole thing is one conditional statement. That works as a procedure body. 

But wait, there's a catch: does the parser correctly interpret this? The conditional statement `zu restart ba ova st:=1 eki ko ova st:=(25173*st+13849)%65536 eki` is complete, then `ko` ... then `random:=st`. Then the block/declaration ends. Then `;` and next declaration `hep mib Less(x,y); hep x,y; Less:=x<y`. 

Hmm, but here's a subtlety: after the conditional statement ends with `random:=st`, we have `;` and then `hep mib Less(x,y); ...`. The parser must decide: is the body of random the conditional statement, and then `;` separates the next declaration in the block head? Or does the parser try to parse `hep mib Less(x,y); hep x,y; Less:=x<y` as part of random's body? Since the body is a single statement and it's complete, `;` ends the declaration. But a parser using the grammar: block head is `ova D | blockhead ; D`. The declaration for random ends after the body. If the parser is greedy/LL it should work out because `hep` is a declarator and can only start a declaration.

Hmm, but risk: the body statement `random:=st` — could the parser instead interpret `;` as continuing? No: a statement can't be followed by more statements without a compound grouping.

Actually, hold on. There's a potentially bigger issue: could `hep mib Less(x,y); hep x,y; Less:=x<y` be parsed as part of the *random* declaration's body in some weird way? No.

Let me reduce risk further by using compound blocks as procedure bodies:

```
kam mib random(restart); hep restart;
    ova sul kam st;
    zu restart ba ova st:=1 eki ko ova st:=(25173*st+13849)%65536 eki;
    random:=st
eki
```

Hmm, but then the body is `ova sul kam st; ...; random:=st eki` — a block. Wait, is this a block with block head `ova sul kam st` and compound tail `...; random:=st eki`? Yes. Then after `eki`, `;` and next declaration. Hmm, but now: after the body's `eki`, the parser sees `;` — could that `;` be interpreted as... The block is complete; then `;` separates declarations. Fine.

Hmm, actually wait. There's a nastier ambiguity: consider the compound statement `ova st:=1 eki` inside the conditional. Fine.

Alternatively, maybe simpler and less risky: write the random body without conditional statement syntax, using arithmetic if clause? Eh. Or use a plain sequence:

```
kam mib random(restart); hep restart;
    ova sul kam st;
    zu restart ba random:=1 ko random:=(25173*st+13849)%65536;
    zu !restart ba ova st:=random **eki**  ...
```

Getting complicated. Let's use the cleanest:

```
kam mib random(restart); hep restart;
    ova sul kam st;
    zu restart ba random:=1 ko zu kuz ba random:=1 ko random:=0;   %% nonsense
```

No. Let me think again. Simplest approach:

Body: `zu restart ba ova st:=1 eki ko ova st:=(25173*st+13849)%65536 eki; random:=st`

This is a single conditional statement (with ko form). I'm fairly confident this parses. But to be extra safe against a parser that might treat the trailing `;` weirdly, I'll wrap the whole thing so it's unambiguous. What if I write:

```
kam mib random(restart); hep restart;
    ova sul kam st;
    zu restart ba ova st:=1 eki ko ova st:=(25173*st+13849)%65536 eki;
    random:=st
eki
```

The block body: block head = `ova sul kam st`, then compound tail = `zu ... ko ...; random:=st` then `eki`. Compound tail: `<statement> ; <compound tail>` where first statement is the conditional and the compound tail is `random:=st eki`. Valid.

OK. Alternatively, I can avoid the ko-form entirely by using a Boolean if with two statements... no, if statements have no else. Could do:

```
ova sul kam st;
zu restart ba random:=1 ko random:=(25173*st+13849)%65536 ...
```
but we need to update st first then assign.

Alternative without conditional: use arithmetic if clause! 

`random:= zu restart ba 1 ko (25173*st+13849)%65536` — but the second branch doesn't update st. We could use an arithmetic expression with side effects? Subscript expressions can have side effects in Tarn (evaluation of a subscript is equivalent to assignment to a fictitious kam variable). Hmm, that's hacky. Let's keep the conditional statement form; it's standard.

Actually here's a cleaner way avoiding `ko`:

```
ova sul kam st;
zu restart ba ova st:=1; random:=1; fes done ...
```
needs labels and fes. Let's not.

Actually, maybe simplest of all: use the conditional statement in the "if statement ko statement" form but with the else branch being a compound statement:

```
    zu restart ba ova st:=1; random:=1 **...
```

Eh. Let's go with:

```
kam mib random(restart); hep restart;
    ova sul kam st;
    zu restart ba ova st:=1; random:=1; fes nxt;  -- no
```

No, keep it simple. I'll use:

```
kam mib random(restart); hep restart;
    ova sul kam st;
    zu restart ba random:=1 ko random:=0;
    zu restart ba ova st:=1 **...
```

OK stop. Final decision: use conditional statement with ko:

```
kam mib random(restart); hep restart;
    ova sul kam st;
    zu restart ba ova st:=1; random:=1 ko ova st:=(25173*st+13849)%65536; random:=st
```

Hmm, `<if statement> ::= <if clause> <unconditional statement>`. If the if-statement's consequent is `ova st:=1; random:=1` — that's two statements, not a single unconditional statement. Unless wrapped in a compound: `ova ova st:=1; random:=1 eki ko ...`. Ugly but valid? `<compound statement> ::= ova <compound tail>` — compound tail = `<statement> ; <compound tail>`; `ova st:=1` is a statement, `;`, then `random:=1` `eki`. So `ova ova st:=1; random:=1 eki` is a compound statement containing a block containing an assignment. Ugly.

Cleanest: put the state update in a separate statement and only the assignment to random in the if/else:

```
ova sul kam st;
zu restart ba ova st:=1 eki ko ova st:=(25173*st+13849)%65536 eki;
random:=st
```

Here: block head `ova sul kam st`, then compound tail = `<conditional statement> ; random:=st eki`. The conditional statement is `zu restart ba <block> ko <block>`. Both branches are compound statements (blocks with no declarations? No! Blocks require at least one declaration).

Hmm: `ova st:=1 eki` — is this a valid block? Block head requires `<declaration>`. `st:=1` is not a declaration. So `ova st:=1 eki` must be parsed as a compound statement: `<unlabelled compound> ::= ova <compound tail>`, compound tail = `<statement> eki` with statement = `st:=1`. Good — valid as a compound statement.

So the conditional statement: `zu restart ba <compound stmt> ko <compound stmt>` — valid.

Alternatively I could avoid compound statements: since st:=1 and random:=1 — I need two statements in the true branch. Alternatively:

```
zu restart ba ova kam dummy...
```
no.

Simplest restructure: handle restart with a single statement that both sets st and random? Assignment statements can have multiple left parts: `<left part list> ::= <left part> | <left part list> <left part>` where `<left part> ::= <variable> := | <procedure identifier> :=`. So `st:=random:=1` is an assignment statement with left part list `st:=` `random:=` and expression `1`. But the type check: "The type associated with all variables and procedure identifiers of a left part list must be the same." st is kam, random is kam. 

So:

```
kam mib random(restart); hep restart;
    ova sul kam st;
    zu restart ba st:=random:=1 ko st:=(25173*st+13849)%65536 & ... 
```

Hmm, need two statements again for the false branch: `st:=(25173*st+13849)%65536` and `random:=st`. Unless: use an assignment statement with left part list that computes... 

Trick: In the false branch, write `st:=random:=` ... hmm, order of evaluation: the expression is evaluated, then assigned to all left parts. Can't chain.

But here's a trick using a subscript side effect: no, too hacky.

Alternatively: `random:= st` after updating st — use the arithmetic if-clause form in an expression:

```
ova sul kam st;
st := zu restart ba 1 ko (25173*st+13849)%65536;
random := st
```

That's two clean statements. The arithmetic if clause `zu <Boolean expression> ba <simple arithmetic expression> ko <arithmetic expression>` — but careful: the arithmetic if-clause uses the *Boolean expression* directly: `zu restart ba 1 ko ...`. Since restart is hep (Boolean variable), it's a valid Boolean primary. 

And `st := zu restart ba 1 ko (25173*st+13849)%65536` — the assignment statement: left part `st:=`, expression is an arithmetic expression with if clause. Nice and clean. Types: st is kam; the expression: branch 1 is `1` (kam), branch 2 is `(25173*st+13849)%65536` (kam). Good.

Hmm, but careful about the arithmetic if-clause semantics with `%`: fine.

So:

```
kam mib random(restart); hep restart;
    ova sul kam st;
    st:=zu restart ba 1 ko (25173*st+13849)%65536;
    random:=st
```

Wait, but there's an issue: when restart is true, st := 1. When false, st := new value. Good. Then random := st. 

Now, is the body of the procedure just this block? The block: block head `ova sul kam st`, compound tail `st:=...; random:=st` then `eki`. So the full text:

```
kam mib random(restart); hep restart; ova sul kam st; st:=zu restart ba 1 ko (25173*st+13849)%65536; random:=st eki;
```

Hmm, hold on. `ova sul kam st; st:=...` — ambiguity: is `ova sul kam st; st:=...` parsed as block head `ova sul kam st` with tail `st:=...`? The block head rule: `<block head> ::= ova <declaration> | <block head> ; <declaration>`. So `ova sul kam st` is a block head, then `;` then the compound tail. But could the parser instead try to read `ova sul kam st; st` ... no, `st` alone isn't a declaration. Since declarations must start with declarators, and `st` is an identifier, the parser knows.

Hmm, but wait: what if the parser handles `ova sul kam st; st:=...` where the block head could be `ova sul kam st` — yes only one reading. Fine.

Now there's another consideration about own variables and the type declaration list: `sul kam st` is `<local or own type> <type list>` = `sul kam` + `st`. Good.

Now: is it a problem that `random` is both the procedure identifier and used inside its body? "Any occurrence of the procedure identifier within the body of the procedure other than in a left part in an assignment statement denotes activation of the procedure." We only use it in a left part. Good.

Hmm, but careful with name replacement! The formal parameter `restart` is by name (not in value part), so it's replaced by the actual parameter, e.g. `true`?? Wait — `true` is not a Tarn value! The logical values are `jiv` and `kuz`. So we call `random(jiv)` and `random(kuz)`.

Right! The Boolean literal values are `jiv` (true) and `kuz` (false). So:

```
junk:=random(jiv);   %% task 1: call random(true) once
tiv k:=1 nep 1 lum 20 ra A[k]:=random(kuz)
```

Wait, careful: name replacement of the formal parameter `restart` by the actual parameter `kuz`: the body contains `zu restart ba ...` → `zu kuz ba ...`. That's fine. But what about the identifier `st`? no conflict.

Hmm, but here's a concern: name replacement of `restart` → `kuz` — fine. And restart→`jiv` in the first call.

Now, the Less function:

```
hep mib Less(x,y); hep x,y; Less:=x<y
```

Hmm, as a procedure declaration in the main block head: `hep mib Less(x,y); hep x,y; Less:=x<y` then `;` then next declaration. The body `Less:=x<y` is a single basic assignment statement. Fine. But is `x<y` a valid Boolean expression? `<Boolean primary> ::= ... | <relation> | ...` and `<relation> ::= <simple arithmetic expression> <relational operator> <simple arithmetic expression>`. `x<y` → fine.

Wait, but there's a subtlety: name replacement of formal `x` and `y` in Less's body by actual parameters. When we call `Less(A[i], A[j-1])` — hmm, `Less(v, A[j-1])` where v is local. Then `x` → `(v)`?? and `y` → `(A[j-1])`. Then body `Less:=(v)<(A[j-1])` — wait, that's `Less:=(v) < (A[j-1])` which is fine as a Boolean expression. OK, parenthesization inside a relation is fine.

Hmm, but what if the implementation parenthesizes the actual parameters and the resulting text is `(v)<(A[(j-1)])`. That parses fine.

But wait: what if the actual parameter is `A[j]` (an array element) — could it be parenthesized incorrectly? Only if used as a function designator... not our case.

Hmm, one important concern: when we pass `Less` as an actual parameter (procedure identifier) to Sort, and inside Sort we use `pred(v, a[j-1])`. After name replacement: `Less(v, A[j-1])`? But hold on — the actual parameter for `a` is the array identifier `A` in main. Fine.

But here's a catch: the name replacement of `pred` → `Less`, and `Less`'s own body has formals `x`, `y` replaced by name too. Recursive expansion. The implementation handles this presumably (the report mentions systematic renaming to avoid conflicts).

Another concern: the identifier `Less` — could a parser have trouble? No.

Now, a potentially serious concern: name replacement of the formal `n` in Sort by the actual parameter `20`. If the implementation replaces the token `n` with `20`, then expressions like `a[j-1]` unaffected. Fine.

Hmm, but what about a formal parameter named `a` being replaced by the actual `A`: in the Sort body we write `a[i]`, which becomes `A[(i)]`? Hmm, if the implementation parenthesizes array identifiers too, `A[(i)]` would be wrong — but "wherever syntactically possible" suggests it only parenthesizes when needed/possible. An array identifier is not parenthesizable as a primary in an arithmetic expression... Actually `<primary> ::= <unsigned number> | <variable> | <function designator> | ( <arithmetic expression> )` — an array identifier is not a primary, so `(A)` is not syntactically valid; a careful implementation wouldn't parenthesize it. The report says "after enclosing this latter in parentheses wherever syntactically possible". So it parenthesizes expressions but not array identifiers. Presumably the implementation follows. I'll trust.

Hmm, but a real risk remains. Let me consider a hedge: I could avoid passing an array by name if... no, in-place sorting requires it. OK.

Another consideration: maybe I should make the sort procedure take the array and use subscripts starting at 1 — but what if the implementation's name replacement means the actual array must have matching bounds? We sort A[1..20], and A is declared [1:20]. Good.

Now the second comparator:

```
hep mib ModLess(x,y); kam x,y; ModLess:= x%100<y%100 | x%100==y%100 & x>y
```

Hmm, but wait: careful with name replacement for these functions! The formal parameters `x`, `y` are replaced by name by the actual parameters. In `Less(A[i], A[j-1])`, x → `(A[i])`, y → `(A[j-1])`. Then `x%100<y%100` becomes `(A[i])%100<(A[j-1])%100`. Fine.

But here's a catch: what if the actual parameters passed to Less are themselves expressions containing identifiers that get... no, single-level replacement, then the inner call's replacement happens when Less is invoked. Fine.

Hmm, but one more: since Less's body references its formals `x`,`y` by name, and the actual parameters are expressions, each use of x/y re-evaluates the expression. In `Less:=x<y` each is used once. Fine.

Now, an important issue with by-name parameters and side effects: in the sort, the comparison `pred(v, a[j-1])` where v is a local variable — no side effects. Fine.

Now, the main program. Let's write it out fully:

```
ova kam gos A[1:20];
kam junk;
kam mib random(restart); hep restart; ova sul kam st; st:=zu restart ba 1 ko (25173*st+13849)%65536; random:=st eki;
hep mib Less(x,y); hep x,y; Less:=x<y;
hep mib ModLess(x,y); kam x,y; ModLess:=x%100<y%100 | x%100==y%100 & x>y;
mib Sort(a, n, pred); kam gos a; kam n; mib pred; ova kam i,j,v,k;
    tiv i:=2 nep 1 lum n ra ova
        v:=a[i]; j:=i;
        tiv k:=0 dap j>1 & pred(v,a[j-1]) ra ova a[j]:=a[j-1]; j:=j-1 eki
      eki
  eki;
junk:=random(jiv);
tiv q:=1 nep 1 lum 20 ra A[q]:=random(kuz);
Sort(A, 20, Less);
tiv q:=1 nep 1 lum 20 ra ova emitn(1,A[q]); emits(1,"\n") eki;
Sort(A, 20, ModLess);
tiv q:=1 nep 1 lum 20 ra ova emitn(1,A[q]); emits(1,"\n") eki
eki
```

Wait — careful! The procedure declaration `mib Sort(a, n, pred); ...` is inside the main block head. But the formal parameter `n` — hmm, in the main block we also have identifiers... no conflict as long as main doesn't have an identifier named `n` — it doesn't (we use `q`). But careful: the name replacement replaces formal `n` in the Sort body with the actual parameter (20). Fine.

Hmm, but here's a REAL concern: name replacement of the formal `a` by `A`: what if the Sort body has a local variable named... we use i, j, v, k. No conflict with `A`, `q`, `junk`, `Less`, `ModLess`, `random`, `restart`. Good.

Another concern: the Sort body's local block declares `kam i,j,v,k;` — the block `ova kam i,j,v,k; ...statements... eki`. Wait, but here's a subtlety: `ova kam i,j,v,k;` — the block head is `ova kam i,j,v,k` and then `;` then compound tail. Good.

Now, an issue with the inner while-element for loop: `tiv k:=0 dap j>1 & pred(v,a[j-1]) ra ova a[j]:=a[j-1]; j:=j-1 eki`.

Expansion per 4.6.4.3:
```
L3: k := 0;
    zu ¬(j>1 & pred(v,a[j-1])) ba fes <next element / next statement>;
    S;   -- where S = ova a[j]:=a[j-1]; j:=j-1 eki
    fes L3;
```
So the loop: k:=0; test; if condition false → exit (proceed to next statement after the for statement, i.e., after the inner for statement comes... the outer for statement's next iteration); else execute S, loop. Correct insertion sort behavior.

Wait, but the exit from the inner for statement continues with the next statement — which is the end of the outer for body compound, so next iteration of outer loop. Good.

Hmm, one thing: `¬` is typed as `!`. The implementation handles negation. Fine.

Another thought: does the while-element form `E dap F` where E is `0` (an arithmetic expression) and F is a Boolean expression parse unambiguously? `tiv k:=0 dap j>1 & pred(v,a[j-1]) ra ...`. The parser must decide the for list element form. `dap` is a reserved word, so `0 dap <Boolean expression> ra`. Should be fine.

Hmm, but here's a subtlety: `<for list element> ::= <arithmetic expression> | <arithmetic expression> nep <arithmetic expression> lum <arithmetic expression> | <arithmetic expression> dap <Boolean expression>` — and the for list is comma-separated. With `nep`/`lum` present it's unambiguous.

Now the outer for: `tiv i:=2 nep 1 lum n ra ova v:=a[i]; j:=i; tiv k:=0 dap ... ra ova ... eki eki`.

Hmm, wait: the outer for's statement S is `ova v:=a[i]; j:=i; tiv k:=... ra ova ... eki eki` — that's a compound statement whose last statement is the inner for statement (which is itself a compound containing...). Fine.

Hold on, careful: `ova v:=a[i]; j:=i; <inner for statement> eki` — is this a valid block/compound? Compound statement = `ova <compound tail>`; compound tail = `v:=a[i] ; j:=i ; <inner for> eki`. Yes.

Now let me double check insertion sort correctness:

for i := 2 to n:
  v := a[i]; j := i;
  while j>1 and pred(v, a[j-1]): a[j] := a[j-1]; j := j-1
  (then we need a[j] := v!)

Oops! I forgot `a[j]:=v` at the end of the outer loop body. Let me add it:

```
tiv i:=2 nep 1 lum n ra ova
    v:=a[i]; j:=i;
    tiv k:=0 dap j>1 & pred(v,a[j-1]) ra ova a[j]:=a[j-1]; j:=j-1 eki;
    a[j]:=v
eki
```

Now the outer body: `v:=a[i]; j:=i; <inner for>; a[j]:=v`. Good.

Let me trace: i=2: v=a[2], j=2. Inner while: if j>1 & pred(v,a[1]): a[2]:=a[1]; j:=1. Then loop test: j>1 false → exit. Then a[j]:=v → a[1]:=v. Correct.

Great.

Now, printing. Also need to double-check: after the first sort, the array is sorted with Less; then sorted again with ModLess. Good.

Now, the values: random(jiv) sets state to 1 and returns 1; then 20 calls of random(kuz) produce the LCG values. The task says "fill an integer array of 20 elements with the next 20 values returned by random(false)". So we call random(jiv) once (discard/ignore its value or store in junk), then fill with 20 random(kuz) values. Good.

Now, potential issue: does the implementation allow a procedure statement call `random(kuz)` inside an expression (function designator) — yes.

Another potential issue: `junk` declared but assigned — fine.

Now, is `emitn(1,A[q])` valid as a function designator used as a statement? Procedure statement: `<procedure identifier> <actual parameter part>`. Yes: `emitn(1,A[q])`. Good.

Hmm, wait: the implementation notes describe emitn etc. as standard procedures available without declaration. They're presumably procedures with by-name parameters in the translator's prelude. Fine.

Now, another consideration: the notes say "The source file must end with a newline character." We'll end with a newline.

Now, let's reconsider whether `sul kam st` inside the procedure body will actually persist. There's a risk that the implementation only supports `sul` at the top level or in blocks. The notes say "The bounds of an own array (an array declared with `sul`) must be constants" — implying `sul` is supported generally. And the task says the state must be declared inside the function itself, so the intended solution uses `sul`.

Hmm, but wait: there's a subtlety with `sul` inside a procedure body. When the procedure body acts like a block and we call random multiple times, own values persist. Yes.

But careful: could the implementation treat the procedure body as a block where own variables are initialized on first entry to 0? Doesn't matter since we call with restart=jiv first.

Now, let me reconsider the type of the `random` function and assignment `random:=st`. Per 4.2.4, the left part is a procedure identifier; the type must match; st is kam and random is kam. Fine.

One more consideration: the declaration `kam mib random(restart); hep restart; ova sul kam st; ...` — the specification part `hep restart;` uses specifier `<type>` = hep with list `restart`. Good, satisfies the requirement that all formals are specified.

Now about `mib pred;` specifier — the specifier syntax includes `mib` alone. Good.

Now let me think about whether `kam gos a; kam n; mib pred;` in the Sort heading parses. `<specification part> ::= <specifier> <identifier list> ; | <specification part> <specifier> <identifier list> ;`. So `kam gos a; kam n; mib pred;`. Note `<specifier> ::= ... | gos | <type> gos | ...`. `kam gos` = `<type> gos`. Then `a` then `;`. Good.

Potential ambiguity: `kam gos a;` — could `kam` be read as specifier `<type>` and then identifier list `gos a`? `gos` is a reserved word, cannot be an identifier. So the only parse is `<type> gos` + `a`. Good.

Now, what about the procedure statement `Sort(A, 20, Less)`. The actual parameter list: `A` (array identifier), `20` (expression), `Less` (procedure identifier). Good.

Hmm, wait. There's a potential problem: `<actual parameter> ::= <string> | <expression> | <array identifier> | <switch identifier> | <procedure identifier>`. And `<expression>` includes `<arithmetic expression>`, `<Boolean expression>`, `<designational expression>`. And `<procedure identifier> ::= <identifier>`, `<array identifier> ::= <identifier>`. Ambiguity for `A`: it's an identifier; the implementation must resolve by context (kind checking). Should be fine.

Now let's consider: is `Less` as an actual parameter going to be treated as a procedure identifier? The implementation must know from the formal's specification (`mib pred`) that the corresponding actual must be a procedure identifier. Fine.

Another thought on robustness: maybe avoid the `!` negation and precedence complexities. Fine as is.

Now let's double-check the second comparison semantics: "x mod 100 is less than y mod 100, or x mod 100 equals y mod 100 and x is greater than y". So ModLess(x,y) = (x%100 < y%100) | ((x%100 == y%100) & (x>y)). Good.

Note: x could be negative? The LCG produces values in [0, 65535], all nonnegative. So mod is straightforward.

Now, one thing to verify: the task says "Write an integer function random with one Boolean parameter restart." Done. "Write a sorting procedure that sorts the elements a[1],...,a[n] ... The order is given to the sorting procedure as a parameter: a Boolean function before(x,y)". Done (I named it pred).

Now let's also double check that using a function designator as an actual parameter for a by-name procedure parameter is fine. Yes.

Now, another consideration: should the sort procedure be declared before use? In Tarn, declarations in a block head — order shouldn't matter. Fine.

Now, formatting: The program must be a single file. Let me write it out cleanly with the typed symbols.

One more concern: reserved words used as identifiers — `v` is fine, `k`, `i`, `j`, `q`, `junk`, `A`, `Less`, `ModLess`, `Sort`, `random`, `pred`, `st`, `restart`, `x`, `y`, `n`, `a`. Hmm! `a` is used as the formal parameter name of Sort, and `A` is the main array. Case-sensitive: `abc` and `ABC` are different identifiers. So `a` and `A` are distinct — but name replacement: formal `a` → actual `A`. If the implementation is case-sensitive (as stated), this is fine. But if there's any case-insensitivity... The notes explicitly say letters are case-sensitive. OK.

Hmm, but to be extra safe, maybe name the Sort formal parameters differently from the actuals: formal `arr`, `sz`, `ord`? But then name replacement replaces `arr`→`A` etc. That's cleaner and avoids any confusion with reserved words or case. Let's do that:

`mib Sort(arr, sz, ord); kam gos arr; kam sz; mib ord; ova kam i,j,v,k; ...`

Hmm, but wait: if the implementation does naive textual replacement of `sz` → `20`, could it affect other tokens? No, `sz` is a distinct identifier token. But careful: what if the implementation replaces by naive string substitution and the body contains identifiers containing `sz` as a substring? None do.

Hmm, one risk: if the implementation replaces formal `arr` with `A` but also there's a risk with `ord`... no.

Let me use formal names that are clearly distinct: `wArr`, `wN`, `wOrd`? Hmm, but `wN` contains `N`... doesn't matter.

Actually, hmm, thinking about naive textual substitution risk more: if the implementation replaces the token `n` (formal) everywhere in the body text with the actual text, and the body contains `nep`... A tokenizer-based replacement is safe. I'll use distinctive formal names anyway to hedge: `arr`, `sz`, `ord` — hmm, but `sz`... if the implementation does naive character-level replacement of the identifier `n`... we don't have a formal named `n` anymore. Good, using `sz` removes any risk of a naive replacement of `n` corrupting `nep`. Wait, but if the implementation did naive replacement of `n`, our `nep` in the body would break. With formal `sz`, there's no formal named `n`, so no replacement of `n`. 

Similarly, formal `a` → `A`: if the implementation did naive replacement of the identifier `a`... there is no identifier `a` in the body anymore (we renamed to `arr`). But careful: if naive replacement of `arr` → `A`, would it also affect other tokens? No token contains `arr` as substring except `arr` itself. Good.

And `ord` → `Less`: no other token contains `ord`. Good.

Let me finalize with these formal names.

Actually hmm, wait. There's another thought: what about the main program's array `A` and the sort formal `arr`: after replacement, body uses `A[...]`. Good.

Now let me write the final program:

```tarn
ova kam gos A[1:20];
kam junk;
kam mib random(restart); hep restart;
    ova sul kam st;
    st:=zu restart ba 1 ko (25173*st+13849)%65536;
    random:=st
eki;   -- no! 
```

Wait, careful: the main program is a block: `ova declarations; ... statements ... eki`. The procedure declarations are in the block head. So the structure is:

`ova D; D; D; D; stmt; stmt; ... stmt eki`

where D's are the array declaration, junk type declaration, and the four procedure declarations (random, Less, ModLess, Sort).

So:

```
ova kam gos A[1:20];
kam junk;
kam mib random(restart); hep restart; ova sul kam st; st:=zu restart ba 1 ko (25173*st+13849)%65536; random:=st eki;
hep mib Less(x,y); hep x,y; Less:=x<y;
hep mib ModLess(x,y); kam x,y; ModLess:=x%100<y%100 | x%100==y%100 & x>y;
mib Sort(arr, sz, ord); kam gos arr; kam sz; mib ord; ova kam i,j,v,k;
    tiv i:=2 nep 1 lum sz ra ova
        v:=arr[i]; j:=i;
        tiv t:=0 dap j>1 & ord(v,arr[j-1]) ra ova arr[j]:=arr[j-1]; j:=j-1 eki;
        arr[j]:=v
    eki
eki;
junk:=random(jiv);
tiv q:=1 nep 1 lum 20 ra A[q]:=random(kuz);
Sort(A, 20, Less);
tiv q:=1 nep 1 lum 20 ra ova emitn(1,A[q]); emits(1,"\n") eki;
Sort(A, 20, ModLess);
tiv q:=1 nep 1 lum 20 ra ova emitn(1,A[q]); emits(1,"\n") eki
eki
```

Hmm, wait: the procedure declaration for random ends with `random:=st` and then `;` then the next declaration `hep mib Less(...)`. The body of random is the block `ova sul kam st; st:=...; random:=st eki`. Wait, I wrote `ova sul kam st; st:=zu restart ba 1 ko (25173*st+13849)%65536; random:=st eki`. Hmm, `st:=zu restart ba 1 ko (25173*st+13849)%65536` — the arithmetic if clause form. Let me double check the arithmetic if clause syntax: `<arithmetic expression> ::= <if clause> <simple arithmetic expression> ko <arithmetic expression>`, where `<if clause> ::= zu <Boolean expression> ba`. So `zu restart ba 1 ko (25173*st+13849)%65536`. The simple arithmetic expression is `1` and the final arithmetic expression is `(25173*st+13849)%65536`. Hmm, but the ko-part is `<arithmetic expression>` = `<simple arithmetic expression> | <if clause> <simple arithmetic expression> ko <arithmetic expression>`. `(25173*st+13849)%65536` is a simple arithmetic expression. Good.

Wait, careful with the assignment statement parsing: `st:=zu restart ba 1 ko (25173*st+13849)%65536;` — hmm, the assignment statement is `<left part list> <arithmetic expression>`; the expression is `zu restart ba 1 ko ...`. Then `;` separates. Could the parser instead greedily try to extend the expression? The next token is `;` which is a separator, not part of an expression. Fine.

Now, is there an issue with `random:=st` being the last statement of random's body block? The block is complete with `eki`. Fine.

Now the Less declaration: `hep mib Less(x,y); hep x,y; Less:=x<y;`. Hmm — the body `Less:=x<y` followed by `;` and then the next declaration `hep mib ModLess(...)`. Fine.

But hmm, there's a subtle risk here: `Less:=x<y` — could `x<y` be ambiguous with something? No.

Now the potential parsing issue with `hep x,y;` as specification part vs. body: `hep mib Less(x,y); hep x,y; Less:=x<y` — the heading is `Less(x,y);`, then value part (empty), then specification part `hep x,y;`, then body `Less:=x<y`. Fine.

Hmm, one thing: could the parser interpret `hep x,y` where x and y are... yes it's a type declaration. Fine.

Now the ModLess: `hep mib ModLess(x,y); kam x,y; ModLess:=x%100<y%100 | x%100==y%100 & x>y`. Let me add parens: `ModLess:=(x%100<y%100) | ((x%100==y%100) & (x>y))`.

Hmm, careful: `==` is the equivalence operator; `(x%100==y%100)` — is a relation or equivalence? `==` is ≡ which is a logical operator with lowest precedence. So `(x%100) == (y%100)` as Boolean equivalence. Fine. Precedence: ≡ is lowest, so `((x%100==y%100) & (x>y))` needs the parens — I have them.

Now, hmm, one more consideration: after name replacement, ModLess's formals x,y are replaced by the actual parameters, e.g. `v` and `arr[j-1]`... wait, in Sort we call `ord(v,arr[j-1])` → `ModLess(v,A[j-1])` → x → `(v)`, y → `(A[j-1])`. Hmm, would the implementation parenthesize `A[j-1]`? It's an expression (a variable), so `(A[j-1])` is fine in arithmetic contexts. In `((v)%100<(A[j-1])%100)` fine.

OK. Now, one important question: does the implementation support a Boolean function called from within a by-name procedure parameter's context? Should be fine.

Another potential problem: `ord` — is that a reserved word? No.

Now let me reconsider the `junk:=random(jiv)` statement. It's an assignment statement in the main block. Fine.

Now, is there an issue with the main program having a declaration `kam junk;` that is unused otherwise? Fine.

Let me reconsider: could there be an issue with the array declaration `kam gos A[1:20]`? Syntax: `<array declaration> ::= gos <array list> | <local or own type> gos <array list>`; `<array segment> ::= <array identifier> [ <bound pair list> ]`. So `kam gos A[1:20]`. Good.

Now, the bound pair list `1:20`. Good.

Another thought: maybe the implementation requires the array declaration to come before its use in procedure declarations? No, order in block head shouldn't matter.

Now, output format: 40 numbers, one per line. Using emitn + emits("\n"). 

Hmm, should I worry that emitn writes a trailing space and emits writes "\n", giving "  123 \n"? Lines with trailing spaces. Probably fine.

Alternatively, is there a way to print a number without trailing space? No. Fine.

Now let me reconsider one risk: the `tiv t:=0 dap ...` while-element. The implementation must support while-elements (they're in the report). I'm fairly confident.

But hmm, there's a subtle issue with 4.6.4.3's expansion and the controlled variable `t`: the expansion is

```
L3: t := 0;
    zu ¬F ba fes <exhausted>;
    S;
    fes L3;
```

The translation to C: the translator presumably implements the for statement with a loop. Since `t` is not modified in S, this works. But note: the expansion uses the controlled variable assignment each iteration. That means the loop is: while F do S. Good.

Hmm, but what if the implementation implements while-elements in a way where F is evaluated once? No, per the spec F is evaluated each time (it says the notation is described in terms of Tarn statements, so evaluated in the loop).

Alternatively, to be safest, I could implement the inner loop with explicit labels and `fes`, structured properly:

```
mib Sort(...); ... ova kam i,j,v;
tiv i:=2 nep 1 lum sz ra ova
    v:=arr[i]; j:=i;
  L1: zu j>1 & ord(v,arr[j-1]) ba ova arr[j]:=arr[j-1]; j:=j-1 eki;
    fes L1  -- infinite loop problem
```

The problem: after the inner if fails, `fes L1` jumps back and retests → then the if is skipped → then `fes L1` again → infinite. So we'd need a nested label structure:

```
  L2: zu j>1 & pred(...) ba ova ... eki;
      ...
```

To do it with labels correctly: 
```
  L1: zu cond ba ova arr[j]:=arr[j-1]; j:=j-1; fes L1 eki   -- hmm, fes inside
```
Hmm: `zu cond ba ova ...; fes L1; arr[j]:=v`? no.

The clean label version:

```
    v:=arr[i]; j:=i;
  L1: zu (j>1) & ord(v,arr[j-1]) ba ova arr[j]:=arr[j-1]; j:=j-1; fes L1 eki;
```
Hmm, the if-statement's consequent is a compound statement `ova arr[j]:=arr[j-1]; j:=j-1; fes L1 eki`. That works: if cond true → execute the block which does the shift and jumps back to L1. If cond false → the if statement does nothing and control continues after it. That's correct insertion sort with labels! And no for-while-element needed.

But then the outer loop: the labels must be local. Labels behave as though declared in the head of the smallest embracing block. L1 labels a statement inside the Sort body block. A go to to L1 from within — fine (same block). 

Hmm, but the report says go to into a compound statement is allowed, and a go to from outside into a block is not allowed. Here the go to L1 is within the same block (the ova inside the Sort body). Actually the block containing L1 is the innermost `ova ... eki` in the Sort body. Hmm, the label L1 is inside the compound statement `ova ... eki` which is the body of the outer for's statement. A go to from a statement within that compound to L1 which is also within that compound — allowed ("A go to statement may, however, lead from outside into a compound statement").

Hmm, but wait: the outer for statement's controlled variable — 4.6.5: upon exit out of S through a go to, the value of the controlled variable is preserved; we don't exit the outer for via go to. And 4.6.6: go to leading into a for statement from outside is undefined — we don't.

Both approaches are valid. Which is safer with respect to the implementation? The for-while-element approach relies on the implementation's for-statement handling; the labeled approach relies on label handling. I think the for-while-element is elegant but the labeled version is more explicitly "standard Tarn". Hmm.

Actually, hmm, there's a consideration: in the labeled version, the label L1 inside a compound statement — but the outer for statement's body is that compound. The go to L1 jumps within it. Fine.

I'll use the while-element version since it avoids labels entirely and directly expresses the intent... Actually, let me think about which is more robust. Risk with while-element: none major; the report defines it precisely. Risk with labels: the implementation note says labels must be identifiers (fine). 

I'll go with the while-element for the inner loop. Actually, you know what, let me use a bubble sort instead? Bubble sort with a single loop:

```
tiv i:=1 nep 1 lum (sz-1) ra ova
    tiv j:=sz, ... 
```
Nested loops needed anyway. Insertion sort is fine.

Alternatively, use a single while-element nested in a for... Let's keep insertion sort with the while-element.

Hmm, one more consideration: what if the implementation's for-while-element expansion causes the controlled variable to be modified in ways that break the outer loop? The outer loop's controlled variable is `i`, modified only via the step. Inner uses `t`. Fine.

Wait, but there's a subtlety: in the while-element expansion, `fes "element exhausted"` — when the inner for list is exhausted, control goes to the next element in the for list, or if it's the last element, to the next statement after the for statement. Our inner for clause has one element, so exhaustion → next statement after the inner for statement, which is `arr[j]:=v`, then end of the outer compound → next outer iteration. 

Now let me also double check the outer for's step-until element: `i:=2 nep 1 lum sz`. Semantics: V:=A (=2); test `(V-C)*sign(B) > 0` → `(i-20)*1 > 0` → false initially; execute S; V:=V+B (i:=i+1); repeat. So i goes 2..20. Correct.

Now let me write the final program with nice formatting.

```tarn
ova kam gos A[1:20];
kam junk;

kam mib random(restart); hep restart;
    ova sul kam st;
    st:=zu restart ba 1 ko (25173*st+13849)%65536;
    random:=st
eki;

hep mib Less(x,y); hep x,y; Less:=x<y;

hep mib ModLess(x,y); kam x,y;
    ModLess:=(x%100<y%100) | ((x%100==y%100) & (x>y));

mib Sort(arr, sz, ord); kam gos arr; kam sz; mib ord;
    ova kam i,j,v,t;
    tiv i:=2 nep 1 lum sz ra ova
        v:=arr[i]; j:=i;
        tiv t:=0 dap j>1 & ord(v,arr[j-1]) ra ova
            arr[j]:=arr[j-1]; j:=j-1
        eki;
        arr[j]:=v
    eki
eki;

junk:=random(jiv);
tiv q:=1 nep 1 lum 20 ra A[q]:=random(kuz);
Sort(A, 20, Less);
tiv q:=1 nep 1 lum 20 ra ova emitn(1,A[q]); emits(1,"\n") eki;
Sort(A, 20, ModLess);
tiv q:=1 nep 1 lum 20 ra ova emitn(1,A[q]); emits(1,"\n") eki
eki
```

Hmm, now I'm worried about one thing: the block head structure. The main program block: `ova kam gos A[1:20]; kam junk; kam mib random(...); ...; hep mib Less(...); ...; mib Sort(...); ... statements ... eki`.

The tricky part: the procedure declaration `kam mib random(restart); hep restart; ova sul kam st; st:=...; random:=st eki` — the body ends with `eki`, then `;` then `hep mib ModLess...`. 

Hmm, potential ambiguity: after the random procedure declaration's body `...eki`, we have `;` then `hep mib ModLess(x,y);`. A parser reading the block head `ova <declaration>` list: after `eki` the declaration is complete; `;` then a new declaration must start with a declarator: `hep` ✓. Fine.

But here's a real concern: inside random's body block, `ova sul kam st;` — the block head is `ova sul kam st` — wait, could the parser read `ova sul kam st` as block head with declaration `sul kam st`, then `;`, then compound tail `st:=zu restart ba 1 ko (25173*st+13849)%65536; random:=st`, then `eki`. ✓.

OK, but there's another concern I want to double-check: the `Less` and `ModLess` procedure declarations have bodies that are single basic statements (assignment statements). Then `;` then the next declaration. When the parser sees `Less:=x<y;` it must decide if the declaration ended. Since the body is a statement and `Less:=x<y` is a complete assignment statement, followed by `;` → next declaration. But greedy parsers might try to see if `hep mib ModLess(x,y)` could be part of... no, `hep` can't continue an assignment statement.

Hmm, but for the ModLess body `ModLess:=(x%100<y%100) | ((x%100==y%100) & (x>y));` followed by `mib Sort(...)`. Fine.

Now, another thought: should I be worried that `mib Sort(arr, sz, ord);` might be parsed ambiguously — `mib` as a declarator starts a procedure declaration: `<procedure declaration> ::= mib <procedure heading> <procedure body>`. ✓.

Now, what about the `<value part> ::= yor <identifier list> ; | <empty>` in the Sort heading: we have `mib Sort(arr, sz, ord);` then the spec part `kam gos arr; kam sz; mib ord;` then the body. ✓.

Hmm, one risk: the specifier `mib ord` — the parser reading the specification part: `<specifier> ::= ... | mib | <type> mib`. Seeing `mib` then `ord` → specifier `mib`, list `ord`. ✓.

Now — hmm, wait. Is `kam gos arr` correct given that the actual parameter is `A`, an array of kam? Yes.

Another thought: what about the requirement that all formal parameters be specified? We specified arr, sz, ord. ✓

Now, about the call `Sort(A, 20, Less)`: parameter delimiter `,`. ✓

Let me now think about whether the implementation might have trouble with `random` being called as a function designator whose body contains `sul` own variable. Fine.

One more consideration: what if the implementation treats the procedure body as a block and resets own variables... no, sul is specifically for this.

Another potential issue: the task says the state "must survive between calls; that state must be declared inside the function itself, not as a variable of the main program or of any enclosing block". Our `sul kam st` is inside random's body block. ✓

Now, let me reconsider the possibility that the implementation doesn't support `sul` on simple variables inside procedure bodies, or that it treats a procedure body as a block that's re-entered each call and own variables persist. That's exactly the Fortran SAVE semantics. Should be fine.

Let me also double check: is `st:=zu restart ba 1 ko (25173*st+13849)%65536;` valid? The assignment statement: `<left part list> <arithmetic expression>` = `st:=` + `zu restart ba 1 ko (25173*st+13849)%65536`. Hmm, wait: is there an issue with parsing `zu restart ba 1 ko ...` where `1` is the simple arithmetic expression and then `ko`? Yes that's the documented arithmetic if-clause. ✓

But hmm — one concern: could the parser interpret `zu restart ba 1 ko (25173*st+13849)%65536` differently, e.g., the `<if clause> <simple arithmetic expression> ko <arithmetic expression>` where the simple arithmetic expression is `1`? Yes exactly.

Alright. Alternatively I could use the conditional statement form to be more conservative... The arithmetic if-clause is used in the report's examples: `**zu** q **ba** n-1 **ko** n` — yes, exactly this form appears in the report examples (3.3.2, last line). ✓ Good, that gives me confidence.

Now, the output. Let me reconsider: maybe I should print using emitn for each and emits("\n"). 40 lines. ✓

Now let me think about whether there might be an issue with the name replacement when calling `Less` from within Sort with actual parameters `v` and `arr[j-1]` where `v` is local to Sort's body block. After Sort's body is expanded into the call site (main program), `v` is declared in Sort's body block (the inner `ova kam i,j,v,t`), and Less's body will be expanded with x → `(v)`. Since `v` is local to the block that is in scope at the expansion point, fine.

Hmm, wait. Actually there's a subtlety: Less's body is `Less:=x<y`, and the formal `x` is replaced by `(v)` — the identifier `v` must be in scope where Less is called. It is (inside Sort's body). But then when Less's body is expanded, does `v` refer correctly? Yes.

OK. Another consideration: nested name replacement could cause identifier capture. E.g., Sort's formal `arr` → `A`, `sz` → `20`, `ord` → `Less`. Then in Sort's body, `ord(v,arr[j-1])` → `Less(v,A[j-1])`, which is a function designator call that expands Less's body with x→(v), y→(A[j-1]). All good.

Potential capture problem: Less's formals `x`,`y` replaced by name — if Less's body contained an identifier that clashes... it doesn't.

Now, is there a risk that the implementation requires that a procedure identifier used as a function designator (in an expression context) be of a declared type — yes, Less is declared `hep mib`. In Sort's body, `ord(v,arr[j-1])` is used as a Boolean primary. After replacement, `Less(v,A[j-1])` used as Boolean primary → Less is hep. ✓

Now, ModLess's use: `ord(v,arr[j-1])` → `ModLess(v,A[j-1])` — same. ✓

Alright. One more: the second sort's comparator uses `%` on kam values. After replacement, `(v)%100` etc. Fine.

Now, let me consider: should the sorting procedure be a procedure statement or could it also be... it's a statement procedure (no type declarator). We call it as `Sort(A, 20, Less);`. ✓

Let me reconsider the requirement "Main program: call random(true) once". We do `junk:=random(jiv);`. Hmm, but this discards the value 1. Fine. Actually maybe cleaner: just write `random(jiv)` as a procedure statement. Both work. I'll keep the assignment to `junk` to be safe (using it as a function designator, which is definitely supported).

Hmm, but actually — could the implementation complain that `junk` is assigned but never used? No.

Wait, actually there's one more consideration: the task says random is an "integer function". Our declaration `kam mib random(restart)` makes it a kam-valued function. ✓

Let me also double check the `%` operator with kam operands: 25173*st where st is kam. ✓. And mod 65536: `(25173*st+13849)%65536` — both operands kam → kam result, truncated division, nonnegative → correct mod. ✓

Now, what about the multiplication overflow: st max 65535 → 25173*65535+13849 = 1,649,735,620 < 2^31. ✓ 

Let's compute the actual sequence to sanity check (not needed for the answer, but let's verify no overflow): first call with jiv → state=1, returns 1 (discarded). Then random(kuz): state = 25173*1+13849 = 39022. Then 25173*39022+13849 = 982,310,... let's see: 25173*39022 = 25173*39000 = 981,747,000; plus 25173*22 = 553,806 → 982,300,806; +13849 = 982,314,655. mod 65536: 982,314,655 mod 65536. Fine, no overflow. Max intermediate 1,649,735,620 < 2,147,483,647 ✓.

Now let me finalize formatting and make sure there are no stray issues like using reserved words as identifiers. Reserved words: ova, eki, zu, ba, ko, tiv, ra, nep, lum, dap, fes, vix, sul, kam, dol, hep, gos, yat, mib, wun, tep, yor, jiv, kuz. 

My identifiers: A, junk, random, restart, st, Less, ModLess, x, y, Sort, arr, sz, ord, i, j, v, t, q. None collide. Note: `i` and `j` fine. `v` fine. Hmm, is `v` at risk? `vix` is a reserved word but `v` alone is an identifier. ✓

Wait — "A word is recognized as a basic symbol only if no letter or digit immediately precedes or follows it." So `v` followed by `ix`... no, `vix` is a separate token; my identifier `v` followed by space. Fine.

Hmm, one concern: In the Sort body I use identifier `t`. Is `t` a problem? No.

Let me also double check that `emits(1,"\n")` — the string literal uses `"` quotes and `\n` escape. ✓

Now, another thought about `emitn(1,A[q])`: emitn is a standard procedure with parameters (channel, integer). Should the actual parameter `A[q]` be fine? Yes.

Hmm, hold on. One thing I should double check: name replacement when calling emitn. The standard procedures emitn etc. are presumably implemented as built-in procedures in the translator, not as Tarn by-name expansions. Fine.

Final check on the block head of the main program: after the Sort procedure declaration ends with `eki` then `;` then the first statement `junk:=random(jiv);`. ✓

Now let me also think: is it OK for the main program to be a block `ova ... eki`? `<program> ::= <block> | <compound statement>`. ✓

Let me write it out nicely with indentation. Also ensure the file ends with a newline (the fenced block content ends with a newline after the final `eki`).

One more consideration on the sorting procedure name: `Sort` — capital S, fine.

Hmm, now let me reconsider one thing: the implementation note says "Every formal parameter of a procedure must be specified in the procedure heading's specification part, including parameters called by name." Our Sort specifies all three. Less and ModLess specify x,y. random specifies restart. ✓

Another thought: should the sorting procedure's array parameter specifier be `kam gos arr` or just `gos arr`? Using `kam gos arr` adds type info matching the actual. If the implementation validates element types, `kam gos arr` matches. If the implementation somehow expects... I'll use `kam gos arr`.

Hmm, but wait: is there a risk that `kam gos arr` is parsed as specifier `<type> gos` + identifier list `arr`? Yes that's what we want. ✓

Now, let me reconsider whether there might be an issue with by-name parameter `ord` being replaced by `Less` and then `Less(v, A[j-1])` where `Less` is a procedure identifier used as a function designator. The report says a function designator is `<procedure identifier> <actual parameter part>`. ✓

I think we're good. Let me also consider adding a guard: what if the implementation requires that procedure declarations not be nested in a certain way? They're all at the same level in the main block head. Fine.

Let me write the final answer.

Actually, one more consideration about printing: "Print the 40 numbers in this order, one per line." Our loop prints 20 after the first sort and 20 after the second. ✓

Let me also double-check the while-element syntax once more: `<for list element> ::= <arithmetic expression> dap <Boolean expression>`. So `t:=0 dap j>1 & ord(v,arr[j-1])`? No wait: the for clause is `tiv t:=<for list> ra`, so the element is `0 dap j>1 & ord(...)`. So the full clause: `tiv t:=0 dap j>1 & ord(v,arr[j-1]) ra`. ✓

Precedence check: `j>1 & ord(...)` → relational first (j>1), then ∧. So `(j>1) & ord(...)`. ✓ 

Hmm, is there any chance the parser reads `0 dap j>1` ... no ambiguity.

One last thought about the inner for's while-element and the outer for's step-until element both using the controlled variable assignment mechanism: no interference.

Also: 4.6.5 says upon exit through exhaustion the controlled variable is undefined. We don't use `t` or `i` after. Actually, after the inner for's exhaustion, the next statement is `arr[j]:=v` — doesn't use t. ✓ And after the outer for's exhaustion, the next statement is the print loop. ✓

Let me write out the final program.

Actually, hold on. Let me reconsider one thing about `st:=zu restart ba 1 ko (25173*st+13849)%65536;`. There's a subtle issue: when restart is jiv, st becomes 1, random:=1. But what about subsequent calls with kuz — fine.

But: what if the implementation's evaluation of the arithmetic if-clause evaluates both branches or something? No.

Also: is there a risk that the arithmetic if clause `zu restart ba 1 ko ...` requires the Boolean expression to be `hep` typed — yes, restart is hep. ✓

Also — hmm, one possible issue: in the report, the arithmetic if clause's Boolean expression is given as `<if clause> ::= zu <Boolean expression> ba`. ✓

Final answer below. Let me write it with careful spacing, using the typed symbols.

Also should I include a comment with `vix`? Not necessary; "Print only the numbers" refers to output. I'll avoid comments to minimize risk (the comment conventions are odd). Actually comments could be risky (e.g. `; vix ... ;`), so no comments.

Final program:

```tarn
ova kam gos A[1:20];
kam junk;
kam mib random(restart); hep restart;
    ova sul kam st;
    st:=zu restart ba 1 ko (25173*st+13849)%65536;
    random:=st
eki;
hep mib Less(x,y); hep x,y; Less:=x<y;
hep mib ModLess(x,y); kam x,y;
    ModLess:=(x%100<y%100) | ((x%100==y%100) & (x>y));
mib Sort(arr,sz,ord); kam gos arr; kam sz; mib ord;
    ova kam i,j,v,t;
    tiv i:=2 nep 1 lum sz ra ova
        v:=arr[i];
        j:=i;
        tiv t:=0 dap j>1 & ord(v,arr[j-1]) ra ova arr[j]:=arr[j-1]; j:=j-1
        eki;
        arr[j]:=v
    eki
eki;
junk:=random(jiv);
tiv q:=1 nep 1 lum 20 ra A[q]:=random(kuz);
Sort(A,20,Less);
tiv q:=1 nep 1 lum 20 ra ova emitn(1,A[q]); emits(1,"\n") eki;
Sort(A,20,ModLess);
tiv q:=1 nep 1 lum 20 ra ova emitn(1,A[q]); emits(1,"\n") eki
eki
```

Hmm, wait. There's one thing I want to double check: the statement `tiv t:=0 dap j>1 & ord(v,arr[j-1]) ra ova arr[j]:=arr[j-1]; j:=j-1` followed by newline and `eki;`. The compound statement is `ova arr[j]:=arr[j-1]; j:=j-1 eki`. The for statement's body S = that compound statement. Then the next token is `;` then `arr[j]:=v`. Wait, but how does the parser know the for statement ended? The for statement is `tiv <for clause> <statement>` where statement = the compound statement `ova ... eki`. After the `eki`, the for statement is complete. Then `;` then the next statement. ✓

Hmm, but here's the ambiguity: `<compound tail> ::= <statement> eki | <statement> ; <compound tail>`. When the parser sees `ova arr[j]:=arr[j-1]; j:=j-1 eki`, it might parse `ova` as the start of a block, and then try `arr[j]:=arr[j-1]` as a declaration? `arr` is an identifier, not a declarator → so it must be a statement → compound statement. ✓ A reasonable parser (like the one in the report's grammar) handles this via the declarator/statement distinction.

Now, hmm, there's a subtle risk: `ova` could start either a block or a compound statement. The parser must look ahead. Standard approach: after `ova`, parse declarations while the next token is a declarator. Fine.

One more potential problem: in the main block head, the statement `junk:=random(jiv);` — wait, could the parser interpret `junk:=random(jiv)` ... no.

Now, hmm, another concern: `Sort(A,20,Less)` as a statement — could the parser interpret `Sort` ... it's a procedure statement (identifier followed by `(`). ✓ But hmm, what about ambiguity with a designational expression? `<simple designational expression> ::= <label> | <switch designator> | (<designational expression>)`. A statement starting with an identifier that is a label? Labels are identifiers followed by `:`. `Sort(A,20,Less)` — identifier followed by `(`, so it's a procedure statement (the only possibility). ✓

Also the print statement: `tiv q:=1 nep 1 lum 20 ra ova emitn(1,A[q]); emits(1,"\n") eki`. ✓

I'm reasonably confident. One more: should I worry that `emitn(1,A[q])` as a procedure statement might be parsed as... no.

Let me finalize. I'll add a brief note? The task says "Reply with the whole program in a single fenced code block". I'll reply with just the code block (maybe minimal text). I'll just give the code block.
