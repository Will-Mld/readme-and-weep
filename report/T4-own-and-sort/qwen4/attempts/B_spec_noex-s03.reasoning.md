# Reasoning of qwen4:35b-a3b · B_spec_noex · T4 · sample 3

The model's thinking, as returned by Ollama, unedited.

## Round 0

We need to write an ALGOL 60 program for MARST 2.8.

Key requirements:
1. Integer function `random` with one Boolean parameter `restart`. Keeps integer state that survives between calls; state declared inside the function itself (i.e., as an `own` integer declared within the procedure body). Note: MARST implements the Modified Report. `own integer` declared inside a procedure body — the procedure body acts like a block, so declaring `own integer state;` inside the procedure body works. Actually, does MARST support `own` in a procedure body? Typically yes; own variables in procedure bodies are supported. But there's a note: "The bounds of an own array must be constants." — only about arrays.

Careful: In the procedure body, we need a declaration `own integer st;`. Then in the body: `if restart then begin st := 1; random := 1 end else begin st := (25173*st + 13849) ... ; random := st end`.

Wait — the state: "If restart is true, random sets the state to 1 and returns 1. Otherwise it replaces the state by (25173*state + 13849) mod 65536 and returns the new state." So first call random(true) sets state to 1 and returns 1 (we discard). Then the next 20 calls with restart=false produce values.

Overflow: 25173 * st where st < 65536 gives up to ~1.6e9, fits in 32-bit signed int (max 2147483647). 25173 * 65535 = 1,649,710,  let's compute: 25173*65535 = 25173*65536 - 25173 = 1,649,778,  compute 25173*65536 = 25173 * 65536 = 1,649,743, let me: 25000*65536=1,638,400,000; 173*65536=11,337,728; total = 1,649,737,728. Minus 25173 = 1,649,712,555. Plus 13849 still fine < 2,147,483,647. Good, no overflow.

Mod 65536: use `%` operator: `(25173*st + 13849) % 65536`. Since both positive, fine. Actually MARST's `%` follows the report: a % b = sign(a/b)*entier(abs(a/b)) — for positive values it's plain modulo.

Hmm, but careful: is the state initialized to something before first use? We always call random(true) first, so fine. But own integer initial value undefined in MARST — probably zero. Fine.

Now careful: the function `random` must be declared such that its type is integer: `integer procedure random(restart); Boolean restart;`.

Important subtlety: MARST requires every formal parameter to be specified in the specification part, including by-name. Also, inside the procedure body we declare `own integer state;`. But wait: the identifier `state` is local to the procedure body — good. However there's a trap: in ALGOL 60, if the identifier of a formal parameter is declared anew within the procedure body it becomes local. We just use a fresh name.

Another trap: `own integer` inside a procedure body in MARST — does it persist across calls? Yes, MARST supports own variables in procedure bodies (it generates a static). Should be fine.

Hmm, but the requirement "that state must survive between calls; that state must be declared inside the function itself" — yes, `own integer` inside the body.

2. Sorting procedure that sorts a[1..n] in place, with order given by a Boolean function before(x,y). In ALGOL 60, we can pass an array by name, and the number of elements as an integer, and the Boolean function as a procedure identifier.

Sorting procedure:

```
procedure sortarray(n, a, before);
  value n; integer n; Boolean procedure before; integer array a;
```

Wait: formal parameter `before` is a Boolean procedure identifier. Specifier: `<specifier> ::= ... | <type> procedure | ...`. So `Boolean procedure before;`. Good. And in the actual parameter, we pass the procedure identifier.

But careful: MARST — passing a procedure identifier as a formal parameter. Call by name: text substitution of the actual parameter (procedure identifier) into the body. That works in MARST generally.

Hmm, but there is a subtlety: within the sorting body, we call `before(x,y)` where `before` is the formal parameter replaced textually by the actual procedure identifier. That's fine.

Also passing the array by name: the array identifier `a` is replaced by the actual array identifier. Then `a[i]` works. But careful: if we declare the array in the main program and pass it, the substitution works textually. Alternatively pass by value — but value for arrays: "if the formal parameter is called by value the local array created during the call will have the same subscript bounds as the actual array" — but then sorting in place wouldn't affect the original. So pass by name.

Let me define:

```
procedure sort(a, n, before);
  integer array a; integer n; Boolean procedure before;
begin
  integer i, j;
  for i := 1 step 1 until n do
    for j := i+1 step 1 until n do
      if before(a[j], a[i]) then
        begin integer t; t := a[i]; a[i] := a[j]; a[j] := t end;
end sort;
```

Wait: in the for statement `for i := 1 step 1 until n do` — the controlled variable i must be declared. Declaring `integer i, j;` inside the begin block — but the for statement is inside the block, so ok. Actually the declaration part must come before the statements within the block: `begin integer i, j; for ... end`. Yes.

Hmm, careful about declaring `integer t;` inside a nested begin — that's a declaration in an inner block, fine.

Actually simpler: use an array-free swap with a temp variable declared in the block.

Note: `before(a[j], a[i])` — a function designator with a Boolean procedure. In the function designator we use the procedure identifier as the designator, and its value is given by assignment to the procedure identifier in its body. Since we define our comparison functions with `Boolean procedure less(x,y); Boolean x,y; less := x < y;` — that defines the value of a function designator. Good.

But careful with call-by-name substitution and evaluation: `before(a[j], a[i])` → textual replacement gives `less(a[j], a[i])`? Actually if we pass `less` as the actual parameter which is a procedure identifier, then textually the body contains `before(a[j],a[i])` replaced by `less(a[j],a[i])`. Wait — no. The substitution replaces the formal parameter `before` by the actual parameter `less`, so the body becomes `less(a[j],a[i])`. That's fine.

