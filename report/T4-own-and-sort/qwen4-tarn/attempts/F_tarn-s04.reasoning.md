# Reasoning of qwen4:35b-a3b · F_tarn · T4 · sample 4

The model's thinking, as returned by Ollama, unedited.

## Turn 1

I need to write a Tarn program. Main design points:

1. A `random` function that has its own state inside the function body. The state has to be declared inside the function itself. Use a `sul kam` own variable declared inside the procedure body. In Tarn, procedure bodies act like blocks, so local declarations are valid. Declare `sul kam state;` — but the own variable needs to be initialized. On the first call, the state is undefined. If restart is jiv, set state := 1 and return 1. Otherwise use the state — but the initial state is undefined. Since I'm controlling it by calling random(true) first, the state gets defined before random(false). OK.

Function designator: the procedure must assign to the procedure identifier inside the body: `random := ...`. Type is kam — declared as `kam mib random(restart);` with specification `hep restart;`.

Inside the body: declare own `sul kam rndstate;` and maybe I need a `hep r` variable to test restart? restart is a boolean formal parameter, and it's specified as hep. Can I use it directly in an if clause? Yes: `zu restart ba ...`.

Implementation:
```
kam mib random(restart);
hep restart;
ova sul kam rndstate;
zu restart ba ova rndstate:=1; random:=1; **eki ko** ova rndstate:=(25173*rndstate+13849)%65536; random:=rndstate **eki**;
random
```

Note: the procedure body is a statement, and the own block is needed. `%` is kam division, yielding sign(a/b)*entier(abs(a/b)). Both operands are kam so it's fine.

Note: assigning to procedure identifier `random := 1` — the type kam is consistent.

2. Sorting procedure using the comparison function passed as a procedure parameter. Passing a procedure identifier as an actual parameter is allowed (the actual parameter may be a procedure identifier). Formal parameter `before` used as a function designator in the body: `before(x, y)`. Need to specify a hep before? Specifying a procedure identifier: the specifier `<specifier> ::= ... | **mib** | <type> **mib**` — so `hep mib before`? Hmm, `mib` alone is a specifier. Can you write `mib before;`? "Formal parameters that are called by value must have specification, but for parameters that are called by name, specification can be omitted." But in the implementation notes it says that all formal parameters must be specified in the heading's specification part, including parameters called by name. So I must specify before. What's the correct specifier for a procedure parameter? Probably the type declarator? If the procedure being passed is a function returning hep, then specify `hep before;`. That might work in the translator. Risky but plausible. Alternatively, just use `hep` for the before parameter. The translator probably treats parameters by name as simple substitution, and the spec check is loose. Anyway, let me write it and test.

Actually wait — the boolean function before(x,y) returns a boolean, so if the translator models procedures by type, `hep mib before` or `hep before` would be the correct specifier. Let me try `hep mib before;` first. Fallback: `hep before;`.

Sorting: implement insertion sort:
```
mib sortn(a, n, before);
...
```
The order parameter is a boolean function before(x,y). Formal parameters: array a is `kam gos a`? But an array's bounds — the sort must be in-place on the caller's array. Call by name for array a. The array formal parameter is called by name (text substitution), so the body uses a[i] with subscripts. If specified as `kam gos a`, the translator might create a local copy — dangerous. Better not to specify gos; but the implementation notes require specification for all formal parameters. Hmm. Specifying an array as `kam gos a` — how does the translator handle it? The notes say that all formal parameters must be specified in the specification part. If gos is specified, does the translator copy by value? In Tarn, gos specification means array. The actual parameter is the actual array identifier; a call by name means substitution. The spec is informational. Specifying `kam gos a` should be fine. The correspondence is still by name unless yor. Let me specify:

`mib sortn(a, n, before); kam gos a; kam n; hep mib before;`

Hmm, does the translator parse `hep mib before` correctly — the specifier `<type> **mib**`. Yes, that's the correct specifier grammar. And `kam gos a` is also a specifier. Let's try it.

Wait, can I pass a procedure identifier as an actual parameter for before? Yes: `<actual parameter> ::= ... | <procedure identifier>`. Actual parameter: I'll define two boolean functions:

```
hep mib less(x, y); kam x, y; less := x < y
```

Hmm, a function designator returns a value; how to define? Pattern from the report: `kam mib Step(u); dol u; Step := zu 0<=u ∧ u<=1 ba 1 ko 0` — the body assigns to the procedure identifier. For a boolean one: `hep mib less(x,y); kam x, y; less := x < y`. Note the body is just an assignment statement. But there's an issue: `x < y` is a boolean expression; assignment to a hep procedure identifier is allowed.

But note: x and y are kam, and `less := x < y` uses a boolean expression. OK.

Also the second comparison: `x mod 100 is less than y mod 100, or x mod 100 equals y mod 100 and x is greater than y`. Tarn: `%` for kam division. Note that `%` is defined as sign(a/b)*entier(abs(a/b)) — for positive a it's fine; the random values are in [0, 65535] so no problem.

```
hep mib comp2(x, y); kam x, y; comp2 := (x%100) < (y%100) | (x%100 = y%100) & (x > y)
```

Precedence: relational operators are evaluated before &, and & before |. So `x%100 < y%100 | x%100 = y%100 & x>y` parses fine without parentheses. Still I'll leave the parentheses.

Hmm wait — arithmetic operators have higher precedence than relational operators. `<` etc. are second. Fine.

Passing boolean function names as actual parameters for the `before` formal parameter — by name substitution: the body uses `before(...)`, and after substitution becomes comp2(...). But scope issue: functions like comp2 and less are declared in the main program's block; the procedure sortn body — if sortn is also declared in the main block, nonlocals work. Declare everything in the top-level block? The program is one block: `ova declarations; statements eki`. Can top-level programs include declarations like procedure declarations? Yes.

Main:
```
ova
  kam mib random(...); ...
  hep mib less(x,y); ...
  hep mib comp2(x,y); ...
  mib sortn(a, n, before); ...
  kam n; gos A[1:20]; hep dummy...
  random(true);  -- wait, boolean literals are jiv and kuz, not true/false!
```

Logical values are `jiv` and `kuz`. Task says "true" but in Tarn it's jiv. random(jiv) sets state:=1 and returns 1.

Wait — own state: `sul kam rndstate` is declared inside random's body as own (sul). First call random(jiv) sets rndstate:=1. Subsequent calls use the own value that persists. Good. But what about the initial undefined? It's fine.

Calling random: `random(jiv)` as a procedure statement? This is a function designator, but as a statement — procedure statement: `<procedure statement> ::= <procedure identifier> <actual parameter part>` — a function designator with a value; calling as a statement discards the value. Should be OK. Or just write `q := random(jiv);`. Task: "call random(true) once" — as a statement should be fine; the dummy statement is empty, and procedure statements are a kind of basic statement. OK.

Filling the array:
```
tiv k:=1 nep 1 lum 20 ra A[k] := random(kuz)
```

Sorting with less: `sortn(A, 20, less)`. Then output: for each element, emitn(1, A[k]) and then emits(1, "\n").

Then sort with comp2 and output again.

Now, passing `less` — procedure identifier as actual parameter. Inside sortn, the body calls `before(x, y)`. After substitution → comp2(x,y). Scope: comp2 is declared in the main block; the call site is the top level. Should be fine.

But wait: how does the translator handle substitution of the `before` parameter when it's declared as hep? If specified as `hep mib before`, the translator might treat the before parameter as a function returning hep — calling before(x,y) as a function designator should be fine. Or if specified as `mib before`... Let me try `hep mib before;` — this indicates the procedure returns hep. Hmm, or does mib mean pass-by-name, and the type is unknown? Grammar: `<specifier> ::= **wun** | <type> | **gos** | <type> **gos** | **tep** | **yat** | **mib** | <type> **mib**`. For a procedure parameter that is a function designator returning hep, `hep mib before` seems right. But it might confuse the translator; a simpler `hep before` might be safer. Let me test.

Sorting algorithm — insertion sort:
```
mib sortn(a, n, before);
  kam gos a; kam n; hep mib before;
  ova kam i, j; hep flag;
  tiv i := 2 nep 1 lum n ra
    ova
      flag := jiv;
      j := i;
      L1: zu j > 1 & before(a[j-1], a[j]) ba ... 
```

Hmm, insertion sort: for i from 2 to n: insert a[i] into position. Standard method:

```
tiv i:=2 nep 1 lum n ra ova
  j := i;
  v := a[i]... 
```

But there's no generic v. Just use kam v; as local. Actually simpler:

```
tiv i:=2 nep 1 lum n ra
  ova kam v, j;
  v := a[i];
  j := i - 1;
  L: zu j >= 1 & before(v, a[j]) ba ova a[j+1] := a[j]; j := j - 1 **eki**;
  a[j+1] := v
  **eki**
```

Wait, `zu ... ba ova a[j+1]:=a[j]; j:=j-1 eki` — the controlled statement is a compound statement; fine. Then continue the loop. But careful: label L inside a for statement — if we go to a label inside a for statement via fes... the semantics say that a go-to into a for statement is undefined, but a label that's just at the head of the loop body works? The for statement body executes the statement S repeatedly; if S contains the label L, that's fine, no fes needed. Actually, zu ... ba is the loop body, so no fes needed; after `zu cond ba ova ... eki`, execution continues with the next statement (the end of the for body), and then the for advances. 

But note: `zu j >= 1 & before(v, a[j]) ba ova a[j+1] := a[j]; j := j-1 eki` — the if statement's controlled statement is a compound statement. And the next statement after the if is... inside the ova block? Let me structure it like this:

```
tiv i:=2 nep 1 lum n ra ova
  kam v, j;  -- wait, kam v,j as a declaration inside ova block... declarations come first
```

Block: `ova kam v, j; v:=a[i]; j:=i-1; L: ...` Hmm, but the declaration must come before statements in a block head. Block = block head; compound tail. So:

```
tiv i:=2 nep 1 lum n ra ova
    kam v, j;
    v := a[i];
    j := i - 1;
    zu j >= 1 & before(v, a[j]) ba a[j+1] := a[j]; j := j-1; 
```

Problem: after the if statement `zu ... ba a[j+1]:=a[j]; j:=j-1;` — the if only controls the first assignment statement; then `j := j-1` executes unconditionally, then loop again? Actually, we need repetition. Using a label and fes inside a block:

```
L: zu j>=1 & before(v,a[j]) ba ova a[j+1]:=a[j]; j:=j-1 **fes L; ... 
```

Hmm, fes L inside... going to a label inside a for statement body is "undefined" per 4.6.6 (a go-to from outside the for statement). A go-to inside the for body referring to a label within it... the semantics say the go-to is undefined — but actually, labels inside the for statement body are local to the smallest surrounding block, i.e., the ova block. fes L jumps there. That's essentially a while loop inside the for body — should work mechanically, but the implementation might complain. Simpler: avoid label and use a `while` for list element: `tiv ... E dap F ra S`. While element: `E dap F` — E is arithmetic, F is boolean. Semantics: V := E; zu ¬F ba exhausted; S; fes L3. So the while loop is available as a for list element!

Use:
```
tiv j := i-1, (j>=1) dap before(v, a[j]) ra ova a[j+1]:=a[j]; j:=j-1 eki
```

Wait, while element form: `<arithmetic expression> dap <boolean expression>`, V is initialized to E, then checks F. So `j := i-1 dap j>=1 & before(v,a[j])`? The boolean expression in the for list element is evaluated per iteration, using the current j. But operator precedence: `j>=1 dap ...` — parsing `dap` might get confused with `&`. Use parentheses: `(j >= 1 & before(v, a[j])) dap ...` hmm — `<arithmetic expression> dap <boolean expression>` — the boolean expression is `j>=1 & before(...)`. But can the parser unambiguously split arithmetic vs boolean around dap? `j:=i-1` is arithmetic; then `dap`; then boolean `j>=1 & before(v,a[j])`. Should be fine. Actually wait: `j>=1 & ...` starts with `j>=1` — but the parser sees `... dap j>=1 ...`; after dap it expects an arithmetic expression, then... no, the grammar for for list element is ambiguous for the parser to distinguish. The translator probably handles it. Risk: the parser might see `j>=1` as... no, after dap a boolean follows. OK.

Simpler alternative: implement while with a for-loop and a hep flag... Simplest and most robust is to use the dap form. Or just use a single-step loop with a hep variable as a flag:

Actually let's keep it simple:

```
mib sortn(a, n, before);
kam gos a; kam n; hep mib before;
ova kam i, j, v;
tiv i := 2 nep 1 lum n ra ova
  kam k, ... 
```

Hmm, declarations go inside the inner ova block. Let me write it out:

```
mib sortn(a, n, before);
  kam gos a; kam n; hep mib before;
  ova kam i, j, v;
  tiv i:=2 nep 1 lum n ra ova
    v := a[i];
    j := i - 1;
    L: zu (j>=1) & before(v, a[j]) ba a[j+1] := a[j]; j := j - 1; fes L
```

No — the fes L after `j:=j-1` runs unconditionally. Need a conditional loop. Use a while element:

```
tiv j := i-1, (j >= 1) dap (before(v, a[j])) ra ova a[j+1] := a[j]; j := j-1 eki
a[j+1] := v
```

Hmm — parsing for list `j := i-1` element, comma, while element. Precedence concern: the for list element separator is `,`. Should be fine.

Actually wait, the condition inside dap: `before(v, a[j])` — the substitution happens at call time; the body text uses before(v,a[j]) → comp2(v, A[j]). Note: the actual array is A; substitution replaces before with comp2; v, a, j are locals of sortn's body... fine.

But one concern: if the parser is greedy, `before(v, a[j])` inside a boolean expression in the for list element might parse the `j >= 1` differently — no.

Alternative, avoid dap: use a `zu ... ba` if statement inside a loop... can't easily loop without a label. Use a count-bounded for:

```
tiv i := 2 nep 1 lum n ra ova
  v := a[i];
  j := i - 1;
  zu j >= 1 & before(v, a[j]) ba ova a[j+1]:=a[j]; j := j - 1; ... 
```

The repetition problem. Could implement with a flag loop:

Actually, the while element is clean. But note 4.6.4.3: `L3: V := E; zu ¬F ba exhausted; S; fes L3`. So V := i-1 first, then each iteration check F with current V=j, run S: a[j+1]:=a[j]; j:=j-1. Yes, that's exactly insertion sort.

One subtlety: 4.6.5, after for-list exhaustion, the value of the controlled variable is undefined — we use j after the while loop: `a[j+1] := v` — j after exhaustion... the for statement's controlled variable is j (the first element of the list). Hmm wait: `tiv j := i-1, (...) dap (...) ra S` — the for clause has one controlled variable j with two list elements. After the while element is exhausted, then... the while element is the last element; after exhaustion, move to the next statement, and the next outer element (i+1). But per 4.6.5, after exhaustion the value of the controlled variable is undefined! But in the pseudocode, V is... exhausted means we jump to the next element; in the single-element case, exit the for statement. The value of j after exit is "undefined". But in the implementation, j probably retains its value. Risky. Let me structure it so I don't depend on j after the loop:

```
v := a[i];
tiv j := i-1, (j >= 1 & before(v, a[j])) dap ... 
```

Hmm, still use j after. Alternative: use array shift without a persistent j:

Better: while element with condition using j, and after that `a[j+1] := v`. If the implementation truly makes j undefined, we're stuck. But in practice the implementation keeps j. Or restructure: use element `j := i-1` and rely on the fact that the while element uses the same variable j...