Alternatively pass `less` directly. But careful: the comparison function is defined in an outer block; the sorting procedure body treats non-local identifiers as non-local, which resolves to the enclosing declaration. Fine.

3. Main program.

```
begin
  integer array a[1:20];
  integer i;
  ...
end.
```

Hmm, in ALGOL 60 the program is a block. The whole thing must be a single block. Let's write:

```
begin
  integer array a[1:20];
  integer i;
  random(true);
  for i := 1 step 1 until 20 do a[i] := random(false);
  sort(a, 20, less);
  for i := 1 step 1 until 20 do begin outinteger(1, a[i]); outstring(1, "\n") end;
  sort(a, 20, lessmod);
  for i := 1 step 1 until 20 do begin outinteger(1, a[i]); outstring(1, "\n") end;
end
```

Wait — the task says "Print the 40 numbers in this order, one per line." So each number on its own line. outinteger writes followed by a space. So after each number, write a newline. Using `outstring(1, "\n")` prints a newline. Good. Or we could just call outinteger 20 times then outstring "\n" once... but one per line means each on its own line. Let's do newline after each.

Now the ordering issue: MARST is ALGOL 60; evaluation order within expressions may be right-to-left or in unpredictable order. Since the fill loop uses one call per iteration, that's fine.

Potential problem: the function designator `random(false)` — the formal parameter is Boolean and called by name (not value). Text substitution: body becomes ... fine.

Hmm wait, but there's a subtlety with `own integer state` inside the function body and the fact that the function is called in an expression: `a[i] := random(false)`. Fine.

Another subtlety: MARST's handling of `own` in procedure bodies. Let me consider whether MARST supports `own integer` declared inside a procedure body. MARST is based on the Modified Report; I believe it supports own variables including in procedure bodies. The task explicitly asks for this, so presumably MARST supports it. Yes.

Alternatively, to be safe, we could declare `own integer state;` in the procedure body. Let's do that.

Now, another consideration: the specification part must specify all formal parameters. For `sort`, we have formal parameters: array a, integer n, Boolean procedure before. Specification part:

```
integer array a; integer n; Boolean procedure before;
```

Careful with the specifier syntax: `<specifier> ::= ... | <type> array | ...` and `<array declaration>` etc. In the specification part, "integer array a;" should be parsed as specifier `integer array` followed by identifier list `a`. But there's ambiguity with the declaration syntax `integer array a;` — no, this is inside a procedure heading's specification part, so it's fine.

Hmm, but wait: there is a potential parsing ambiguity: `<specification part> ::= <specifier> <identifier list> ;`. With `integer array a;` we get specifier = "integer array", identifier list = a. Good.

Also `Boolean procedure before;` — specifier = Boolean procedure. Good.

Now, one concern: MARST requires "Every formal parameter of a procedure must be specified in the procedure heading's specification part, including parameters called by name." Good, we do that.

Another concern: passing the array by name where the array identifier `a` is replaced textually — the sort body also has formal parameter named `a`; and the actual parameter in main is also named `a`. Textual replacement of `a` by `a` — no conflict. But careful: within the sort body, `a` is a formal parameter and there's a local block? Fine.

Hmm, but there's the risk: if the sort procedure body declares local variables that clash. Use distinct names.

Now, one important subtlety about call-by-name: In MARST, when we pass a procedure identifier as a formal parameter that is called by name, and the body applies it as a function designator... The textual substitution gives `before(u,v)` → `less(u,v)`. Good.

But hmm, there's a potential issue: the formal parameter `before` is used in the body as a function designator. In the specification part we specify `Boolean procedure before`. Does MARST handle the specifier `Boolean procedure`? The report grammar: `<specifier> ::= string | <type> | array | <type> array | label | switch | procedure | <type> procedure`. So `Boolean procedure before;` matches `<type> procedure <identifier list> ;`. Should be fine.

Now, about the comparison functions. We need two: `less(x,y)` and `lessmod(x,y)`.

```
Boolean procedure less(x, y);
  integer x, y;
  less := x < y;
```

Wait: to define the value of a function designator, we need the type declarator as the very first symbol: `Boolean procedure less(x,y); integer x,y; less := x<y;`. Yes.

For the modular comparison: "x mod 100 is less than y mod 100, or x mod 100 equals y mod 100 and x is greater than y".

```
Boolean procedure lessmod(x, y);
  integer x, y;
  lessmod := (x % 100) < (y % 100) | ((x % 100) == (y % 100) & x > y);
```

Hmm, careful with operator precedence: `<` is second, `¬` third, `&` fourth, `|` fifth. So `A < B | (C == D & x > y)` parses as `(A<B) | ((C==D) & (x>y))`. Good. But to be safe, add parentheses.

All x values are non-negative (mod 65536 of non-negative values, and starting state 1 → all values non-negative). So `%` yields non-negative results. Good.

Now, careful: could the array values be negative? First value after restart: state=1, then next state = 25173*1+13849 = 39022, mod 65536 = 39022. All positive. Fine.

Now, is the sorting stable/whatever — not important; only the final ordering matters, and the second ordering is a total order? Not necessarily total: the comparison "x mod 100 < y mod 100, or (equal mod and x > y)" is a strict weak order... Actually is it a total order? If x and y have the same mod 100 and x ≠ y, then either x > y or x < y, so exactly one of before(x,y), before(y,x) holds; if equal, neither. So it's a strict total order on distinct values (with ties for equal values). So the sorted result is deterministic: sorted by mod 100 ascending, and within same mod 100 descending by value. Good — our sort (selection/insertion-ish bubble) produces the correct order regardless.