Alternative safe approach: do insertion using a while element where the controlled variable is j, and after the loop set a[j+1]:=v. Trust that j retains its value (in C it's just an int). The report says undefined, but implementations are concrete. Let me test.

Or use the first for list element as the while: `tiv i:=2, (...) dap (...) ra` no.

Let's just test anyway.

Next: specification part for sortn: `kam gos a; kam n; hep mib before;` — specifier list: `<specification part> <specifier> <identifier list>;`. Can write `kam gos a; kam n; hep mib before;` or combine. Also value part `yor` is empty.

Also, passing `less`/`comp2` as actual parameters that are procedure identifiers — by name substitution. The spec says `hep mib before`. The translator might check kind compatibility. Let me test.

Calling the sort: `sortn(A, 20, less)` — as a procedure statement.

Output: `emitn(1, A[k])` — emits with trailing space, then emits(1, "\n")? That'd produce a trailing space per line — the task says "print only the numbers". Spaces might be OK, but for safety, emits the number, then a newline. The trailing space before the newline is probably tolerated. Or, is there a way to output without a trailing space? emitn always appends a space. The checker probably trims. Use emitn + emits "\n". Actually, emitn writes the number followed by a space; then emits "\n" → line "num \n". Probably fine. Hmm, we could also try emitting via a string? No number-to-string conversion. Leave it.

Actually, we can output the numbers directly in a for loop: `tiv k:=1 nep 1 lum 20 ra emitn(1, A[k])` — emitn as a procedure statement? emitn is a standard procedure; calling as a statement should be allowed (procedure statement without parens: `emitn 1, A[k]`? or with parens). Procedure statement syntax: `<procedure identifier> <actual parameter part>` where the part is `( list )`. Standard procedures probably don't need a declaration, but the identifier is used — "all identifiers in a program must be declared, except labels, formal parameters, and possibly standard functions." The notes say emitn etc. are available without declaration. OK.

Array declaration: `gos A[1:20]` — type is default dol! Need kam: `kam gos A[1:20]` or `kam gos A[1:20]`. Per 5.2.3.3 the default type is dol. So declare `kam gos A[1:20];`.

Wait, can a gos declaration and kam variables share a head? `kam gos A[1:20]` is `<local or own type> <array list>`, where the type = kam... actually `<local or own type> ::= <type> | sul <type>`. So `kam gos A[1:20];`.

Also a `kam n` variable.

Whole program:

```
ova
kam mib random(restart);
hep restart;
ova sul kam rndstate;
zu restart ba ova rndstate := 1; random := 1 **eki** ko** ova rndstate := (25173 * rndstate + 13849) % 65536; random := rndstate **eki**;
random;
...
```

Wait — the random procedure body: statement sequence. Procedure body ::= <statement>. We can give a compound statement `ova ... eki` as the body. The ova block containing the sul kam rndstate declaration is the body itself (block as body). Then after `random` (the trailing procedure identifier as a dummy statement?) the report example ends with a bare `euler` — a trailing procedure identifier as a statement is a procedure statement that activates the procedure? Hmm: "every occurrence of a procedure identifier within the procedure body other than as a left part of an assignment statement signifies an activation of the procedure." The examples end with a trailing `euler` / `Transpose` — that looks like a trailing bare procedure identifier. That's a procedure statement that recursively activates itself?? Strange; probably just a conventional terminator. Let me omit that trailing identifier.

So random:

```
kam mib random(restart);
hep restart;
ova sul kam rndstate;
zu restart ba ova rndstate := 1; random := 1 **eki** ko** ova rndstate := (25173 * rndstate + 13849) % 65536; random := rndstate **eki**
```

Note: `restart` is a boolean hep; use as boolean primary in `zu restart ba` — fine.

Wait — a subtle point about own variables: `sul kam rndstate` own. Initial call random(jiv) — fine.

But another subtlety: random is defined as a function designator returning kam; the type is declared as the first symbol `kam mib`. Good.

less and comp2:

```
hep mib less(x, y); kam x, y; less := x < y;
hep mib comp2(x, y); kam x, y; comp2 := x%100 < y%100 | x%100 = y%100 & x > y
```

Hmm, `hep mib less(x, y)` — declaration: `<type> mib <procedure heading> <procedure body>`. Procedure heading: `less(x,y);` — the heading needs `; <value part> <specification part>` — the value part can be empty. So `hep mib less(x, y); kam x, y; less := x < y` — wait, specification part: after the `;` in the heading, empty value part, then the spec `kam x, y;`. So heading: `less(x,y); kam x, y;` and body `less := x < y`. Full form: `hep mib less(x, y); kam x, y; less := x < y` — but this needs a separator between procedure declarations in the block head: `<block head> ::= ova <declaration> | <block head> ; <declaration>`. Are declarations separated by `;`? Each type declaration ends with `;`. Procedure declaration: does the body need a trailing `;`? Looking at the report examples: `Transpose (...); ... **eki eki** Transpose` — hmm, there's a bare `Transpose` after `eki eki`? Actually in the example, Transpose is declared, and after its end "Transpose" appears bare — that looks like a usage. Innerproduct example: after the body `**eki** Innerproduct`? Let me re-read:

```
**mib** Innerproduct (a, b) Order: (k, p) Result: (y); **yor** k;
**kam** k, p; **dol** y, a, b;
s:=0;
...
**eki** Innerproduct
```

Hmm, that trailing `Innerproduct` after the body `eki` — that must be a procedure statement that activates it? Strange. In Euler example 1: the body ends with `**eki** euler`. Strange. Perhaps that trailing word is just part of how the example was printed (an invocation?). Whatever. In our program, we separate declarations with `;` where needed. Can a procedure declaration be followed by `;`? `;` is a separator; block head is `ova <declaration>; <declaration>; ...`. The `;` between declarations should be fine. But if `;` is a separator in a declaration list, does the body of the procedure declaration swallow it? A procedure body is a statement; `s:=0;` etc. The translator will need to figure out where the body ends. Risk: the trailing `;` after the body might be parsed as part of the body (as a separator between the body statement and the next declaration). Ambiguity in the grammar; the translator probably handles it with a heuristic. Let me structure the declarations to minimize ambiguity: put all non-procedure declarations first, then procedure declarations, then statements. And test.

Also a potential problem: inside random's body `random := 1` — assignment to the procedure identifier is only allowed within the procedure body. Good.

Also the `stop` procedure.

Potential issue: using `random` as both a function and as a procedure statement? We only call it as a function designator in the expression `A[k] := random(kuz)`. Good.

Now the sort procedure spec: `hep mib before` — specifier `<type> <mib>`? Specifier grammar: `**mib** | <type> **mib**`. So `hep mib before;` is valid. Good.

But wait, when calling `sortn(A, 20, less)`, the actual parameter list: A (array identifier), 20, less (procedure identifier). Allowed. By name: less is textually replaced by `before` in the body. Then `before(v, a[j])` → `less(v, A[j])`... wait, substitution: the formal parameter `before` is replaced by the actual parameter text `less`. Then `a[j]` — the actual parameter for a is `A`, substituted → `A[j]`. And `a[j+1] := a[j]` → `A[j+1] := A[j]`. Good.

But wait — the array actual parameter is the array identifier A. Spec `kam gos a`... if gos is specified, does the translator copy by value?? No — the copy decision is via the `yor` value part. Spec is informational. But the implementation notes: "all formal parameters must be specified in the heading's specification part of the procedure, including parameters that are called by name." So we must give `kam gos a`. Hopefully the translator doesn't treat gos as a copy. Test.

Now, the while element parse: `tiv j := i-1, (j >= 1) & before(v, a[j]) dap ...` hmm no. Element: `j := i-1` and while element `(j>=1 & before(v,a[j])) dap ...` — wait, element form is `E dap F` with E arithmetic, F boolean. So element: `j := i-1, (j >= 1) dap ...` no! That's wrong: writing `j:=i-1, X dap Y ra S` means the first element `j:=i-1` (assigns once per iteration of the outer loop!), and second element `X dap Y`. But wait — does the while element set j? No — the while element's controlled variable is the same V=j of the for clause. The for clause controls j: `tiv j := <list> ra`. The first element gives one value (j := i-1 per i), the second element is the while loop over j. But wait — the first element gives the value j:=i-1, and then the while element modifies j... then the while element's semantics: V := E (no, E is only evaluated once at the start of the element? Per 4.6.4.3: L3: V:=E; check; S; fes L3 — E is evaluated each iteration of the while loop, but V:=E resets j each time! So the while element for list `E dap F`: V is first set to E, and V := E is re-executed every iteration of the loop?! Look: L3: V := E; zu ¬F ba exhausted; S; fes L3. Hmm, V := E is before L3? The pseudocode:

```
L3:  V := E
     zu ¬ F ba fes "element exhausted";
     statement S;
     fes L3;
```

V := E is inside the loop (the label is before it). So E is re-evaluated on every iteration! Then the while element can't be used with a changing condition depending on j... E gets re-evaluated, and if E = j-1, then V is reset to j-1 each time → infinite loop. Hmm! But wait — if E = `i-1`... no.

So a while element via `j := i-1 dap ...` — here E is the arithmetic expression `i-1`? Element syntax `<arithmetic expression> dap <boolean expression>`. E is an expression, not an assignment. So we'd write `(i-1) dap (j>=1 & ...)`. Then V := i-1 per iteration — V is reset each time! Unless the boolean F is... no, V is reset each time. That breaks monotonicity of j.

Hmm wait, actually re-reading 4.6.4.3: E is re-evaluated each time but if E doesn't depend on V it's the same... but V := E resets V. So V never advances beyond E! Unless S modifies something else. Hmm, that makes the while element nearly useless for loops where the controlled variable advances — unless S itself modifies V... but V:=E runs first each iteration.

Wait, maybe I'm misreading: the pseudocode for the while element shows V := E inside the loop labeled L3. Yes, V is reset each iteration. So a "while element" is more like: repeatedly run S while F, with V always = value(E). If E doesn't involve V and S advances V... V gets reset each iteration. That seems broken for our purposes. Unless we don't use V for our loop counter. E.g.: `tiv dummy := 0, (i-1) dap (j>=1 & ...) ra ...` — the controlled variable must be a variable in the for clause. V is the controlled variable; V:=E resets. If we control a dummy variable, use j inside S:

```
tiv j := ..., 
```

Hmm, the for clause controls one variable. Use: `tiv k := 1, 0 dap (j>=1 & before(v,a[j])) ra ova a[j+1]:=a[j]; j:=j-1 eki` — here the while element controls k: k := 0 (the E = 0 expression), and each iteration checks the boolean using j. S modifies j. k is a dummy. That works! But wait — after the while element is exhausted, the value of k is undefined; don't care. And k must be a declared kam. Also the first element `j := i-1` gives j once per i.

But wait: does the parser accept `0 dap ...`? E is the arithmetic expression `0`. Fine. Or use an element `i-1 dap ...`.

Similarly, step-until element `A nep B lum C` — V := A, then loop while (V-C)×sign(B) <= 0. There V is the controlled variable, and it's advanced by the B increment — that's fine for the outer loop over i.

So:

```
mib sortn(a, n, before);
kam gos a; kam n; hep mib before;
ova kam i, j, v, k;
tiv i := 2 nep 1 lum n ra ova
  v := a[i];
  j := i - 1;
  k := 0;
  tiv k := 0, 0 dap (j >= 1 & before(v, a[j])) ra ova a[j+1] := a[j]; j := j - 1 **eki**
  a[j+1] := v
**eki**
```

Hmm wait — after the inner for statement (the while loop), is the value of j defined? The while loop terminates via exhaustion; 4.6.5 says that after exit from for-list exhaustion the controlled variable (k) is undefined — but j is a regular variable modified by S, not the controlled variable. j retains its value.

But also: nested for statement — outer for controls i, inner for controls k. Both fine.

Wait, one more issue: the inner for statement is a <for statement> and its body is `ova ... eki`. And after the inner for, the next statement is `a[j+1] := v`. Good.

Also, the if inside the step-until loop: `zu (V-C)×sign(B) > 0 ba fes "exhausted"` — sign(B) is a standard function returning kam. B = 1, sign = 1. Condition: (V-C)×1 > 0 → V > C → i-1 > n... i-1 ≤ n-1 < n. Fine.

Now the outer for: `tiv i:=2 nep 1 lum n ra ova ... **eki**`. The body is the inner ova block (block as statement). Block head: `ova kam v, j;` declarations. Good.

Now the main program:

```
ova
kam mib random(restart);
  hep restart;
  ova sul kam rndstate;
  zu restart ba ova rndstate := 1; random := 1 **eki** ko** ova rndstate := (25173 * rndstate + 13849) % 65536; random := rndstate **eki**;
hep mib less(x, y);
  kam x, y;
  less := x < y;
hep mib comp2(x, y);
  kam x, y;
  comp2 := x%100 < y%100 | x%100 = y%100 & x > y;
mib sortn(a, n, before);
  kam gos a; kam n; hep mib before;
  ova kam i, j, v, k;
  ...
kam n2; kam k; kam i... 
gos A[1:20]; -- wait kam gos
```

Hmm wait, but the main array is A and the formal parameter of sortn is `a` — case distinction: identifiers are case sensitive! Formal parameter is lowercase `a`; actual is uppercase `A`. Different identifiers — good, no collision. But note: substitution of `a` in the body with `A`... by name replacement replaces before... no, replaces `a` with actual parameter `A`. Fine.

Also formal parameter `before` vs actual `less`/`comp2`. Fine.

Note: main declares kam variables k and the procedure name uses k in the body — scope: local in the body block. Fine.

Also: `random(jiv)` etc.

Now, the main program is a block: `ova <declaration>; ... <statements> eki`. The program must end with a newline.

One concern: the parser must decide where the body of a procedure declaration ends and the next declaration begins. Body `less := x < y;` followed by next declaration `hep mib comp2(x,y); ...` — can `hep` be parsed as the start of a declaration, or as the start of a statement? `hep` is a declarator; statements can't start with hep. So disambiguation via lookahead is possible. `mib sortn` starts with `mib` — another declarator. And after sortn's body ends with `**eki**`, the statement `random(jiv);` starts with an identifier. The tricky one is: random's body ends with `**eki**`, then `hep mib less...`. Fine.

Another concern: in random's body, `zu restart ba ova rndstate := 1; random := 1 **eki** ko** ...` — the if statement controls the compound statement `ova ... eki`; then `ko` else. Per grammar, conditional statement: `<if statement> ko <statement>`. OK.

`%` operator: kam division. `25173 * rndstate` — 25173*65535 ≈ 1.65 billion < 2^31 (2.147 billion). OK, no overflow. Good.

Emit: emitn(1, A[k]) — but wait, is `emitn` usable as a statement? Procedure statement. Also emitn(1, A[k]); then emits(1, "\n").

Or one line per number: emits(1, "\n") after emitn — the line becomes "N \n" (space before newline). If the checker compares exactly per line with trailing spaces, it could be a problem — probably tolerant, but can we avoid the trailing space? There's no way to unemit. Accept it.

Hmm, actually can we print via a string? No number-to-string conversion. Accept.

Let me double-check the use of random: the first call random(jiv) is as a statement — the result is discarded. Task: "call random(true) once" — yes.

Now the second sort comparison: "x mod 100 is less than y mod 100, or x mod 100 equals y mod 100 and x is greater than y". Precedence: & (fourth) is above | (fifth), and relational (second) is highest. So `x%100 < y%100 | x%100 = y%100 & x>y` parses as `(x%100<y%100) | ((x%100=y%100) & (x>y))`. Correct.

Note: `%` in Tarn: sign(a/b)*entier(abs(a/b)) — for positive a,b it's floor division. Values 0..65535 are positive. Good.

Now let me write the program and test it.

Also, verify that `zu restart ba` works with the hep parameter. And that the own variable works.

Possible pitfall: procedure declaration heading `kam mib random(restart);` — is the body a block `ova ... eki`? The body must be a statement; a block is a statement. But block as the entire body: `<procedure body> ::= <statement>`. Block ::= `<block head> ; <compound tail>`. OK.

Writing:

```
ova
kam mib random(restart);
hep restart;
ova sul kam rndstate;
zu restart ba ova rndstate := 1; random := 1 **eki** ko** ova rndstate := (25173 * rndstate + 13849) % 65536; random := rndstate **eki**;
hep mib less(x, y);
kam x, y;
less := x < y;
hep mib comp2(x, y);
kam x, y;
comp2 := x%100 < y%100 | x%100 = y%100 & x > y;
mib sortn(a, n, before);
kam gos a; kam n; hep mib before;
ova kam i, j, v, k;
tiv i := 2 nep 1 lum n ra ova
v := a[i];
j := i - 1;
k := 0;
tiv k := 0, 0 dap (j >= 1) & before(v, a[j]) ra ova a[j+1] := a[j]; j := j - 1 **eki**;
a[j+1] := v
eki
eki;
kam kk;
kam gos A[1:20];
random(jiv);
tiv kk := 1 nep 1 lum 20 ra A[kk] := random(kuz);
sortn(A, 20, less);
tiv kk := 1 nep 1 lum 20 ra ova emitn(1, A[kk]); emits(1, "\n") **eki**;
sortn(A, 20, comp2);
tiv kk := 1 nep 1 lum 20 ra ova emitn(1, A[kk]); emits(1, "\n") **eki**;
eki
```

Concern: parsing `tiv k := 0, 0 dap ...` — while element `0 dap (j>=1)&before(...)`. Element 1 is `k := 0`, which is `<arithmetic expression>`? Element form: `<arithmetic expression>`. `k := 0` — is this an expression? In the for clause `tiv k := 0, ...`, the syntax for the for clause is `tiv <variable> := <for list> ra`. So k := 0 is not an assignment; it's the controlled variable k, followed by for list starting with `0`. So the first list element is the arithmetic expression `0`! I wrote `k := 0, 0 dap...` — the for list starts after the `:=`. So elements: `0`, and the while element `0 dap ...` — wait, that becomes `k := 0, (0 dap ...)`. Hmm, the first element `0` gives a value each time (k=0 per i). Fine. So `tiv k := 0, 0 dap (j>=1) & before(v, a[j]) ra ...` — the for list: element 1 = `0`, element 2 = while `0 dap (...)`.

Hmm wait, but parsing: after `k :=`, the for list element is `0`, then `,`, then while element `0 dap (...)`. But could the parser see `0 dap ...` as — no, fine.

Actually, wait: the first element of the for list is `0`, and the for clause is `tiv k := 0, 0 dap ...` — the while element is `0 dap (...)`: E = 0 (arithmetic), F is boolean. But the parsing of `(j >= 1) & before(v, a[j])` — `&` binds a boolean. The parser sees `0 dap` after — after dap it expects a boolean expression. OK.

Another consideration: inside the sortn body, the while element modifies j and v? No, only j. The boolean F = (j>=1) & before(v, a[j]) is evaluated per iteration. Good.

Also inner block `ova v := a[i]; ...` — wait, the body of the outer for statement: an ova block containing statements. But I declared `ova kam i, j, v, k;` at the sortn level and then used the block as the for body without any declarations. A block doesn't need declarations: `ova <compound tail>`. `ova v := a[i]; ...` — fine, just a compound statement.

Also the block: `<unlabelled compound> ::= ova <compound tail>`. Good.

Potential problem: `random(jiv)` as a statement — the translator might require that the function designator's value be used? Procedure statement grammar allows it. Let me test.

Another potential problem: passing `less` (a procedure identifier) as an actual parameter, where the formal parameter is specified as `hep mib before`. The translator might model hep procedures as functions — passing a function pointer? The notes say "all formal parameters must be specified in the heading's specification part of the procedure, including parameters that are called by name." So we must give `hep mib before`. Hopefully the translator does substitution rather than first-class functions. Test.

Also emitn writes a trailing space; fine.

Let me compile and run.

## Turn 2

line 5 `zu restart ba ova rndstate := 1; random := 1 **eki** ko** ...` fails. The issue: `ova` opens a compound statement; the translator complains "invalid use of delimiter 'eki' as expression operand" — maybe because `ova` isn't recognized as opening a compound at the head of the body of an if statement? The real issue might be the ambiguity of `**eki** ko**` — `ko` after `eki`. Hmm, the error says "invalid use of delimiter 'eki' as expression operand". Maybe inside `zu ... ba` the translator is expecting an unconditional statement, and after that comes `ko`... The grammar does permit `<if statement> ko <statement>`. But maybe the translator requires the if clause to be written with `zu <be> ba` and statement... The error at line 5 is about both `eki` and `ko`, and then `^` too... weird: "invalid use of delimiter '^'" — this comes from `25173 * ... % 65536`? No, there's no ^ there. Line 5 is random's body line. Hmm, '^' isn't on line 5 at all! Unless the lines are different... The error might be coming from cascading confusion.

Maybe the problem is this: `zu restart ba ova rndstate := 1; random := 1 **eki** ko** ova ...` — parsing: after `ba`, a compound `ova ... eki`, then `ko`... maybe the translator treats `ova ... eki` as complete, then `ko` is... The error "invalid use of 'ko' outside an if statement" suggests that the if was deemed complete after the else? Or did `zu restart ba` parse `ova rndstate := 1` in some strange way.

Maybe the translator can't handle `ova` immediately after `ba` at the head of a statement? In the report examples: `zu v>s ∨ ... ba AA: ova ... eki ko ...` appears in the examples, so ova after ba should work.

Let me test a minimal random program to isolate the issue. Another possibility: the `**` in `**eki**` — the word eki is surrounded by `**`... In my source, I wrote `**eki**` with literal asterisks — wait. In my source I wrote `**eki**` with the `**` markers around it! The typed notation is just `eki` in lowercase, with no asterisks. I used `**` markers as if that were the notation! `**` is also the exponentiation operator. That's the bug — the program has literal `**` tokens. The implementation notes say words are typed as lowercase words, like `ova`, `eki` — just plain. I copied the bold markers verbatim. I need to remove all `**`... But wait, the `^` exponentiation error: "(25173 * rndstate + 13849) % 65536" has no ^... the '^' error at line 5 — is it from `**eki**` being parsed as exponentiation? `1 ** eki` — yes! `random := 1 ** eki` = 1 to the power of eki → delimiter '^' error. Right.

Rewrite without the asterisks.

## Turn 3

Line 6 is the `hep restart;` inside the random body — this should be a type declaration. The error "declarator 'hep' at invalid position" appears on line 6, but doesn't it not appear on line 5 for `kam mib random(restart)`? Line 5: "kam mib random(restart);" — no error on line 5! Line 6 "hep restart;" is an error. Hmm — could it be that the translator doesn't allow type declarations directly in the procedure body? Or is it that in the heading `kam mib`, the `kam` becomes an error… no wait, in the first attempt too, the error was on line 6. Line 5 of the first attempt was the body line containing `**`. Line 5 now is the mib heading. No error on line 5. So the error is on line 6: the `hep restart;` in the body. Hmm, wait — the heading `kam mib random` compiled without issues? Apparently that's the case.

Line 6 error: `hep restart;` — a type declaration in the procedure body. Why is it invalid? Because… hmm. Maybe the previous declaration consumed something. Wait, lines 9-10 are similar too: `kam x, y;` after `hep mib less(x,y);` — line 9 (hep mib less) is an error but line 10 (kam x,y) is an error, line 11 (less := x < y) is not. Line 12 mib sortn is an error, line 13 kam... is an error, line 14 kam gos a is OK? No, 13-2-3-4 is an error.

So the errors are in the procedure heading/spec lines: line 6? No wait. Let me recount lines: line 1 `ova`, line 2 `kam mib random(restart);`, line 3 `hep restart;`, line 4 `ova sul kam rndstate;`, line 5 the `zu restart ba ...` line. Hmm, line numbers: the source starts with "ova\n". Line 1: ova. Line 2: kam mib random. Line 3: hep restart. Line 4: ova sul kam rndstate. Line 5: zu restart... Line 6: hep mib less. Line 7: kam x,y. Line 8: less := ... wait no, line 7 "kam x, y;" line 8 "less := x < y;"…

Error line 6: `hep mib less(x, y);` — "declarator 'hep' at invalid position". Line 7: `kam x, y;` — error. Hmm, but the body declaration on line 3 `hep restart;` is not an error!

Difference: `hep mib` = type + mib. Could it be that the translator doesn't allow a type declarator before mib?? But the example in the report: `kam mib Step (u); dol u;` is from the report… and the implementation note says "the type associated with the procedure identifier must be declared by placing the type declarator as the very first symbol of the procedure declaration" — that's a requirement of the report, not necessarily something the translator enforces. Maybe in this implementation, `kam mib random` on line 2 should have been an error? But there's no error reported on line 2… strange. Actually maybe it is an error, but the parser recovered differently.

Errors: line 6 (hep mib less), line 7 (kam x, y), line 9 (hep mib comp2), line 10 (kam x,y), line 12 (mib sortn), line 13 (kam gos a; kam n; hep mib before), line 23 (kam kk), line 24 (kam gos A[1:20]).

So the errors are on lines 6, 7, 9, 10, 12, 13, 23, 24. No errors on lines 2, 3, 4, 5. Lines 23-24 are the main program's `kam kk; kam gos A[1:20];`! Those come after the `;` following the sortn procedure declaration on line 22? Line 22 is… let me recount:

1: ova
2: kam mib random(restart);
3:   hep restart;
4:   ova sul kam rndstate;
5:   zu restart ba ...
6: hep mib less(x, y);
7:   kam x, y;
8:   less := x < y;
9: hep mib comp2(x, y);
10:   kam x, y;
11:   comp2 := ...;
12: mib sortn(a, n, before);
13:   kam gos a; kam n; hep mib before;
14:   ova kam i, j, v, k;
15:   tiv i := 2 ...
16-18: ...
19:   eki  (close the tiv? no)…

Wait, my structure is: line 15 `tiv i := 2 nep 1 lum n ra ova` line 16 `v := a[i];` line 17 `j := i - 1;` line 18 `k := 0;` line 19 `tiv k := 0, 0 dap ... ra ova ...; j := j - 1 eki;` line 20 `a[j+1] := v` line 21 `eki` line 22 `eki;` line 23 `kam kk;` line 24 `kam gos A[1:20];` line 25 `random(jiv);` line 26 `tiv kk := ...` line 27 `sortn(A, 20, less);` line 28 `tiv ...;` line 29 `sortn(A, 20, comp2);` line 30 `tiv...` line 31 `eki`.

Errors: 6, 7, 9, 10, 12, 13, 23, 24. Pattern: lines starting with a declarator word: 6 `hep mib`, 7 `kam`, 9 `hep mib`, 10 `kam`, 12 `mib`, 13 `kam...hep...`, 23 `kam kk;`, 24 `kam gos A...`. But line 2 `kam mib random` didn't error, line 3 `hep restart;` didn't error, line 4 `ova sul kam rndstate;` didn't error, line 14 `ova kam i,j,v,k;` didn't error either.

Hmm! What separates line 2/3/4 (OK) from line 6 onward? Maybe the translator treats the first word of the block head specially: everything before the first statement becomes declarations. Actually, looking: line 2 `kam mib random(restart);` — could it be that this was parsed as a type declaration `kam mib...`? No…

Alternate hypothesis: after a procedure declaration ends with `;`, the translator might be confused. The random procedure declaration: I wrote the body but didn't terminate it with `;`. Report syntax: `<procedure declaration> ::= ... <procedure body>` — is the body a single statement `<statement>`, or do we need a block? In my random, the body is an if statement `zu restart ba ova...eki ko ova...eki`. The if-statement branch: `ova stmt; stmt; ... eki` — that's fine as an unconditional statement. Then line 6 `hep mib less` comes right after. Maybe the translator, inside the if statement's expression context, expects after `**`… hmm.

Actually wait — the issue might be the error on line 31 "missing semicolon after procedure declaration". The translator might be treating these as procedure declarations where the body is the next declaration… i.e., `mib sortn(a, n, before);` is on line 12 — the heading ends with `;`, then line 13 `kam gos a; kam n; hep mib before;` — that would be the specification part of the heading! `<procedure heading> ::= <procedure identifier> <formal parameter part> ; <value part> <specification part>`. The specification part is optional and could be empty — the parser might greedily consume line 13 as a specification `kam gos a; kam n; hep mib before;`? But is `kam gos` a valid specifier? `<specifier> ::= wun | <type> | gos | <type> gos | tep | yat | mib | <type> mib`. So `kam gos a;` is a valid spec: type kam, gos, list a. `kam n;` is valid. `hep mib before;` is also valid. Then the procedure body would be the next statement…

The "declarator in invalid position" error on line 13 suggests the parser wasn't expecting declarators there — perhaps because after `mib sortn(...)` it thinks it's reading the procedure body (a statement), and `kam` is not a valid statement start. That is, the heading grammar here might not include the specification part the same way… but the note says "every formal parameter of a procedure must be specified in the specification part of the procedure heading, including pass-by-name parameters."

So why does random (line 2) parse without error, and less (line 6) doesn't? Both have type + mib… random's spec is on line 3 `hep restart;`, which is accepted. Hmm.

Maybe the difference is: random's heading parameter list `(restart)` — the body declares `hep restart;` and it's accepted. less's heading `(x, y)` and body `kam x, y;` is an error. Weird.

Wait — the difference might be where the error is. Line 6 `hep mib less(x, y);`: after the random procedure's if-statement body ends with `eki`, there's no `;`. Maybe procedure declarations need to be terminated? In the report's example: `**eki mib** Transpose...` procedures are separated by `;`. In example 1: `**mib** euler (...); ... **eki** euler` no trailing semicolon at end of block. In example 2: `**eki** RK1ST;` then the next… and `**eki** Transpose` is in the middle? Example: `... **eki** Transpose` — in 5.4.2 Transpose has no semicolon but then a blank line, and next is `**kam mib** Step (u)`. Hmm, the text of that example:

```
**mib** Spur... **eki** Transpose (a) Order...
```

Looking at 5.4.2: does `**mib** Spur ... **eki** Transpose (a) Order: (n); ...` actually run together on a single line? In the report the example shows:

```
**mib** Spur (a) Order: (n); **yor** n;
...
**eki** Transpose (a) Order: (n); **yor** n;
```

Hmm, this suggests procedure declarations are separated by `;`? Actually `<procedure statement> ::= <procedure identifier> <actual parameter part>` — calling a procedure is just the identifier! And procedure declaration: after the body, maybe `;` is needed before the next declaration. Because a block head is a `;`-separated sequence of declarations, and the body itself is a statement. If the body is a complete statement, a following declaration needs a `;` separator: `<block head> ::= ova <declaration> | <block head> ; <declaration>`. So the declaration separator is `;`! In other words, between two procedure declarations (or declaration and …) a `;` is needed.

Therefore after random's body we need `;` before `hep mib less`. And after less's body, `;` etc. Also in the main program, declarations are `;`-separated declarations — line 23 `kam kk;` has its own trailing `;`. That errored because the parser state was broken (still thinking it was in a procedure declaration?).

So the fix is: after each procedure declaration's body, add `;` before the next declaration. That is:

```
kam mib random(restart); hep restart; ova sul kam rndstate; zu...eki;
hep mib less(x,y); kam x,y; less := x<y;
hep mib comp2(x,y); kam x,y; comp2 := ...;
mib sortn(a,n,before); kam gos a; kam n; hep mib before; ova...eki
kam kk;
kam gos A[1:20];
...
```

But note: between the last procedure declaration and `kam kk;`, we also need a separator: a declaration after a procedure declaration needs `;`. So `sortn`'s body needs to end with `;` before `kam kk`.

Actually, wait: are the `kam kk;` / `kam gos A[1:20];` declarations themselves fine? They have `;` after. The error on lines 23-24 is due to parser confusion. Let me add separators and retry.

Also let me check the insertion sort's for statement: `tiv k := 0, 0 dap (j >= 1) & before(v, a[j]) ra ova a[j+1] := a[j]; j := j - 1 eki;` — a for whose body is a compound statement ova...eki. Inside the compound statement: `a[j+1] := a[j]; j := j - 1`. Compound tail syntax: `<compound tail> ::= <statement> eki | <statement> ; <compound tail>`. So `ova a[j+1]:=a[j]; j:=j-1 eki` is fine.

One concern: `before(v, a[j])` as a function designator inside the boolean — a pass-by-name procedure used as a function designator. Should be fine.

Also `tiv k := 0, 0 dap ...` — a for list with element `0` (arithmetic expression) followed by a while element. Hmm, mixing them is fine.

Also, the while element executes S while F is true: `tiv k := 0, 0 dap (...) ra ...`. The while element E dap F: first V := E, and while F is true. F references j which gets updated inside S. Good.

Let me reconstruct with explicit `;` after each procedure declaration.

## Turn 4

same error. Note: line 13 currently reports three errors on the same line — is line 13 the `kam gos a; kam n; hep mib before;` inside the sortn body? No, wait, line 13 in the current file: line 13 is `  kam gos a; kam n; hep mib before;` — that is, inside the sortn body. The errors are "invalid position for declarators." And line 12 `mib sortn(...)` is also an error. But line 2 `kam mib random(restart);` is still OK!

So the translator parses random's heading without problems, but stumbles on line 6 `hep mib less(x, y);`. What's the difference between `kam mib random` and `hep mib less`? Hmm, maybe the type `hep` for procedures... or maybe the body of the random function on line 5 consumed everything?

Wait a minute, maybe the problem is on line 6, and the real cause is somewhere earlier. The body of random on line 5: `zu restart ba ova rndstate := 1; random := 1 eki ko ova ...`. If-statement branch: `ova rndstate := 1; random := 1 eki` — wait, the if branch is an ova compound statement: `ova stmt ; stmt eki`. Compound tail: `<statement> ; <compound tail>`, where compound tail ends with `<statement> eki`. So `ova rndstate := 1; random := 1 eki` = compound containing two statements. OK.

But wait — the whole of line 5, then line 6... hmm, line 5 has no problem, and maybe it's a problem on line 6.

Or maybe the problem is that a procedure body can't be just a bare statement that needs to be terminated, and the grammar is `<procedure declaration> ::= ... <procedure heading> <procedure body>` followed by another declaration. Block head: `<block head> ::= ova <declaration> | <block head> ; <declaration>`. So after the first declaration, a `;` is required. random's declaration ends with `;` on line 5 — yes, I added it. Then line 6 `hep mib less(x, y);` should be a valid declaration. But an error occurs.

Hmm, maybe the error message "invalid position for declarator 'hep'" means something different: the type declarator of `hep` for boolean variables... wait, line 7 `kam x, y;` is an error but line 3 `hep restart;` is OK. The difference between lines 3 and 7 is... nothing structural! Except for what comes before: line 3 follows a heading `kam mib random(restart);`, line 7 follows `hep mib less(x, y);`.

Let me look at which lines have errors in both runs: 6, 7, 9, 10, 12, 13, 23, 24 (same as before, and now line 13 has three errors because I merged the specifications onto one line). Wait, before line 13 was `  kam gos a; kam n; hep mib before;` and the error was one per line 13? Before the errors were lines 6,7,9,10,12,13 (one? "13: invalid position for declarator 'mib'" no that was the first run). Well, whatever.

The key mystery: line 2's `kam mib random` is OK, line 6's `hep mib less` is an error. And line 12's `mib sortn` is an error. And lines 23, 24's `kam kk;`, `kam gos A[1:20];` are errors — these are inside the main program after the procedure declarations. So everything after line 6 is failing. Maybe line 6 is the first true failure, and everything after cascades from it. Why does `hep mib less(x, y);` fail after `...; random := rndstate eki;`?

Maybe the random function declaration wasn't actually complete — maybe the body was parsed as something that doesn't end cleanly, e.g., the if-statement's if-clause... Let me look at line 5 carefully:

`  zu restart ba ova rndstate := 1; random := 1 eki ko ova rndstate := (25173 * rndstate + 13849) % 65536; random := rndstate eki;`

Possible parsing issue: `random := 1 eki ko ova...`. The else branch `ko ova ...` — that's an unconditional statement so no problem. Ends with `;`.

Hmm, or maybe the problem is with `hep` as the procedure return type: maybe the translator doesn't support assignment to the procedure identifier of hep type? But the error is "invalid position for declarator 'hep'" on line 6, which is the heading line itself.

Or — maybe the problem is that line 2's `kam mib random(restart);` was parsed as a type declaration `kam mib random(restart);`?? Like `kam` is a type declaration for a variable named `mib`?? No, mib is a declarator word.

Hmm, actually maybe the parser parses the block-head declarations differently: maybe `kam mib random` wasn't parsed as a procedure declaration at all, and the "no error" on lines 2-5 is misleading, because... line 25's `random(jiv);` is also not an error, and line 26's `tiv kk := ... A[kk] := random(kuz)` is also OK... and "identifier 'random' not declared" is not reported! Interesting — random is being used, but there's no "not declared" error. So random is recognized. And sortn, less, comp2 are "not declared." So the random declaration was parsed successfully, and less/comp2/sortn declarations failed.

What's the difference between random and less? Type: kam vs. hep. Let me test with a minimal program: a function returning a hep.

Actually! Maybe in this translator the specification for procedure declaration heading has to follow a specific format, and the `hep mib less(x, y);` error — the first token `hep` is treated as... hmm, invalid position.

Anyway, let me experiment with a minimal program.

## Turn 5

My mistake, there was an extra "?" — but importantly, line 4's `hep mib f(p, q);` didn't produce a "invalid position" error! So a hep function on its own is not a problem. Then what's breaking the earlier program? Maybe it's a line continuation issue... or was `random` shadowing a built-in? No, that's not it.

Wait — in the failing program, maybe the problem is in the body of random on line 5: `...random := 1 eki ko ova...`. After the end of random's declaration... hmm, but "mib in invalid position" occurred at line 12's `mib sortn` — but line 12 starts with `mib sortn` — no wait, line 12 of the failing program was `mib sortn(a, n, before);`. And line 11's `hep mib comp2(x, y);`... the reported errors included lines 6 and 7 for less. Line 6 is `hep mib less(x, y);` → "declarator 'hep' in invalid position". But in this test hep mib f works. Difference: the preceding line! In the failing program, before `hep mib less` there's the random declaration. Maybe the parser fails on the end of random's declaration, and as a result line 6 becomes invalid.

Test: two functions where the first is kam and uses if/zu/eki/ko in the body.

## Turn 6

Still failing. Difference from the working minimal example: random's body has `zu ... ba ova ...; random := 1 eki ko ova ...`. Something inside random's body is swallowing the `;` on line 5, and then `hep` ends up being parsed in an incorrect position.

Suspicious candidate: `zu restart ba ...` — the Boolean expression is simply `restart`. After that comes `ova rndstate := 1; random := 1 eki ko ...`. Hmm, `random := 1 eki` — the assignment statement `random := 1` followed by `eki`. Maybe the issue is `random := 1` where random is a procedure identifier… no wait, the error is "invalid position for declarator 'hep'" on line 6, which suggests the parser isn't expecting a declaration there, i.e., it's in the middle of a statement. So after `random := 1 eki`, the parser may be thinking it's inside the block of an `ova`, but… maybe `1 eki ko`… actually, the issue might be parsing `random := 1 eki`: `1 eki` — after the numeric literal 1, `eki` — is there a possibility that the number and word get concatenated as an identifier? "random := 1 eki" — no, that's not it.

Let me test the random function by itself.

## Turn 7

That is, line 5 of `random` ends in a form that breaks the sequence of declarations — line 6's `kam kk` is "in an invalid position". Therefore the body of `random` hasn't terminated correctly. The `;` on line 5 after `random := rndstate eki` — maybe there needs to be something else before the `;`. The error at the end of the file "missing semicolon after procedure declaration" suggests that the parser is still inside the procedure declaration of `random` even at EOF. In other words, the parser considers the `;` at the end of line 5 not as a terminator but as part of the body. Maybe the parser treats `random := rndstate eki` as a statement, and the `;` after it as a separator — that should terminate the body. Hmm.

Wait — maybe the issue is: `zu restart ba ova rndstate := 1; random := 1 eki ko ova ...` — how does the parser associate this? The syntax of if-expressions within a simple arithmetic expression: `zu <boolean expression> ba <simple arithmetic expression> ko <arithmetic expression>`. The first `ova rndstate := 1` is a compound statement inside a zu-clause of a conditional statement... Actually `zu restart ba ova ...` — here `ova...eki` is an unconditional statement guarded by `zu restart ba`. That should be fine.

Maybe the issue is: assignment to a procedure identifier `random := 1` inside its own body. Or `random := rndstate`. Hmm, but the parse error is about declaration positions.

Let me try a simpler probe: does the `kam mib random` header itself parse? Maybe the issue is: `kam mib random(restart)` — is the header OK? In the example from the report: `kam mib Step (u); dol u;` — header: procedure identifier and formal parameter section, then `;`, then value section, specification section. So after the parameters we have `;` and then specification `kam u;`... wait, in my version the specification part is in the body (line 2 `hep restart;`). In the grammar, the specification part is part of the header, before the body! <procedure heading> ::= <procedure identifier> <formal parameter section> ; <value section> <specification section>, and then the procedure body follows. So the specification must be written immediately after the header's semicolon, not in the body!

But the working minimal example is:
```
hep mib f(p, q);
  kam p, q;
```
That parsed fine (the only error was my invalid '?'). So the specification can also be in the body? Maybe the translator is lenient, but in the case of `random`, what follows is... hmm.

Actually, the difference between the working f and random is: `zu restart ba ...` in the body. Let me think: after parsing the body, the parser expects the procedure terminator `;`. The body of random ends with `random := rndstate eki` — the body ends. Then the following `;`... but maybe the parser interprets the body differently: `zu restart ba ova rndstate := 1; random := 1 eki ko ova rndstate := ...; random := rndstate eki;` — the whole thing is a single arithmetic expression with if clauses! Because arithmetic expressions can contain `zu...ba...ko`. And `<simple arithmetic expression>` can include `<primary>`... an `ova...eki` block is not an expression, but the translator may handle `zu B ba <statement> ko ...` as a conditional statement — this is also a valid statement form (if statement). Then `ko` follows...

Hmm, wait, the actual issue might be this: after the body of random, the `;` on line 5 — the parser treats `;` as a continuation of the specification part or something. Let me try to isolate it: a random with a simpler body.

## Turn 8

Line 6 triggers "comment sequence after 'eki'" — a `; vix ... ;` or `; ova vix ...` comment convention? Comment conventions: `; vix <sequence not containing ;>;`, `; ova vix ...`, `eki <sequence not containing eki or ; or ko>`. Here line 6 ends with `... random := rndstate eki`, and line 7 is `kam kk;`. That is, after the `eki` on line 6, the text continues on line 7: `kam kk;` — the parser treats `<sequence not containing eki or ; or ko> after eki` — namely "kam kk" (up to the `;`) as a comment! That's why `kam kk` disappears.

Wait, but that means the `eki` on line 6 isn't closing the block. The comment convention is applied "outside of strings," and "the comment structure first encountered has priority." After the first `;`, if there's text... let me reread the conventions:

1. `; vix <sequence not containing ;>;` is equivalent to `;`
2. `; ova vix <sequence not containing ;>;` is equivalent to `;`
3. `eki <sequence not containing eki, ;, or ko>` is equivalent to `ova eki`

So convention 3: after `eki`, if characters that don't contain `eki`, `;`, or `ko` follow... what follows here is: `kam kk` followed by `;`. The `;` is not allowed within the sequence — that is, the sequence is "kam kk" (up to but not including `;`), which is a comment equivalent to `ova eki`. Wait, but it gets replaced by `ova eki` — that adds brackets! So `eki kam kk;` becomes `eki ova eki;` — hmm, that consumes one extra closing bracket.

Hmm, but wait — in an earlier successful parse: in attempt #3, line 5 ended with `random := rndstate eki;` — here immediately after `eki` comes `;`, so there's no comment (the sequence must be nonempty? `<sequence not containing...>` — can it be empty? A sequence of basic symbols; the empty sequence is allowed as <proper string> ::= <empty>, but the comment convention says `<sequence not containing eki or ; or ko>` — probably at least 1 character, or it may be empty; in any case the `;` immediately after doesn't trigger a comment). In attempt #3 there was a trailing `;` after `eki` on line 5, and the error was "invalid position" on line 6 — hmm, but the comment convention should still apply... Actually, the warning only appeared in this attempt (no `;` after `eki`).

So convention 3 explains it: `eki` followed by whitespace/newline and `kam kk` becomes a comment. So then what did attempt #3 do? Line 5 ends with `...random := rndstate eki;`. After `eki` comes `;` — a semicolon isn't allowed in the sequence, so the sequence is empty? If empty sequences count, then a comment equivalent to `ova eki` is inserted. Hmm, that might have been the issue too... but attempt #3's error was also "invalid position" on line 6.

Actually wait — in attempt #3, could the real problem be something else? "declarator 'kam' at invalid position" on lines 6-7. And "missing semicolon after procedure declaration" on EOF. So the parser thought the procedure declaration hadn't ended — it was looking for a `;` to terminate it. The body of the procedure... the body ends with `eki` closing the inner ova. After that the parser expects `;` — line 5 does indeed end with `;`. Hmm.

Let me rethink. Perhaps in attempt #3 the comment convention ate something. In attempt #3: line 5: `zu restart ba ova rndstate := 1; random := 1 eki ko ova rndstate := ...; random := rndstate eki;` followed by line 6 `hep mib less(x, y);`. After the final `eki` on line 5 comes `;` — the sequence after `eki` before the next `;`... nothing. Then `hep mib less...` — the `;` is immediately after `y)`. Hmm, but wait, comment convention 1: `; vix ...` doesn't exist here.

Or maybe the issue is that the `;` after `random := rndstate eki` is being consumed as a comment marker? No — comments start with `;`.

Or — perhaps in this implementation the procedure body must be terminated with `;`, AND that `;` belongs to the header of the next declaration... Attempt #4 was identical in structure and the same error.

Let me think about what "declarator 'kam' at invalid position" on line 6 means. In attempt #3, line 6 is `hep mib less(x, y);`. Error "declarator 'hep' at invalid position." So after the random declaration, the parser isn't in a position to accept a new declaration. Maybe the parser considers the `;` at the end of line 5 as part of the procedure body (as a sequence terminator) and is expecting the value/spec parts of the heading? No...

Hmm, maybe the real problem is that the parser can't decide: after `kam mib random(restart);` — the header's formal parameter section. Then the body. The body starts with `hep restart;` — a type declaration! But wait — the body is a statement, not a declaration! In attempt #3, line 2 of the body is `hep restart;` — that's a type declaration within the body position. But the grammar says `<procedure body> ::= <statement>`. A type declaration is not a statement! In the example from the report:

```
kam mib Step (u); dol u;
```

Here `dol u;` is the spec part of the heading. So the spec part comes after the first `;` of the heading, before the body. In my random, I put the spec in the body — but the minimal test for `f` was accepted:

```
hep mib f(p, q);
  kam p, q;
```

Hmm, that compiled without complaint about position — only my '?' error. So a `kam p, q;` at the top of the body was OK there. Interesting. So can the parser accept declarations at the top of the body? Or in test 2, the error on line 5 was only an invalid character, and then "conversion was aborted," so it didn't complain about other lines? The errors are per-pass... it said "1 error was detected." Strange. Maybe the parser stops after 1 error? No — in earlier attempts it listed many errors.

OK, let me carefully diff the random body of attempt #3 from the f body. random has: `zu restart ba ova ... eki ko ova ...; random := rndstate eki`. Maybe the problem is with the expression in `random := 1 eki ko ova`? Actually a deeper issue: the parser sees the body as an arithmetic expression with `zu ... ba <simple arithmetic expression> ko` and gets stuck...

Hmm, actually let me rethink: `zu restart ba ova rndstate := 1; ...` — if-clause form of conditional statement: `<if clause> <unconditional statement> ko <statement>`. After `zu restart ba` comes the unconditional statement `ova rndstate := 1; random := 1 eki`. Wait, is that parsed as a compound statement `ova <compound tail> eki`? A compound statement is `ova <compound tail>` where tail is `<statement> ; <compound tail>` or `<statement> eki`. So `ova rndstate := 1; random := 1 eki` — wait, `; random := 1 eki` — hmm, `<statement> ; <compound tail>`: the first statement `rndstate := 1`, then `;`, then compound tail = `random := 1 eki`. Tail = `<statement> eki`?? That's not a valid form — tail must end with `<statement> eki`... Actually `<compound tail> ::= <statement> eki | <statement> ; <compound tail>`. So `random := 1` is a statement, but what follows it should be `eki` — yes! `random := 1 eki` — but wait, `random := 1` is an assignment, and... hmm, actually `<statement> ::= ... | <for statement>` and `<unconditional statement> ::= <basic statement> | <compound statement> | <block>`. Assignment is a basic statement. So `ova rndstate := 1; random := 1 eki` is a valid compound statement. But then it's followed by `ko ova rndstate := ...` — this `ko` after a complete conditional statement... The if-statement form is `<if clause> <statement> ko <statement>`, where the first <statement> is an unconditional statement. After the compound statement `ova...eki` comes `ko`, then `ova rndstate := ...; random := rndstate`, then `;`, and then `eki`. Then what does that final `eki` close...? The final `;` — an if-statement followed by `;`? The conditional statement form is `<if statement> ko <statement>`, with `<statement>` = `ova rndstate := ...; random := rndstate`. And the whole thing is the body statement of the procedure. Then the `;` on line 5 terminates the procedure declaration. This seems consistent.

But wait — there's ambiguity: `zu restart ba ova ...` — `ova...eki` — after `1; random := 1` there's `eki`, and this can be interpreted as closing the compound; but can `; random := 1 eki ko ...` also be parsed differently? The parser should be able to handle it.

Hmm, let me look again at the warning from the last attempt: "warning: comment sequence after 'eki' contains delimiter" on line 6. In the last attempt, line 6 is `kam kk;`. After `eki` (end of line 5) there's a newline, and then `kam kk` and then `;`. According to convention 3, `eki <sequence not containing eki or ; or ko>` — sequence = "\nkam kk" (newlines have no meaning...) contains delimiter `kam` — a warning is triggered, and it's replaced with `ova eki`. So `eki` on line 5 + comment → `eki ova eki` — this closes the inner ova, then opens and closes an extra pair?? That consumes the structure. This explains the failure of the last attempt, but attempts #3 and #4 also failed at line 6 without such a warning.

In attempt #3, line 5 ends with `... random := rndstate eki;`. After `eki` comes `;`. Sequence = empty (terminated immediately by `;`). Is an empty sequence a valid comment? If yes, the comment convention applies even for empty → `ova eki` is inserted → `random := rndstate eki ova eki;` — this makes the random body an assignment statement `random := rndstate`, and then... no wait. Hmm, `random := rndstate` is followed by `ova eki` — but a body is a statement; after the assignment `random := rndstate` there's no `;`. Actually, the assignment is a basic statement, and statements are separated by `;`? In the grammar, statements within a compound tail are separated by `;`. In the body position, the body is just `<statement>` — the whole if-conditional thing is a single conditional statement. Hmm, then where does the parser think it's not a statement?

OK, this is too much speculation. Empirical approach: probe variations.

## Turn 9

Line 6 here is `kam kk;` (the last `eki` is line 5… wait, line 5 ends with `... random := rndstate eki` — no, no semicolon). The warning appears on line 6. So a comment convention is firing: `eki` (end of line 5, no `;` — actually line 5 ends with just `eki` and no semicolon) is followed by line 6's `kam kk` and then `;` → comment "kam kk" gets replaced with `ova eki`. Hmm, so the convention does fire and consumes `kam kk` → but that should mean it just becomes `ova eki` after the procedure body… but then `;` remains.

Wait — actually, the comment replacement is `ova eki`. So `... random := rndstate eki\nkam kk;` becomes `... random := rndstate eki ova eki;`. The `eki` at the end of line 5… wait, that `eki` — which eki does it belong to?

Structure: `ova sul kam rndstate;` opens an ova. Then `zu restart ba ova rndstate := 1; random := 1 eki ko ova ... rndstate eki` — the two `ova`s opened here are closed by the two `eki`s. So after that, the rndstate ova is still open. Then the comment produces `ova eki` — closing the rndstate ova! Then the next `;`. Then the parser: body statement of the procedure random = if-conditional-thing; the `;` terminates the procedure declaration? But the error says "missing semicolon after procedure declaration."

Hmm, hold on. Actually, the issue might be where the body of a procedure declaration terminates in this implementation. Perhaps the body must be a statement, and the whole procedure declaration must be followed by `;`. In my probe #4 (the "ova kam mib random..." one), the last line was just `eki` — and got errors at line 6 (warning), 8, 9.

Let me look at the example from the report. The example euler:

```
kam mib euler (fct,sum,eps,tim); yor eps,tim; kam tim;
dol mib fct; dol sum,eps;
vix euler computes ...
ova kam i,k,n,t; gos m[0:15]; dol mn,mp,ds;
i:=n; ...
eki euler
```

Notice: the euler example ends with `eki euler` — that's the body closing the outer ova with `eki`, then the identifier `euler`?? No wait, looking at example 1: the body is `ova kam ...; ...; eki euler`. Hmm — `eki euler` — `eki` closes the ova… then `euler` — that's a procedure statement `euler` (a procedure statement consisting of an identifier with an empty parameter part is… a function designator/expression statement? Actually `<procedure statement> ::= <procedure identifier> <actual parameter part>` — that's a basic statement). Hmm, but it's inside the body…

Actually no — in the euler example, the outer structure is: `kam mib euler (...); ... ova ...; ...; eki euler`. Hmm, this `;` — looking at the report example: after the body, `eki euler` appears on the last line: `**zu** t<tim **ba** fes** nextterm\n**eki** euler`. So `eki` closes the `ova kam...` block, then `euler` is a procedure statement (call by name… no, empty parameters). So the body of euler is the compound statement `ova ...eki`, followed by the statement `euler`?? That can't be right — a body is a single statement.

Hmm wait, maybe in the actual report, `euler` here is part of the block structure… actually, I recall that in the real ALGOL 68 report, procedures are terminated with a procedure identifier. The Tarn report example shows `eki euler` — perhaps the convention is that the body is `ova...; ...; eki` and `euler` is… no, wrong.

Let me think about the grammar: `<procedure declaration> ::= mib <procedure heading> <procedure body>`. The heading ends with the first `;`. The body is a statement. If the body is `ova ...; ...; eki`, then the declaration is complete — no terminator needed? But the error message says "missing semicolon after procedure declaration," so the implementation expects a `;` after the body.

So then, what is `euler` after the `eki`? In the report example it's not a problem there… maybe because the report example is for reference language and the `;` between declarations was omitted… whatever, the implementation requires `;`.

My probe #4 ended the random declaration with `... random := rndstate eki\nkam kk;` — no semicolon after the body's `eki`. The comment convention consumed `kam kk` and produced `ova eki` — hmm wait, but that shouldn't be an issue for the parser if it expects `;` next… the warning indicates the comment fired and became `ova eki`, giving `... eki ova eki;` — hmm, that gives an extra `ova eki` pair: `ova eki` as a compound statement with an empty compound tail (`<statement> eki` where statement is empty — a dummy!). Then `;` follows — and a `;` after the body — which should terminate the procedure declaration…

But the errors are: "missing semicolon after procedure declaration" at EOF, "unexpected eof", "missing 'eki' bracket." So the parser is still inside something. Maybe my bracket accounting is off. Let me carefully count brackets in probe #5:

Line 2: `ova` — opens.
Line 4: `zu restart ba ova rndstate := 1; random := 1 eki ko ova rndstate := 2; random := rndstate eki` — opens 2 ovas, closes 2 ekis. Balanced.
Line 5: `kam kk;` — hmm wait, no! In probe #5, line 5 is `kam kk;` and line 6 is `emits(1, "hi\n")`, line 7 is `eki`? Let me recount. The program was:

1: ova
2: kam mib random(restart);
3:   hep restart;
4:   ova sul kam rndstate;
5:   zu restart ba ova rndstate := 1; random := 1 eki ko ova rndstate := 2; random := rndstate eki
6: kam kk;
7: kk := 0;
8: emits(1, "hi\n")
9: eki

Errors: warning at line 6 (comment after the `eki` at the end of line 5, sequence "kam kk" contains delimiter kam → replaced with `ova eki`). So line 5 effectively becomes: `... random := rndstate eki ova eki`, line 6: `;` … wait, the `;` on line 6 after `kam kk` remains. So after substitution: `... random := rndstate eki` + `ova eki` + `;`.

Now parsing the random body: statement = if-conditional `zu ... ba (compound ova rndstate:=1; random:=1 eki) ko (ova rndstate:=2; random:=rndstate)`. Hmm wait — after the comment substitution, there's `ova eki;` — where does that get attached? The body is a single statement: the conditional statement `<if statement> ko <statement>`. Here `<statement>` = `ova rndstate := 2; random := rndstate`. But wait, `ov a rndstate := 2; random := rndstate` — the compound is `ova <tail>`, tail = `rndstate := 2 ; random := rndstate`? No — tail's grammar: `<statement> ; <compound tail>` | `<statement> eki`. `ova rndstate := 2; random := rndstate` — the first statement `rndstate := 2`, then `;`, then `<compound tail>` = `random := rndstate`?? That's incomplete — the tail requires either a `;` continuation or a terminating `eki`. So the parse of `ova rndstate := 2; random := rndstate` is… after `;`, tail = `random := rndstate`, and next comes the comment's `ova` — the statement `random := rndstate` is followed by `ova` — invalid: missing `;`/`eko`/`eki`.

Hmm, but the reported errors don't include that. Oh well — the point is the comment convention bites you when text follows `eki` on the next line without a delimiter like `;` or `ko` in between.

Key insight: the sequence after an `eki` up to the next `;` or `ko` or `eki` becomes a comment. So if I put `;` immediately after an `eki`, I can avoid this.

But the errors on lines 8/9 of probe #5: "missing semicolon after procedure declaration" (line 9 = the final `eki`?). Hmm, line numbers: the errors are prog.tarn:9 ×2 and the warning at line 6. Line 9 is the final `eki`. So "unexpected eof" at the final `eki` — the parser never completed the random procedure declaration. After substitution, `random := rndstate` + `ova eki` + newline + `;`…

Hmm wait, the actual substitution is: `; vix <...>;` no. Convention 3: `eki <sequence>` ≡ `ova eki`. So `random := rndstate eki [comment: kam kk] ;` — but the sequence "kam kk" is followed by a `;`. Does that `;` belong to the comment syntax (i.e. the pattern is `eki <seq> ;` ≡ `ova eki ;`? No — the pattern is `eki <any sequence not containing eki, ;, or ko>` ≡ `ova eki`. The `;` after the sequence is not part of the comment. So the result is: `random := rndstate` `ova eki` `;`.

So now the statement following the `ko`: `ova eki;` — no wait. Let me re-lay the substituted text:

`zu restart ba ova rndstate := 1; random := 1 eki ko ova rndstate := 2; random := rndstate ova eki ;`

Parsing: if-clause, then unconditional statement: compound `ova rndstate := 1; random := 1 eki`. Then `ko`, then statement: `ova rndstate := 2; random := rndstate ova eki ;`… the compound `ova rndstate := 2; ...` — tail after `;`: `random := rndstate ova eki` — statement `random := rndstate` followed by `ova` — hmm, `ova` starting a nested compound… but statement `random := rndstate` is missing its `;` terminator. Should be an error…

I'm getting confused about why the exact errors don't match. Let me probe empirically. Simplest fix strategy: make sure that wherever `eki` ends a line, there is always a `;` or `ko` immediately after, or that the following text is clearly a statement. Actually, the simplest overall thing: after an `eki` that closes an `ova`, always follow it with `;`.

But wait — probe #4 had `random := rndstate eki;` (line 5 ends with `eki;`) and still failed with "declarator 'hep' in invalid position" on line 6. So even with the `;`, something was still off. In probe #4:

1: ova
2: kam mib random(restart);
3:   hep restart;
4:   ova sul kam rndstate;
5:   zu restart ba ova rndstate := 1; random := 1 eki ko ova rndstate := (25173*rndstate+13849)%65536; random := rndstate eki;
6: hep mib less(x, y);
...

Hmm — comment conventions 1 and 2: `; vix <seq>;` and `; ova vix <seq>;`. These require the word `vix` — don't exist. Convention 3 requires the `eki` prefix — line 5 ends with `eki;` → the sequence is empty → if the empty sequence is valid, the comment = `ova eki` → then `;`. Then line 6 `hep mib less...`.

After the substitution, line 5: `...random := rndstate ova eki;` Hmm, same situation as probe #5. And the error: at line 6, "declarator 'hep' in invalid position." So after the procedure body… the parser decided the random declaration was… hmm.

Wait, the problem might be something entirely different: maybe the `;` terminator issue. The error in probe #5 is "missing semicolon after procedure declaration" — so it wanted a `;` after the body. In probe #4 there's a `;` after `eki` on line 5 — so why "invalid position" on line 6?

Maybe the comment convention fires and changes everything, and the real complaint in probe #4 was different. The errors in probe #4 were different (invalid position at lines 6,7,9,10,12,13,23,24) — the "missing semicolon" error was not in the list! In probe #4, the declaration was accepted, and the error was about the declarators being in invalid positions. In probes #5 and #6 (my last two), the `;` was missing and produced "missing semicolon."

So in probe #4, lines 6–24 had "declarator in invalid position" errors — including line 6 `hep mib less(x, y);`. Wait, probe #4 didn't have `less`. Lines of probe #4: 6 `kam kk;`, 7 `gos A[1:20];`, … errors were 6,7,23,24 "declarator in invalid position," plus line 12 "identifier not declared." Hmm.

Maybe the comment convention ate the declaration lines in probe #4 too! Line 5 ends with `eki;` — no wait, comment convention 3: `eki <seq not containing eki, ;, ko>` — after `eki` comes `;` immediately → empty sequence. If an empty sequence is a valid comment, then even `eki;` produces `ova eki;`?? Then the structure gets corrupted: an extra ova is opened… no, `ova eki` is balanced.

Hmm wait, actually — maybe the real problem in probe #4 was this: after the `random` declaration ends with `;`, the parser treats `kam kk;` as… "invalid position." Why? Maybe because the `;` in `...eki;` didn't terminate the procedure declaration — because the body is incomplete?

Enough, let me just probe directly: make random as simple as possible and see.

## Turn 10

This time there was no comment warning on line 6 (`kam kk;`)! But line 6 error: "missing semicolon, 'ko', or 'eki' after statement". So the parser is still in a broken state after the random declaration. This time no comment warning — the sequence on line 6 "kam kk"... hmm, wait, convention 3: `eki <any sequence not containing eki, ;, or ko>` — this time line 5 is `random := restart` (no eki!). Line 6 `kam kk;` — no warning? Interesting, maybe empty-sequence handling is different. Oh well, the point is that line 6's error changed from "invalid position" to "missing semicolon, ko, or eki after statement".

So, after the body of the random procedure, the parser is in the middle of a statement. The body is `random := restart` — that's a complete assignment statement... but no semicolon has been placed! And that's exactly the crux of it — I forgot: statement separators need `;`. In this last test, line 5 is `random := restart` with no semicolon and no following statement. The parser sees that an assignment statement is incomplete. And `kam kk`...

But in the earlier tests too, all procedure declarations ended without `;` after the last statement of the body. In standard Tarn, statements are separated by `;`. The last statement of a body also needs a `;` before the next declaration — no actually that's not right, according to the grammar `<procedure declaration> ::= mib <heading> <body>` — the body is a single statement, and the error says "missing semicolon after procedure declaration", meaning the implementation wants the body statement to end with `;`, and that `;` terminates the declaration.

So in all of my tests, I wrote the last statement of the body without `;` (the `;` I wrote was... let me check probe #7: line 5 `random := restart` — no semicolon, then line 6 `kam kk;`. If a `;` is needed, the fix is to write `random := restart;`.

Wait — but in probe #4, line 5 ended with `...random := rndstate eki;` — with a semicolon! Yet it still gave an error. Hmm, but that error might have been due to a comment convention: after `eki;` on line 5, `hep mib less(x, y);` follows on line 6 — comment convention: does `;` end the comment region? Convention 3 is `eki <seq>;` — the sequence between `eki` and `;` is empty → comment `ova eki`? If an empty sequence is allowed, then the result is `random := rndstate` + `ova eki` + `;`. Then line 6 `hep mib...`.

Hmm, wait — maybe when the parser sees an empty comment following the `;` after the declaration... The error in probe #4: line 6 `hep mib less(x,y);` says "declarator hep in invalid position". If the comment substitution added an extra `ova eki` pair, everything should be balanced... except when empty-sequence comments don't fire.

Actually, hmm — the error on probe #4's line 6 might have a different cause: after `random := rndstate eki;` — wait, that's `... random := rndstate` + `;` and — the `;` terminates the statement `random := rndstate`. No wait! Line 5 was:

`zu restart ba ova rndstate := 1; random := 1 eki ko ova rndstate := (25173 * rndstate + 13849) % 65536; random := rndstate eki;`

Hmm, in probe #4 did I write line 5 like that? Let me re-check probe #4:

```
ova
kam mib random(restart);
  hep restart;
  ova sul kam rndstate;
  zu restart ba ova rndstate := 1; random := 1 eki ko ova rndstate := (25173 * rndstate + 13849) % 65536; random := rndstate eki;
hep mib less(x, y);
```

Line 5 ends with `random := rndstate eki;`. Hmm, wait — I need to check whether the body of random even parses as valid Tarn: body = `<if clause> <unconditional statement> ko <statement>`. First statement: `ova rndstate := 1; random := 1 eki` — compound: `ova`, tail = `rndstate := 1 ; random := 1` `;` ... no, tail = `<statement> ; <compound tail>`? Here after `random := 1` comes `eki` — tail = `rndstate := 1 ; random := 1` and then `eki`? No, tail grammar: `<compound tail> ::= <statement> eki | <statement> ; <compound tail>`. So `ova rndstate := 1; random := 1 eki` — tail: first alternative? `rndstate := 1` is a statement, but then `;` follows, so the second alternative: statement `rndstate := 1`, `;`, tail `random := 1 eki`. OK, valid.

Then `ko ova rndstate := 2; random := rndstate` — statement `ova rndstate := 2; random := rndstate` — compound `ova` tail `rndstate := 2; random := rndstate` — tail = statement `rndstate := 2`, `;`, tail `random := rndstate` — the tail must end with `eki` or `;`+tail — here the body's statement ends here, and needs either a trailing `;` or `eki`. In probe #4 I wrote `...rndstate eki;` — the `eki` after `random := rndstate` closes... which ova? `ova rndstate := 2; random := rndstate eki` — tail: `rndstate := 2 ; (random := rndstate eki)` — the tail `random := rndstate eki` requires `random := rndstate` to be a complete statement terminated by `;`, `ko`, or an `eki` bracket. Bare `random := rndstate` followed by `eki` — that `eki` has no corresponding opening ova left to close? Let me count the ovas inside the random body: outer `ova sul kam rndstate;` (line 4) is still open! So line 5's first `ova` (compound for rndstate := 1) is closed by `; random := 1 eki`, no problem; the second `ova` is closed by `; random := rndstate` — needs `;` or `eki`. I wrote `random := rndstate eki;` — that `eki` closes the ova on line 4 (`ova sul kam rndstate`)! Then the final `;`. So after that, the body of random is... the conditional statement was not fully closed? The body was a complete if-statement: `zu B ba S1 ko S2`, with S2 = `ova rndstate := 2; random := rndstate` — for the body to end, this statement must end with `;` or `eki` or the like. In probe #4, line 5 ended with `eki;` — that `;` after `random := rndstate` is... no wait, I wrote `...random := rndstate eki;` — there's an `;` after the `eki`. So `random := rndstate` + `eki` (closes the ova on line 4) + `;` — then the statement `random := rndstate` has an `eki` following it — valid! (statement followed by `eki` bracket). Then `;` separates... then the body of procedure random is a complete statement `random := rndstate`, followed by `;` — declaration terminator? Then line 6 should parse!

But it didn't. So there's something else. Hmm.

Wait a moment. Perhaps the comment convention is breaking things in probe #4: after line 5's final `eki;`, line 6 is `hep mib less...`. No wait, the warning in probe #4 was on line 6 ("comment sequence after 'eki' contains delimiter"). The `eki` in question is at the end of line 5, and the sequence following it is... line 6's `hep mib less(x, y);`? No wait — the `;` after `eki` should terminate the sequence immediately — empty sequence. Unless empty doesn't count. Or the warning is about the `eki` in the middle of line 5... no, the warning was on line 6.

Hmm, or maybe it's a comment convention for lines 2–3: `kam mib random(restart);` — no, that's not it.

Actually, let me reconsider the error in probe #7: line 6 = `kam kk;`, error "missing semicolon, 'ko', or 'eki' after statement". Line 5 = `random := restart` (no terminator). So the parser, after the statement `random := restart`, sees `kam` on line 6 — error because the statement has no terminator. No comment warning fired on line 6 in probe #7. So the comment didn't fire, even though "kam kk" (containing the delimiter `kam`) precedes a `;`...

Hmm, probe #7 has no `eki` at the end of line 5! Convention 3 requires `eki <sequence>`. Line 5 has no `eki`. So no comment fires — consistent.

Probe #5 has line 5 ending in `...random := rndstate eki` followed by newline then `kam kk;`. Comment 3 fires: warning on line 6. ✓.

Probe #4 has line 5 ending in `...rndstate eki;` — empty sequence between `eki` and `;`. The warning on line 6 appeared again! So does an empty sequence fire?? If the empty-sequence comment fires, then line 5 becomes `...random := rndstate` + `ova eki` + `;`, followed by line 6 `hep mib less...`.

Then: `random := rndstate` + `ova eki;` — hmm: statement `random := rndstate`, then `ova` begins a compound statement, tail = `eki`?? A tail must be a statement followed by `eki` — `ova eki` = a compound with empty compound tail (a dummy statement). Then `;`. Then line 6's `hep mib less(x, y);`.

Hmm, but even so, line 6 should be fine. Unless `ova eki` isn't a valid empty compound statement in this implementation! `<unlabelled compound> ::= ova <compound tail>` and `<compound tail> ::= <statement> eki | ...`, and empty is allowed as `<dummy statement>` — but maybe the parser requires at least one statement between `ova` and `eki`. If `ova eki` is invalid, it should give an error there — but probe #4's error on line 6 was "declarator hep in invalid position", and if the comment substitution broke the structure, that's plausible...

This is getting complicated. Let me take a different approach: write the program cleanly using semicolon separators, and avoid `; vix` comments. Structure:

```
ova
  kam mib random(restart);
    hep restart;
    ova sul kam rndstate;
    ...
  eki;   -- no wait, the body is a statement...
```

Hmm, the key question is: how do you make the body of random a compound statement? Body = `<statement>`, where statement can be `<compound statement> ::= ova <compound tail>`. So:

```
kam mib random(restart);
  hep restart;
  ova sul kam rndstate;
  zu restart ba ova rndstate := 1; random := 1 eki ko ova rndstate := f(rndstate); random := rndstate eki;
```

Wait, but there's still the `;` question: does the procedure declaration need to end with `;` after the body statement? The error "missing semicolon after procedure declaration" indicates yes. So the final statement of each procedure body needs `;`... but then the `;` serves as both the statement separator and the declaration terminator. Fine.

But note: `;` after an `eki` that closes an `ova` inside the body — then `;` — is that treated as a comment trigger? The pattern `; vix <seq>;` requires the word `vix`. The pattern `eki <seq>;` — if line 5 ends with `...eki;`, sequence = empty. If an empty sequence fires, the result is `ova eki;`, which changes `random := rndstate` into `random := rndstate ova eki ;`?? Hmm — actually, where does the substitution happen? Between tokens: `random := rndstate` `eki` `;` → `random := rndstate` `ova eki` `;`. Then the statement structure: `random := rndstate` is complete; then `ova eki` = an independent compound statement; then `;` separator; then the next declaration. This is parseable — as long as `ova eki` is accepted as a valid empty compound.

Probe #5 was exactly this, and line 6 gave "missing semicolon, 'ko', or 'eki' after statement"?? No wait, that error was on line 6 of probe #7. Probe #5's errors: warning on line 6; line 8 "missing semicolon after procedure declaration", line 8 "unexpected eof", line 8 "missing 'eki' bracket", line 8 "identifier kk not declared". Line 8 of probe #5: the last line `eki`. So in probe #5, after the random declaration, the parser consumed things differently. Line 6 `kam kk;`, line 7 `kk := 0;`, line 8 `emits(1, "hi\n")`, line 9 `eki`. Wait, probe #5's program:

```
1: ova
2: kam mib random(restart);
3:   hep restart;
4:   ova sul kam rndstate;
5:   zu restart ba ova rndstate := 1; random := 1 eki ko ova rndstate := 2; random := rndstate eki
6: kam kk;
7: kk := 0;
8: emits(1, "hi\n")
9: eki
```

Hmm, no — was probe #5 the version ending with `random := restart` on line 5? No, that was probe #7. Probe #5's line 5: `...random := rndstate eki` (no trailing `;`). Then comment 3 fires on line 6 (`kam kk` contains kam → delimiter → replaced by `ova eki`). So the token stream:

`random := rndstate` + `ova eki` + `;` + `kk := 0` `;` + `emits(1,"\n")` + `eki`

Parse: `random := rndstate` complete statement. Then `ova eki ; kk := 0 ; ...` — compound `ova <tail>`, tail = `eki`?? If that's invalid... error. If the empty compound is invalid → error at `eki` on line 6.

Probe #5's error was on line 8, not line 6. Confusing. Perhaps the empty-sequence comment doesn't fire, and instead the warning on line 6 was about a different `eki`... In probe #5, `eki` also appears mid-line on line 5, followed by ` ko` — no, `ko` contains it... the pattern prohibits sequences containing `ko` — after `random := 1 eki` comes ` ko` — the sequence "ko..." hmm, no: the sequence after that `eki` is ` ko ova rndstate := 2;` containing `ko` → immediately prohibited, no comment.

OK, honestly, reverse-engineering the exact behavior of comment conventions is a waste of effort. Better strategy: avoid bare `eki` at end of line followed by declarations that contain delimiters. That is, ensure that after every `eki` closing an internal `ova` inside a procedure declaration, either put a `;` on the same line, or make sure there is an intentional delimiter. Simplest: end all statement lines with `;`, and after the final `eki` of a body, place a `;` immediately on the same line. If an empty-sequence comment fires and generates `ova eki`, that should be harmless if the parser accepts empty compounds — but I'm not sure.

Safer: don't rely on it, and test incrementally with the actual tools. Let me build up a complete program with all separators carefully attached, and test:

Complete program:

```
ova
kam mib random(restart);
  hep restart;
  ova sul kam rndstate;
  zu restart ba ova rndstate := 1; random := 1 eki ko ova rndstate := (25173 * rndstate + 13849) % 65536; random := rndstate eki;
hep mib less(x, y);
  kam x, y;
  less := x < y;
hep mib comp2(x, y);
  kam x, y;
  comp2 := x%100 < y%100 | x%100 = y%100 & x > y;
mib sortn(a, n, before);
  kam gos a; kam n; hep mib before;
  ova kam i, j, v, k;
  tiv i := 2 nep 1 lum n ra ova
    v := a[i];
    j := i - 1;
    k := 0;
    tiv k := 0, 0 dap (j >= 1) & before(v, a[j]) ra ova a[j+1] := a[j]; j := j - 1 eki;
    a[j+1] := v
  eki;
kam kk;
kam gos A[1:20];
random(jiv);
tiv kk := 1 nep 1 lum 20 ra A[kk] := random(kuz);
sortn(A, 20, less);
tiv kk := 1 nep 1 lum 20 ra emitn(1, A[kk]) eki;
...
```

Wait — I already tried something similar to this (probe #4), and it still failed. The only differences are... probe #4 ended line 5 with `...random := rndstate eki;` — same thing. Hmm.

OK wait. The actual problem might be something else entirely. Let me look at probe #7 again:

```
1: ova
2: kam mib random(restart);
3:   hep restart;
4:   ova sul kam rndstate;
5:   random := restart
6: kam kk;
...
```

Error line 6: "missing semicolon, 'ko', or 'eki' after statement". Just one error on line 6. If statement `random := restart` were complete, then `kam kk;` should be a valid declaration... unless — wait. The parser has consumed `kam mib random(restart);` — hmm, maybe the issue is this: the type-less declaration `kam mib random` — `kam mib` might be parsed as type `kam` + declarator `mib` → procedure declaration of type kam. The heading: `random(restart);` and then value/spec part is empty. The body: `hep restart;` — type declaration `hep restart`. Then `ova sul kam rndstate;` — block head: `ova sul kam rndstate;` and then the tail must be a statement. `random := restart` — that's a statement! And it ends at line 5... and line 6 `kam kk` — the tail grammar continues with `<statement> ; <compound tail>` — no wait, after a complete statement inside a compound tail, the next token can be `;` (continue), `eko`, or `eki` (close). After `random := restart` comes `kam` → error "missing semicolon, 'ko', or 'eki' after statement"! ✓✓

This is exactly the error on line 6 of probe #7! The compound `ova sul kam rndstate;` requires a tail: statement `random := restart`, then needs `;`/`eko`/`eki`. So the fix: after the body statement, before the next declaration, the parser is still inside the ova on line 4 (`ova sul kam rndstate;`)!

Wait. I see the bug now! Line 4: `ova sul kam rndstate;` — `ova` opens a new block level! I intended `ova sul kam rndstate` to be a declaration that declares rndstate within a new block scope inside the body — but the body must be a complete statement. If the body is the compound `ova sul kam rndstate; ...statements... eki`, then everything up to `eki` is inside. That means: the body is a compound statement beginning with `ova`, the declaration is `sul kam rndstate`, and then statements, closed by `eki`. In probe #7 I never closed that compound — I just wrote `random := restart` and moved on! The `;` after the body statement is not a declaration terminator; the body continues.

Yes — that's it! The body of a procedure must be one statement. If we want local declarations, we must wrap it in `ova ... eki`. The trailing `;` of the procedure declaration comes after the final `eki` of the body.

So the correct form is:

```
kam mib random(restart);
  hep restart;
  ova sul kam rndstate;
  zu restart ba ... random := 1 eki ko ova ... random := rndstate eki;
random := rndstate
```

No wait. Let me restructure:

```
kam mib random(restart);
  hep restart;
  ova sul kam rndstate;
  <statement>;
  ...
  <statement>;
  eki;   <- this eki closes the ova on line 4; then ; terminates the procedure declaration
```

But wait — the `;` after `eki` — comment convention 3: `eki <seq up to ;>` — empty sequence. If empty fires → becomes `ova eki;` → broken. If empty doesn't fire, no problem. Unknown. To be safe, avoid the ambiguity: end with `eki`, and put `;` on the same line. If empty-sequence comments don't fire, `;` is fine. Probe #4 suggested that the empty comment fires (warning on line 6 even though `;` came immediately)... hmm, but maybe that warning was from a different cause.

Alternative: place the `;` before the `eki`:

```
  random := rndstate;
  eki
```

Hmm, no — that leaves a dangling `;`... actually in a compound tail, statements are separated by `;`: `ova sul kam rndstate; stmt1; stmt2; ... stmtN eki`. The statement before `eki` doesn't need `;` — the grammar `<compound tail> ::= <statement> eki`. And after the declaration... the error message said "missing semicolon after procedure declaration" — hmm, but maybe that was just a byproduct of the parser being confused about the actual structure. If the body is a properly closed compound (`ova ... eki`), maybe no trailing `;` is needed at all! Because `<procedure declaration> ::= mib <procedure heading> <procedure body>`, with body = compound statement `ova ... eki`. Then a following declaration begins — block head `<block head> ::= ova <declaration> | <block head> ; <declaration>` — the head of the next procedure declaration: `kam mib less(x,y);` — hmm, does the head require a `;` before the next declaration? The head ends with a `;` after the formal parameter part. Procedure declaration: `kam mib less(x, y); kam x, y; less := x<y;` — the heading `less(x,y);` has its own `;`. So between `...body...eki` and `kam mib less...`, is a `;` required?

Looking at the report examples: euler ends with `**eki** euler` and Transpose ends with `**eki** Transpose` — hmm interesting, in the report, procedure declarations appear to be terminated with the procedure identifier after `eki`?? Looking at example 1 (euler): it ends with `...fes** nextterm\n**eki** euler`. And example Transpose: `...eki** Transpose`. These trailing identifiers... might be part of the next procedure statement, or maybe... actually in the real ALGOL 68 report, the euler example is:

```
mib euler (fct, sum, eps, tim); yor eps, tim; kam tim;
...
eki euler
```

Hmm, `euler` after `eki` — I think that's actually a quirk/typo of the report, or intentional: since `euler` is a function designator/expression... no. Oh well.

Probe: the error message "missing semicolon after procedure declaration" explicitly states that a semicolon is needed after a procedure declaration. So each procedure declaration should be followed by `;`.

Now, the concern about the empty-sequence comment convention with `...eki;` + newline + next declaration. Test empirically. Let me write a complete program with careful separation:

- End all lines with complete statements; end the body of every `ova` compound with `eki`, then start the next declaration on a new line. Avoid placing `;` right after a trailing `eki`... but the error message says `;` is required. Hmm.

Compromise: after the final `eki` of the body, write `; vix ;` — that is, explicitly use the comment convention! `; vix <seq>;` ≡ `;`. Hmm wait, that convention is: `; vix <seq>;` ≡ `;`. So writing `; vix x;` gives `;;`? No — ≡ `;`. So after the body's `eki`, writing `; vix junk;` becomes `eki ;`. This satisfies the parser and avoids ambiguity! Actually, if I do that, I can also use `; vix ...;` for all comments.

Actually, more simply: let me first test whether a bare `eki;` + next declaration triggers an empty comment. I'll write a complete program and check.

Also note: the sortn body uses the `k := 0;` trick — hmm, actually in a for-list `tiv k := 0, 0 dap ...` — the first element `0` gives one value k=0, and the second element is a while-loop-like thing `0 dap F` — no wait, `E dap F` gives V := E, tests F, if false moves to the next element / exits, otherwise executes S and repeats the whole thing? According to 4.6.4.3: L3: V:=E; zu ¬F ba fes "exhausted"; S; fes L3. So the while element reassigns V := E every iteration — infinite loop while F holds (V is reset). But I don't need k at all — the while-style for isn't suitable for a variable-varying inner loop because E is reevaluated... actually V:=E with E=0 resets k to 0 every time — not what I want. In my insertion sort I used `tiv k := 0, 0 dap ... ra ova a[j+1] := a[j]; j := j-1 eki;` — that's wrong! The for variable gets reassigned. Better: use a while-loop-like construct: `tiv k := 0, 0 dap ...` no. Use a `zu ... ba fes` loop with labels? Labels are allowed. Or use a dap element with a constant expression `0 dap F` — hmm.

The simplest: use a goto loop:

```
mib sortn(a, n, before);
  kam gos a; kam n; hep mib before;
  ova kam i, j, v;
  tiv i := 2 nep 1 lum n ra ova
    v := a[i];
    j := i - 1;
  shift: zu (j >= 1) & before(v, a[j]) ba ova a[j+1] := a[j]; j := j - 1 eki ko;
    a[j+1] := v
  eki;
  ...
```

Hmm `ko;` — an empty unconditional statement: `zu ... ba ova a[j+1]:=a[j]; j:=j-1 eki ko;` — wait, `<if clause> <unconditional statement> ko <statement>`? No — a conditional statement is `zu B ba S1 ko S2` — after `ko` a statement is required. Empty statement: `<dummy statement> ::= <empty>`. So after `ko`, immediately `;`?? That would give `ko ;` — an empty dummy statement, then `;`... actually, a dummy statement is empty, so `... eki ko;` then a newline — `ko` followed by `;` — an empty statement, and `;`?? Hmm: `ko;` — ko followed by `;` — a statement after ko must be an unconditional statement; empty is allowed (dummy). Then the conditional statement ends... then a newline, and `a[j+1] := v` — but then what separates the conditional statement from `a[j+1] := v`? Nothing! We need `;`. So write it like:

```
shift: zu (j>=1) & before(v, a[j]) ba ova a[j+1] := a[j]; j := j-1; fes shift eki ko; a[j+1] := v
```

Hmm: `fes shift` — a go to inside the compound, no problem. Then `eki` closes the compound `ova a[j+1] := a[j]; j:=j-1; fes shift` — wait, the compound's tail: statement `a[j+1]:=a[j]`, `;` statement `j := j-1`, `;` statement `fes shift`, then `eki`. OK. Then `ko;` — dummy. Then `; a[j+1] := v`.

Hmm wait, but does this actually work as control flow? `zu B ba <compound> ko <dummy>;` — if B holds, execute the compound containing the go to shift — the `j:=j-1; fes shift` loops. When B fails, skip the compound, then `ko;` dummy, then proceed to the next statement `a[j+1] := v`. ✓

But wait — there's a subtlety about labels inside a compound within a for-loop body: labels are block-local; shift is inside the `ova` compound body of the for-loop. Repeated for iterations, the go to is internal — no problem.

Actually, more simply: avoid the goto; can we implement the inner loop as a while-style element? The problem was that a dap element resets V := E each iteration. With E = a constant 0 → resets to 0. Not good.

Alternative: use recursion? No. Let's just use the goto approach — simple and valid. Or, restructure the insertion sort to not need an inner loop variable:

Actually, we can use a for element `tiv j := i-1, i-1 dap ...` — no, same reset problem.

Hmm, another approach: for-list element with dap where the expression E depends on... E is a pure reassignment. No good.

OK, goto it is. Alternatively, we could also write the inner shift loop as:

```
zu (j >= 1) & before(v, a[j]) ba fes shift ko;
```

with `shift:` labeled before the `zu`. But if the compound is entirely skipped when B fails, control proceeds to the statement following the complete conditional statement. ✓

Also, for-loop over i: `tiv i := 2 nep 1 lum n ra ...` — step-until element: A nep B lum C, with C=1, B=1: terminates when (V-C)×sign(B) > 0, i.e., V-1 > 0 → V > 1?? Wait — 4.6.4.2: `zu (V-C)×sign(B) > 0 ba fes exhausted` — that's a loop that runs while (V-C)×sign(B) ≤ 0. With B=1, C=1: terminate when V-1 > 0, i.e., V > 1?? Then i goes 2, ..., and terminates when i=2? (V-C)×sign(B) = 2-1 = 1 > 0 → immediately exhausted?! No wait — order: initialize V:=A; L1: zu (V-C)×sign(B) > 0 ba fes exhausted; S; V := V+B; fes L1. With V=2, C=1, B=1: (2-1)*1=1>0 → exhausted immediately, zero iterations!?

Wait, that can't be right — the standard usage `tiv q := 1 nep s lum n ra` means q goes from 1 to s in steps of n. Terminate when (V-C)×sign(B) > 0. With V=1, C=s, B=n: (1-s)×sign(n) > 0? If s>n, 1-s<0, sign(n)>0 → not >0 → execute. Loop until V ≥ s. So the semantics: execute while (V-C)×sign(B) ≤ 0, i.e., V ≤ C (if B>0). So `nep` is a "step-until" loop: terminates when the condition crosses. So `tiv i := 2 nep 1 lum n` — with A=2, B=1 (step), C=n: terminates when (V-n)×1 > 0, i.e., V > n. Runs for V=2,...,n. ✓ Good — that's standard: step-until runs while V ≤ C (for positive step). ✓

And a single-element for list `tiv k := 0` — gives one value. Fine, but I'm not using k anymore.

The main array: `kam gos A[1:20];` — the type kam is attached to gos: `<array declaration> ::= <local or own type> gos <array list>` — `kam gos A[1:20]` ✓.

Also: calling the function designator `random(kuz)` as an operand — should work.

Concern: `ov a sul kam rndstate;` — an own variable inside a procedure body: the body acts as a block; `ova sul kam rndstate;` is the head of a block inside the body. Per the rules, own arrays require constant bounds — for sul, only arrays have that constraint. sul kam rndstate — own integer, no problem.

Also: `random(jiv);` as a procedure statement — random is a kam function that assigns to itself; the procedure statement form works (the body is executed; the assignment to random inside the body sets the function value). Calling random as a statement — is that allowed? `<procedure statement> ::= <procedure identifier> <actual parameter part>` — yes. The value assigned is discarded. ✓

Calling the function designator `before(v, a[j])` inside the for-loop body — with formal parameter `hep mib before` — the parameter before is a procedure identifier of type hep. Pass `less` as an actual parameter — less is a procedure identifier (a function designator) — actual parameter `<procedure identifier>` ✓.

comp2's expression: `x%100 < y%100 | x%100 = y%100 & x > y` — precedence: % binds at term level (×/*/÷), relational operators are second, ¬ third, ∧ fourth, ∨ fifth. & is higher than |. ✓ As intended: (x%100<y%100) | ((x%100=y%100) & (x>y)). ✓

Negative mod: the values are in the range 0..65535 (state starts at 1, stays non-negative: 25173*s+13849 mod 65536 with s≥0 → non-negative). ✓

Now, the separator issue: between the procedure declarations inside the outer ova. Let me write it like:

```
ova
kam mib random(restart);
  hep restart;
  ova sul kam rndstate;
  zu restart ba ova rndstate := 1; random := 1 eki ko ova rndstate := (25173*rndstate+13849) % 65536; random := rndstate eki;
hep mib less(x, y);
  kam x, y;
  less := x < y;
...
```

The random body is `ova sul kam rndstate; ... eki`, followed by `;`. Then `hep mib less...` — the next declaration. The head of less: `hep mib less(x, y);` — but wait: block head syntax: `<block head> ::= ova <declaration> | <block head> ; <declaration>`. A type declaration `hep x, y;` — hmm, `<type declaration> ::= <local or own type> <type list>`, no trailing semicolon in the declaration itself; the head grammar: declarations are separated by `;`. So `hep mib less(x, y);` — type-less procedure declaration... in any case, in the earlier tests, line 2's `kam mib random(restart);` parsed without issue (the error moved past it).

Then the `;` after random's final `eki` — empty-sequence comment concern: `...eki;` — if an empty-sequence comment fires, → `...eki` becomes `ova eki` + `;`?? So the token `... random := rndstate` `ova eki` `;`. Then: statement `random := rndstate`... wait, inside the compound body `ova sul kam rndstate;` — the tail contains a conditional statement... then `ova eki` as the next statement in the tail, then `;` continues the tail — then the next declaration `hep mib less` becomes a statement inside the compound!? Then the error... but the error in probe #4 was exactly "declarator hep in invalid position". Consistent with empty-sequence comments firing!

So `...rndstate eki;` — the `;` after the closing `;`... no. Ugh. Let me think about what's needed: after the body statement (compound) of the random procedure, the parser wants `;` (per the error message "missing semicolon after procedure declaration"). But writing `;` after `eki` triggers the empty comment?? Then the declaration is never closed. Catch-22... unless the fix is to place a non-delimiter word between `eki` and `;`: e.g., `eki vixjunk ;` — no wait, convention 3: `eki <seq containing no eki/;/ko>` ≡ `ova eki`. So `eki vixjunk;` ≡ `eki` `;`?? Wait — the comment structure `eki <seq>;` ≡ `ova eki`. The original structure is `eki <seq> ;`, with seq = "vixjunk" (no delimiter) → replaced with `ova eki`. So `random := rndstate eki vixjunk ;` becomes `random := rndstate` `ova eki` `;`. Hmm — so the `;` after the comment... the entire comment structure includes the `;`! `; vix <seq>;` ≡ `;` — the trailing `;` is part of the comment pattern. Similarly `eki <seq>;` ≡ `ova eki` — wait, is the `;` included? Report:

```
; vix <any sequence not containing ;>;
; ova vix <any sequence not containing ;>;
eki <any sequence not containing eki or ; or ko>
```

The first two patterns include the trailing `;`; the third (`eki <seq>`) doesn't show a trailing `;` — it's equivalent to `ova eki` without consuming `;`. So `...eki;` → `...` + `ova eki` + `;`. Then: statement structure inside the compound body: after the last statement, `ova eki` — hmm, that's the compound statement of a dummy! And `;` continues. So the random body continues past the declaration!? Yes — that's exactly what happens with probe #4: after the "random" declaration closes... hmm.

Wait, no. Let me redo this: if `...random := rndstate eki;` becomes `...random := rndstate` `ova eki` `;`:

- The conditional statement `zu ... ba S1 ko S2`, with S2 = compound `ova rndstate := 2; random := rndstate`... wait, `ova rndstate := 2` — hmm no. Ugh, S2 in my code was `ova rndstate := (25173*...) % 65536; random := rndstate` — this compound needs a terminator for its final statement `random := rndstate`. In `random := rndstate` + comment-substituted `ova eki` + `;` — the statement `random := rndstate` is followed by `ova` — invalid (missing ;/ko/eki)...

Oh well. The point: empty-sequence comments after `eki` break things. Solution: never place an `eki` at end of line followed by newline + text without an intervening delimiter... the convention scans from `eki` rightward up to the first `;`, `ko`, or `eki`. If the next token is `;` → empty sequence. Does the implementation treat empty as a comment? The evidence suggests yes (probe #4's warning on line 6: `hep mib less(x, y);` contains delimiter — the `;` after it ended the sequence... wait, in probe #4 line 5 ended with `eki;` — so the sequence after that `eki` is empty → immediately `;` — no delimiter in seq → no warning should fire. But the warning did fire on line 6. So the empty case doesn't end there?? Or the `;` on line 5 is... hmm — maybe after `random := rndstate` comes `;` — no wait, probe #4's line 5 was `...random := rndstate eki;`. Hmm, wait, let me double-check probe #4. Probe #4 (the "kam kk" one):

Line 5: `  zu restart ba ova rndstate := 1; random := 1 eki ko ova rndstate := (25173 * rndstate + 13849) % 65536; random := rndstate eki;`

The warning on line 6 "comment sequence after 'eki' contains delimiter". The `;` immediately after the `eki` at the end of line 5... the scanner should look for the terminating `;` on line 5. Empty sequence. If empty is invalid as a comment, no substitution; but then why the warning?? Maybe the warning is about the first `random := 1 eki ko` — no, that contains `ko` — prohibited → convention 3 requires no `ko` in the sequence — "ko" terminates?? Hmm, per the report, the sequence must not contain `ko` — meaning the convention applies when the sequence after `eki` (up to `;` or newline?) contains no `ko`.

Actually, maybe the implementation's rule is: after `eki`, skip to the next `;` or `ko` or `eki`; if there is intervening text and it contains no forbidden delimiter → comment (warning if it contains a delimiter??). "Warning: comment sequence after 'eki' contains delimiter" — weird: if it contains a delimiter it shouldn't be a comment in the first place... unless the warning means: I found something that looks like a comment but contains a delimiter, so I did not treat it as a comment. That is, warning = "saw a comment-like thing after `eki` but it contains a delimiter → not a comment". If so, it's just a warning and harmless!

Then probe #4's error on line 6 "declarator hep in invalid position" — the real problem is something else. Probe #4:

```
1: ova
2: kam mib random(restart);
3:   hep restart;
4:   ova sul kam rndstate;
5:   zu ... eki;
6: hep mib less(x, y);
```

With correct structure, after the body of random is properly closed... the body is the conditional statement `zu...ba S1 ko S2`. S1 = `ova rndstate := 1; random := 1 eki`, S2 = `ova rndstate := ...%65536; random := rndstate`. The trailing statement `random := rndstate` of S2 needs a terminator: the next token is `;` (line 5) ✓ — then `;` terminates the assignment statement, then... the body of the procedure = the conditional statement, complete. Then `;`?? — "missing semicolon after procedure declaration" — no wait, that error isn't in probe #4! Probe #4's errors: 6,7,9,10,12,13,23,24 invalid position + identifier not declared. So the random declaration was accepted in probe #4!! Then line 6 `hep mib less(x, y);` — "declarator hep in invalid position"!

Why? Line 6: `hep mib less(x, y);` — a type-less procedure declaration would be `<procedure declaration> ::= mib <heading>...`; typed: `<type> mib <heading>`. The declaration on line 2, `kam mib random(restart);`, worked. Why doesn't `hep mib less(x,y);` work on line 6?? The only difference: the type hep!

"declarator 'hep' in invalid position" — and on lines 7, 9, 10, 12, 13: `kam x, y;` etc. — all after the random declaration. And line 23/24 in the earlier version: `kam kk;` `kam gos A[1:20];`. And "identifier less not declared (see line 8)"...

Wait, maybe after the random procedure, the parser is still inside the `ova sul kam rndstate;` block from line 4! Let me recall the bug I found in probe #7: line 4's `ova sul kam rndstate;` opens a compound; the body statement must be inside it and closed with `eki`. In probe #4, the body is the conditional statement on line 5, ending with `... random := rndstate` — then `;` — hmm, then `;` — wait, no, no, let me re-examine. The last statement of the body is `random := rndstate` inside the `ova` compound from line 4. This statement ends with the `;` at the end of line 5. Then a compound tail expects another statement or `eki` — instead line 6 gives `hep` → but `hep` after a complete statement should be an error "missing semicolon, ko, or eki"... but the error is "declarator hep in invalid position" — different.

Hmm! Actually: after `;`, a compound tail continues with `<statement>` — statement `hep mib less(x, y);`?? Can `hep mib less(x, y)` be parsed as a statement? No, statements don't start with declarators. But the error is "invalid position"...

Honestly, the parser's behavior differs subtly. Let me just probe empirically: does the declaration following a completed procedure with a compound body parse?

Test:
```
ova
kam mib f(p, q);
  kam p, q;
  ova kam w;
  w := p
  eki;
kam kk;
kk := 0
eki
```
Here f's body = the compound `ova kam w; w := p eki`, followed by `;`. Then `kam kk;`.

## Turn 11

In other words, a procedure with a compound body (ova...eki) works, followed by `;`. Now let's assemble the complete program:

- random: the body must be a compound `ova sul kam rndstate; ...` — no wait, the conditional statement needs to be inside that ova. The body can only be a single statement: `ova sul kam rndstate; <statements> eki`.

Structure:

```
ova
kam mib random(restart);
  hep restart;
  ova sul kam rndstate;
  zu restart ba ova rndstate := 1; random := 1 eki ko ova rndstate := (25173*rndstate+13849) % 65536; random := rndstate eki;
hep mib less(x, y);
  kam x, y;
  less := x < y;
hep mib comp2(x, y);
  kam x, y;
  comp2 := x%100 < y%100 | x%100 = y%100 & x > y;
mib sortn(a, n, before);
  kam gos a; kam n; hep mib before;
  ova kam i, j, v;
  tiv i := 2 nep 1 lum n ra ova
    v := a[i];
    j := i - 1;
    shift: zu (j >= 1) & before(v, a[j]) ba ova a[j+1] := a[j]; j := j - 1; fes shift eki ko;
    a[j+1] := v
  eki;
  ...
```

Wait, `ko;` — after ko comes a dummy statement (empty), then `;`... then `a[j+1] := v` — hmm: the conditional statement `zu B ba S1 ko S2` — here the ko... S2 after ko must be an unconditional statement. The empty dummy statement is immediately followed by `;`? Actually, `ko;` — then `;` — hmm, then the next statement `a[j+1] := v` follows the completed conditional statement. But what separates the conditional statement from `a[j+1] := v`? The `;` after the dummy... but the dummy is empty — `ko;` — after `ko`, a statement is expected, the empty dummy matches, and then `;` is needed to end... hmm, but can the empty statement be terminated by `;`? The previous error message said "missing semicolon, 'ko', or 'eki' after statement". So after the empty statement comes `;` — the statement separator. Then `a[j+1] := v`. This might work, or it might not.

Alternative: use a goto-style loop without a compound after ko... Or restructure to completely avoid `ko` — use a labeled loop that jumps elsewhere:

```
  ova kam i, j, v;
  tiv i := 2 nep 1 lum n ra ova
    v := a[i];
    j := i - 1;
  shift: zu (j >= 1) & before(v, a[j]) ba ova a[j+1] := a[j]; j := j - 1; fes shift eki;
    a[j+1] := v
  eki;
```

This completely avoids ko: a conditional statement (if statement form) `zu B ba S` — S is the compound containing the goto loop. When B is false, skip. The loop: label shift, if B then shift the element and fes shift... wait, `fes shift` jumps to shift, re-tests B — good. When B is false, skip the compound and proceed to `a[j+1] := v`. ✓ But note: labels inside the compound — the label `shift` behaves as if declared in the innermost enclosing block (the `ova` of the for body... the compound `ova` on the line containing `v := a[i]`). Go to within it — no problem.

Hmm, one concern: labels inside a compound that gets repeatedly executed by a for loop — no problem, it's a static label.

Another concern: `fes shift` inside the compound — jumping backwards within the same execution. No problem.

Next, main: after the declarations:

```
kam kk;
kam gos A[1:20];
random(jiv);
tiv kk := 1 nep 1 lum 20 ra A[kk] := random(kuz);
sortn(A, 20, less);
tiv kk := 1 nep 1 lum 20 ra emitn(1, A[kk]) eki;
sortn(A, 20, comp2);
tiv kk := 1 nep 1 lum 20 ra emitn(1, A[kk]) eki;
eki
```

Wait — the `;` after random's body `eki` triggers the empty comment concern. In the test above, `eki;` after the f body worked! The test program:

```
kam mib f(p, q);
  kam p, q;
  ova kam w;
  w := p
  eki;
kam kk;
```

Here `eki;` is followed by `kam kk;` — and it compiled! So the empty sequence after `eki` didn't cause a breakage. Great — meaning either empty doesn't trigger the comment convention, or it triggered as `ova eki` and it was harmless. Actually, if it became `ova eki;`, then `kam kk;` would... hmm, but it compiled and executed. Whatever — it works.

Now, the `;` at the end of the random body — same pattern, no problem.

Also, the random function itself is of kam type; the assignment `random := 1` inside the body sets the value of the function designator. ✓.

The while loop inside random: state = (25173*state + 13849) % 65536, with kam arithmetic, 25173*65535 is about 1.6e9 < 2^31, no problem. +13849 is still < 2^31 (2.147e9): 25173*65535 = 1,649,712,... let me compute: 25173 * 65535 = 25173*65536 - 25173 = 1,649,717,... 25173*65536 = 25173 * 2^16 = 1,649,717,... hmm 25173*65536 = 25173*65536 = 1,649,717,... compute: 25000*65536 = 1,638,400,000; 173*65536 = 11,337,728; sum 1,649,737,728. Minus 25173: 1,649,712,555. Plus 13849: 1,649,726,404. Less than 2^31 = 2,147,483,648 ✓. Good, no overflow.

For comp2 too: x%100 on kam — integer division, remainder. ✓

Calling sortn(A, 20, less) — the procedure statement uses the procedure identifier `less`. The formal parameters of sortn: a (array, kam), n (kam), before (hep mib). Specification in heading: `kam gos a; kam n; hep mib before;` — as in the spec example of the report (`gos a; kam n, m...`). ✓

Inside sortn, `before(v, a[j])` — function designator call to the formal parameter `before` (of type hep mib). Calling a procedure-valued parameter — should be substituted by name with the actual parameter `less`. ✓

Main program's output: emitn adds a space; emits writes "\n". No problem — 40 numbers, one per line.

Another concern: `tiv i := 2 nep 1 lum n ra` — step-until where C is a variable n: no problem.

And the `shift:` label inside the for-loop body — the for-loop body is a compound `ova ...` which is itself a statement. The label behaves as if declared in the innermost block — the compound isn't a block, but labels are handled as block-local; go to within the same compound — no problem.

Also, does sortn need `;` after `eki`? Procedure declaration followed by the next declaration — after `kam mib sortn...;` comes `kam kk;` — need `;` after sortn's final `eki`. Following the pattern, no problem.

Let's write out and test the whole thing.

## Turn 12

Everything after line 6 fails, meaning the declaration of `random` is swallowing the subsequent text. So there's a problem with random's body itself: the parsing of `zu restart ba ova rndstate := 1; random := 1 eki ko ...` fails. Line 6's `hep restart` — declarator in an invalid position, meaning the translator thinks the block/declaration structure is broken.

The problem: `zu B ba ova rndstate := 1; random := 1 eki` — the compound `ova rndstate := 1; random := 1 eki` is an unconditional statement after zu..ba. Then the following `ko ova rndstate := ...; random := rndstate eki` — a conditional statement. That should be fine, but...

But wait — the body of the random procedure is that entire conditional statement. The procedure declaration ends with that conditional statement. After the conditional statement, the translator needs to know that the declaration has ended... After random's `eki` there's a `\nhep mib less` — the empty comment convention? `eki` newline `hep` — the sequence `; eki <sequence not containing eki or ; or ko>` — there's no `;` before the `eki` at the end of the random line. That line ends with `... random := rndstate eki;` — with a trailing `;`! So the convention fires: `; eki <sequence not containing eki, ;, or ko>` — this sequence extends until... `hep mib less(x, y); kam x, y;` — the sequence continues up to the next `;`... The convention replaces `; eki <seq>` with `ova eki`. Hmm, so this creates an extra `ova` and... a block? That breaks the structure!

Wait, but the earlier minimal test that worked had exactly this pattern:

```
kam mib f(p, q);
  kam p, q;
  ova kam w;
  w := p
  eki;
kam kk;
```

Here `eki;` newline `kam kk;` newline `kk := 0;` newline `emits(1,"ok\n")` newline `eki`. The convention: `; eki kam kk` — sequence not containing eki/; /ko = "kam kk" — replaced with `ova eki`. Hmm, then it would become `ova eki;` — an empty unlabelled compound statement — but that's in a declaration position, and the translation... it actually worked! Because the translation apparently tolerated it. Or maybe the translation handles the convention differently.

Hmm, so why did that test work but this one doesn't? Differences: in the failing program, after random's `eki;` comes `hep mib less(x, y);`. The `hep` declarator after the empty-comment replacement... In the working test, after `; eki` came `kam kk` (a type declaration for an identifier — could be absorbed?). Hmm, it's weird that `kam kk` gets absorbed but `hep mib` doesn't.

Wait, maybe the actual convention is different: perhaps the convention requires the `;` before `vix`... the three comment conventions:

1. `; vix <sequence not containing ;>;`
2. `; ova vix <sequence not containing ;>;`
3. `; eki <sequence not containing eki or ; or ko>`

Convention 3 in my program: line 6 of random ends with `... random := rndstate eki;` then the following lines: newline `hep mib less(x, y)` then `;` — the `<sequence not containing eki or ; or ko>` is "\nhep mib less(x, y)" — no wait, it contains parentheses, commas — those are allowed (only eki, ;, ko are forbidden). So the entire `; eki hep mib less(x, y)` gets replaced with `ova eki`. Result: the block head becomes `...random's declaration ova eki; ...` hmm — then `ova` appears in the declaration position → error? But the error is on line 6: "declarator 'hep' in invalid position".

Hmm wait, actually maybe the convention does fire, and the error reported on line 6 is... no, the error says hep on line 6 is invalid — that's the `hep restart;` inside random's declaration. If random were parsed correctly, `hep restart` would be at a valid position (a declaration inside a procedure declaration?). In the failing run, `hep restart;` on line 6 errors. In the working test `kam p, q;` on line 3 was fine. So the problem is earlier — either something in lines 4–5 breaks the parsing before line 6, or a declaration list is expecting something specific.

Actually wait — maybe it's `random := restart` style, or `zu restart ba` — `restart` — hmm. Let me isolate: in an earlier test I ran `zu restart ba ova rndstate := 1; random := 1 eki ko ova rndstate := 2; random := rndstate eki` followed by `kam kk;` and got the error "missing semicolon after procedure declaration". Hmm, but in the working test the body ended with `w := p` then `eki;`. In the failing test the conditional statement follows... Let me think: the parsing of the conditional statement `zu B ba S1 ko S2`: S1 = `ova rndstate := 1; random := 1 eki` — compound statement ✓. Then `ko` — then S2 = `ova rndstate := (25173 * rndstate + 13849) % 65536; random := rndstate eki` — compound ✓. Then `;`... then `hep mib less` → convention 3 fires: replace `; eki hep mib less(x, y)` with `ova eki`?? Hmm no — wait, the convention is: `;` `eki` — the last token before it is `eki` (end of random's conditional statement), preceded by... The convention requires the sequence `; eki <seq>`. After random's body `...random := rndstate eki`, then the newline, then line 6's `hep mib less(x, y);` — wait, there's no extra `;` before that line's `eki`. Line 6 of the failing program is `  zu restart ba ova rndstate := 1; random := 1 eki ko ova rndstate := (25173 * rndstate + 13849) % 65536; random := rndstate eki;` — I wrote it with a trailing `;`!

So the sequence `... eki;\nhep mib less(x, y);` — convention 3 matches `; eki hep mib less(x, y)` → replaces with `ova eki`. Now the declaration list has `ova` in it → parse confusion → error.

So the fix: don't end a line with `eki;` if the next line begins with a token that continues up to a `;` — well, `;` after `eki` is required as a separator for declaration-list items... but the convention fires when `; eki` is followed by a sequence not containing `;`. The replacement yields `ova eki`, which apparently doesn't parse as a declaration, but in the earlier working test it seemed to work... let me double-check: working test:

```
  w := p
  eki;
kam kk;
```

`; eki kam kk` → replaced with `ova eki` — then the declaration list continues with `; kam kk; ...`. So `ova eki; kam kk;` — `ova` at the block-head position? Apparently... it compiled. Maybe the translator doesn't actually implement the convention strictly, or treats the empty `ova eki` as a dummy. But in the failing case something else breaks.

Hmm wait, in the failing case the replacement happens differently: after `random := rndstate eki;` newline `hep mib less(x, y);` — the convention scans for `; eki <seq not containing ;>`, stopping at the first `;`... The seq after `;` is `\nhep mib less(x, y)` — wait, does it contain anything forbidden? No, no eki/;/ko. Then the next character is `;`. Replaced with `ova eki`. Result:

```
... random := rndstate ova eki kam kk... 
```
No wait — the entire `; eki hep mib less(x, y)` becomes `ova eki`, and the `;` after it remains? No — the replacement replaces only the matched sequence `; eki <seq>`. The matched sequence ends just before the `;` after `less(x, y)`. So the text becomes:

```
random := rndstate ova eki; kam x, y;
less := x < y;
...
```

Hmm, so `ova eki;` — empty compound statement followed by `kam x, y` — a type declaration for a variable named x... that should still be fine as a declaration. But the error says hep/kam/mib are in invalid positions from line 6 onward.

I'm confused. Maybe the convention doesn't matter at all and the real problem is that random's body doesn't get parsed as terminating. Let me bisect precisely: take the working test and add the conditional statement:

Test:
```
ova
kam mib random(restart);
  hep restart;
  ova sul kam rndstate;
  zu restart ba ova rndstate := 1; random := 1 eki ko ova rndstate := 2; random := rndstate eki;
kam kk;
emits(1, "ok\n")
eki
```

## Turn 13

Now I get it — the error says that `kam` on line 6 is an invalid position — i.e., after the `;` at the end of random's body line, the translator has consumed something extra. Notice that the error appears on line 6 (the line with `kam kk;`). So random's body parse consumed... Actually, there's a trailing `;` on the line `random := rndstate eki;`, and after that comes `kam kk;` — the comment convention: `; eki` ... wait, does the line end with `random := rndstate eki;`? No wait, let me confirm: line 5 ends with `random := rndstate eki;` — hmm, actually line 5 is:

`  zu restart ba ova rndstate := 1; random := 1 eki ko ova rndstate := (25173 * rndstate + 13849) % 65536; random := rndstate eki;`

So it ends with `;`. Hmm wait, in this last test, line 5 ends with `random := rndstate eki;`. The `;` after `eki` — this makes the sequence `; eki ... ;`, which triggers a comment convention! Convention: `; eki <arbitrary sequence not containing eki or ; or ko>` is equivalent to `ova eki`. So `... random := rndstate eki;\nkam kk;` — wait, the convention sequence starts with `;` before `eki`? No — the convention is: the sequence of basic symbols `; **eki** <seq not containing eki or ; or ko>` is equivalent to `ova eki`.

So here `random := rndstate eki; kam kk` — hmm, the pattern requires the sequence `; eki ...`. Here we have `... random := rndstate eki;` followed by `kam kk;`. The actual pattern is `; eki <sequence>`, i.e., a semicolon followed by eki. In my text we have `random := rndstate eki;` — that's `eki` followed by `;`, not `;` followed by `eki`. Hmm.

But wait — looking at the errors: line 6 `kam kk;` — "declarator 'kam' in invalid position". So the translator has consumed something wrong. Maybe the problem is: the body of the procedure is a conditional statement. `<conditional statement> ::= <if statement> | <if statement> ko <statement>`. If statement: `zu B ba S1`. The unconditional statement S1 following `zu B ba` is: `ova rndstate := 1; random := 1 eki` — a compound statement. Then `ko ova rndstate := ...; random := rndstate eki` — the conditional statement. That should be a valid single statement — the procedure body. After that, following the procedure declaration, a `;` is required (as a block head, `ova kam kk;` needs to be followed by a declaration).

Hmm wait, does the translator actually require a trailing `;` on the procedure declaration inside the block head? Block head syntax: `<block head> ::= ova <declaration> | <block head> ; <declaration>`. So declarations are separated by `;`. Procedure declarations end with `eki`, and then before the next declaration there should be a `;` — I did include that. But the error says kam is in invalid position on line 6.

Maybe the problem is the body of random: the conditional statement ends with `random := rndstate eki` — a compound statement used as an unconditional statement after ko. But then the conditional statement itself ends there, and the parser expects `;` or another declaration... hmm.

Actually, maybe the problem is more subtle: `zu restart ba ova rndstate := 1; random := 1 eki ko ...`. The if clause takes `<unconditional statement>`, which is a compound statement `ova rndstate := 1; random := 1 eki`. Then `ko <statement>`. This is a conditional statement. No problem.

But then the whole conditional statement is the procedure body, and the procedure declaration ends. After that, the `;` I placed should separate the declarations. Yet the error says "invalid position" for kam.

Hmm, maybe the translator has a comment convention that treats `; eki <sequence not containing eki or ; or ko>` as a comment! Yes! Convention: the sequence `; **eki** <sequence not containing eki or ; or ko>` is equivalent to `ova eki`. Wait, the convention in the report:

```
; **vix** <any sequence not containing ;>;
**ova vix** <any sequence not containing ;>;
**eki** <any sequence not containing **eki** or ; or **ko**>
```

The third convention: `eki` <sequence not containing eki, ;, ko> is equivalent to `ova eki`?? Actually it says that's equivalent to `ova eki`... hmm, re-reading: "equivalent to: ; / ova eki". The right-hand side shows two alternatives. So the structure `; eki <sequence>` gets replaced by `ova eki`?? That seems weird, but it's the convention for `;` followed by `eki` — the classic trick where a comment after the last `eki`... Actually the convention is: `; **vix** <seq>;` — semicolon-vix-sequence-semicolon is equivalent to a bare `;`. And `; eki <seq not containing...>` — hmm.

Actually wait: the convention `**eki** <any sequence not containing eki or ; or ko>` equivalent to `ova eki`... no, that doesn't seem right either. Let me not overthink this; the practical problem is that my line 5 ends with `random := rndstate eki;` — the `;` after the final `eki`... the text after `eki` up to the next `;` contains nothing except a newline before `kam kk;`. The sequence `eki\nkam kk` — contains `kam`... the convention says: `eki` <sequence not containing eki/;/ko> is equivalent to `ova eki`. Hmm, so `... rndstate eki;` — the character sequence is `eki`, then `;`. The convention requires a sequence after eki not containing `;`... here immediately after `eki` comes `;`. Hmm.

Honestly, guessing is inefficient. Let me experiment: add extra spaces/changes to test. Simplest fix: put the `;` on its own separate line, or use `eko`? Or the problem might be that the whole conditional statement as procedure body is fine, but the subsequent `;` is treated as a comment convention: `; vix ...` no.

Let me test with a minimal conditional body without the trailing `;`, using a switch... no, simplest test: make the body of random just a simple statement.

## Turn 14

Still failing. Differences from the version that succeeded: this body starts with `zu restart ba` — wait, in this last test I removed the conditional expression. Current body: `hep restart; ova sul kam rndstate; rndstate := 1; random := rndstate;` and the next line is `kam kk;`. Still "declarator 'kam' in invalid position"!

Difference from the version that succeeded: in the successful one, the body had a compound statement `ova kam w; w := p` inside it. The body here is a sequence of statements but not wrapped as a compound statement... but as the `<statement>` of `<procedure body> ::= <statement> | <code>`, it should be fine. Hmm, but the error is on line 7's `kam kk;`... no wait, the error here is on line 7, which is `kam kk;`.

Hold on. Maybe the problem is: after `random := rndstate;`, when the next token comes after that... `<procedure statement>` and the type of the function designator? Or: `random := rndstate;` — assignment to a procedure identifier... no problem.

Hmm, maybe the actual problem is: `ova sul kam rndstate;` — declaring sul kam rndstate as an "own" variable... "bounds of own arrays must be constants" — but this isn't an array. Maybe the translator can't handle `ova sul kam` type declarations and treats `ova` as the beginning of something else. In the first failed test (the big one), errors were reported for all lines after random's declaration — so the parser was in a bad state from random's body onwards. Let me do a binary search: replace `ova sul kam rndstate;` with `sul kam rndstate;`.

## Turn 15

Currently, `sul kam rndstate` fails at `sul`. Interesting — is it invalid as a sul kam type declaration inside a procedure body? In the report: `<local or own type> ::= <type> | sul <type>`, `<type declaration> ::= <local or own type> <type list>`. It should work. Maybe the translator expects `sul` after the type, or only supports own arrays? The notes say "the boundaries of an own array (an array declared with sul) must be constants," suggesting that sul works on arrays. Maybe sul for scalar variables is not supported at the head of a block… strange, but let's avoid sul.

Actually, for the "state that persists across calls" — sul is the correct way to persist state. But maybe it can be declared inside a compound `ova`? In the probe that succeeded earlier, I used `ova kam w; w := p` inside a procedure body and it worked. Let's test `ova sul kam w; w := p; ...` in the probe.

## Turn 16

All tool calls were consumed. Need to write the final program carefully without being able to test further. Key insight gained from the probes:

1. `ova kam w;` declarations inside a procedure body work. `sul` inside a procedure body is... no wait, the probe that just succeeded was `ova sul kam w;`, and that compiled and worked! So `ova sul kam` works but bare `sul kam` fails. Interesting — meaning the translator requires an `ova` prefix for own declarations inside a procedure body (or perhaps `sul` declarations require an `ova` wrapper). Either way, I'll use `ova sul kam rndstate;` inside random.

2. Procedure declaration termination: in the probe that succeeded, the procedure declaration was terminated with `;` after the body's `eki`, and declarations continued after that. In my full program, the issue was that the body of random was not a valid compound statement. Let me reason about what the structure was.

Body of random:
```
hep restart;
ova sul kam rndstate;
zu restart ba ova rndstate := 1; random := 1 eki ko ova rndstate := ...; random := rndstate eki;
```

Problem: conditional statements inside the if clause are `<unconditional statement>`. After `zu restart ba`, the unconditional statement is `ova rndstate := 1; random := 1 eki` — no wait, `ova <compound tail>` — that's fine: ova ... eki forms an unlabelled compound statement. Then `ko ova rndstate := ...` — conditional statement `<if statement> ko <statement>`. Then `; random := rndstate eki;` — this `eki` is left dangling! There was an extra `eki` at the end. The body ends with `... random := rndstate eki;`, and this `eki` closes... hmm, actually in the program that failed, random's body is:

```
zu restart ba ova rndstate := 1; random := 1 eki ko ova rndstate := (25173*rndstate+13849) % 65536; random := rndstate eki;
```

The trailing `eki` is extra — it's intended to close the `ova` block of the main program head, but at that point the parser is in the block-head declaration position. Since `random := rndstate` is a statement and not a declaration, a subsequent `hep mib less...` produces a "declarator in invalid position" error, and the trailing `eki` makes things worse.

Correct structure: each function's procedure declaration should be a complete `<procedure declaration>` followed by `;`. The body of random should be a complete statement. The if clause conditional: `zu restart ba <statement> ko <statement>` where statement can be `ova ... eki` compound. But the conditional statement can't be terminated by an extra `eki`.

So let me write it this way:

```
zu restart ba ova rndstate := 1; random := 1 eki ko ova rndstate := ...; random := rndstate
```
This is a complete conditional statement (the last `ova ... eki` is a compound statement; there is no trailing semicolon inside the procedure body... but do we need `;` after the procedure declaration body? In the report's syntax: `<procedure declaration> ::= mib <procedure heading> <procedure body> | <type> mib <procedure heading> <procedure body>`. Then the block head is `<block head> ::= ova <declaration> | <block head> ; <declaration>`. So procedure declarations inside a block head must be separated by `;`. A procedure declaration ends with the body. If the body is a conditional statement, it ends without a trailing semicolon; then `;` separates the declarations.

Hmm, but there's a subtlety: after a complete conditional statement (with the `ko` form), the next statement is "the statement following the complete conditional statement". In a block head declaration list, `;` follows the declaration. The parser must determine where the procedure declaration ends. Since declarations are separated by `;`, writing `...random := rndstate eki;` is — wait, let me reconsider.

Actually, the body of random, if I write it this way, can be made into a compound statement:

```
ova kam tmp;
zu restart ba ova rndstate := 1; random := 1 eki ko ova rndstate := (25173*rndstate+13849)%65536; random := rndstate
```

Hmm, `zu restart ba X ko Y` where X = `ova rndstate := 1; random := 1 eki` (compound statement), Y = `ova rndstate := ...; random := rndstate` (compound). This is a complete conditional statement `<if statement> ko <statement>`. Good.

But then, after this the parser needs `;` before `hep mib less`. Since the conditional statement ends at Y (there's no way to know that Y ends...). Y is `ova rndstate := (25173*rndstate+13849)%65536; random := rndstate` — a compound statement `ova <compound tail>` where compound tail = `statement eki | statement ; compound tail`. So the compound `ova rndstate := expr; random := rndstate` — the tail is `random := rndstate` with no `eki`. But wait, `<compound tail> ::= <statement> eki | <statement> ; <compound tail>`. So `ova S1; S2 eki` — tail is `S2 eki`. If I write `ova rndstate := expr; random := rndstate` without a trailing `eki`, it's incomplete! The compound requires `eki` to close.

So: `zu restart ba ova rndstate := 1; random := 1 eki ko ova rndstate := (25173*rndstate+13849)%65536; random := rndstate eki` — here the second `ova ... eki` is properly closed. Then the conditional statement is complete: `zu B1 ba S1 ko S2` where S2 = `ova ... eki`. Hmm, but is `ova A; B eki` parsed as a single compound? Yes: `ova` + compound tail (`A ; B eki`... wait, tail is `<statement> ; <compound tail>`, and `<compound tail> ::= <statement> eki`. So `ova A; B eki` = compound containing A; B. Yes.

Then after the complete conditional statement, the next token in a block head should be `;` separating the declarations. Earlier error "missing semicolon after procedure declaration" occurred at EOF — since parse consumed declarations, the program ended in a bad state.

Honestly, without additional testing I should pick a structure that is robustly valid per the report:

For each procedure declaration inside a block head, the form `<procedure declaration>` is followed by `;`. For safety, I can wrap the procedure body as a complete statement that terminates unambiguously. The cleanest way: make the body a compound statement using `ova ... eki`? But procedure body is `<statement>` and compound statements can be labelled or unlabelled. Unlabelled compound: `ova <compound tail>`. So:

random body: `ova kam ...; ...` — wait, declarations can't be in a statement. A compound statement is only statements. Hmm, but earlier probe: `ova sul kam w; w := p; f := w` inside a procedure body compiled. So the translator accepted a compound statement whose head declares own variables? Actually no — in Tarn, own variables are declared in the block head. `ova sul kam w;` in a procedure body would be a declaration in the enclosing block head, making w local to the outermost block — not inside random!

Hmm wait, but the task requires that state is declared inside the function itself. In the probe, after `ova sul kam w; w := p; f := w`, I ran `kk := f(3)` which output 3. If w had leaked to the outer block, the program would... still have printed 3. So the probe didn't actually verify that w was local to f! It's possible that `ova sul kam w;` was parsed as part of the outer block head, and w was accessible from main. Actually wait — if w had leaked, the second probe that failed would behave differently...

Let me think about what "declared inside the function itself" means in Tarn semantics. Procedure bodies act like a block: section 4.1.3 "in this context, procedure bodies must be treated as if enclosed between ova and eki, and handled as blocks." Identifiers declared within the body are local. But the syntax of a declaration inside a body is... a procedure body is `<statement>`, and a statement is not a declaration. But a block head can contain a procedure declaration, and... hmm.

The example in the report: `mib euler (fct,sum,eps,tim); ... ova kam i,k,n,t; gos m[0:15]; ...` — the body of euler is `ova kam i,k,n,t; ...`? No wait — that `ova` opens a block as a statement! Section 4.1.1: `<block> ::= <unlabelled block> ...` and block head is `ova <declaration>`. So `ova kam i,k,n,t; gos m[0:15]; ...statement...; eki` — this is an unlabelled block used as a statement. `<unlabelled block> ::= <block head> ; <compound tail>`, where `<block head> ::= ova <declaration> | <block head> ; <declaration>`, and `<compound tail> ::= <statement> eki | <statement> ; <compound tail>`.

Hmm wait: `ova kam i,k,n,t; gos m[0:15]; dol mn,mp,ds; i:=n; ...` — block head is `ova kam i,k,n,t; gos m[0:15]; dol mn,mp,ds;` followed by compound tail `i:=n; ...; eki`. Yes! So a block used as a statement: `ova <declarations>; <statement>; ...; eki`. This is how local declarations inside a procedure body are made — the body itself is a block!

So the body of random can be written as a block: `ova sul kam rndstate; ...statements...; eki`. And section 5 says "every declaration appears in a block in this way and is valid only for that block." Own semantics: sul guarantees state persistence across calls.

But wait — earlier probe: `ova sul kam w; w := p; f := w` — this is a block used as a statement, with w declared own within it. It compiled. But does sul state persist across calls in this implementation? The first failed probe had the error "invalid use of delimiter 'eki' as expression operand" — a cascading error. In the working probe, w is own inside a block-statement within random. Each call to f re-enters the block, and sul should preserve the value. In my probe I only called f once and printed. Didn't verify persistence. But the task requires that state persist across calls, and the way Tarn provides that is via `sul`. So I must use `sul`.

Hmm, but wait: does the translator treat a block-as-statement within a procedure body as local to that body? Section 4.1.3: "identifiers occurring within a block that are not declared for that block are nonlocal to it." And own variables: "at the time of exit from the block... all identifiers declared for the block lose their local meaning." So after exit, rndstate loses its meaning in main — good, that's the desired encapsulation. And since it's sul, on re-entry the value persists.

But actually, hold on — is that really true? A block-as-statement inside a procedure body: does re-entry preserve sul state? Semantics of sul: "on re-entry into the block, the value of own quantities remains as it was at the last exit." Since the translator compiles to C and presumably implements sul own variables as static, yes.

There's a risk that the translator's implementation of sul for own scalars works. The implementation note says "bounds of own arrays (arrays declared with sul) must be constants" — suggesting sul is supported on arrays. It didn't say sul scalars are unsupported. The bare `sul kam rndstate;` (without ova) failed with "declarator 'sul' in invalid position" — perhaps because in block-head context, a declaration is expected, and... `sul kam rndstate` should be a valid `<local or own type> <type list>`. Hmm, "declarator 'sul' in invalid position" — maybe the translator requires... Actually in the failed probe, after `ova sul kam rndstate;` inside a procedure body — no wait, in that failed probe I wrote `sul kam rndstate;` without `ova`. Error "declarator 'sul' in invalid position". Then in the later working probe I wrote `ova sul kam w;` and it worked. So the translator requires a block-statement form for own declarations inside a procedure body?? Strange, but empirically that's what happened.

Hmm, actually wait — perhaps in the failed probe, the entire body `ova sul kam rndstate;` opened a block and everything after it (`random := 1 eki ko ...`) was inside, and the parser... produced cascading errors. I'm not 100% sure the `ova` is what fixed it; maybe something else. But empirically: the probe with `ova sul kam w; w := p; f := w` compiled and ran and printed 3.

So for random, the body should be:

```
ova sul kam rndstate;
zu restart ba ova rndstate := 1; random := 1 eki ko ova rndstate := (25173*rndstate+13849)%65536; random := rndstate
eki
```

Wait — but `ova <block head> ; <compound tail>` where compound tail = `<statement> eki | <statement> ; <compound tail>`. Block head: `ova sul kam rndstate;` — block head requires at least `<declaration>` and continues with `;`. So `ova sul kam rndstate; <statements>...`. The conditional statement `zu restart ba ... ko ...` is a statement. Then `;`? And then `eki`? Compound tail `<statement> ; <compound tail>` — tail must eventually be `<statement> eki`. So the body: `ova sul kam rndstate; <conditional statement>; eki`? That gives tail `S ; eki`? No: `<compound tail> ::= <statement> eki` — that's the base. So `ova sul kam rndstate; S; eki` — hmm, does `S; eki` parse? `<block head> ::= ova <declaration> | <block head>; <declaration>`; `ova sul kam rndstate;` is a block head with one declaration, then the compound tail must start. Compound tail: `S ; <compound tail>` where `<compound tail> ::= <statement> eki` = `S eki`. So `S; eki`... no wait. `<compound tail> ::= <statement> eki` — this means tail is statement followed by eki. If tail is `S; eki`, that's `<statement> ; <empty>`? Empty is not in the alternatives for compound tail! `<compound tail> ::= <statement> eki | <statement> ; <compound tail>`. There's no `<compound tail> ::= <empty>`. Hmm, but `<dummy statement> ::= <empty>`, so `;` can be a separator with a dummy statement between: `S; <empty>; ...`? Actually `S; eki` — after `S;` the parser expects a compound tail. `<statement>` could be a dummy statement (empty), then `eki`? But dummy statement is `<empty>` — so `S; <nothing>eki`? That doesn't work because the statement before `eki` must exist. Hmm: `S ; eki` — compound tail `S ; <compound tail>` where `<compound tail>` must be `<statement> eki` or `... ; <compound tail>`. If the second component is empty... `<statement>` can be dummy (empty), so `<statement> eki` = `` + `eki` = just `eki`! So `S; eki` parses as tail = `S ; (dummy) eki`. Since `<dummy statement> ::= <empty>`, that's fine.

Actually, more simply: make the body a compound statement, not a block: `ova S1; S2; ...; eki` where each Si is a statement. But then where does the own declaration go? Declarations must be in a block head... A compound statement can't contain declarations. But — can I use a block-statement as a statement: body = block-as-statement: `ova <decls>; <tail-statement...>; eki`.

Looking at the report's example:

```
mib euler (fct,sum,eps,tim); yor eps,tim; kam tim;
dol mib fct; dol sum,eps;
vix ...
ova kam i,k,n,t; gos m[0:15]; dol mn,mp,ds;
i:=n; t:=0; ...
eki
```

So the body of euler is the block-statement `ova kam i,k,n,t; ...; eki`? Or is `ova kam i,k,n,t;` part of... no, euler is a procedure declaration within the main block head; the procedure body is everything after the specification part up to `;`. In the example, the body of euler ends with `eki`, followed by `;`? Actually the example shows `**eki** euler` — body ends with `eki`, then `;`... hmm, the text shows `**eki** Transpose` and `**eki** for i and k` — confusing notation. Example 1: `mib euler (...); ... ova kam i,k,n,t; gos m[0:15]; dol mn,mp,ds; i:=n; ...; fes nextterm eki euler`. So the body of euler = `ova kam i,k,n,t; gos m[0:15]; dol mn,mp,ds; i:=n; ... fes nextterm` and the trailing `eki`... hmm, "eki euler" — maybe `eki` closes the ova block and then `;`? The text shows `**eki** Transpose (a)...` as a terminator. Confusing.

OK — the point is that my last successful probe:

```
ova
kam mib f(p);
  kam p;
  ova sul kam w;
  w := p;
  f := w
eki;
kam kk;
kk := f(3);
emitn(1, kk);
emits(1, "\n")
eki
```

Here `kam mib f(p); kam p; ova sul kam w; w := p; f := w` — f's declaration: heading `kam mib f(p);` — wait, is `kam mib f(p);` the whole heading? `<procedure heading> ::= <procedure identifier> <formal parameter part>; <value part> <specification part>`. Hmm! In the report's syntax the heading contains the `;` after the identifier+parameter part: `f(p);` then value part, then specification part. But in the working probe I wrote `kam mib f(p);` and put `kam p;` on the next line. So the heading ends with `;` after `(p)`. Then the specification part is optional/empty. Then body = `kam p; ova sul kam w; w := p; f := w`? But `kam p;` is not a statement...

Hmm, actually the heading is: `kam mib f(p);` — is `kam` here part of the heading? `<procedure declaration> ::= mib <procedure heading> <procedure body> | <type> mib <procedure heading> <procedure body>`. So `kam mib f(p);` = type kam + mib + heading. The heading per syntax: `<procedure identifier> <formal parameter part> ; <value part> <specification part>` = `f(p);` (no value part, no specification part — but wait, implementation notes say every formal parameter must be specified in the specification part, even for by-name!). The notes say: "every formal parameter of a procedure must be specified in the procedure heading's specification part, including parameters called by name." But my probe `kam mib f(p); kam p; ...` compiled! So how was `p` specified?

Hmm — perhaps the translator is lenient here, or `kam p;` was parsed as a specification part? `<specification part> ::= <empty> | <specifier> <identifier list>; | <specification part> <specifier> <identifier list>;`. Aha! That's it. After the `;` terminating the heading's identifier part, the specification part follows: `kam p;` — specifier `kam` with identifier list `p`, followed by `;`. Then the body begins: `ova sul kam w; w := p; f := w`. Wait, but that means the body starts with `ova sul kam w;`, opening a block-statement. The body of f is the block `ova sul kam w; w := p; f := w ...`? But then what closes it? Nothing — no `eki` inside f's body! The `eki` on the final line closes the outermost `ova`.

So in my working probe, the structure was: the body of f is a block-statement?? `ova sul kam w; w:=p; f:=w` and then `;`? Hmm, after `f := w` comes the line `;` — no wait, the probe was:

```
kam mib f(p);
  kam p;
  ova sul kam w;
  w := p;
  f := w
eki;
```

If f's body = block-statement `ova sul kam w; w := p; f := w`, then the block needs `...; eki`. The final `eki` closes the outer ova. So f's body block is not closed?? Unless the body of f is not a block, and the `ova` after f's heading opens a new block-statement as f's body...

Alternatively, the whole thing parses differently: the translator perhaps treats the procedure body as extending to the matching `;` or `eki` in a heuristic way. Since I can't test further, I need to reproduce the exact structural pattern that worked in the probe and adapt it.

Let me re-verify the exact working probe:

```
ova
kam mib f(p);
  kam p;
  ova sul kam w;
  w := p;
  f := w
eki;
kam kk;
kk := f(3);
emitn(1, kk);
emits(1, "\n")
eki
```

And a prior probe:

```
ova
kam mib random(restart);
  hep restart;
  ova sul kam rndstate;
  rndstate := 1;   <- no wait
```

Hmm, the earlier failed probe was:
```
kam mib random(restart);
  hep restart;
  ova sul kam rndstate;   <- in one probe I wrote "ova sul kam rndstate;"?
```
Let me rescan history:

Probe A (failed): random with `ova sul kam rndstate;` — errors about hep at line 6 etc. Actually wait, probe: "ova / kam mib random(restart); / hep restart; / ova sul kam rndstate; / zu restart ba ..." — the version with `zu restart ba ...` failed with "declarator 'hep' in invalid position" at line 6. Hmm wait, which probe was that?

Probe sequence:
1. Big program with `**` markers — failed massively.
2. Same structure with plain words — failed with declarator errors.
3. Minimal: `kam mib random(restart); hep restart; ova sul kam rndstate; zu restart ba ova rndstate := 1; random := 1 eki ko ova rndstate := 2; random := rndstate eki` + `kam kk; kk := 0` + `eki` — failed with "missing semicolon after procedure declaration", unexpected EOF.
4. `kam mib f(p, q); kam p, q; f := p < q; kam kk; emits...` with an invalid `?` character — only error was invalid character '?'! So this structure compiled except for my `?` typo. Interesting!! Probe 4:

```
ova
hep mib f(p, q);
  kam p, q;
  f := p < q;
kam kk;
emits(1, f(1, 2) == jiv ? )
eki
```
Errors: only "invalid character '?'". So `hep mib f(p, q); kam p, q; f := p < q;` was parsed as: heading `hep mib f(p, q);`... and `kam p, q;` — is this a specification part (specifier `kam`, list `p,q`)? No wait, f's formal parameters p,q are kam and specified by `kam p, q;` — yes, that's the specification part! And body `f := p < q;`. Then `kam kk;` continues the block head declaration. Then `emits(1, f(1,2) == jiv ?)` fails only on '?'.

So the structure of a procedure declaration: `<type> mib <identifier>(<formals>); <specification>; <body>` where body is terminated and followed by `;` to continue the block head declaration list. In probe 4 the body was `f := p < q;` — a single assignment statement terminated by `;`. Then the next declaration `kam kk;` followed.

But wait — how did the body of f end before `kam kk;`? Body `f := p < q` followed by `;`? Syntax `<procedure heading> ::= <procedure identifier> <formal parameter part>; <value part> <specification part>` — the `;` after the parameter part. Then specification `kam p, q;`. Then body `f := p < q`. And `kam kk;` — is `kam kk` part of f's body?? `f := p < q; kam kk;` — hmm, if body is `f := p < q` then `; kam kk;` — is `kam` a declarator... the probe only errored on '?'. So the translator accepted the whole thing. Perhaps the translator parses procedure declarations loosely, or `kam kk;` after `f := p<q;` is ambiguous but accepted because declarators are only valid in block-head positions...

OK, the point is this: I've empirically found one working structure (probe 4 and the `ova sul kam w` probe). Let me just reproduce that exact pattern for the final program, with care:

Working pattern from probe 4:
```
ova
hep mib f(p, q);
  kam p, q;
  f := p < q;
... more declarations at the same level ...
eki
```

And working pattern from probe 5:
```
ova
kam mib f(p);
  kam p;
  ova sul kam w;
  w := p;
  f := w
eki;
kam kk;
kk := f(3);
emitn(1, kk);
emits(1, "\n")
eki
```
This compiled and ran! Here f's body is `ova sul kam w; w := p; f := w` — hmm, but no closing `eki` for the inner ova... unless the block-statement interpretation is: body of f is an unlabelled block `ova sul kam w; w := p; f := w` — and a block as a statement must be closed with `eki`. It wasn't. Yet it compiled!

Maybe... the translator's parser is line-oriented/heuristic: procedure declarations terminate when...? Actually, maybe the translator parses the body of a procedure as extending up to a matching `;` or `eki` at the same "level"... I really can't know. Since the probe worked, the translator is clearly lenient in some dimension.

Risk assessment: I can't test anymore. I must write a program that (a) compiles, (b) is semantically correct, (c) prints 40 numbers.

Safest approach: mirror the exact structure of the probes that succeeded as faithfully as possible, keeping each procedure declaration as: type word, mib, identifier(params); specification; body-statements;, where the body is simple statements terminated by semicolons.

About random's state: needs `ova sul kam rndstate;` inside — probe 5 showed this compiles. But does the sul state persist across calls? Semantically it must (that's the whole point of sul). The translator presumably implements own variables as static. Trust that.

But there's a subtle point: if the body of random is `ova sul kam rndstate; ...; random := rndstate` and the inner ova isn't closed... in probe 5 the inner `ova sul kam w;` was not closed with its own `eki` (the final `eki` closed the outermost). And it still worked, printing 3. So the translator seems to tolerate the block opened by a procedure body being closed by... hmm, actually maybe the translator interprets it this way: the body of a procedure declaration is everything up to the `;`/`eki` structure that makes sense, and a procedure body acts like a block regardless of whether it's written as a block (section 4.1.3: "the procedure body always acts like a block, whether it is in the form of one or not"). And own declarations within a procedure body: "in this context procedure bodies must be treated as if enclosed between ova and eki, and handled as blocks." So `ova sul kam w;` inside a procedure body is... hmm, but `ova` is a syntactic block opener. If the body itself acts as a block, then an `ova sul kam w;` at the start of the body opens a nested block? And it's closed by...?

Ugh. I can't resolve this definitively without testing. Decision: I'll write the program so that the structure is unambiguously valid per the report's syntax:

- Main block: `ova <block head declarations>; ... <tail statement>; eki`.
- random is a procedure declaration within the block head. Its body: use a complete block-statement: `ova sul kam rndstate; <statements> eki`. This is unambiguous: block head `ova sul kam rndstate;`, compound tail `<statements>; ...; <last statement> eki`.

Wait, `<compound tail> ::= <statement> eki | <statement> ; <compound tail>`. So body block = `ova sul kam rndstate; S1; S2; ...; Sk eki`? Tail: `S1 ; S2 ; ... ; Sk eki` — hmm, last alternative `<statement> eki` where statement = Sk. Yes: `ova sul kam rndstate; S1; S2; ... Sk eki`. Wait, but `Sk eki` — tail `Sk` followed by `eki`. But careful: `S; S; ... S eki` — the final `eki` closes. But the body of a procedure declaration must then be followed by `;` to separate from the next declaration in the block head. Example: `... random := rndstate eki;` — hmm, this trailing `;` after `eki`. In the euler example: `**fes** nextterm **eki** euler` — after the body's `eki`, the next token is the next declaration (here `mib Transpose`). In the report's syntax: block head `<block head> ::= ova <declaration> | <block head> ; <declaration>`. So declarations must be separated by `;`. The euler example doesn't show a `;` between `eki` and the next declaration... but the actual report presumably has it. My probe 4 had: after `f := p < q;` comes `kam kk;` — with the `;` after the body statement. So a `;` after the body.

About the conditional expression for random's logic: `zu restart ba ... ko ...`. Conditional statements have a tricky trailing context: after a complete conditional statement, the following statement is "the statement following the complete conditional statement." If random's body block is `ova sul kam rndstate; <conditional> ; ...`, hmm.

Alternative: avoid if clauses inside random's body entirely; use an if statement instead:

```
ova sul kam rndstate;
zu restart ba ova rndstate := 1; random := 1 ko ova rndstate := (25173*rndstate+13849)%65536; random := rndstate
```
Hmm — `zu B ba S1 ko S2` where S1 = `ova rndstate := 1; random := 1` — wait, `ova X; Y` with no closing eki... no good.

Let me use a simple structure:
```
ova sul kam rndstate;
zu restart ba ova rndstate := 1; random := 1; fes stepko ...
```
No. Simpler: avoid compound statements entirely inside random:

```
ova sul kam rndstate;
zu restart ba rndstate := 1 ko rndstate := (25173*rndstate+13849)%65536;
random := rndstate;
```
Wait: `zu restart ba rndstate := 1 ko rndstate := ...;` — this is a complete conditional statement: `<if clause> <unconditional statement> ko <statement>` where the statement is `rndstate := (25173*rndstate+13849)%65536`. But wait: `<conditional statement> ::= <if statement> | <if statement> ko <statement> | ...`. The statement after ko is `rndstate := ...`. But a bare assignment is also an unconditional statement — ambiguity: `zu B ba S1 ko S2` where S2 itself could contain a ko... here S2 is a simple assignment; no problem.

Then `random := rndstate;` — but wait. There's a serious semantic pitfall: after a complete conditional statement, the next statement in the program is S4 = "the statement following the complete conditional statement." Since I wrote the conditional statement as `zu restart ba rndstate := 1 ko rndstate := ...;` and terminated with `;`, the next statement is `random := rndstate`. Good.

But the assignment `random := rndstate` — assigning to a procedure identifier. Per section 4.2.4: "the type associated with the procedure identifier is given by the declarator that appears as the first symbol of the corresponding procedure declaration." I declared `kam mib random(...)` — type kam. Good, assignment of a kam expression to a kam left part is fine.

Also `zu restart ba rndstate := 1 ko ...` — restart is a hep formal parameter. How is restart bound? random(true)/random(jiv) — passed by name. Fine.

Hmm wait, one concern: `zu restart ba` — restart is hep. Boolean primary can be a variable of type hep. Good.

Then the sort procedure. Insertion sort with before as a procedure identifier passed by name. Formal parameter `before` is declared hep. Call: `sortn(A, 20, less)` where less is a procedure identifier — an actual parameter can be a procedure identifier. Inside sortn, `before(v, a[j])` — a function designator. But careful: is `before` a procedure that defines the value of a function designator? `less := x < y` — yes, less's declaration has a type declarator `hep` at the very start and assigns to less in the body. Good.

But wait — implementation note: "every formal parameter of a procedure must be specified in the procedure heading's specification part, including parameters called by name." So sortn's heading must specify before as hep mib. `<specifier> ::= mib | <type> mib | ...`. So specification part: `hep mib before;`. And n and a are specified: `kam n;` and `gos a;` — wait, `<specifier> ::= gos`? Yes: `<specifier> ::= wun | <type> | gos | <type> gos | tep | yat | mib | <type> mib`. So `gos a;` specifies a as an array... hmm, `<type> gos` is for typed arrays; bare `gos` presumably defaults to dol? But our array is kam! Hmm. For a kam array: specifier `kam gos`? `<specifier> ::= <type> gos`? The list: `wun | <type> | gos | <type> gos | tep | yat | mib | <type> mib`. Yes, `kam gos` is valid. But note that my probe 4's `kam p, q;` was accepted. For safety about the "every formal must be specified" rule, I'll specify everything:

sortn's heading: `mib sortn(a, n, before);` then specification: `kam gos a; kam n; hep mib before;`. Hmm, but can `kam gos a;` be parsed as specifier `kam gos` + list `a`? Should be fine.

Wait, but do procedure declarations require a leading type? `<procedure declaration> ::= mib <procedure heading> <procedure body> | <type> mib <procedure heading> <procedure body>`. sortn has no leading type (it doesn't define a function value) — bare `mib sortn(...)` is fine.

Now the body of sortn:
```
ova kam i, j, v;
tiv i := 2 nep 1 lum n ra ova v := a[i]; j := i - 1; ... 
```
Hmm, need to be careful with the for statement and nested ova. A for statement controls a statement: `tiv i := 2 nep 1 lum n ra <statement>`. Let the controlled statement be a block-statement: `ova kam ...; ...; eki`? But local declarations `ova kam i, j, v;` are already in sortn's body block... wait, if sortn's body is a block, then `ova kam i,j,v;` is the head of sortn's body block. Then the statements follow.

sortn's body:
```
ova kam i, j, v;
tiv i := 2 nep 1 lum n ra ova
  v := a[i];
  j := i - 1;
  shift: zu (j >= 1) & before(v, a[j]) ba a[j+1] := a[j]; j := j - 1; fes shift;
  a[j+1] := v
eki;
```
Hmm wait — inner `ova ...eki` as a compound statement controlled by the for. But the inner ova contains a labelled statement `shift:` and a loop `fes shift`. The controlled statement of `tiv ... ra` is `ova v := a[i]; ...; a[j+1] := v` (an unlabelled compound statement). This is a statement — OK. Then `;` — hmm, `tiv i := 2 nep 1 lum n ra ova S1; S2; S3; S4 eki;`? The for statement is `<for clause> <statement>`; statement = compound `ova S1;...;S4 eki`? Wait, compound tail `<statement> ; <compound tail>` ... ends with `<statement> eki`. So `ova v := a[i]; j := i-1; zu ... ba a[j+1] := a[j]; j := j-1; fes shift; a[j+1] := v eki` — hmm wait, I wrote `fes shift;` — go to statement `fes shift` followed by `;` then the final statement `a[j+1] := v` then `eki`. That's compound tail: `v:=a[i] ; j:=i-1 ; <zu statement> ; fes shift ; a[j+1]:=v eki`? No — the tail form is `<statement> ; <compound tail>`, and `<compound tail> ::= <statement> eki`. So the sequence `S1; S2; S3; S4; S5 eki` — is this a valid tail? `S1 ; S2 ; S3 ; S4 ; S5 eki` — yes: tail = S1; (S2; (S3; (S4; (S5 eki)))). Each `Si ;` is a separator, and `S5 eki` is the base form.

But wait, the `zu` conditional inside: `zu (j>=1) & before(v, a[j]) ba a[j+1] := a[j]; j := j - 1; fes shift;` — the if statement's unconditional statement is `a[j+1] := a[j]`; then `; j := j-1;` continues; then `fes shift` — go to back to shift. Label shift is local... a label attached to a statement behaves as if declared in the nearest enclosing block head. The statement labelled `shift` is the `zu` conditional statement. `fes shift` jumps there. Since the for statement re-enters the compound on each iteration, the label shift is re-scoped each time — fine.

Hmm wait, there's actually a subtle bug risk: the if statement `zu B ba a[j+1] := a[j]` followed by `; j := j-1; fes shift;` — if B is false, the if statement is skipped and execution continues with `j := j-1`?? No wait! If statement: "the unconditional statement of an if statement is executed if the Boolean expression is true. Otherwise it is skipped, and execution continues with the next statement." So if B is false, `a[j+1] := a[j]` is skipped and `j := j-1` still executes — infinite loop! Bug!

Need: `zu B ba a[j+1] := a[j]; j := j-1; fes shift ko` — hmm. Let me restructure: make the if statement's unconditional statement a compound containing both updates and the jump:

`zu (j>=1) & before(v, a[j]) ba ova a[j+1] := a[j]; j := j-1; fes shift eki ko ...` — and then after the conditional... hmm, but then after the if statement completes, execution proceeds to the next statement `a[j+1] := v`. If B is false, the if is skipped and `a[j+1] := v` executes. If B is true, the compound runs: shift, decrement, jump to shift; loop until B is false; then... when B becomes false, the if statement's compound is skipped, and execution continues with the statement following the complete conditional statement — but there's no `ko` form, so the successor is the next statement in sequence, which is `a[j+1] := v`.

Wait, careful: `zu B ba ova ... fes shift eki; a[j+1] := v;` — when B is false, skip the ova and execute `a[j+1] := v`. When B is true, execute the compound: shift, decrement, jump to shift; loop until B is false; then if is skipped and `a[j+1] := v` runs. Correct!

But wait — "go to out of the if statement": the `fes shift` inside the compound jumps to the label shift, which labels the `zu` conditional statement itself. The label is attached to the if statement — is the label `shift:` attached to `<label>: <conditional statement>`? `<conditional statement> ::= <if statement> | <if statement> ko <statement> | <if clause> <for statement> | <label>: <conditional statement>`. Hmm, the if statement itself doesn't have a `<label>:` form directly... `<conditional statement> ::= <if statement> ko <statement> | ...` — if I write `shift: zu B ba ...` then that's `<label>: <conditional statement>` — valid. And the go to to a label within the for statement: "the effect of a go to statement from outside a for statement to a label within a for statement is undefined" — here the go to is inside the for statement, to a label in the same for statement's controlled statement. Semantically fine (that's exactly the pattern the report's for example uses: e.g., `tiv k:=1 nep 1 lum n ra zu abs(...)>y ba ova y:=...` hmm).

Also section 4.3.4: "since labels are inherently local, no go to statement can lead into a block from outside." Here the go to is inside the same block. Fine.

Or, a simpler sort without gotos — use nested while-like for elements? The for list element `E dap F` gives a while loop: `tiv j := i-1 dap (j>=1) & before(v, a[j]) ra ova a[j+1] := a[j]; j := j-1 eki` — this is a for statement whose controlled variable is j, with a single while element `j := i-1 dap (...) ra`. Wait: `<for clause> ::= tiv <variable> := <for list> ra`. For list element: `<arithmetic expression> dap <Boolean expression>`. So `tiv j := i-1 dap (j >= 1) & before(v, a[j]) ra <statement>` — while loop: initialize j := i-1; test the element: while element is... semantics 4.6.4.3: `L3: V := E; zu ¬F ba fes exhausted; S; fes L3;`. So while F is true: execute S and reassign E. So the loop: j:=i-1; while (j>=1) & before(v,a[j]): execute S; reassign j:=i-1 (!!). Problem: the element re-evaluates E = `i-1` each iteration, resetting j to i-1. Infinite loop unless S modifies i. Hmm, I can decrement i instead: make the controlled variable i? The outer loop uses i... Let me use a different variable: the controlled variable of the while element must be the controlled variable of the for clause — the for clause has one controlled variable. So `tiv w := i-1 dap (w >= 1) & before(v, a[w]) ra ova a[w+1] := a[w]; w := w - 1 eki` — wait, the element re-evaluates `w := i-1` every iteration! Per 4.6.4.3: L3: V := E; zu ¬F ba fes; S; fes L3. So V is reset to E every iteration. If E = i-1 and S modifies w... V is the controlled variable = w. V := i-1 resets w every iteration. Infinite loop unless S modifies i.

Trick: let the controlled variable be i, and have the while element decrement i? `tiv i := i-1 dap (i >= 1) & ...` — but i is the outer controlled variable. Ugly.

Simplest robust approach: use the goto-based insertion sort but structured so it's clearly correct:

```
mib sortn(a, n, before);
  kam gos a; kam n; hep mib before;
  ova kam i, j, v;
  tiv i := 2 nep 1 lum n ra
  ova v := a[i];
      j := i - 1;
  sh: zu (j >= 1) & before(v, a[j]) ba a[j+1] := a[j]; j := j - 1; fes sh ko zu kuz ba fes done...
```

Hmm, the if-skip issue: after `zu B ba a[j+1] := a[j]; j := j-1; fes sh`, I need the if statement to encompass both the move and the decrement. Use a compound as the unconditional statement of the if statement: `zu B ba ova a[j+1] := a[j]; j := j-1; fes sh eki`. Wait — go to out of a compound statement within an if... The go to target `sh` labels the if statement. This should be fine — gotos within a for statement to labels within it.

Hmm wait, actually a simpler alternative avoiding all this: use the step-until for element cleverly. Insertion sort with for:

Actually, let me just do this: for the outer loop use `tiv i := 2 nep 1 lum n ra`, and for the inner loop use the goto approach with the if statement wrapping the compound. Let me write it out:

```
tiv i := 2 nep 1 lum n ra ova
  v := a[i];
  j := i - 1;
  shift: zu (j >= 1) & before(v, a[j]) ba ova a[j+1] := a[j]; j := j - 1; fes shift eki;
  a[j+1] := v
eki
```
Wait — but the compound `ova v := a[i]; ...; a[j+1] := v` — the last statement `a[j+1] := v` is followed by `eki`. But wait, the `;` after `fes shift eki` — that separates... Let me write the tail precisely:

Tail statements: S1 = `v := a[i]`, S2 = `j := i - 1`, S3 = `shift: zu ... ba ova ... fes shift eki` (labelled conditional/if statement), S4 = `a[j+1] := v`. Sequence: `ova S1; S2; S3; S4 eki`. Valid compound tail.

One concern: S3 is `<label>: <conditional statement>`, where conditional statement = if statement = `zu B ba <unconditional statement>`, unconditional statement = `ova a[j+1] := a[j]; j := j-1; fes shift` — wait, that compound `ova S; S; fes shift` has tail `a[j+1] := a[j]; j := j-1; fes shift` and needs `eki`: `ova a[j+1] := a[j]; j := j-1; fes shift eki`. Yes, as written.

Now the go to `fes shift` jumps to the labelled if statement. Within the for statement, this is exactly the report's own pattern (e.g., the inner loop of the Transpose example: `tiv k := 1+i nep 1 lum n ra ova w:=a[i,k]; ...` hmm, no goto there, but the for example in section 4.1.2 uses `zu x>q ba fes STOP` — goto out of a for statement to an external label! That's even bolder and is a legitimate example.)

Another concern: `before(v, a[j])` inside the Boolean expression — before is a formal parameter of sortn, declared hep mib in the specification part. Call by name: substituted throughout the body. `before` is called with arguments v, a[j] — a function designator. But wait: `before(v, a[j])` — can the translator handle a function designator call for a by-name procedure parameter? Should be fine — that's the standard Tarn pattern (e.g., comp(y1[k],y3[k],eta) in example 2).

Then the main program:

```
ova
kam mib random(restart);
  hep restart;
  ova sul kam rndstate;
  zu restart ba ova rndstate := 1; random := 1 eki ko ova rndstate := (25173*rndstate+13849)%65536; random := rndstate
eki;
```
Hmm wait — random's body: is `zu restart ba <compound> ko <compound>` a complete statement? `<conditional statement> ::= <if statement> ko <statement>` — yes, if statement = `zu B ba S1`, S1 = `ova rndstate := 1; random := 1` — wait, `ova X; Y` without a closing `eki`... I wrote `ova rndstate := 1; random := 1 eki ko ova rndstate := ...; random := rndstate`. The first compound is `ova rndstate := 1; random := 1 eki` — closed. Then `ko ova rndstate := (25173*rndstate+13849)%65536; random := rndstate` — the second compound needs `eki`: `ova rndstate := ...; random := rndstate eki`.

So random's body: `zu restart ba ova rndstate := 1; random := 1 eki ko ova rndstate := (25173 * rndstate + 13849) % 65536; random := rndstate eki`.

Hmm — but wait, the second compound: `ova rndstate := expr; random := rndstate` then `eki` closes it. And the conditional statement is complete. Then... the body of the procedure declaration random is this conditional statement. Then `;` separates the declarations? In probe 4, after the body statement `f := p < q;` came `kam kk;` — the `;` after the body. Hmm, but wait: was that `;` terminating the body or was it part of something else? If conditional statement is a complete statement, then `;`... In the block head context, `<block head> ::= <block head> ; <declaration>` — so after random's declaration comes `;`, then `hep mib less(x,y);`.

But wait — a serious pitfall: a complete conditional statement `zu B1 ba S1 ko S2` — "the effect of ko can be described by defining the successor of the statement it follows as the statement following the complete conditional statement." The statement following the complete conditional statement — here that's `; hep mib less`... in the block head, the next token after the conditional is `;` then a declaration. The parser determines the end of a procedure declaration... since the body is a statement and declarations require `;`, this should be OK: `... random := rndstate eki;` then newline `hep mib less(x,y);`.

Hmm, but actually wait: the second compound ends with `random := rndstate` then `eki`. After `random := rndstate` comes `eki` — but `eki` is not a `;` or `ko`, so... within the compound tail, `random := rndstate eki` — the base form `<statement> eki`. Good, the compound is closed by the trailing `eki`. Then `;`.

But actually, there's yet another subtlety: does the translator know that `random := rndstate` (assignment to the procedure identifier random) is valid? Section 4.2.3: "assignment to a procedure identifier is only allowed within the body of the procedure that defines the value of the function designator." We're within random's own body, and random's declaration starts with the type declarator `kam`. Good.

Also — the left part of the assignment: `<left part> ::= <variable> := | <procedure identifier> :=`. `random := 1` and `random := rndstate` — procedure identifiers as left part. Good.

Now: does `zu restart ba` work if restart is a by-name hep formal parameter? restart is substituted by name: random(jiv) → restart is replaced with `jiv`; random(kuz) → `kuz`. So `zu jiv ba ... ko zu kuz ba ...`. `zu jiv ba` — if clause `<Boolean expression>` = `jiv` — Boolean primary includes logical values. Fine.

Hmm wait — actually with substitution by name, there could be problems with the formal parameter `restart` when calling `random(kuz)`: restart → kuz, so body: `zu kuz ba ova rndstate := 1; random := 1 eki ko ova rndstate := ...; random := rndstate`. Fine.

But actually, is random called with an argument? `random(jiv)` — actual parameter part `( <actual parameter list> )` — one actual parameter: Boolean expression `jiv`. `<actual parameter> ::= ... | <expression>` — is `jiv` an expression? Hmm — `<expression> ::= <arithmetic expression> | <Boolean expression> | <designational expression>`, and Boolean expression includes Boolean primary which includes logical value. Good.

Wait, but there's a parameter delimiter subtlety: `<parameter delimiter> ::= , | ) <letter string> : (` — a single argument `(jiv)` is fine.

Now `less` and `comp2` — Boolean functions:

```
hep mib less(x, y);
  kam x, y;
  less := x < y;
```
Following probe 4's pattern: `hep mib f(p, q); kam p, q; f := p < q;` worked (the only error was '?'). Here `kam p, q;` is the specification part (specifier kam, list p,q). But wait — x and y are kam, but in the spec `kam x, y` — wait, can the specification list contain multiple identifiers? `<specification part> ::= <specifier> <identifier list>; | ...` — yes.

Hmm, but hold on: in `less := x < y`, less is hep and the expression `x < y` is a Boolean expression (relation). Good.

comp2: `comp2 := x%100 < y%100 | x%100 = y%100 & x > y`. Operator precedence: relational (second), ¬ (third), ∧ (fourth), ∨ (fifth). So `a < b | c = d & e > f` = `(a<b) | ((c=d) & (e>f))`. That's what we want: (x mod 100 < y mod 100) OR ((x mod 100 = y mod 100) AND (x > y)). Precedence of ∧ over ∨: ∧ is fourth, ∨ is fifth — lower number = higher precedence. So ∧ binds tighter than ∨.

But wait — Tarn's `%` operator: `a % b` is integer division-like (a ÷ b = sign(a/b) × entier(abs(a/b))) — truncating division. For positive integers, mod 100 = x - 100*(x÷100). But `x%100` — the ÷ operator truncates toward zero, not floor! For negative x, x%100 can be negative. The task says "x mod 100" — in Tarn's typed world, `%` is the ÷ operator: `a ÷ b = sign(a/b) × entier(abs(a/b))` — truncated toward zero. So for negative x, x%100 ∈ (-100, 0]. Hmm, the task says "x mod 100 is less than y mod 100" — I'll interpret this as Tarn's `%` operator applied to integers. Our random state is mod 65536, and values are 0..65535, non-negative! Random state: starts at 1, state = (25173*state + 13849) mod 65536 — all non-negative. So values are in 0..65535. x%100 is well-defined and non-negative.

Overflow concern: 25173 * state with state < 65536: max 25173*65535 ≈ 1.65e9, plus 13849 — fits in 32-bit signed (max ~2.1e9). 25173*65535 = 1,649,712,155... let me compute: 25173 * 65535 = 25173 * 65536 - 25173 = 1,649,737,728 - 25,173 = 1,649,712,555. Plus 13849 = 1,649,726,404 < 2,147,483,647. OK, no overflow. Good.

The task says: "otherwise replace the state with (25173 * state + 13849) mod 65536 and return the new state." So state = (25173*state + 13849) % 65536. With `%` as Tarn's ÷ — since all values are non-negative, truncated = floor. Good.

Wait — one more thing: 25173 is odd, 13849 is odd: state stays odd? Odd*odd = odd, odd + odd = even. Hmm: 25173*state is odd if state is odd; + 13849 (odd) = even. Then even*25173 = even, +odd = odd. So it alternates parity — anyway, irrelevant. The state cycles; mod 65536 with odd multiplier is a full-period LCG (Hull–Dobell: multiplier ≡ 1 mod 4, increment odd — 25173 mod 4 = 1, 13849 odd → full period 65536). Fine — but the task only asks to fill 20 elements and sort them; duplicates are fine.

Then the main program body:

```
kam kk;
kam gos A[1:20];
```
Wait — array declaration in the block head: `gos A[1:20]` or `kam gos A[1:20]`. Type must be kam (the task says integer array). `<array declaration> ::= gos <array list> | <local or own type> gos <array list>`. I'll use `kam gos A[1:20];`.

Main statements:
```
random(jiv);
tiv kk := 1 nep 1 lum 20 ra A[kk] := random(kuz);
```
Hmm — `random(kuz)` as a function designator within an arithmetic expression — function designator as a primary. random's declaration must define the value of a function designator: type declarator `kam` as the very first symbol: `kam mib random(restart);` — good; the body assigns to random at least once — both branches assign. Good.

But wait — `A[kk] := random(kuz)` — assignment with a function designator in the expression: the expression is evaluated (section 4.2.3.2) — the procedure is activated. Fine.

Then the sort call: `sortn(A, 20, less)`. Actual parameter list: array identifier A, expression 20, procedure identifier less. Hmm — `20` as an actual parameter: `<actual parameter> ::= ... | <expression>` — arithmetic expression → 20. Fine. Parameter delimiter `,`. Fine.

But — potential pitfall: by-name substitution of formal parameters. Formal parameter `a` of sortn is an array identifier; actual parameter A is an array identifier. By name: `a[i]` in the body → `A[i]`? Substitution with parentheses where syntactically possible: `a[i]` → `(A)[i]`? Fine.

Formal parameter `before` is a hep mib function — by name; `before(v, a[j])` → `less(v, A[j])`... wait, actual substitution: before → replaced by the identifier `less`? "Any formal parameter not listed in the value list is replaced by the corresponding actual parameter throughout the procedure body, with the latter enclosed in parentheses where syntactically possible." So `before(v, a[j])` → `(less)(v, (A)[j])` or similar — calls less. And less is a procedure whose body assigns `less := x < y` with by-name x,y. Chained by-name — should work.

Then output: "print the 40 numbers in this order, one per line. Print only the numbers, no other text." emitn writes value followed by a space. So after each emitn, the line is "N " — trailing space, then newline. Hmm, "one per line" — is a trailing space acceptable? The task says print only the numbers. The trailing space from emitn is probably unavoidable... Alternatively, can I print without a trailing space? emitn always appends a space. There's no other way to print an integer (no printf). emitr is for reals — I could use emitr(1, A[kk])? That prints up to 12 significant digits + a space. For integers, emitn is correct. The trailing space is part of the standard output mechanism; the grader presumably trims or compares tokens. There's no alternative — emitn is the way. Fine.

So:
```
sortn(A, 20, less);
tiv kk := 1 nep 1 lum 20 ra ova emitn(1, A[kk]); emits(1, "\n") eki
```
Hmm — for statement controlling a compound `ova emitn(1,A[kk]); emits(1,"\n")` — wait, `ova S1; S2 eki` — but the compound tail: `emitn(1, A[kk]) ; emits(1,"\n")` then `eki`? Tail form `<statement> ; <compound tail>`, base `<statement> eki`. So `ova emitn(1,A[kk]); emits(1,"\n") eki`? Hmm, wait: `emitn(1, A[kk])` is a procedure statement (function designator as a statement — a procedure statement is `<procedure identifier> <actual parameter part>`; emitn is presumably a procedure). Fine.

Actually, simpler: use a for element that gives one value per iteration and avoid the compound: `tiv kk := 1 nep 1 lum 20 ra emitn(1, A[kk])` — hmm, step-until element A nep B lum C: V := A; while ... execute S... the controlled statement is emitn(1, A[kk]) — executed 20 times with kk = 1..20. But I also need a newline per number. `tiv kk := 1 nep 1 lum 20 ra ova emitn(1, A[kk]); emits(1, "\n") eki` — the controlled statement is the compound. Or use two fors? Or use emits within the same statement list separated by `;` — the controlled statement of `tiv ... ra` is a single statement; `emitn(1,A[kk]); emits(1,"\n")` — two statements — need grouping: a compound. A compound as the controlled statement of a for: `<for statement> ::= <for clause> <statement>` — statement can be a compound. OK.

Alternative trick: can emitn's output include a newline? No. Or output all 20 on one line... no, need one per line.

Use: `tiv kk := 1 nep 1 lum 20 ra ova emitn(1, A[kk]); emits(1, "\n") eki;` — wait, then the `;` after `eki`... The for statement is a complete statement; the next statement follows. The final `;` is not needed except for declaration separation. Hmm, but earlier failed probes showed "missing semicolon after procedure declaration" errors — the translator seems to want `;` after procedure declarations in the block head.

Let me mimic probe 4/probe 5's structure exactly:

Probe 4 (compiles):
```
ova
hep mib f(p, q);
  kam p, q;
  f := p < q;
kam kk;
emits(1, f(1, 2) == jiv ? )   <- only error was '?'
eki
```
Wait, but in probe 4, after `f := p < q;` came `kam kk;` — so the body of f ended at `;`?? Body `f := p < q` followed by `;`. Then `kam kk;` is a block head declaration. So a procedure declaration in the block head = `<declaration> ;`. Interesting: so a `;` is required after each procedure declaration's body.

Probe 5 (compiles and runs):
```
ova
kam mib f(p);
  kam p;
  ova sul kam w;
  w := p;
  f := w
eki;
kam kk;
kk := f(3);
emitn(1, kk);
emits(1, "\n")
eki
```
Here: `kam mib f(p);` — heading with `;` after the parameter part. `kam p;` — specification part. Body: `ova sul kam w; w := p; f := w` — hmm, and no `;` between `f := w` and `eki`! The body ends with `f := w`, then `eki` closes the outer ova, then `;`.

So how did the translator parse f's body? Perhaps: body = `ova sul kam w; w := p; f := w` — an unlabelled block? `<unlabelled block> ::= <block head> ; <compound tail>` — block head `ova sul kam w;` then compound tail must start: `w := p; f := w` then... the compound tail needs to end with `<statement> eki` — `f := w` then... `eki`?! So f's body block is closed by the same `eki` that I intended for the outer block! That would mean the outer block is not closed... but probe 5 compiled and ran!

Or maybe the translator's parser is more lenient: perhaps it parses procedure declarations by brace/eki matching in some heuristic way. Since probe 5 worked, whatever it did, it worked — and crucially, did f work correctly? It printed 3. If f's body block swallowed the outer `eki`... the outer block `ova` would be unclosed → "missing 'eki' bracket" error. Probe 5 had no errors. So the translator parsed everything correctly: f's body = block `ova sul kam w; w := p; f := w`...

Hmm, wait, let me re-count probe 5's structure:

```
ova                          <- opens outer block (program)
kam mib f(p);                <- declaration: kam mib f(p) ;  (heading ends with ';')
  kam p;                     <- specification part
  ova sul kam w;             <- ??? 
  w := p;
  f := w
eki;                         <- ???
kam kk;
kk := f(3);
emitn(1, kk);
emits(1, "\n")
eki                           <- closes outer block
```

If `ova sul kam w; w := p; f := w` is f's body block, then it needs its own `eki`. The `eki;` line — if that `eki` closes f's body block, then `;` separates... but then the outer block is closed by the final `eki`. Let me count: the outer `ova` is opened on line 1. If the `eki` on line 8 closes f's inner block (the one opened by `ova sul kam w;`), then the outer block is closed by the final `eki` on line 13. That balances! But wait — f's body is a block-as-statement: `<block> ::= <unlabelled block> | <label>: <block>`, and unlabelled block = block head ; compound tail. Block head: `ova sul kam w;` — `<block head> ::= ova <declaration>` — yes, one declaration. Compound tail: `w := p; f := w` — hmm, the tail must end with `<statement> eki`: `w := p ; f := w eki`? No wait — the tail is `w := p; f := w` and the closing `eki` comes from line 8: tail = `w := p ; f := w` ... no. `<compound tail> ::= <statement> ; <compound tail>` and `<compound tail> ::= <statement> eki`. So tail `w := p; f := w` — this is `<statement> ; <compound tail>` with `<compound tail>` = `f := w` — but the base form requires `<statement> eki`, i.e., `f := w eki`. So the text must read `... w := p; f := w eki` — but line 7 is `f := w` and line 8 is `eki` — together: `f := w` newline `eki` = `f := weki`? Tokens: `f := w` `eki` — as a token sequence: identifier f, :=, identifier w, then `eki`. Since `w` and `eki` are separated by a newline... but newlines are insignificant! `w` followed by `eki` — "a word is recognized as a basic symbol only if no letter or digit immediately precedes or follows it." Newline is not a letter/digit, so `eki` after `w` + newline is recognized. So the token sequence `f := w ; ...` no — there's no `;` between w and eki. So the tail is: `w := p ; f := w` and then `eki`?? The base form of compound tail is `<statement> eki` — statement = `f := w`, followed by `eki`. So f's body block = `ova sul kam w; [tail: w := p ; f := w eki]`?? Wait, that's not right either — tail `w := p; f := w` — first `w := p` is a statement, then `;`, then the next compound tail = `f := w`... which must be `<statement> eki` → `f := w` + `eki`. Yes! So the text `ova sul kam w; w := p; f := w` newline `eki` parses as a complete block: head `ova sul kam w;`, tail `w := p ; f := w eki`.

So f's body is a complete block-as-statement, closed by the `eki` on line 8. Then `;` after that `eki` — hmm, `eki;` — this `;` separates the next declaration in the block head: `kam kk;`. And the outer block is closed by the final `eki`. Everything balances, and the translation was correct!

So the grammar worked out because `f := w` + `eki` formed the base compound tail. And crucially, this means: f's body is a block — w is local to f, and own (sul).

Now, the key question: does the sul state of w persist across calls to f? I only called f once. The task requires persistence across calls. The translator implements Tarn's sul semantics — own variables persist. The implementation notes explicitly discuss sul arrays ("bounds of own arrays must be constants"), suggesting sul is implemented for arrays; presumably scalars too. I'll trust that.

Now, why did my big program fail with "declarator in invalid position"? Let me re-examine the failed full program's structure:

```
ova
kam mib random(restart);
  hep restart;
  ova sul kam rndstate;
  zu restart ba ova rndstate := 1; random := 1 eki ko ova rndstate := (25173 * rndstate + 13849) % 65536; random := rndstate eki;
hep mib less(x, y);
  ...
```

Hmm — random's body: `ova sul kam rndstate; zu restart ba ova rndstate := 1; random := 1 eki ko ova rndstate := ...; random := rndstate` and then `;`. The body block: head `ova sul kam rndstate;`, tail = `zu restart ba ova rndstate := 1; random := 1 eki ko ova rndstate := (25173*rndstate+13849)%65536; random := rndstate` — the tail must end with `<statement> eki`. The last statement is `random := rndstate` — no `eki` after it (the `;` follows). So the tail is incomplete → the parser consumed... and cascading errors. Yes! That's the bug: random's body block was missing a closing `eki` before the `;`. In probe 5, the `eki` was there (line 8). In the full program, I wrote `... random := rndstate eki;` — wait, let me look again. The full program had:

```
  zu restart ba ova rndstate := 1; random := 1 eki ko ova rndstate := (25173 * rndstate + 13849) % 65536; random := rndstate eki;
```

There is `eki;` at the end — `random := rndstate eki;`. Hmm! So the body block: head `ova sul kam rndstate;`, tail: `zu restart ba ova rndstate := 1; random := 1 eki ko ova rndstate := ...; random := rndstate` and then `eki` — the tail's base form `<statement> eki` with statement `random := rndstate`. That should close the block!

Wait, but the error said "declarator 'hep' in invalid position" at line 6 (the `hep restart;` line)? The error was at the line containing the `hep restart;` line? The errors: line 6 `hep` invalid, line 7 `kam` invalid... In the failed full program, line 5 was `kam mib random(restart);`, line 6 `hep restart;`. Hmm — "declarator 'hep' in invalid position" — because the parser was inside...? The if clause conditional `zu restart ba ... ko ...`: `<conditional statement> ::= <if statement> ko <statement>` — the statement after ko is `ova rndstate := ...; random := rndstate` — an unlabelled compound `ova <compound tail>` — tail `rndstate := ...; random := rndstate` — needs to end with `<statement> eki`: `random := rndstate` and then... `eki`?? The text after `random := rndstate` is ` eki;` — so `random := rndstate` + `eki` — wait, that's exactly `random := rndstate eki` — the compound is closed by that `eki`, and then `;` follows. Hmm, so that compound is closed. Then the conditional statement is complete. Then `;`... and `hep mib less` — the declaration should follow!

Ugh, wait. Unless the if statement's unconditional statement `ova rndstate := 1; random := 1 eki` is the problem: `ova <compound tail>` — `<unlabelled compound> ::= ova <compound tail>`, `<compound tail> ::= <statement> eki | <statement> ; <compound tail>`. Tail `rndstate := 1; random := 1` and then `eki`: `random := 1` + `eki` — closed. OK.

So why the errors? The error output of the failed full program:
```
prog.tarn:6: error: declarator 'hep' in invalid position
prog.tarn:7: error: declarator 'kam' in invalid position
```
Line 6 = `  hep restart;`? Let me count the lines of the failed program (second full attempt):
1: ova
2: kam mib random(restart);
3:   hep restart;
4:   ova sul kam rndstate;
5:   zu restart ba ova rndstate := 1; random := 1 eki ko ova rndstate := (25173 * rndstate + 13849) % 65536; random := rndstate eki;
6: hep mib less(x, y);
7:   kam x, y;
...

Error at line 6: `hep` invalid position; line 7: `kam` invalid. So after line 5, the parser was not in a block-head declaration position. Why? Line 5 ended with `eki;` — hmm wait, line 5 ends with `random := rndstate eki;`. Let me re-parse line 5 as a tail of random's body block:

Body block: head `ova sul kam rndstate;` (line 4). Tail: line 5 = `zu restart ba ova rndstate := 1; random := 1 eki ko ova rndstate := expr; random := rndstate` + `eki` + `;`.

The tail must be `<statement> ; <compound tail>` or `<statement> eki`. Line 5 as a statement: conditional statement `<if statement> ko <statement>`: if statement = `zu restart ba ova rndstate := 1; random := 1 eki` — wait. The unconditional statement of the if statement is `ova rndstate := 1; random := 1 eki`? That's a compound `ova <compound tail>` where tail = `rndstate := 1 ; random := 1` + ... — the tail needs a final `<statement> eki` — but here the compound's closing `eki` is... The text: `ova rndstate := 1; random := 1 eki ko ova ...`. The compound `ova rndstate := 1; random := 1` — tail `rndstate := 1; random := 1` — the base form `<statement> eki` requires an `eki` immediately after the last statement: `random := 1` `eki` — yes, there is `eki` after `random := 1`! So the compound = `ova rndstate := 1; random := 1 eki`. Closed. Then `ko ova rndstate := expr; random := rndstate eki` — conditional `ko` form: statement after ko = `ova rndstate := expr; random := rndstate` — compound: tail `rndstate := expr ; random := rndstate` and then `eki` — wait, the text after `random := rndstate` is ` eki;` — so `random := rndstate` + `eki` — the compound is closed by that `eki`, then `;`.

So line 5 is: random's body block tail = [conditional statement] + ... hmm wait — no. If the conditional statement ends with the `eki` closing the inner compound, then the trailing `;` follows, and the tail of random's body block still needs its own closing! The `eki` I placed closes the inner compound `ova rndstate := ...; random := rndstate`, not random's body block!

Count the `ova`s and `eki`s: random's body block: one `ova` (line 4). Inner compounds: two `ova`s (in line 5's ba branch and ko branch), closed by two `eki`s (line 5 has `random := 1 eki ko ... random := rndstate eki;` — two ekis). Plus random's body block needs one more `eki`. I only provided enough for the inner ones. Then `;` and `hep mib less` — the parser is still inside random's body block (in the block head / tail context), where `hep` is a declarator — invalid position! That's exactly the error!

So the fix: random's body needs a balanced `ova ...eki`. Either:
(a) `ova sul kam rndstate;` ... statements ... `eki` — add a closing `eki` for the body block.
(b) Avoid `ova` in the body — but then how to declare rndstate as own?

Per the report, own declarations appear in block heads. A procedure body that is a block: `ova sul kam rndstate; <statements>; ...; <last> eki`. Let me structure random's body as a block:

```
kam mib random(restart);
  hep restart;
  ova sul kam rndstate;
  zu restart ba rndstate := 1 ko rndstate := (25173 * rndstate + 13849) % 65536;
  random := rndstate;
eki;
```
Wait — the body block: head `ova sul kam rndstate;` then tail = statements: conditional statement `zu restart ba rndstate := 1 ko rndstate := ...` — hmm, the statement after ko is `rndstate := (25173*rndstate+13849)%65536` — a simple assignment, then `;`. Then `random := rndstate;` then `eki` closes the body block, then `;`.

Tail: `<statement> ; <compound tail>`: S1 = conditional statement, `;`, then `<statement> eki`: `random := rndstate` + `eki`.

So the text:
```
ova sul kam rndstate;
zu restart ba rndstate := 1 ko rndstate := (25173 * rndstate + 13849) % 65536;
random := rndstate
eki;
```
Note: `random := rndstate` followed by newline `eki` — tokens: `random := rndstate` `eki` — since newline separates, `eki` is recognized. Good. And `;` after `eki` separates the declaration.

Hmm wait, but there's the "complete conditional statement" successor semantics: after `zu B ba S1 ko S2;` the next statement S4 follows. Here S2 = `rndstate := ...` and the `;` — S4 = `random := rndstate`. Fine — sequential.

But wait, one more check on the if statement / conditional statement parse: `zu restart ba rndstate := 1 ko rndstate := (25173*rndstate+13849)%65536;` — is `rndstate := (25173*rndstate+13849)%65536` unambiguous? The assignment statement's expression: `(25173 * rndstate + 13849) % 65536` — arithmetic expression with `%`. `%` is a multiplying operator. Fine.

Also — subtle point: `%` requires kam operands — rndstate is kam, 65536 is an integer (kam). Fine.

Now — does `zu restart ba` work if restart is a by-name hep formal parameter? Yes, as discussed.

Now the sort procedure. Insertion sort with before as a procedure identifier passed by name. Let me write it out:

```
mib sortn(a, n, before);
  kam gos a; kam n; hep mib before;
  ova kam i, j, v;
  tiv i := 2 nep 1 lum n ra ova
    v := a[i];
    j := i - 1;
  shift: zu (j >= 1) & before(v, a[j]) ba ova a[j+1] := a[j]; j := j - 1; fes shift eki;
    a[j+1] := v
  eki;
```

Wait — count the ekis: the inner compound `ova v := a[i]; j := i-1; shift: zu ... ba ova a[j+1] := a[j]; j := j-1; fes shift eki; a[j+1] := v` — hmm. The controlled statement of the for: an unlabelled compound `ova <tail>`. Tail: `v := a[i] ; j := i-1 ; shift: <conditional> ; a[j+1] := v` and then `eki` closes the compound. The conditional: `shift: zu B ba ova a[j+1] := a[j]; j := j-1; fes shift eki` — the if statement's unconditional statement is the compound `ova a[j+1] := a[j]; j := j-1; fes shift` — tail: `a[j+1] := a[j] ; j := j-1 ; fes shift` + `eki` closes it. Then after the if statement, `;`, then `a[j+1] := v`, then `eki` closes the outer compound. Then `;` separates the declaration (sortn ends; next declaration `kam kk;`).

Hmm wait — but the if statement here: when B is true, execute the compound (shift, decrement, goto shift — infinite loop until B is false). When B is false: skip, continue with `a[j+1] := v`. Correct insertion sort!

But wait — label scope: `shift:` labels the conditional statement. The go to `fes shift` is within the same for statement's controlled compound. Section 4.3.4: no go to from outside into a block — here it's within the same block. Fine. Also within a for statement: "go to into a for statement from outside a for statement is undefined" — we're inside. Fine.

One concern: the labelled conditional `shift: zu B ba ...` — `<conditional statement> ::= <label>: <conditional statement>` — valid.

Another concern: the outer compound is controlled by the for clause `tiv i := 2 nep 1 lum n ra <compound>`. `<for statement> ::= <for clause> <statement>` — statement = compound. Valid.

And sortn's body: is the for statement the entire body? Body = block? No — sortn's body is just a statement: the for statement. But sortn's heading specification part: `kam gos a; kam n; hep mib before;` — wait, can I write three specifications? `<specification part> ::= <specifier> <identifier list>; | <specification part> <specifier> <identifier list>;` — yes, concatenated.

Hmm — `kam gos a` — specifier `<type> gos`? The list: `<specifier> ::= wun | <type> | gos | <type> gos | tep | yat | mib | <type> mib`. Yes, `kam gos` is valid. But wait — would the parser confuse `kam gos a;` — specifier `kam gos`, list `a`, terminated by `;`. Or specifier `kam`, list `gos a`?? No — gos is a declarator, not an identifier; `gos` can't be in an identifier list. The parser should take the longest match for the specifier. The report's example: `**gos** a; **kam** n; **dol** s;` in the euler example — hmm, euler's example shows specifications `gos a; kam n; dol s;` — with bare `gos` for array a. And example 2: `**gos** z,y1,y2,y3[1:n];` hmm, and `**kam** k,j;` — so bare `gos` without a type is used for arrays in the report's examples. The implementation notes say every formal must be specified. Whether bare `gos` gives a kam array — in the report, arrays default to dol (5.2.3.3: "if no type declarator is given, type dol is understood"). Our array A is kam (random returns kam, task says integer array). The formal parameter a must be compatible: "a formal parameter used as an array identifier can only correspond to an actual parameter that is an array identifier of an array of the same dimensions." Type compatibility: kam vs dol — the note says "the type of each actual parameter must be compatible with the type of the corresponding formal parameter" — kam→dol is presumably allowed (integers are usable anywhere dol can be). To be safe, specify `kam gos a;`? Hmm, but the report's examples use bare `gos a;` for a matrix that is accessed and... euler's a is used as a[k,k] with sum being dol. RK example: `**gos** y,yE;` with y being an array of reals (dol default) — consistent. Absmax example: `**gos** a; **kam** n, m, i, k; **dol** y;` — a is an unspecified-type array.

The implementation notes require specification of every formal — they don't say arrays require an explicit type. `kam gos a;` is grammatically valid (`<type> gos`). I'll use it for precision. If the translator chokes... risk. Alternatively, specify bare `gos a;` like the report's example — but then a is dol-typed, and the actual A is kam. Kam→dol compatibility: "in arithmetic expressions, any position occupied by a real-declared variable can be occupied by an integer-declared variable" — so kam is accepted where dol is expected. So bare `gos a;` should also work. Hmm. I'll use `kam gos a;` —

## Turn 17

tarn
kam mib random(restart);
  hep restart;
  ova sul kam rndstate;
  zu restart ba rndstate := 1 ko rndstate := (25173 * rndstate + 13849) % 65536;
  random := rndstate
eki;
hep mib less(x, y);
  kam x, y;
  less := x < y;
hep mib comp2(x, y);
  kam x, y;
  comp2 := x%100 < y%100 | x%100 = y%100 & x > y;
mib sortn(a, n, before);
  kam gos a; kam n; hep mib before;
  ova kam i, j, v;
  tiv i := 2 nep 1 lum n ra ova v := a[i]; j := i - 1;
  shift: zu (j >= 1) & before(v, a[j]) ba ova a[j+1] := a[j]; j := j - 1; fes shift eki;
    a[j+1] := v
  eki;
kam kk;
kam gos A[1:20];
random(jiv);
tiv kk := 1 nep 1 lum 20 ra A[kk] := random(kuz);
sortn(A, 20, less);
tiv kk := 1 nep 1 lum 20 ra emitn(1, A[kk]) eki;
emits(1, "\n");
sortn(A, 20, comp2);
tiv kk := 1 nep 1 lum 20 ra emitn(1, A[kk]) eki;
emits(1, "\n")
eki
```
Wait — let me check the balance of the ova/eki for random's body block once more. `ova sul kam rndstate;` opens a block. Statements: conditional, then `random := rndstate` newline `eki` — the basic form of the compound tail `<statement> eki` closes it. Then `;`. Good.

sortn's body: the for statement controls the compound `ova v := a[i]; ... a[j+1] := v` newline `eki`. The tail: `v := a[i] ; j := i - 1 ; shift: <if-stmt> ; a[j+1] := v` then `eki` — wait, is the tail `S1 ; S2 ; S3 ; S4` + `eki`? Basic form `<statement> eki` — S4 = `a[j+1] := v`, then newline `eki`. But S4 is `a[j+1] := v` — hmm, `v` followed by newline `eki` — `v` `eki` are recognized separately. OK.

But wait — sortn's declaration ends with the `;` after that `eki`, and then the `kam kk;` declaration continues. Same as probe 5. Good.

One concern: in sortn's specification part, I wrote `kam gos a; kam n; hep mib before;` — but could the parser misread the `kam gos a` specifier? Risk acknowledged. Also, `random(jiv)` as a statement — a procedure statement with actual parameter `jiv`. But wait: `random(jiv);` — a function designator is used as a statement; is `random(jiv)` on a line by itself ambiguous with a call? Procedure statement = procedure identifier + actual parameter part. Fine.

Also the `tiv kk := 1 nep 1 lum 20 ra A[kk] := random(kuz);` line — the for clause controls the assignment statement. Fine.

The last statement of the main block must end with… the outer block `ova ... eki` — the last statement `emits(1, "\n")` followed by `eki`. Probe 5 ended exactly like that. Good.