Hmm, but careful: with duplicates, different sorting algorithms can produce different arrangements of equal elements — but equal values are indistinguishable in output. Fine.

Now, output: 20 numbers per sort. Let's print each on its own line.

Now, is there any concern about how many times the comparison function is called and the state? No.

One more consideration: The `for i := 1 step 1 until n` loop where `n` is a formal parameter called by name → substituted with `20`. Fine.

Let me consider potential MARST gotcha: passing an array to a formal parameter specified as `integer array a;` — call by name, textual substitution. Inside the body, `a[i]`. Works.

Another gotcha: MARST may require the program to be a single block (a "program" is a block or compound statement not contained in another). Our whole program is a begin...end block. Procedures declared in its head. Good.

Let me also double check: does MARST allow the procedure `random` to be used before its declaration? We declare all procedures in the block head before statements. Good.

Also potential problem: name collision between the function `random` and something? No.

Another potential problem: The word `random` as identifier — fine.

Now writing the code:

```algol
begin
  integer array a[1:20];
  integer i;

  Boolean procedure less(x, y);
    integer x, y;
    less := x < y;

  Boolean procedure lessmod(x, y);
    integer x, y;
    lessmod := ((x % 100) < (y % 100)) | (((x % 100) == (y % 100)) & (x > y));

  integer procedure random(restart);
    Boolean restart;
  begin
    own integer state;
    if restart then
      begin state := 1; random := 1 end
    else
      begin state := (25173 * state + 13849) % 65536; random := state end
  end random;

  procedure sort(arr, n, order);
    integer array arr; integer n; Boolean procedure order;
  begin
    integer p, q, t;
    for p := 1 step 1 until n do
      for q := p + 1 step 1 until n do
        if order(arr[q], arr[p]) then
          begin t := arr[p]; arr[p] := arr[q]; arr[q] := t end
  end sort;

  random(true);
  for i := 1 step 1 until 20 do a[i] := random(false);
  sort(a, 20, less);
  for i := 1 step 1 until 20 do
    begin outinteger(1, a[i]); outstring(1, "\n") end;
  sort(a, 20, lessmod);
  for i := 1 step 1 until 20 do
    begin outinteger(1, a[i]); outstring(1, "\n") end;
end
```

Hmm — issue: `integer procedure random(restart); Boolean restart;` — the report grammar: `<procedure declaration> ::= procedure <procedure heading> <procedure body> | <type> procedure <procedure heading> <procedure body>`. The heading is `<procedure identifier> <formal parameter part> ; <value part> <specification part>`. So `integer procedure random(restart); Boolean restart;` — here the heading is `random(restart); Boolean restart;`? Wait the heading includes the value part and specification part, terminated... Hmm, `<procedure heading> ::= <procedure identifier> <formal parameter part> ; <value part> <specification part>`. The specification part is `<empty> | <specifier> <identifier list> ; | ...`. So the whole heading is `random(restart); Boolean restart;` and then the body follows. But when we write `integer procedure random(restart); Boolean restart; begin own integer state; ... end random;` — how does the parser know the heading ended and the body started? It's ambiguous with the body starting with a declaration `Boolean restart;`... Actually in this case the specification part is `Boolean restart;` and then the body is `begin ... end`. There's an ambiguity in general (a body could start with `integer x;` as a declaration or `integer procedure ...`), but parsers handle this via a maximal-munch on specification parts. Hmm, could be risky? Standard ALGOL programs look exactly like this, so MARST handles it. It's the classic form:

```
integer procedure f(x); integer x; f := ...
```

Fine.

Now, another consideration: does MARST allow `own integer state;` as the first item in a procedure body block? Yes: `begin own integer state; ... end`.

Wait, careful: in `begin own integer state; if restart then ... end`, the block head is `<block head> ::= begin <declaration> | <block head> ; <declaration>` and `<unlabelled block> ::= <block head> ; <compound tail>`. So `begin own integer state; <compound tail>` where compound tail starts with a statement. Good.

Hmm, but the body of a procedure: `<procedure body> ::= <statement> | <code>`. A block is an `<unconditional statement>`, which is a `<statement>`. Good.

Now, an important question: does MARST support the `own` variable of a procedure being shared properly? Yes.

Another consideration about call-by-name and the state: no issue.

Potential issue with `outstring(1, "\n")` — the implementation notes say strings use C-style escapes: `\n` for newline. Good.

Alternatively, we could use `outstring(1, " ")`? No, we need newlines.

Now let me reconsider the requirement 3: "fill an integer array of 20 elements with the next 20 values returned by random(false)". Yes.

"Sort the array with the comparison 'x is less than y' and print the 20 values." Good.

Now let me double-check the random sequence isn't relevant to correctness — the task just says print them.

One thing to verify: operator `==` for integer equality — yes, relational operator `=` and `==` for equivalence (≡). Both work on integers? `==` is the equivalence logical operator per the report; MARST maps ≡ to `==`. Hmm, in MARST, `==` might be treated as a relation operator too. Either way it works for integers. To be safest, use `=` for equality and `\|`... wait no, ∨ is typed `|`. Let me use `=` for integer equality: `(x % 100) = (y % 100)`.

But careful: in the relational operator set, `=` is listed as a relational operator: `<relational operator> ::= < | <= | = | >= | > | !=`. So `=` is a relation operator. Good. Use `=`.

So: `lessmod := ((x % 100) < (y % 100)) | (((x % 100) = (y % 100)) & (x > y));`

Hmm — precedence: `&` (∧) binds tighter than `|` (∨), so parentheses are optional but harmless.

Wait, careful with parentheses and the arithmetic if-clause syntax... no if clauses here.

Now let me think about whether MARST handles `|` and `&` in the source — yes as per notes.

Another consideration: does MARST require that procedure-valued function designators be used with the procedure identifier's own name only? We define `less := x < y;` inside procedure `less`. Per report 5.4.4, that's how function designator values are defined. Good.

Now, a subtle MARST issue: When passing a Boolean procedure identifier as an actual parameter to a formal parameter specified as `Boolean procedure order`, and the body calls `order(arr[q], arr[p])` — after name substitution: `less(arr[q], arr[p])`. But wait: MARST's textual substitution — the actual parameter is the procedure identifier `less`. Would `order(u,v)` become `less(u,v)`? Yes.

Hmm, but there's a subtlety: MARST might substitute `less` for `order`, and then `order(arr[q],arr[p])` → `less(arr[q],arr[p])` which is a function designator calling procedure `less`. Good.

Alternatively, to reduce risk, we could avoid passing a procedure and instead... no, the task explicitly requires the order be given as a parameter. Let's keep it.

Another thought: MARST might have trouble with the specifier `Boolean procedure order;` — but per the report grammar it's valid, and MARST implements the modified report which requires all parameters specified. I'm fairly confident `Boolean procedure` is supported in the specification part (MARST supports procedure identifiers as actual parameters and specifications like `procedure p;`, `Boolean procedure p;`). I recall MARST supports specifier types: `string`, `label`, `switch`, `procedure`, `integer procedure`, etc.

Now another consideration: passing `n` as an integer formal parameter called by name; substituted by 20 in loops. Fine.

Actually, could I use `value n`? Not necessary. But there's a subtlety with call-by-name in a for loop bound: `for p := 1 step 1 until n do` where n is textually 20 → `until 20`. Fine.

Hmm, one more: the for-list element `p+1` — arithmetic expression; each iteration evaluates it. Fine.

Now the swap: `if order(arr[q], arr[p]) then begin t := arr[p]; arr[p] := arr[q]; arr[q] := t end`. Note: this is an assignment statement with multiple left parts? No, three separate assignment statements separated by `;`. Wait — careful! In the compound statement `begin t := arr[p]; arr[p] := arr[q]; arr[q] := t end` — each `;` separates statements. But the assignment statement syntax is `<left part list> <arithmetic expression>` where left part list is a sequence of `<variable> :=`. So `t := arr[p];` is one assignment statement. Yes, and the `arr[q] := arr[p]` — hmm, careful: could the parser see `t := arr[p]` and then... no ambiguity because after the expression `arr[p]` comes `;`.

Actually wait, there's a real ambiguity concern: `arr[p] := arr[q]; arr[q] := t` — could the parser interpret `arr[p] := arr[q] ; arr[q] := t` as a single assignment statement with left part list `arr[p] := , arr[q] :=`? No, left parts are separated by commas in a left part list, not semicolons. Fine.

Hmm, but a subtle ALGOL 60 issue: after `begin ... end`, the `end` of the block. In `begin t := arr[p]; arr[p] := arr[q]; arr[q] := t end` — the last statement `arr[q] := t` followed by `end`. Fine.

But hold on: in the for statement, the body is `if order(...) then begin ... end`. That's an if statement (unconditional statement = compound statement). Fine.

Another consideration: MARST's handling of the compound statement inside if without `;` after `end`. `if B then begin ... end` then the next token is `end` (of the sort procedure body) or something else. Let me structure carefully with explicit semicolons where safe.

Let me now write the final program carefully, with reasonable formatting:

```algol
begin
  integer array a[1:20];
  integer i;

  Boolean procedure less(x, y);
    integer x, y;
  begin
    less := x < y
  end less;

  Boolean procedure lessmod(x, y);
    integer x, y;
  begin
    lessmod := ((x % 100) < (y % 100)) | (((x % 100) = (y % 100)) & (x > y))
  end lessmod;

  integer procedure random(restart);
    Boolean restart;
  begin
    own integer state;
    if restart then
      begin
        state := 1;
        random := 1
      end
    else
      begin
        state := (25173 * state + 13849) % 65536;
        random := state
      end
  end random;

  procedure sort(arr, n, order);
    integer array arr;
    integer n;
    Boolean procedure order;
  begin
    integer p, q, t;
    for p := 1 step 1 until n do
      for q := p + 1 step 1 until n do
        if order(arr[q], arr[p]) then
          begin
            t := arr[p];
            arr[p] := arr[q];
            arr[q] := t
          end
  end sort;

  random(true);

  for i := 1 step 1 until 20 do
    a[i] := random(false);

  sort(a, 20, less);

  for i := 1 step 1 until 20 do
    begin
      outinteger(1, a[i]);
      outstring(1, "\n")
    end;

  sort(a, 20, lessmod);

  for i := 1 step 1 until 20 do
    begin
      outinteger(1, a[i]);
      outstring(1, "\n")
    end
end
```

Hmm, careful with the label-less `end sort;` etc. — labeling a procedure declaration with `end sort` is allowed in ALGOL 60 (`<procedure declaration>` — hmm, actually the label syntax for procedure declaration end: the report's grammar for procedure declaration doesn't include a label after end. In practice, `end sort;` is common and MARST allows it? The Revised Report's procedure declaration syntax: `procedure <procedure heading> <procedure body>` — no label. But many implementations allow `end sort`. MARST — I'm not 100% sure it accepts `end less;`. Hmm.

Let me check MARST's grammar. MARST is by Harald Bramer. I recall MARST programs commonly use `end sort;`? Hmm. Actually, in the Modified Report / MARST documentation, procedure declarations may be labelled with the identifier: MARST's grammar for procedure declaration... The Modified Report doesn't allow labels on procedure declarations either, I think. But in the ALGOL 60 revised report, "procedure declaration" isn't given a label; however section 4.1.3 says "In this context a procedure body must be considered as if it were enclosed by begin and end and treated as a block."

I think MARST does allow `end sort;` — hmm, risky. Let me avoid it: just use plain `end` without a label. But then how does the parser know where the procedure declaration ends? By the maximal munch of the procedure body statement. Since the procedure body is a single statement, and the block is a statement, this is unambiguous enough.

Hmm, but if the procedure body is a simple statement like `less := x < y` without begin/end, then the parser needs to know where it ends — at the `;`. That's the classic form:

```
Boolean procedure less(x, y); integer x, y; less := x < y;
```

Hmm, but if the body is a single statement followed by `;`, then the `;` terminates the declaration. This is fine and standard.

Let me consider whether MARST accepts an unlabeled `end` terminating a procedure declaration. Consider:

```
integer procedure f(x); integer x; f := x;
integer g(y); ...
```

Yes, standard.

To be safest, I'd use simple one-line bodies for the comparison functions:

```
Boolean procedure less(x, y);
  integer x, y;
  less := x < y;
```

And for `random`, use a begin...end body:

```
integer procedure random(restart);
  Boolean restart;
begin
  own integer state;
  ...
end
```

Hmm — `end` followed by newline and then the next declaration `procedure sort(...)`. Would that parse? The block as a statement: `begin ... end` is a complete `<unconditional statement>` hence a `<statement>`; the procedure declaration ends there. Should be fine. Many ALGOL compilers accept it. But some require the label to disambiguate? No — a block ending with `end` is unambiguous since `end` can only close the block.

Actually hmm, is there ambiguity? Consider `begin own integer state; if ... end` then next token `procedure`. The block `<unlabelled compound>`... fine.

I'll use unlabeled ends. But wait — for the `for` statement in sort: `for p := ... do for q := ... do if ... then begin ... end` then `end sort` or `end`. If I use `end` for the sort body, that's fine.

Hmm, but let me reconsider: does MARST require labeled ends for procedure declarations? Let me think about known MARST examples. MARST examples from its distribution (e.g., in the MARST documentation) typically write:

```
integer procedure fact(n); value n; integer n;
   fact := ...
```

or with begin...end blocks:

```
procedure p;
begin ... end p;
```

I believe MARST does accept the label after end. But to be safe, use unlabeled `end`.

Hmm, one risk with unlabeled end for a procedure body that is a compound statement: nothing. Fine.

Another thought about `own integer state;` inside the random procedure body: MARST might warn about "own variable in procedure body" — no, it's fine.

But wait — there's an important potential issue with MARST and `own` inside a procedure: MARST implements own variables statically, initialized to zero on first entry? Actually in ALGOL 60, own variables retain values; the initial value is undefined (0 in MARST). Since we call random(true) first, state is set to 1. Fine.

Another consideration: `random` used as a function designator inside an assignment `a[i] := random(false)`. Fine.

Now let me reconsider the call-by-name of the Boolean parameter `restart`: `random(false)` → textual substitution of `false` for `restart` throughout the body. The body contains `if restart then ... else ...` → `if false then ... else ...`. Fine. Also `random(true)`.

But careful: with call by name, the body also contains the assignment `random := 1` — that's the procedure identifier as left part; not affected.

Hmm, wait. There's a subtle issue: MARST handles `own` variables in a procedure that's called with call-by-name parameters — fine.

One more concern: is there a risk that MARST substitutes textually and `restart` appears in a context where a value is needed multiple times? Not an issue.

Now, what about the possibility that MARST treats the formal parameter `order` in the sort procedure and substitutes `less` for it — but then, within the sort body, `order(arr[q], arr[p])` → `less(arr[q], arr[p])`. And inside `less`, `less := x < y` with x,y formal params called by name → `less := arr[q] < arr[p]`. Wait — textual substitution of x → arr[q], y → arr[p]. Then the assignment `less := arr[q] < arr[p]`. Hmm, this creates nested substitution: inside `less`'s body, the formal x is replaced by the actual expression `arr[q]`. That's fine — it's evaluated in the caller's context. And the result is assigned to `less`, which is the procedure identifier → the function designator value. 

But there's a subtlety: the value assigned to the procedure identifier `less` is used at the call site. Since the function designator `less(...)` appears inside the sort procedure body which was itself substituted... This nested substitution should work in MARST. There could be scoping subtleties but it should be fine.

Hmm, one potential problem: when `less` is called with by-name parameters that reference variables `arr`, `p`, `q` — these are local to the sort procedure block. Since `less`'s body is expanded at the point of use inside sort's block, the identifiers p, q, arr are visible. Good.

But what about `lessmod` being called from the second sort call — same thing.

Another subtlety: MARST might have issues with the function designator value being used in a context where the "current value" mechanism... For a Boolean function designator, MARST implements function designators by assigning to a hidden variable holding the procedure's value. This works.

Now, one more: does MARST require that a procedure identifier used as a function designator have its value assigned via an assignment statement with the procedure identifier in the left part? Yes, that's what we do.

Let me also consider: should I worry that `less` is used as a procedure identifier in the actual parameter list `sort(a, 20, less)`? That's fine — `<actual parameter> ::= ... | <procedure identifier>`.

Now — a possible problem: MARST may complain "procedure identifier used as actual parameter requires the specifier" or something. It should be fine.

Let me think about the sorting algorithm and correctness for the second order. Using the double loop: for p from 1 to n, for q from p+1 to n: if before(arr[q], arr[p]) then swap. This is a valid sort for a strict weak ordering. Result: ascending order per the comparison. Good.

Now the output format. outinteger writes the value followed by a space. Then outstring "\n" writes newline. So output lines: "39022 \n". That gives "39022 " per line. Fine — the trailing space shouldn't matter.

Should I print a space after? The task says print only the numbers, no other text. Trailing space is presumably fine. Alternatively, I could print all 20 numbers with outinteger and then a single outstring("\n") after each — but "one per line" requires a newline after each. I'll do outinteger then outstring "\n".

Hmm, actually, is there a way to print without trailing space? We could use outstring to print each character... overkill. Trailing space is fine.

Let me double check: is `outstring(1, "\n")` valid, where 1 is the channel and the string is "\n"? Yes per notes.

Now let me reconsider whether MARST would accept `integer array a[1:20];` as a declaration in the block head. Yes.

Also — "The source file must end with a newline character." I'll ensure the code block ends with a newline after `end`.

One more consideration: the task says "Write an integer function random with one Boolean parameter restart." Done. "Write a sorting procedure that sorts the elements a[1],...,a[n]". Done.

Potential issue: MARST and the identifier `a` used both as the main array and the formal parameter name of sort — since sort's formal parameter is named `arr`, no conflict. Good, I renamed to `arr`.

Let me reconsider whether MARST's `%` operator handles the required mod correctly and whether `(25173 * state + 13849)` could overflow. state max is 65535 after the first step. 25173*65535 = 1,649,712,555? Let me recompute precisely: 25173 * 65535 = 25173 * (65536 - 1) = 25173*65536 - 25173. 25173*65536 = 25173 * 2^16 = 25173 * 65536. 25000*65536 = 1,638,400,000. 173*65536 = 11,337,728. Sum = 1,649,737,728. Minus 25173 = 1,649,712,555. Plus 13849 = 1,649,726,404 < 2,147,483,647. Good, no overflow.

But careful: after computing mod 65536, state stays < 65536, so no overflow ever. Good.

Now, MARST integer arithmetic: 32-bit; fine.

One more concern: In MARST, `%` on integers: the report says `a % b = sign(a/b) * entier(abs(a/b))`. For positive operands, it's the remainder. Good.

Hmm, actually wait: MARST might implement `%` such that `sign(a/b)` with integer division... For positive a,b: sign is 1, entier(|a/b|) — but if a/b is computed as integer division first? The formula: a % b = sign(a/b) * entier(abs(a/b)). If a/b is integer division truncating toward zero, then for a=10, b=3: a/b=3, sign=1, entier(3)=3 → 3. That's 10 mod 3 = 1. Hmm, that formula would be wrong unless a/b is real division. The report intends the mathematical definition: floor-based. For positive operands, a % b = a - b*floor(a/b) which is standard modulo. Fine.

Now let me think again about whether MARST supports `Boolean procedure order;` in the specification part. Actually, I want to double check MARST's specifier syntax for procedure-valued formal parameters. In the Modified Report, specifier can be `procedure` or `<type> procedure`. MARST's documentation... I recall MARST supports type-specifiers: `integer`, `real`, `Boolean`, `label`, `string`, `switch`, `procedure`, `integer array`, `integer procedure`, etc. Yes, MARST's manual (Bramer, "MARST 2.8 user guide") lists the specifier as: `<specifier> ::= string | label | switch | procedure | <type> | <type> array | <type> procedure`. I'm fairly confident.

Alternatively, to be extra safe, I could just write `procedure order;`? No — that would allow any kind; but for a Boolean function designator, using `procedure order;` as specifier... The actual call `order(arr[q], arr[p])` requires order to be a procedure identifier whose value is Boolean. If we specify just `procedure order;`, does MARST know the type of the function designator value? The type comes from the procedure declaration's first symbol (`Boolean procedure less`), so the function designator's type is Boolean regardless of the specifier. Hmm, but with call-by-name textual substitution, the specifier is mostly documentation. Let me use `Boolean procedure order;` as it's most precise and matches the task description. If MARST has trouble, `procedure order;` would be fallback. I'll go with `Boolean procedure`.

Hmm, wait. Actually there's another thought: maybe MARST is strict about needing the specifier to match the actual argument's kind. `Boolean procedure order;` matches a Boolean procedure. Good.

Now let me also double check the `if ... then ... else ...` inside `random`. With `if restart then begin state := 1; random := 1 end else begin state := ...; random := state end`. The `<conditional statement>` form: `<if statement> else <statement>`. Each branch is a block. Fine.

Potential parsing issue: `if restart then begin ... end else begin ... end` — after the first `end`, the token `else`. Would the parser treat `end` as closing the block and then `else` continuing? Yes. This is standard ALGOL.

Hmm, but there's a classic ambiguity: `if B then S1 else S2` where S1 = `begin ... end`. Since begin...end is a complete statement, no ambiguity.

Now, in the else branch: `state := (25173 * state + 13849) % 65536; random := state`. Two statements separated by `;`. Good.

Let me write the final program. I'll also consider adding `value` where appropriate — no.

Actually, hold on. Let me reconsider one thing: passing the array by name and then the sort procedure's formal parameter `arr` used as `arr[q]`. Since `arr` is textually replaced by `a`, we get `a[q]`. But also `for p := 1 step 1 until n` → `until 20`. Fine.

However, there's a subtle issue with call-by-name and the substitution of `arr` when the actual argument is an array identifier: the report says "Any formal parameter not quoted in the value list is replaced, throughout the procedure body, by the corresponding actual parameter, after enclosing this latter in parentheses wherever syntactically possible." So `arr[q]` → `(a)[q]` or `a[q]`. Fine either way.

Another subtle thing: The report says "Possible conflicts between identifiers inserted through this process and other identifiers already present within the procedure body will be avoided by suitable systematic changes." Fine.

Now — should I worry that MARST implements call-by-name with a "closure" mechanism rather than textual? Either way it works.

Let me think about one more potential trap: the `own` variable inside a procedure in MARST combined with the procedure being called via a function designator inside a for-statement controlled variable expression. Fine.

I think the program is correct. Let me also think about whether `random(false)` as an actual parameter for the Boolean formal `restart` is OK: an actual parameter of `<expression>` kind. Yes.

One more: `sort(a, 20, less)` — the actual parameter list has mixed kinds separated by `,` — fine per `<parameter delimiter> ::= , | ) letterstring : (`.

Final check on output ordering: The task says print the 40 numbers in order, one per line. We print sorted ascending first, then sorted by the second order. Good.

Let me write it out neatly.

Actually, one more consideration regarding MARST and `Boolean` type keyword: notes say `Boolean` is typed `Boolean` (or `boolean`). Good.

Also: should the main program's array declaration `integer array a[1:20];` come before the procedure declarations? Order within the declaration part doesn't matter, but MARST might require... no.

Let me finalize. I'll put declarations in the block head, then statements.

Final program:

```algol
begin
  integer array a[1:20];
  integer i;
  Boolean procedure less(x, y);
    integer x, y;
    less := x < y;
  Boolean procedure lessmod(x, y);
    integer x, y;
    lessmod := ((x % 100) < (y % 100)) | (((x % 100) = (y % 100)) & (x > y));
  integer procedure random(restart);
    Boolean restart;
  begin
    own integer state;
    if restart then
      begin
        state := 1;
        random := 1
      end
    else
      begin
        state := (25173 * state + 13849) % 65536;
        random := state
      end
  end;
  procedure sort(arr, n, order);
    integer array arr; integer n; Boolean procedure order;
  begin
    integer p, q, t;
    for p := 1 step 1 until n do
      for q := p + 1 step 1 until n do
        if order(arr[q], arr[p]) then
          begin
            t := arr[p];
            arr[p] := arr[q];
            arr[q] := t
          end
  end;
  random(true);
  for i := 1 step 1 until 20 do
    a[i] := random(false);
  sort(a, 20, less);
  for i := 1 step 1 until 20 do
    begin
      outinteger(1, a[i]);
      outstring(1, "\n")
    end;
  sort(a, 20, lessmod);
  for i := 1 step 1 until 20 do
    begin
      outinteger(1, a[i]);
      outstring(1, "\n")
    end
end
```

Wait, there's a problem with the one-line procedure bodies for `less` and `lessmod`: `less := x < y;` — this is an assignment statement whose left part is the procedure identifier `less` and whose expression is the Boolean expression `x < y`. That's fine. Then `;` ends the procedure declaration. Good.

Hmm, but one thing: after `less := x < y;` comes `Boolean procedure lessmod(x,y);`. Could the parser misinterpret? The declaration ended at the `;`. Fine.

But hmm, there's a classic ALGOL ambiguity issue: `Boolean procedure less(x, y); integer x, y; less := x < y;` — the specification part is `integer x, y;` and the body is `less := x < y;`. But the parser sees after the heading `less(x, y);` the token `integer`, which could start either a specification part (`integer x, y`) or the body (`integer` ... hmm, the body can't start with a type declarator followed by an identifier list unless it's a declaration in a compound statement... but the body `<statement>` can't start with `integer x, y;` since a statement can't be a declaration; declarations only appear in block heads or procedure headings). So the parser must decide: is `integer x, y;` a specification part of the heading, or the beginning of a declaration that would... A block head must begin with `begin`. So `integer x, y;` cannot start a statement. Hence it must be the specification part. A reasonable parser does this. Standard ALGOL compilers handle this. MARST should too.

But to be extra safe, I could write the bodies as compound statements with begin...end, avoiding ambiguity? That doesn't really help since the ambiguity is in the heading's specification part vs. body — begin...end body would make it clearer actually:

```
Boolean procedure less(x, y);
  integer x, y;
begin
  less := x < y
end
```

Hmm, `end` with no label then `;`? If I write `end;` — that would be ambiguous: after the block `begin ... end`, the `;`... hmm, actually `end;` where end closes the block and then `;` — but in ALGOL, `;` is a separator, and the procedure declaration ends there. But wait, could the parser see `begin less := x < y end` as the body and then require `;` to end the declaration? Then the next thing is `Boolean procedure lessmod...`. Fine.

Actually there's a subtle issue: if I write

```
begin
  less := x < y
end
```

and then the next token is `Boolean`, then... hmm, but what if the parser interprets `end` differently... no.

I'll keep the simple one-line bodies. Actually, hmm, let me reconsider: is there any risk that MARST requires each procedure declaration in a block head to be separated properly? Declarations in the block head are separated by `;` per `<block head> ::= begin <declaration> | <block head> ; <declaration>`. So after `integer procedure random(...) ... end` we need a `;` before `procedure sort...`. In my code above I wrote `end;` for random's block end. Let me be careful:

- `Boolean procedure less(x, y); integer x, y; less := x < y;` — declaration ends with `;`.
- `Boolean procedure lessmod(...); integer x,y; lessmod := ...;` — ends with `;`.
- `integer procedure random(restart); Boolean restart; begin own integer state; ... end;` — the block is the body; then `;` separates the next declaration.
- `procedure sort(arr, n, order); integer array arr; integer n; Boolean procedure order; begin integer p,q,t; for ... end` — then `;` before the first statement of the main block? The block head of the outer block ends after `end` of the sort declaration; then we need a `;` to separate from the next declaration... but there are no more declarations; the block head is `<block head> ; <declaration>` then `<compound tail>`. Hmm, the grammar: `<unlabelled block> ::= <block head> ; <compound tail>` — hmm, the notes say "[missing in original paper; N.L.]" for `<unlabelled block>`. So the block head is followed by `;` then the compound tail. So the last declaration must be followed by `;` before the first statement. So after `end` (of the sort procedure declaration) we need `;`.

So: `... end;` then `random(true);` etc. But careful: `end;` — is the `;` here a separator ending the sort declaration? Yes.

Wait, but hold on: `end;` after a block — the block is `begin ... end`, and the `;` terminates the procedure declaration. But could the parser see `end` as ending a compound statement that is the procedure body, and then `;`... yes that's what we want.

Hmm, but there's a subtle danger: inside the sort body, `begin integer p, q, t; for p := ... do ... begin ... end end` — the inner begin...end is the if-then statement, and the outer `end` closes the sort's block. Then `;`. Good.

Let me double-check the sort body structure:

```
begin
  integer p, q, t;
  for p := 1 step 1 until n do
    for q := p + 1 step 1 until n do
      if order(arr[q], arr[p]) then
        begin
          t := arr[p];
          arr[p] := arr[q];
          arr[q] := t
        end
end;
```

The `<compound tail> ::= <statement> end | <statement> ; <compound tail>`. So `integer p,q,t;` is a declaration in the block head, then the for statement, then `end`. Good.

Now, the for statement: `for p := 1 step 1 until n do <statement>` where statement = the inner for statement, whose body is the if statement, whose "unconditional statement" is the compound. Fine.

One concern: `if order(arr[q], arr[p]) then begin ... end` with no `;` after `end` and then `end` of the block. Fine.

Now, let's think about whether `order(arr[q], arr[p])` could be misparsed... no.

One more consideration about `for p := p...`. Wait, careful! The for clause: `for p := 1 step 1 until n do` — but here's a potential trap: what if MARST evaluates the "until" expression each time (yes, per the semantics: V := A then repeatedly test (V-C)*sign(B) > 0). The report's expansion recomputes C each iteration. With n = 20 (a literal after substitution), fine.

Another consideration: is `n` substituted by 20 textually as an expression? Yes.

Now, is there any issue with the for statement's controlled variable `p` being declared as local integer in the block? Yes it is declared. Good.

Let me also double check that MARST allows the identifier `i` in the main block used for loops — declared as `integer i`. Good.

Now let me reconsider the "print one per line" requirement more carefully. The grader probably compares output tokens. Fine.

One more: should the final line have a trailing newline? outstring("\n") after the last number gives a final newline. Good.

I'm fairly confident. Let me also consider adding `value` for n? Not needed.

Actually, wait. Let me reconsider one risk: MARST's handling of `own` variables declared inside a procedure body when the procedure has formal parameters. Should be fine.

But here's a thought about a deeper MARST quirk: MARST might implement `own` in a procedure body as a static local. Yes.

Another possible quirk: MARST requires that a procedure whose identifier is used as a function designator has a type declared — we did (`integer procedure random`, `Boolean procedure less`).

I also want to double-check: MARST requires all formal parameters to be specified, including `restart` (Boolean), `x, y` (integer), `arr` (integer array), `n` (integer), `order` (Boolean procedure). Done.

One more consideration on the specification part ordering in the sort heading: `integer array arr; integer n; Boolean procedure order;`. Each is a `<specifier> <identifier list> ;`. Good.

Let me finalize the answer. I'll format with indentation for readability.

Actually, hmm, one more thought on the comparison `x < y` in `less`: since `less` is called with by-name params x and y substituted by expressions `arr[q]` and `arr[p]`, the body becomes `less := arr[q] < arr[p]`. Wait — that's an assignment to the procedure identifier `less` which occurs both as the procedure being defined and... no issue.

But here's a real potential trap: when `less` is called from within `sort`, and `less`'s body contains an assignment to `less` — this is the standard function designator mechanism. Fine.

Another potential trap: what if MARST evaluates `order(arr[q], arr[p])` by first computing the function designator's value... no, standard.

Final answer. Let me write the program with careful formatting.

Actually, one more idea for robustness: instead of relying on MARST's call-by-name for the array, everything is fine.

Also, should I worry that `random` shadows a standard function? No standard `random` in ALGOL 60.

Let me write it.

```algol
begin
  integer array a[1:20];
  integer i;

  Boolean procedure less(x, y);
    integer x, y;
    less := x < y;

  Boolean procedure lessmod(x, y);
    integer x, y;
    lessmod := ((x % 100) < (y % 100)) |
               (((x % 100) = (y % 100)) & (x > y));

  integer procedure random(restart);
    Boolean restart;
  begin
    own integer state;
    if restart then
      begin
        state := 1;
        random := 1
      end
    else
      begin
        state := (25173 * state + 13849) % 65536;
        random := state
      end
  end;

  procedure sort(arr, n, order);
    integer array arr;
    integer n;
    Boolean procedure order;
  begin
    integer p, q, t;
    for p := 1 step 1 until n do
      for q := p + 1 step 1 until n do
        if order(arr[q], arr[p]) then
          begin
            t := arr[p];
            arr[p] := arr[q];
            arr[q] := t
          end
  end;

  random(true);

  for i := 1 step 1 until 20 do
    a[i] := random(false);

  sort(a, 20, less);

  for i := 1 step 1 until 20 do
    begin
      outinteger(1, a[i]);
      outstring(1, "\n")
    end;

  sort(a, 20, lessmod);

  for i := 1 step 1 until 20 do
    begin
      outinteger(1, a[i]);
      outstring(1, "\n")
    end
end
```

This looks good. One more consideration: `for q := p + 1 step 1 until n do` — the step-until element: `(V-C)*sign(B) > 0`. C = n = 20, B = 1, so continues while V <= 20. Good.

I'm reasonably confident. Done.
