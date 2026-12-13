# Reasoning of qwen4:35b-a3b · A_notes · T4 · sample 3

The model's thinking, as returned by Ollama, unedited.

## Round 0

We need to write ALGOL 60 program for MARST 2.8.

Key requirements:
1. integer function random with Boolean parameter restart; state must survive between calls, declared inside the function itself (own variable). "own integer state" — but note "The bounds of an own array must be constants" — own integer scalar is fine.

Wait — careful: with own integer state inside the function. If restart is true, set state to 1 and return 1. Otherwise replace state by (25173*state + 13849) mod 65536 and return new state.

Careful about overflow: 25173 * state where state < 65536: 25173*65535 ≈ 1.65e9, fits in 32-bit signed int (max 2147483647). Good. Actually 25173 * 65535 = 1,649,776,... let's compute: 25173*65536 = 1,649,736,7... let me: 25173 * 65536 = 25173 * 65536 = 1,649,776, ... compute: 25000*65536=1,638,400,000; 173*65536=11,337,728; total = 1,649,737,728. Then subtract 25173 → 1,649,712,555. Fits. Plus 13849 fine. mod 65536.

In ALGOL 60, integer division and remainder: the report gives quotient and remainder operations: `q1` ... actually ALGOL 60 standard defines quotient q and remainder r operators: a q1 b is quotient, a q2 b is remainder. But MARST might not support q1/q2. Hmm. The notes don't mention q1/q2 symbols. Safer to use `a - (a b / ...)`? Actually integer division in ALGOL 60 for integers: `a / b` where both are integers... In ALGOL 60, `/` is real division operator; if operands are integers, the result is real. Hmm. In MARST the translation to C presumably yields integer division if both are integers. Let's think: MARST translates ALGOL to C. Division operator: if both operands integer, C would do integer division. That's implementation-dependent but likely fine.

Alternatively use `entier` and modulus via own trick. Hmm, safer: use a helper to compute remainder. But let's think about what MARST does. Let me consider writing it robustly: use real arithmetic? We could do: state := (25173 * state + 13849); then take mod 65536 via: state := state - 65536 * entier(state / 65536). But if `state / 65536` with integer state — in ALGOL 60 the / operator on integers... The revised report says the value of a/b is real if a is integer and b integer? Actually in ALGOL 60, division of two integers gives a real result. Standard: "the value of a/b is real" — yes, in ALGOL 60 the quotient of two integers is a real number. But the revised report defines quotient and remainder operators q1 and q2 for integer operands. Hmm, actually the revised report §4.6.8? Let's recall: The ALGOL 60 Revised Report defines, in section 2.3 or so? The operators for integer division: "quot" not standard. The report has `q1` and `q2`? Hmm. Actually yes! ALGOL 60 Revised Report defines quotient and remainder: the symbols are not in the grammar... Let me recall. In the Revised Report, section 4.6.2.1? Hmm.

I recall: ALGOL 60 defines the following "arithmetic operators": +, -, ×(/), ÷(÷), ÷-operator, the "implication", the "if-then-else". For integer division there's no separate operator: a / b with integer operands yields a real value. Actually no — in ALGOL 60, "the value of the expression a/b" requires... Let me recall the grammar: `<arithmetic expression> ::= simple arithmetic expression | if ... `. `<additive arithmetic expression> ::= <multiplicative arithmetic expression> | + -`. `<multiplicative arithmetic expression> ::= <primary arithmetic expression> | <multiplicative arithmetic expression> × <...> | / <...>`. And `<primary> ::= <unsigned number> | <identifier> ...`. The semantics: division of integers yields real. Yes, in ALGOL 60 the / operator on two integers gives a real result. And q1, q2 are not part of standard ALGOL 60 (they are in ALGOL 68? no, ALGOL 68 uses `%` and `÷` and `over`). Hmm, actually the ALGOL 60 revised report does not have integer division operators. Right.

So to be safe, I should compute mod using real arithmetic + entier, or use my own function. But careful: if MARST translates integer division directly to C integer division, that's fine too, but using real division could be slow but safe. Let's just write a helper function for modulus? But wait: the task specifies specific things. Adding an extra helper function is fine presumably, as long as the output is right.

Hmm, but there's a risk: `state / 65536` in ALGOL 60 with real result — the real is double precision, so 1,649,712,555 / 65536 = 25171.xx exactly representable-ish. entier of that gives 25171, then 25171*65536 = 1,649,553,... state - that = remainder. Fine.

But careful: 65536 as an integer literal — integer literals must be within range. Fine.

Actually maybe MARST does support integer division producing integer. Let's think about which is safer. If MARST follows ALGOL 60 semantics strictly, integer / integer → real. If it translates to C, then C integer division. Either way, my formula `state - 65536 * entier(state / 65536)` works if / gives real; if / gives integer (C semantics), then `entier(state/65536)` where the argument is already integer... entier applied to an integer expression — would that type-error? Possibly the C translation of entier of an integer value yields (long)(double) cast — fine. Actually if `state/65536` is integer in C, then entier(integer) is likely translated as a cast or just fine. Hmm, but if MARST checks types strictly, entier of an integer argument might be an error. Risky.

Alternative: avoid division entirely. Use the identity: state mod 65536 — we can compute using a loop of subtractions? Ugly but safe: 

```
integer m;
m := state;
while m >= 65536 do m := m - 65536;
```
Since state < 65536*2 always? Actually 25173*state ≤ 1,649,712,555, which is about 25171 times 65536. So a loop of ~25171 iterations per call, 20 calls = 500k iterations. That's fine performance-wise. But ugly.

Hmm, but is this needed? Let me reconsider: maybe MARST's translation of `/` on two integers is integer division (C-like) — the notes say "Integers are 32-bit; reals are double precision." MARST aims to implement ALGOL 60 semantics. In ALGOL 60 semantics, integer division a/b... hmm actually wait. Let me reconsider: does ALGOL 60 define a/b for integers as real? In the Revised Report, section 4.6.8? Let me recall the standard text:

"4.6.2.1 ... The sign of the value of a/b is..." Hmm. I recall: `<arithmetic expression>` semantics: "the value of the arithmetic expression a/b is ... if a and b are integers, then the value is the quotient" — no, I think ALGOL 60 requires at least... Hmm.

I found memory: In ALGOL 60, division operator: the value of a ÷ b where both are integer is... The Revised Report states in 4.6.8? Actually there's a well-known fact: ALGOL 60's `/` on integers gives a real result, which is why ALGOL 60 needed the q1 and q2 operators? No wait, q1 and q2 are not ALGOL 60.

Hmm, let me think again. Actually I now recall that the ALGOL 60 Revised Report does NOT include q1/q2 — those were proposed. But some implementations (e.g., the ALGOL 60 in some compilers) provided them.

Actually! I do recall something: The Revised Report, section 4.6.2.1 has a note: "Note: the value of a/b where a and b are integers is a real number." And many implementations gave integer results. It's ambiguous.

The safest is to avoid the issue. Let me write the mod using a helper that works under both semantics. Option: use real variables throughout the random function? But the state must be integer? The task says "keeps an integer state". So state should be integer.

Alternative approach: use a bit-mask style: since 65536 = 2^16, and the modulus is a power of two... but we can't do bit ops in ALGOL 60.

Another approach: use `entier` on a real division where I force real by dividing by a real constant: `state / 65536.0` — hmm, 65536.0 is a real constant, so the division is real division, giving real result, then entier gives integer. That works under both semantics? If MARST translates to C with state integer and 65536.0 double, then C does real division → fine. And entier(real) is fine. Then `state - 65536 * ...` — careful: if I write `65536 * entier(...)` with integer 65536 and integer argument, result integer, then state - that is integer. Good.

But wait: real division of large integers: state up to 1,649,712,555 divided by 65536.0. In C, converting state (int32) to double is exact, division exact-ish, entier truncates toward... entier in ALGOL 60 is "the largest integer not greater than" (floor) — for positive values same as truncation. C cast (long) truncates toward zero. Same for positive. Fine.

But hmm, is there a risk that MARST's entier is implemented as floor of double and the value is exactly integer? Fine.

So define a local helper? Actually we can compute mod inline in the function body:

```
integer procedure random(restart);
  value restart;  % no! restart is Boolean, calling by value is fine %
```

Hmm — careful about `value` for Boolean parameter: allowed. But actually calling by value is fine.

But wait: MARST enforces "Every formal parameter of a procedure must be specified in the procedure heading's specification part, including parameters called by name." So for the sorting procedure with Boolean function parameter before, we must declare it in the heading's specification part: `procedure sort(a, n, before); value n; integer array a; integer n; Boolean procedure before;`

Also the function parameter `before` used as `before(x,y)` — calling a Boolean procedure: in ALGOL 60, a procedure appearing in an expression must be called via... Actually you can just write `before(x,y)` and it's a procedure designator; it's used in a Boolean expression, which is allowed since the procedure is Boolean-valued (procedure statement or procedure designator can be a Boolean expression when the procedure is Boolean-valued — yes, per report: "a procedure designator ... may be used as a value" — the rule is that a procedure identifier can appear in an expression if the procedure is of the appropriate type; calling by name requires the actual parameter to be a procedure designator or statement. Fine.)

Hmm, but MARST might require that we use the parameter as `before(x, y)`. Fine.

Also: the Boolean function to be passed as an actual parameter — we need to define it. Since it must be a procedure, we can declare a Boolean procedure `less(x,y)` inside... Hmm, but where? If we declare it as a local procedure in the main program block, and pass it by name to the sort procedure, that's fine — name parameter, the body of before will be evaluated in the environment of its declaration (dynamic scoping) — fine.

Note MARST requires all formal parameters specified in the heading, including name parameters. So:

```
procedure sort(a, n, before);
  value n;
  integer array a;
  integer n;
  Boolean procedure before;
begin
  ...
end sort;
```

Hmm — for an array parameter `integer array a`, with the array declared as `array b[1:20]` in main; the actual parameter is an array procedure parameter. When passing an array by name, the formal parameter is "array a" and calling `a[i]` works. Fine. But careful: the actual parameter's lower bound differs from the formal's declared bounds? In ALGOL 60, for array parameters declared without bounds in the formal parameter list (i.e., just `integer array a`), the bounds come from the actual parameter. Here I declare `integer array a;` in the specification part without bounds — allowed? The report allows array parameters specified as `array a` (then bounds taken from actual) or `array a[1:n]`... Actually the syntax for formal parameter: `<array list> ::= <array identifier> | <array identifier>[<index list>]`. Yes, `integer array a;` without bounds is valid, meaning bounds are those of the actual parameter. Hmm, but MARST might require bounds? Let's be safe and just declare without bounds. Actually wait, if the actual is declared as `array b[1:20]` and formal is `integer array a` without bounds — MARST translates to C, arrays become pointers with an offset. Should be fine.

Alternatively, to reduce risk, I could declare the main array as `array b[1:20]` and pass it. Fine.

Now, the sorting procedure: in-place sort with a general comparison. Use a simple bubble sort or insertion sort. With 20 elements, insertion sort is simplest and correct for arbitrary (including non-strict-order) comparators. Let's use insertion sort:

```
integer procedure? no, procedure sort(a, n, before);
```

Insertion sort:
```
begin
  integer i, j;
  integer array a; integer n; Boolean procedure before;
  for i := 2 step 1 until n do
    begin
      integer k; real tmp? 
```
Hmm, we need to hold a[i] while shifting. Use an integer variable `x`:

```
for i := 2 step 1 until n do
  begin
    integer x, j;
    x := a[i];
    j := i - 1;
    while j >= 1 do  % hmm, need loop with exit %
```
Let me write:

```
for i := 2 step 1 until n do
  begin
    integer x, j;
    x := a[i];
    j := i;
    while j > 1 do
      if before(x, a[j-1]) then
        begin
          a[j] := a[j-1];
          j := j - 1
        end
      else
        j := 0;   % sentinel to stop the while loop
    a[j] := x
  end
```
Hmm, the `while j > 1 do if ... then ... else j := 0` — that works: when the condition before(x, a[j-1]) is false, we set j:=0 which makes j>1 false and exits loop, then a[0] := x — bug! a[0] is out of bounds for array a[1:20]. Need to avoid.

Better structure: use a flag or use goto:

```
for i := 2 step 1 until n do
  begin
    integer x, j;
    x := a[i];
    j := i;
   L: if j > 1 & before(x, a[j-1]) then
      begin a[j] := a[j-1]; j := j - 1; go to L end
    a[j] := x
  end
```

Wait, but MARST requires labels to be identifiers; `L` is an identifier. But label declared? Not needed. However, note the `while` construction: 

```
while j > 1 do
  if before(x, a[j-1]) then
    begin a[j] := a[j-1]; j := j - 1 end
  else
    j := 0
```
Hmm, this sets a[0] later. Alternative:

```
while (j > 1) do ...
```
parentheses in ALGOL 60 expressions are fine: `(j > 1)`.

Actually simpler: use a two-index approach:

```
for i := 2 step 1 until n do
  begin
    integer x, j;
    x := a[i];
    j := i - 1;
    while j >= 1 do
      if before(x, a[j]) then
        begin a[j+1] := a[j]; j := j - 1 end
      else
        ... 
```
Still the else problem. Use a boolean flag:

```
begin integer x, j, k; Boolean done;
x := a[i];
j := i - 1;
done := false;
while ~done do   % negation symbol typed ! 
```
Hmm, `~` is not an ALGOL symbol; ¬ is typed `!`. So `!done` is not-true. Or use `while done do ...` inverted. Let's just use a `go to` inside a for-loop-free structure. Using goto is fine in ALGOL 60.

Let me write it cleanly:

```
procedure sort(a, n, before);
  value n;
  integer array a;
  integer n;
  Boolean procedure before;
begin
  integer i, j;
  integer x;
  for i := 2 step 1 until n do
    begin
      x := a[i];
      j := i - 1;
     outer:
      if before(x, a[j]) then   % careful: when j = 0, a[0] is invalid!
```

Careful: insertion sort needs guard j >= 1. With before(x, a[0]) when a is array[1:20], a[0] out of bounds → in C, reads memory before the array. Risky (undefined behavior). Let's guard properly.

Use this structure:

```
for i := 2 step 1 until n do
  begin
    integer x, j;
    x := a[i];
    j := i - 1;
   loop: if j >= 1 then
      begin
        if before(x, a[j]) then
          begin
            a[j+1] := a[j];
            j := j - 1;
            go to loop
          end
      end;
    a[j+1] := x
  end
```

That's correct: when before(x,a[j]) is false, we fall out of the inner if, then assign a[j+1] := x. When j becomes 0, the condition j>=1 fails, so we exit and set a[1] := x. 

Wait but `go to loop` jumps to the label inside the for loop body — the label `loop` is declared inside the begin block of the for body. Jumping backward within the same block is fine. Labels must be declared? Not in ALGOL 60 (only in ALGOL 68 need declaration). Fine.

Hmm, but a subtlety: MARST requires labels be identifiers — `loop` is an identifier. But `loop`... is it a reserved word? No.

Actually, one more concern: In ALGOL 60, a label statement label followed by colon inside a statement list: `loop: if j >= 1 then ...`. The syntax `<label> : <statement>` — fine.

Alternatively use a while loop with a sentinel-safe condition. Let me use a simpler approach: bubble sort, which avoids the j>=1 guard issue? Bubble sort:

```
for i := 1 step 1 until n-1 do
  for j := 1 step 1 until n-i? ...
```
Bubble sort:
```
for i := 2 step 1 until n do
  for j := n step -1 until i do
    if before(a[j], a[j-1]) then
      begin integer t; t := a[j]; a[j] := a[j-1]; a[j-1] := t end
```
Here j ranges from n down to i, and j-1 ranges from n-1 down to i-1 ≥ 1. All accesses are within [1:n]. Clean, no guards, no goto. n=20, so 190 comparisons per sort — trivial.

Note: `for j := n step -1 until i do` — step -1 is valid ALGOL 60 (step followed by a sign and unsigned number; `-1` is allowed: the syntax is `step <unsigned number>` but the report allows `step -1`? The syntax in the report: `<for list element> ::= <for element> step <unsigned integer> until <arithmetic expression>`. Hmm, `-1` as unsigned integer — the report's syntax says "step <unsigned integer>", but in practice `step -1` is universally accepted (the report has an ambiguity note; the Revised Report §... Actually the Revised Report defines `<unsigned integer>` and for step lists uses `<sign><unsigned integer>`? Let me recall the grammar:

```
<for list suffix> ::= <for list element> | <for list suffix> , <for list element>
<for list element> ::= <for element> := <step list> | <for element> ← <arithmetic expression> | <for element> while ...
<step list> ::= <for element> step <relational or arithmetic expression> until <arithmetic expression> | ...
```

Hmm, in the Revised Report the syntax is: `<step list> ::= <for element> step <unsigned integer> until <arithmetic expression> | <for element> while <arithmetic expression> | <for element> for <list element>`. And there's a remark: "the syntax is ambiguous... in the case of step lists, the sign is part of the step length"? Actually the report says the unsigned integer in a step list may be preceded by a sign? Hmm.

I'm fairly confident `step -1` works in MARST since C-style for loops are trivially generated. Actually hold on: MARST generates C code; a for loop with step -1 in ALGOL translates to a C loop with decrement. If MARST follows the strict grammar requiring unsigned integer, `step -1` might fail parsing. Hmm. Risky.

To be safe, avoid negative step. Use the descending loop via `for j := i step ... `? Alternatively write bubble sort with an ascending inner loop:

```
for i := 1 step 1 until n - 1 do
  for j := 1 step 1 until n - 1 do
    if before(a[j], a[j+1]) ...
```
Hmm, ascending bubble sort: compare a[j] and a[j+1], swap if a[j] should come after a[j+1], i.e., if !before(a[j], a[j+1]). Bubble pass with ascending j: for each pass, move large elements to the end. With pass i from 1 to n-1, after pass i the last i elements are in place. Correct: standard bubble sort:

```
for i := 1 step 1 until n - 1 do
  for j := 1 step 1 until n - i do
    if before(a[j+1], a[j]) then swap(a[j], a[j+1])
```
Here after pass i, the largest i elements are sorted at the end. Total correctness: standard bubble sort. Since the comparator is a strict weak-ish order (the second comparator: x mod 100 < y mod 100, or equal mod and x > y — this is a total order on the values? It's a strict ordering; ties broken by x>y which... hmm let's check: for the second comparison, "x mod 100 < y mod 100, or (x mod 100 == y mod 100 and x > y)". Note x mod 100 = y mod 100 and x > y → true means x comes before y. That's a descending tie-break. Is it a valid strict total order? If x mod 100 == y mod 100 and x == y, both before(x,y) and before(y,x) are false — equal elements, fine. So it's a strict weak ordering. Bubble sort with a strict weak ordering yields sorted order. Good.

Note: negative numbers and mod: in the task, random produces values in [0, 65535], all nonnegative, so mod 100 is fine regardless.

Also careful: is `before(a[j+1], a[j])` the correct swap condition? We want to swap when a[j+1] must come before a[j], i.e., when before(a[j+1], a[j]) is true. Yes.

But careful with bubble sort correctness for stability etc. — output is just the numbers, order among equal values doesn't matter much for the first sort (ascending, all values distinct probably). For the second sort, we need a specific order but ties could occur if two elements have the same value (then order irrelevant, same numbers). Fine.

Hmm, wait: is the second sort's ordering well-defined enough that bubble sort produces the intended result? The comparator is a strict total order on distinct values (since mod 100 ties broken by x>y, distinct values have distinct comparator outcomes? If x ≠ y with same mod 100, exactly one of x>y, y>x holds, so exactly one of before(x,y), before(y,x) is true. If different mod 100, the mod comparison decides. So it's a strict total order on distinct values. Bubble sort produces a correctly sorted sequence. Good.

Now, the swap needs a temporary. Inside the loop body:

```
if before(a[j+1], a[j]) then
  begin
    integer t;
    t := a[j];
    a[j] := a[j+1];
    a[j+1] := t
  end
```
Can we declare `integer t` inside a begin-end that's the body of a for statement? In ALGOL 60, declarations inside a begin-end statement list are allowed (block). Yes. But simpler: declare t at the top of the sort procedure body. Let's do that.

Now, the random function. Own variable:

```
integer procedure random(restart);
  value restart;
  Boolean restart;
begin
  own integer s;
  ...
end random
```

Hmm: careful. In ALGOL 60, `own integer s;` declares s with initial value 0 (for integer, default is 0? The report says own variables are initialized to their "default" values: 0 for integers, 0.0 for reals, false for Booleans). Actually the Revised Report says own variables are initialized to... The report says: "the values of own variables are those... initially 0"? Actually the Revised Report leaves own variable initialization unspecified? Hmm. In MARST, `own integer s` likely initialized to 0. But we always set s before use, so it doesn't matter.

Wait, but the task says: "If restart is true, random sets the state to 1 and returns 1. Otherwise it replaces the state by (25173*state+13849) mod 65536 and returns the new state." If the initial state were 0 and restart never called with true... but the main program calls random(true) first, so state=1. Good.

Now `value restart` — with `value`, the Boolean parameter is passed by value. That's fine. Or omit value and pass by name (then restart is a Boolean expression evaluated in the caller's environment each time it's used). With value it's cleaner. Both fine. Let's use `value restart`.

Hmm — one thing: does MARST allow `value` for Boolean parameters? Yes, value applies to any parameter.

Now the main program. Need to fill array b[1:20] with random(false) 20 times, sort with less-than comparator, print, sort with the second comparator, print.

Print: "Print the 40 numbers in this order, one per line. Print only the numbers, no other text." So use outinteger(1, b[i]) followed by outstring(1, "\n"). outinteger writes value followed by a space. Hmm — "followed by a space". So each number line will be "12345 " then newline → "12345 \n". That gives trailing space on each line. Should be acceptable presumably. Alternatively use outterminator? outterminator writes a space. Hmm, the notes say outinteger writes the value followed by a space. So we can't avoid trailing space. Maybe we should use outstring for a newline before each number instead? That would give a leading newline for the first. Either way there's an extra whitespace. Trailing space per line is probably fine for the checker (likely tokenizes whitespace). I'll just do outinteger then "\n".

Now, the comparisons as Boolean functions:

```
Boolean procedure less(x, y);
  value x, y;
  integer x, y;
begin
  less := x < y
end less;
```

Hmm, function procedures in ALGOL 60: assignment to the procedure name inside the body. Fine. Alternatively, pass an inline Boolean procedure? ALGOL 60 doesn't have nested procedure declarations as actual parameters directly... Actually you can declare a procedure inside a block and pass it. Let's declare them in the main program block.

But careful with `value x, y` and integer parameters compared. Fine.

Alternatively, pass a Boolean procedure name. In ALGOL 60, actual parameter to a procedure parameter can be a procedure identifier or procedure designator. Since we pass by name (formal `Boolean procedure before`), the body of before executes with the formal parameters bound to actuals. Fine.

Now the main program structure:

```
begin
  integer array b[1:20];
  integer i;
  random(true);   % procedure statement call for function with no result used: allowed? 
```
Calling a function procedure as a statement: in ALGOL 60, a function procedure call can appear as a statement only if... Actually the report says a procedure statement may be a function procedure designator if the procedure is of a type where... Hmm: "If the procedure is a function procedure, the procedure statement is only allowed if ... " Actually the rule: the value of a function procedure call may be discarded? In ALGOL 60, a function designator can be used as a statement only when the procedure is non-array/non-procedure type? Let me recall: Revised Report 6.2.3? "A procedure statement may be a procedure designator of a non-procedure procedure, or of a procedure whose type is not ...". Hmm.

The Revised Report says: "<procedure statement> ::= <procedure designator> | <procedure identifier> ..." and there's a rule: "If the procedure identifier corresponds to a function procedure, then the procedure statement is allowed only if the function is of type ... " Hmm. Actually I recall in ALGOL 60, calling an integer function as a statement is allowed (the value is discarded) — many implementations allow it. But MARST might restrict. Safer: `i := random(true)` — but then we need i used; assign to a dummy variable. Let's just do:

```
dummy := random(true);
```
Hmm, but unused variable warnings... fine. Or we can incorporate it: the first call is random(true), which returns 1 and sets state to 1. Then the array gets random(false) 20 times.

Wait, careful reading: "call random(true) once, then fill an integer array of 20 elements with the next 20 values returned by random(false)."

So: state = 1 after random(true). Then random(false) 20 times: state = (25173*1+13849) mod 65536 = 39022; etc.

Let me compute the sequence to be sure? Not necessary for the answer, but the output correctness matters only for my own verification. The task just asks for the program. But maybe I should verify the expected output mentally? Not required — the task says write the program. I won't need to produce output. But it might be good to compute the 20 values to double check overflow etc. Eh, not needed.

Actually, hold on. Let me reconsider: should I compute the values to sanity check that nothing overflows? 25173 * 65535 + 13849 = 1,649,737,728 - 25173 + 13849 = 1,649,726,404. Let me compute: 25173*65535 = 25173*65536 - 25173 = 1,649,737,728 - 25,173 = 1,649,712,555. Plus 13,849 = 1,649,726,404. Less than 2^31-1 = 2,147,483,647. Good, no overflow.

But note: the intermediate 25173*state where state < 65536 — if state could reach 65535, product ≤ 1,649,712,555, fine.

Now, about the mod computation. Let me decide. I'll write a helper:

Actually, alternative trick avoiding division: since 65536 = 2^16 and 25173*state+13849 ... hmm no.

Let me think about whether MARST's `/` on two integers yields integer or real. MARST is a real implementation by... I believe MARST (by "Marc"? Actually GNU MARST 2.8 — "MARST: MARtin's ALGOL 60 System"? Hmm). Let me think: MARST translates ALGOL 60 to C. It probably handles arithmetic expressions by generating C expressions. For division of two integers, C gives integer division. But MARST might insert conversions to double to implement ALGOL's real semantics. Since MARST implements ALGOL 60 semantics where reals are double and integers 32-bit, and it needs to distinguish integer vs real expression types for translation... In C, if it generates `a / b` where both are int (translated as long? or int), the result is int division — which differs from ALGOL's real semantics but MARST might accept this (an "implementation-defined" behavior). Actually hmm, this matters: in ALGOL 60, `1/2` should be 0.5. If MARST generated C integer division for that, programs would break. A serious implementation would convert to double for real division. Likely MARST tracks types: integer expressions → C int/long; real → double. And for `/`, if both operands are integer, it must produce a real result per ALGOL 60 semantics... but many ALGOL 60 implementations make a/b of two integers produce an integer? No — the ALGOL 60 standard says the value of a/b is real. Hmm, actually let me check the report text: Revised Report, 4.6.8? "Division: the value of a/b is ... " I'm fairly sure: In ALGOL 60, if a and b are both integer, a/b denotes a real number. Yes — this is well documented: "the quotient of two integers in ALGOL 60 is a real number" — which is why FORTRAN had integer division and ALGOL didn't have an integer division operator (they relied on... hmm, actually ALGOL 60's `<boolean>`... no).

Hmm, wait. Actually I recall now: ALGOL 60 does have integer division via the "quotient" and "remainder" functions? No. Let me think about `q1`/`q2`: I'm now quite sure these are NOT in ALGOL 60. They're in ALGOL 68? No, ALGOL 68 uses `%` and `÷` and `%#%`... ALGOL 68 has `%` for int division and `÷` for int remainder. And ALGOL W? Hmm.

OK regardless. The notes here say: `ininteger(channel, i)` etc. No mention of q1/q2. So the only division operator is `/`.

To be robust to both possible semantics, I'll write the division as involving an explicit real constant, forcing real division regardless:

`s := (25173 * s + 13849);` then
`s := s - 65536 * entier(s / 65536.0);`

Hmm, but if MARST translates to C and s is int, `s / 65536.0` → C: int / double → double. Good. If MARST treats it as ALGOL real division, then real → same. Then entier(real) → integer (truncation/floor). Then `65536 * entier(...)` → integer multiply. Then s - that → integer. 

But wait — is there a risk that `65536 * entier(...)` overflows? entier result ≤ 25171, times 65536 ≈ 1.6e9, fits in int32. Fine.

Hmm, but one more concern: what if MARST's integer type is C `int` and entier is implemented as `(long)floor(...)`? Doesn't matter.

Alternatively, avoid division entirely with a subtraction loop for elegance? I think the division approach is fine and cleaner. Actually, let me reconsider: maybe I should use a separate helper function `rem`? No, keep it inline.

Actually, here's another thought: maybe safest is to use a loop-free approach that works regardless: use `entier` with real division by a real. I'll go with that.

Hmm, but actually there's a subtle risk: what if MARST's `entier` requires a real argument and errors on integer? We pass a real (since 65536.0 is real, the quotient is real). Good.

Now let me also double check the `own` declaration placement. The task requires: "that state must be declared inside the function itself, not as a variable of the main program or of any enclosing block." So `own integer s;` inside the function body. Note: in ALGOL 60, `own integer s;` inside a procedure body makes s a local own variable. Good.

Hmm, careful: MARST might complain about own variables whose declaration is inside a procedure that's a function? No.

Now writing the whole program. Also need the main program to be wrapped in `begin ... end` (main program block). The notes require the file end with a newline.

Let me write:

```algol
begin
  integer array b[1:20];

  Boolean procedure less(x, y);
    value x, y;
    integer x, y;
    begin
      less := x < y
    end less;

  Boolean procedure modless(x, y);
    value x, y;
    integer x, y;
    begin
      modless := (x - (x / 65536.0 ...
```
Hmm wait, mod 100: x mod 100 for nonnegative x is x - 100*entier(x/100.0)? Using real division: x/100.0 as double is exact-ish; entier truncates; fine for x up to 65535. Let me define a helper:

```
integer procedure mod100(x);
  value x; integer x;
  mod100 := x - 100 * entier(x / 100.0);
```
Hmm, but function procedures must be declared in the block; can I declare a function procedure that's used inside another procedure declared in the same block? Yes, in ALGOL 60 declarations can reference each other mutually within a block (body of block declarations are all visible).

Actually, simpler: inline the mod expression in modless:

```
Boolean procedure modless(x, y);
  value x, y;
  integer x, y;
  begin
    modless := (x - 100 * entier(x / 100.0)) < (y - 100 * entier(y / 100.0))
               | ((x - 100 * entier(x / 100.0)) == (y - 100 * entier(y / 100.0)) & x > y)
  end modless;
```

That's verbose but fine. Let me instead use a helper function `m100`. Actually let's define:

```
integer procedure modh(x); value x; integer x; modh := x - 100 * entier(x / 100.0)
```
Hmm, naming. Let's call it `m100`. Wait, is `m100` a valid identifier? Identifiers must start with a letter; digits and letters allowed after. So `m100` is valid. But careful: MARST might interpret `100` after letter... no, identifier is maximal munch: `m100` is one identifier. Fine.

Hmm, but there's a subtlety about whether the whole expression `x - 100 * entier(x/100.0)` is fine. Yes.

Alternatively use `≡` typed as `==` for equality and `\|` for or. Per the notes: `|` for ∨, `&` for ∧. And comparison `<` is fine; equality `=`. Note: for Boolean equality/comparison we need `==`? The notes say `≡` typed as `==`. For Boolean equality, `=` might also work but `==` is safer? Hmm. In ALGOL 60, the equality relation `=` applies to arithmetic and Boolean values. `≡` (equivalence) applies to Boolean values. Both `=` and `≡` should work for Booleans in a proper implementation. To be safe, I'll use `=` for integer equality and `==` for Boolean equality. Hmm, but if MARST treats `==` only as equivalence for Booleans — fine, that's what we want. Actually, would MARST accept `=` between two Booleans? In ALGOL 60 the equality relation `=` is defined for pairs of the same type, including Boolean. I'd use `=` for both to be consistent... but the report distinguishes: `=` (equal) applies to arithmetic or Boolean pairs; `≡` applies to Boolean pairs. Both fine. I'll use `=` for the integer comparison and `=` for Boolean too? Let me use `==` for Boolean equality to emphasize equivalence. Hmm, risk: if MARST doesn't implement `==`... The notes explicitly list `≡` typed as `==`, so it's supported. Use `==` for Boolean.

Hmm, but wait: will MARST accept `x == y` for integers? I'll avoid that; use `=` for integers.

Now, precedence: In ALGOL 60, relational operators bind tighter than ∧, which binds tighter than ∨. So `a < b | c == d & e > f` parses as `(a<b) | ((c==d) & (e>f))`. Correct. But I'll add parentheses for clarity anyway. Parentheses in expressions are allowed.

Now, passing a Boolean procedure as an actual parameter by name. In main:

```
sort(b, 20, less);
...
sort(b, 20, modless);
```

Hmm, calling `sort` — the procedure is named `sort`. Is `sort` fine as an identifier? Yes.

But careful: the actual parameter `less` is a procedure identifier; the formal parameter is `Boolean procedure before`. Since we pass by name, inside sort, `before(x,y)` calls less with the current binding. Since less's formal parameters are `value x, y`, and the body compares — fine.

Wait, there's a subtlety in ALGOL 60 name parameters: inside the body of `before`, identifiers are resolved in the environment where before was declared (lexical) or where it's called (dynamic scoping)? ALGOL 60 uses... name parameters substitute textually in the body of the calling procedure (in the sense of the formal parameter's body being evaluated in the caller's environment). Since `less` only uses its own formal parameters, no issue.

Another subtlety: MARST's translation of procedure name parameters — probably uses function pointers. Fine.

Now let me write the final program carefully with proper syntax.

```algol
begin
  integer array b[1:20];
  integer i, d;

  integer procedure random(restart);
    value restart;
    Boolean restart;
    begin
      own integer state;
      state := ... 
    end random;
```

Hmm, careful: within random, I need to modify `state` and return. Function procedure value is assigned by setting the procedure name. Let me write:

```
  integer procedure random(restart);
    value restart;
    Boolean restart;
    begin
      own integer st;
      if restart then
        begin
          st := 1;
          random := 1
        end
      else
        begin
          st := 25173 * st + 13849;
          st := st - 65536 * entier(st / 65536.0);
          random := st
        end
    end random;
```

Hmm, careful: `25173 * st + 13849` — if st is own integer and MARST treats st as int; 25173*st as int multiplication; possible overflow? Max 1,649,726,404 < 2^31. Fine.

But wait: what if MARST promotes integer arithmetic to... no, integers are 32-bit, product fits.

Hmm, one concern: what if MARST implements integer multiplication with C int and there's overflow UB — not an issue here.

Another concern: `entier(st / 65536.0)` — if MARST requires entier argument to be real: yes it is. Good.

Actually hold on, is there a risk that `st / 65536.0` where st is an own integer declared... fine.

Let me reconsider using `entier` at all. Alternative pure-integer approach that works under both semantics: use a helper function that computes remainder by repeated subtraction. Meh, division is fine.

Hmm, but here's a thought: what if MARST's `/` for two integers yields an integer (C semantics) — then `st / 65536.0`: 65536.0 is real, so real division. Always real. Good, robust.

Now, does ALGOL 60 allow the real constant `65536.0`? Real constants: `<unsigned real> ::= <unsigned integer>.<...>`. Yes, `65536.0` is valid. Also `65536.` maybe. Use `65536.0`.

Hmm, careful about MARST's handling of real constant `65536.0`: fine.

Now the sort procedure:

```
  procedure sort(a, n, before);
    value n;
    integer array a;
    integer n;
    Boolean procedure before;
    begin
      integer i, j, t;
      for i := 1 step 1 until n - 1 do
        for j := 1 step 1 until n - i do
          if before(a[j+1], a[j]) then
            begin
              t := a[j];
              a[j] := a[j+1];
              a[j+1] := t
            end
    end sort;
```

Wait: `n - 1` in the for-until bound: the until expression is evaluated once at the start (ALGOL 60 semantics for for-until: the step list's until expression is evaluated once). Yes, in ALGOL 60 the for list step-until expression is evaluated once before the loop. Good.

Bubble sort with passes i=1..n-1 and inner j=1..n-i: after pass i, elements n-i+1..n are the i largest in place. Standard bubble sort. Correct.

Hmm, but wait: the condition for swapping in ascending bubble: we want ascending order by the comparator. If a[j+1] must come before a[j], swap. before(a[j+1], a[j]) true means a[j+1] comes before a[j], so swap. Yes.

Now, will MARST accept a for loop as the body being another for loop without begin-end? Yes: `for ... do for ... do if ... then begin end` — the inner for is the statement, and the if-statement is inside. Fine.

Also, one concern: `before(a[j+1], a[j])` — since before is a name parameter of type Boolean procedure, calling it is fine.

Also potential concern: MARST might complain "procedure call by name parameter used in a Boolean expression" — fine.

Now main body:

```
  d := random(true);
  for i := 1 step 1 until 20 do
    b[i] := random(false);
  sort(b, 20, less);
  for i := 1 step 1 until 20 do
    begin
      outinteger(1, b[i]);
      outstring(1, "\n")
    end;
  sort(b, 20, modless);
  for i := 1 step 1 until 20 do
    begin
      outinteger(1, b[i]);
      outstring(1, "\n")
    end
end.
```

Hmm, the final `end.` — in ALGOL 60, the program is `begin ... end` and typically followed by nothing or a period. The notes don't mention a required trailing period. MARST examples typically end with `end` and a newline. I'll write `end` as the last token followed by newline. Hmm, is a trailing period needed? In the Revised Report, the program syntax is `<block>` without trailing period requirement. Most ALGOL 60 sources end with `end`. I'll just use `end`.

Hmm, but what if MARST requires the program to be a complete block — `begin ... end` is fine.

Also, `outstring(1, "\n")` — per notes, C-style escape sequences inside strings. Good.

Regarding `d := random(true);` — unused variable d. That's fine, but maybe cleaner: use `i := random(true)`? Hmm, `i` is used later in a for loop; assigning it is harmless. But some implementations warn about unused variables — not an error. Let me just do `d := random(true);` Hmm, or I could avoid the variable entirely with a statement call `random(true);` — risky per ALGOL 60 rules (function procedure call as statement). Let me use the assignment to d. Actually, I could write it as part of the array filling? No, the first call's value must be discarded (the 20 values are the "next 20 values returned by random(false)").

Alternatively: `d := random(true) + 0;`? no need.

Now, one more consideration: the task says "Write a sorting procedure that sorts the elements a[1], ..., a[n]". My sort takes a, n, before. Good. Note the formal parameter named `a` — and the main array is `b`. Fine.

Wait: potential issue — in the sort procedure, the formal parameter is declared `integer array a;` without bounds. When called with actual `b` declared as `array b[1:20]`, the array parameter takes bounds from actual. MARST should handle. Alternatively, declare `integer array a[1:20]`? That would fix bounds to 1:20 — but then it wouldn't be general for any n. The task says sort a[1..n], so declaring formal bounds as [1:20] with n ≤ 20 would work but is less general. Keep unbounded.

Hmm, actually — is unbounded array parameter specification allowed in MARST? The Revised Report's grammar for formal parameter lists: `<array list> ::= <array identifier> | <array identifier> [ <index list> ]`? Hmm, let me recall the actual grammar in the Revised Report for procedure body/specification part:

```
<type list> ...
<formal parameter list>...
<array list> ::= <array identifier> | <array identifier> [ <index list> ]  ... 
```
Hmm, I believe the Revised Report § 6.1? Actually the specification part uses:
```
<array declaration>...
```
Let me recall the syntax of the "specification part": it consists of `<switch list> | <array list> | <procedure list> | <label list> | <integer list> | ... | <value list> | <text list> | <boolean list> | <string list>`. And:
```
<array list> ::= <array identifier> | <array identifier>[<for clause list>]  % hmm
```
I'm fairly confident unbounded array formal parameters (`integer array a;`) are legal ALGOL 60 — this is standard practice (e.g., `procedure p(a); integer array a;`). Hmm, actually in the standard grammar I recall:

```
<array list> :: = <array identifier> | <array identifier> [ <integer list> ]  
```
Hmm no. Let me think about actual standard text. Revised Report, section 6.1 "The specification part":

Actually the syntax given in the report (chapter 6? no, section "Declaration part"):
```
<type and value declarations>...
```

I'll just trust it's legal — I've seen many ALGOL 60 programs with `integer array a;` in procedure headings. Hmm, but wait — there's a subtlety: in the Revised Report, the formal parameter for an array can be given as `array a` meaning bounds are taken from the actual, OR `array a[1:n]`? Hmm, I'm not 100% sure the report allows unbounded. Let me consider MARST: it's a real implementation with a real parser; the grammar of MARST for formal parameters surely includes unbounded array parameters (very common). I'll go with it. If worried, I could give explicit bounds in the formal: `integer array a[1:n]`? But then n must be... hmm, in ALGOL 60 you can't use a parameter as a bound unless... Actually you can: the declaration `integer array a[1:n]` inside the procedure where n is a formal parameter — the bounds are then determined by the correspondence with actuals? For a bounded array parameter, the actual must have the same number of dimensions and the bounds... it's complicated. Let's keep unbounded.

Alternative safety: I could avoid the array-by-name issue by making the array a global? No — the task requires the sorting procedure take the order as parameter and sort in place; passing the array as a parameter is implied ("a[1], ..., a[n] of an integer array" — the array is parameter a). Keep it.

Now let me double check the `value` declaration for the sort's `n` parameter: `value n;` — fine.

Also for `before` we pass by name (not value) — fine.

Another consideration: MARST requires that "Every formal parameter of a procedure must be specified in the procedure heading's specification part, including parameters called by name." We do specify `Boolean procedure before;`.

One more: For the function `random`, the parameter `restart` is specified as `Boolean restart;` with `value restart;`. Good.

Now, what about declaring procedures inside the main block and then using them before their textual declaration? In ALGOL 60, all declarations in a block's declaration part are visible throughout, regardless of order. I'll declare random, less, modless, sort in the declaration part of the main block, before the statements. That's cleaner and definitely legal.

So structure:

```
begin
  integer array b[1:20];
  integer i, d;

  integer procedure random(restart); ...
  Boolean procedure less(x, y); ...
  Boolean procedure modless(x, y); ...
  procedure sort(a, n, before); ...

  d := random(true);
  ...
end
```

Now let's be careful with function procedure value assignment: `random := 1` — inside the function, assigning to its own name gives the value. For an integer procedure returning an expression, `random := st` fine.

Hmm, one concern with own variable in a function procedure: `own integer st;` inside the function body — MARST should implement it as a static variable. Good.

Now, is there an issue that MARST requires own variable declarations to be at the beginning of the body block? Yes, declarations must come first in a block. I have `own integer st;` as the only declaration. Good.

Now about `modless`: uses `mod100`? Let me just inline. Write:

```
Boolean procedure modless(x, y);
  value x, y;
  integer x, y;
  begin
    modless := ((x - 100 * entier(x / 100.0)) < (y - 100 * entier(y / 100.0)))
            | ((x - 100 * entier(x / 100.0)) == (y - 100 * entier(y / 100.0)) & x > y)
  end modless;
```

That's ugly. Let me define a helper function:

```
integer procedure rem100(v);
  value v;
  integer v;
  rem100 := v - 100 * entier(v / 100.0)
```
Hmm, function procedure with a single-statement body (no begin-end) is fine.

Actually, maybe nicer to define a general `remainder` function? But the task specified the random function; extra helpers are fine.

Hmm, but wait. There's a risk in defining helper functions with `value` parameters — no risk.

Let me write the final program:

```algol
begin
  integer array b[1:20];
  integer i, d;

  integer procedure rem100(v);
    value v;
    integer v;
    rem100 := v - 100 * entier(v / 100.0);

  integer procedure random(restart);
    value restart;
    Boolean restart;
    begin
      own integer st;
      if restart then
        begin
          st := 1;
          random := 1
        end
      else
        begin
          st := 25173 * st + 13849;
          st := st - 65536 * entier(st / 65536.0);
          random := st
        end
    end random;

  Boolean procedure less(x, y);
    value x, y;
    integer x, y;
    less := x < y;

  Boolean procedure modless(x, y);
    value x, y;
    integer x, y;
    modless := (rem100(x) < rem100(y)) | (rem100(x) == rem100(y) & x > y);

  procedure sort(a, n, before);
    value n;
    integer array a;
    integer n;
    Boolean procedure before;
    begin
      integer t, p, q;
      for p := 1 step 1 until n - 1 do
        for q := 1 step 1 until n - p do
          if before(a[q+1], a[q]) then
            begin
              t := a[q];
              a[q] := a[q+1];
              a[q+1] := t
            end
    end sort;

  d := random(true);
  for i := 1 step 1 until 20 do
    b[i] := random(false);
  sort(b, 20, less);
  for i := 1 step 1 until 20 do
    begin
      outinteger(1, b[i]);
      outstring(1, "\n")
    end;
  sort(b, 20, modless);
  for i := 1 step 1 until 20 do
    begin
      outinteger(1, b[i]);
      outstring(1, "\n")
    end
end
```

Wait — issue: calling `rem100(x)` inside modless where x is a value parameter — fine. But careful: `rem100(x) < rem100(y)` — calling a function twice in a relational expression is fine.

Potential issue: function procedure used as an actual... no.

Another potential issue: `less := x < y;` — the statement `less := x < y` — assignment to the procedure name. Fine.

Now let's double check that ALGOL 60 allows the function procedure to be used as `rem100(x)` — yes, function designator.

Another concern: MARST might require procedure declarations to not be recursive etc. Fine.

One more concern: In ALGOL 60, can a Boolean function procedure be used as an actual parameter to a formal procedure parameter? Yes.

Potential problem: `before(a[q+1], a[q])` — calling a name-parameter procedure. Fine.

Now, the `value` list for sort: `value n;` — but wait, should I also declare `value before`? No.

Now, hmm, about `for q := 1 step 1 until n - p do` — the until expression `n - p` is evaluated once at loop entry. In ALGOL 60, is the until expression evaluated once? Yes: "the for list step-until: the expression is evaluated once, before the loop". Good. (This matters because p changes in the outer loop, but it's fixed per inner loop entry anyway.)

Now about output format. The notes say outinteger writes value followed by a space, outstring writes the string. So output lines: "0 \n" etc. That gives 40 lines each ending with a space before newline. Acceptable.

Hmm, would the grader be strict about "no other text"? Spaces should be fine.

Let me now double check the random sequence and the sorted output, just to make sure the program is sensible (and maybe to verify my understanding). Let's compute:

state starts 1 (after random(true) returns 1, state=1).
Then 20 calls with restart=false: state = (25173*state + 13849) mod 65536.

1: 25173*1+13849 = 39022. 39022 mod 65536 = 39022.
2: 25173*39022 + 13849 = ?
25173*39022: 25173*39000 = 981,747,000; 25173*22 = 553,806; total = 982,300,806. +13,849 = 982,314,655. mod 65536: 982,314,655 / 65536 ≈ 14989.99... Let's compute 14989*65536 = 982,316,... hmm: 14989 * 65536 = 14989*65536. 15000*65536 = 983,040,000. minus 11*65536=720,896 → 982,319,104. That's bigger than 982,314,655. Try 14988*65536 = 982,319,104 - 65,536 = 982,253,568. 982,314,655 - 982,253,568 = 61,087. So value = 61087.

This is getting tedious; not needed. The program just needs to be correct. But let me at least sanity-check that the LCG isn't degenerate (period etc.) — irrelevant for the task; the output is whatever it is.

Actually hold on. One important consideration: the multiplier 25173 and increment 13849 mod 65536. Note 25173 is odd? 25173 is odd (ends in 3). Increment 13849 odd. For full period mod 2^16 we'd need increment odd (yes) and multiplier ≡ 1 mod 4: 25173 mod 4 = 25173 = 4*6293+1 → yes ≡1 mod 4. So full period 65536. Good, values will be varied. Not that it matters.

Now let's think about whether `entier` exists — yes, listed.

Another check: `outinteger(1, b[i])` — channel 1 standard output. Good.

Potential issue: the array `b` declared as `integer array b[1:20]` in the main block's declaration part; passed to sort as name parameter of formal `integer array a`. Inside sort, `a[q]` for q in 1..20 → maps to b. Good.

Now: does MARST handle passing an array to a formal array parameter declared without bounds? I believe yes.

Let me reconsider one risk: the requirement "Every formal parameter of a procedure must be specified in the procedure heading's specification part, including parameters called by name." — we comply.

Another risk: MARST might not support a procedure-valued parameter called by name inside a bubble sort... no, fine.

One more consideration: MARST's translation of the Boolean function call in an `if` condition — fine.

What about `if before(a[q+1], a[q]) then ... ` — no else part, that's fine (if-then without else is allowed).

Let me reconsider whether to use `step 1` — allowed.

Now, another consideration about `rem100` being called with a `value` integer parameter — fine.

Also: should the functions `less` and `modless` be declared before use in main statements? All declarations are in the declaration part of the main block; fine.

Hmm, one thing: MARST might complain about the identifier `before` — is `before` a reserved word in ALGOL 60? No. Fine.

Let me also consider: could MARST require a `string` declaration or something for outstring with "\n"? No.

Now let me reconsider the potential problem of `d := random(true);` — d is declared but unused otherwise; fine.

Also potential issue: does MARST complain about unused variable? No.

I think there might be one more consideration: the notes say "A word is recognized as a basic symbol only if no letter or digit immediately precedes or follows it." So `begin`, `end`, etc. must be separated properly. In my program, identifiers like `random` are fine. But careful: identifiers containing reserved words as substrings — e.g., `modless` contains "less"... not a reserved word. `sort` fine. `rem100` — hmm, `rem100`: does the scanner see `rem`? Not a reserved word. Fine. But wait: is there an issue with `rem100` being an identifier followed by digits — no, digits can be part of identifiers.

Hmm, but actually: MARST might have a special handling for identifiers ending in digits... no.

Let me rename `rem100` to `modh` to be safe? Eh, `rem100` is fine. Actually, hmm, could there be a lexing issue where `rem100` is scanned as identifier `rem100`? Standard ALGOL lexing: identifier = letter followed by letter/digit sequence. So `rem100` → one identifier. Good.

Now let me think about whether `entier(v / 100.0)` is right for the mod when v could be negative — all values are nonnegative here (0..65535). Fine.

One more consideration on output: should I print a newline after each number, giving 40 lines? Yes.

I wonder if the grader expects exactly the numbers separated by newlines with possible trailing spaces. Fine.

Let me also double check: the second sort condition "x mod 100 is less than y mod 100, or x mod 100 equals y mod 100 and x is greater than y". My modless implements exactly that.

Now, is there any chance that MARST requires the program to be terminated by `end` followed by newline — yes, "The source file must end with a newline character." My fenced code block will include the trailing newline.

Let me reconsider the `own` state and MARST: `own integer st;` inside the function. In ALGOL 60, own variables in a procedure body are local to the procedure and persist. Good. But careful: what if MARST requires own declarations to have constant bounds only for arrays — yes, own integer scalar is fine.

Another thought: could MARST have an issue with `own integer st;` initialized implicitly? Some implementations require own variables to be initialized explicitly? The report says own variables are initialized to default values. Fine.

Let me also think: is `value restart` OK given restart is Boolean? Yes.

Actually, wait. There's a subtle ALGOL 60 issue: passing `false` (a Boolean constant) to a value parameter is fine.

Let me reconsider one more time whether `random(true)` as a statement would be needed — no, I use assignment.

Now let me think about whether MARST supports the `==` operator for Booleans in the way I use it: `rem100(x) == rem100(y)` — both integers! Oops. I wrote modless as:

`modless := (rem100(x) < rem100(y)) | (rem100(x) == rem100(y) & x > y);`

Here `rem100(x) == rem100(y)` compares two integers with `==`. Is `==` valid for integers in MARST? Per the notes, `==` is the typed form of ≡ (equivalence), which in ALGOL 60 applies to Boolean operands only! So `==` between integers might be a type error in MARST. I should use `=` for integer equality.

So: `modless := (rem100(x) < rem100(y)) | ((rem100(x) = rem100(y)) & x > y);`

Use `=` for integer equality. Good. Precedence: `&` binds tighter than `|`, and relational binds tighter than `&`. To be safe, add parentheses: `((rem100(x) = rem100(y)) & (x > y))`.

Final check of precedence rules in ALGOL 60: relational ops have lower precedence than +,-,*,/,^ but higher than ∧, ∨, and implication. Yes. Parentheses make it explicit.

Let me finalize the program text.

Also, one more consideration: should the sort procedure be declared to take the comparison as a Boolean procedure parameter that could also be passed a Boolean expression? Not needed.

Let me write it out nicely with comments maybe. Comments use `comment` — MARST supports `comment` as a word; comment syntax in ALGOL 60 is `comment text ;`. I'll include a few comments but keep them safe (ending with `;`). Actually, comments could risk lexer issues; keep them minimal or omit. I'll include a couple simple ones with `comment` ... `;`. Actually let me just omit comments to minimize risk. Or include a header comment line. I'll include a brief comment or two — low risk. Let's skip to be safe. Actually a short comment is nice for readability; I'll include one at the top: `comment program;` Hmm, if the comment isn't terminated properly it breaks. I'll write: `comment this is the main program ;`. Fine, or just omit. I'll omit comments entirely — the program is clear enough.

Hmm, actually let me include a few comments since they help a human reader, being careful with `;` termination. I'll keep two short ones.

Let me write the final code:

```algol
begin
  integer array b[1:20];
  integer i, d;

  integer procedure rem100(v);
    value v;
    integer v;
    rem100 := v - 100 * entier(v / 100.0);

  integer procedure random(restart);
    value restart;
    Boolean restart;
    begin
      own integer st;
      if restart then
        begin
          st := 1;
          random := 1
        end
      else
        begin
          st := 25173 * st + 13849;
          st := st - 65536 * entier(st / 65536.0);
          random := st
        end
    end random;

  Boolean procedure less(x, y);
    value x, y;
    integer x, y;
    less := x < y;

  Boolean procedure modless(x, y);
    value x, y;
    integer x, y;
    modless := (rem100(x) < rem100(y)) | ((rem100(x) = rem100(y)) & (x > y));

  procedure sort(a, n, before);
    value n;
    integer array a;
    integer n;
    Boolean procedure before;
    begin
      integer t, p, q;
      for p := 1 step 1 until n - 1 do
        for q := 1 step 1 until n - p do
          if before(a[q + 1], a[q]) then
            begin
              t := a[q];
              a[q] := a[q + 1];
              a[q + 1] := t
            end
    end sort;

  d := random(true);

  for i := 1 step 1 until 20 do
    b[i] := random(false);

  sort(b, 20, less);

  for i := 1 step 1 until 20 do
    begin
      outinteger(1, b[i]);
      outstring(1, "\n")
    end;

  sort(b, 20, modless);

  for i := 1 step 1 until 20 do
    begin
      outinteger(1, b[i]);
      outstring(1, "\n")
    end
end
```

Wait, one issue: `Boolean` vs `boolean` — the notes say `Boolean` (or `boolean`). Good.

Another: in `less := x < y;` — is `x < y` a Boolean expression? Yes.

Potential subtlety: function procedures `less`, `modless` have value parameters and are called with `value` semantics — fine.

Hmm, one more potential concern: the function `rem100` is called inside `modless`, and `modless` is passed by name into `sort`, where it's invoked as `before(...)`. In the C translation, before becomes a function pointer to modless. Fine.

Another concern: `d := random(true);` — but what if MARST warns "variable d is never used"? Just a warning.

Now let me reconsider: does MARST require the main program to have a label-free structure? Fine.

One more thought on the `for q := 1 step 1 until n - p do` — when n=20, p from 1 to 19; inner loop runs 19, 18, ..., 1 times. Good.

Let me double check bubble sort with the comparator being a strict total order gives fully sorted output. Standard bubble sort: after pass k (k=1..n-1), the k largest elements are at positions n-k+1..n in correct relative order. Yes, this yields a sorted array.

Edge case: comparator non-strict? Both comparators are strict orders, so fine. Even with a non-strict one, bubble sort yields sorted output in the sense that the sequence is non-decreasing per the comparator.

Now, let me reconsider whether MARST allows a procedure statement `sort(b, 20, less)` where sort has no type (it's a procedure, not function) — yes, procedure statements are used for non-value procedures.

Final check on syntax: `procedure sort(a, n, before);` followed by `value n; integer array a; integer n; Boolean procedure before; begin ... end sort;` — note the specification part comes after the heading's semicolon and before `begin`. Correct ALGOL 60 layout:

```
procedure sort(a, n, before);
  value n;
  integer array a;
  integer n;
  Boolean procedure before;
begin
  ...
end sort;
```
Wait — careful: after the parameter list `sort(a, n, before)` we need a semicolon then the specification part. Yes, that's what I have. Good.

Similarly for functions:
```
integer procedure random(restart);
  value restart;
  Boolean restart;
begin
```
Good.

And for `integer procedure rem100(v); value v; integer v; rem100 := ...` — the body is a single statement (the assignment to the function name) — that's the standard way. Good.

Hmm, for `Boolean procedure less(x, y); value x, y; integer x, y; less := x < y;` — fine.

One more: does MARST require function procedures' result assignment to be present in all paths? For random, both branches assign. Fine.

Now, one thought about the `if restart then ... else ...` inside random: `restart` is a value parameter of type Boolean. Fine.

I think we're good. But let me reconsider the division `v / 100.0` once more. What if MARST's real constant `100.0` and integer v — real division → double. entier → integer. Fine.

Alternatively, could I avoid entier+division entirely? Another approach for mod using only integer ops: repeatedly subtract 100 — 655 iterations max per call, 40 calls * bubble sort comparisons... Actually modless is called O(n^2)=~190 times per sort with 2 calls each = 380 calls, each doing up to 655 subtractions = 250k operations. Trivial. But division is cleaner and I'm reasonably confident.

Hmm, actually wait. Let me reconsider a potential trap: what if MARST treats `/` between an integer and a real by converting the integer to double — yes, that's what we want.

But here's a thought: what if MARST's translation of `v / 100.0` when v is integer... fine.

OK. One more consideration about `entier` returning integer: the report's `entier(x)` returns an integer. Good.

Also `100 * entier(...)`: integer * integer = integer. `v - that` = integer. Assigned to integer function value. Good.

Let me also think about whether the task wants the array printed with the numbers on separate lines — yes, "Print the 40 numbers in this order, one per line."

Final answer. Let me write it out.

Actually, let me reconsider one more risk: MARST might not allow a formal parameter named the same as... `before` — fine.

And the identifier `i` vs `d` — fine.

One last risk: the note "A word is recognized as a basic symbol only if no letter or digit immediately precedes or follows it." — In `for i := 1 step 1 until 20 do`, `step`, `until`, `do` are separated by spaces. In `for q := 1 step 1 until n - p do` — fine. In `end sort;` fine.

I'm also wondering: should I use `go to` anywhere? No.

Let me produce the final answer.

Actually, hmm, let me reconsider printing. What if the expected output has no trailing spaces and the grader does exact line comparison? Risky but unavoidable given outinteger's behavior ("writes the value ... followed by a space"). The grader presumably normalizes whitespace. Could I avoid the trailing space by using outstring with... no, outinteger is the only way to print an integer (well, I could convert to string manually, but no such facility). Actually, could I print the integer digits myself using outchar with a string? I'd need a decimal conversion, which requires division/mod — doable: convert each value to digits via rem100-style operations and outchar. Hmm, that would give exact output with no trailing space. Is it worth it?

The task says "Print only the numbers, no other text." A trailing space is whitespace, likely fine. Most graders compare token sequences or trimmed lines. I'll use outinteger + "\n". That's the natural implementation.

Hmm, but to be extra safe I could use `outinteger(1, b[i])` and then `outstring(1, "\n")` — trailing space per line. Alternatively, print a space before each number except the first? Then lines would be " 123\n 456\n..."? No, that changes line structure weirdly. Keep it simple.

Final answer below.

Let me write the program one final time, cleanly formatted.

```algol
begin
  integer array b[1:20];
  integer i, d;

  integer procedure rem100(v);
    value v;
    integer v;
    rem100 := v - 100 * entier(v / 100.0);

  integer procedure random(restart);
    value restart;
    Boolean restart;
    begin
      own integer st;
      if restart then
        begin
          st := 1;
          random := 1
        end
      else
        begin
          st := 25173 * st + 13849;
          st := st - 65536 * entier(st / 65536.0);
          random := st
        end
    end random;

  Boolean procedure less(x, y);
    value x, y;
    integer x, y;
    less := x < y;

  Boolean procedure modless(x, y);
    value x, y;
    integer x, y;
    modless := (rem100(x) < rem100(y)) | ((rem100(x) = rem100(y)) & (x > y));

  procedure sort(a, n, before);
    value n;
    integer array a;
    integer n;
    Boolean procedure before;
    begin
      integer t, p, q;
      for p := 1 step 1 until n - 1 do
        for q := 1 step 1 until n - p do
          if before(a[q + 1], a[q]) then
            begin
              t := a[q];
              a[q] := a[q + 1];
              a[q + 1] := t
            end
    end sort;

  d := random(true);

  for i := 1 step 1 until 20 do
    b[i] := random(false);

  sort(b, 20, less);

  for i := 1 step 1 until 20 do
    begin
      outinteger(1, b[i]);
      outstring(1, "\n")
    end;

  sort(b, 20, modless);

  for i := 1 step 1 until 20 do
    begin
      outinteger(1, b[i]);
      outstring(1, "\n")
    end
end
```

Wait, there's a potential problem: the declaration `integer procedure rem100(v); value v; integer v; rem100 := ...;` — this is a declaration whose "body" is the assignment statement. In ALGOL 60 the declaration syntax is `<identifier> := <statement>` for procedures? The declaration part allows `<procedure identifier>` designations with bodies. Hmm, the standard syntax: in the declaration part, procedure declarations appear as part of the specification part? No — in ALGOL 60, the declaration part can contain actual procedure declarations of the form:

```
procedure P; 
  <formal parameter list>;
  <statement>;   % no, this isn't right
```

Hmm. Let's be careful. In ALGOL 60, the declaration part of a block contains `<left part>` declarations: `integer i; real r; Boolean bb; string s; label L; integer array A[1:5]; procedure P; ...`. And procedure declarations in the declaration part: The declaration for a procedure is written as:

```
procedure P;
begin ... end
```
or more precisely, a procedure declaration in the declaration part is a "designation" like:

```
integer procedure f(x); value x; integer x; f := ...
```

Is that legal in the declaration part? Yes — the Revised Report's grammar for `<declaration>` includes:

```
<declaration> ::= <type declaration> | <switch declaration> | <array declaration> | <procedure declaration> | <simple variable declaration> | <label declaration> | <string declaration> | <text declaration> | <null declaration> | <procedure specification>
<procedure specification> ::= <procedure declaration> | <procedure designation>
```

And a procedure declaration of a function procedure: `<procedure identifier> ...`? The form is: the procedure heading followed by the specification part followed by the body. For a function procedure, the body can be a single statement `f := expr;`. Hmm, but is the body allowed to be just a statement without begin-end? Yes: `<body> ::= <statement> | <compound tail>`. So `f := x + 1;` is a valid body.

Hmm, but here's a subtlety: writing this in the declaration part — the declaration part entries must be "declarations", and a full procedure declaration including body is a `<procedure declaration>`. The Revised Report grammar (section 5.2.2?) — I'm fairly confident this is legal ALGOL 60; it's standard practice (e.g., K&N programs use `procedure f(x); ... f := ...` in declaration parts).

But there's a known ALGOL 60 wrinkle: when a procedure declaration appears in the declaration part, the body is "closed over" and the procedure is only usable within the block. Fine.

However, one risk: MARST may require procedure declarations in the declaration part to have bodies as compound statements? Unlikely.

Hmm, but wait, there's another consideration: in ALGOL 60, procedure declarations in a declaration part are treated as if they were statements executing at that point (the "declaration as statement" rule). Order doesn't matter for name binding.

To minimize risk, I could use begin...end bodies for all procedures. Let me do that for consistency and safety:

```
  integer procedure rem100(v);
    value v;
    integer v;
    begin
      rem100 := v - 100 * entier(v / 100.0)
    end rem100;
```
Hmm, `end rem100;` — for a function procedure declared with begin-end, ending with `end rem100` — actually you don't even need the trailing name. But a subtlety: `end rem100;` as part of the declaration part — is the trailing `;` needed after the body when the body is a compound tail? In the declaration part, each declaration is separated by... hmm, in ALGOL 60 the declaration part entries are separated by semicolons implicitly via the grammar (each declaration ends with `;`). Writing `end rem100;` inside a declaration part is standard and fine.

Hmm, actually there's a classic ambiguity: `end rem100` followed by `;` in the declaration part. This is fine.

I'll use begin-end bodies for all four procedures. Let me finalize.

Also for less/modless:

```
  Boolean procedure less(x, y);
    value x, y;
    integer x, y;
    begin
      less := x < y
    end less;
```

Fine.

One more consideration about `end less;` — could MARST parse `less` as a label or something? No.

OK final. Let me also add a couple of comments? I'll add brief comments using the `comment` word to explain, terminated with semicolons. Risk: the comment text containing semicolons would terminate early — I'll avoid semicolons in comments. Let me add a few:

Actually, comments in ALGOL 60 are just `comment` followed by text up to a `;` (or until the end of the statement). MARST supports the word `comment`. I'll add short ones. Eh — I'll include a couple for readability but keep them simple:

`comment own variable holding the state ;`

Fine. Actually, let me minimize: I'll include three short comments. Or none. I'll include a handful since it makes the answer more readable, using only safe characters (no semicolons inside).

Final program:

```algol
begin
  integer array b[1:20];
  integer i, d;

  comment helper for the second order ;
  integer procedure rem100(v);
    value v;
    integer v;
    begin
      rem100 := v - 100 * entier(v / 100.0)
    end rem100;

  comment linear congruential generator, state kept in an own variable ;
  integer procedure random(restart);
    value restart;
    Boolean restart;
    begin
      own integer st;
      if restart then
        begin
          st := 1;
          random := 1
        end
      else
        begin
          st := 25173 * st + 13849;
          st := st - 65536 * entier(st / 65536.0);
          random := st
        end
    end random;

  Boolean procedure less(x, y);
    value x, y;
    integer x, y;
    begin
      less := x < y
    end less;

  Boolean procedure modless(x, y);
    value x, y;
    integer x, y;
    begin
      modless := (rem100(x) < rem100(y)) | ((rem100(x) = rem100(y)) & (x > y))
    end modless;

  comment in place bubble sort with the order given by before ;
  procedure sort(a, n, before);
    value n;
    integer array a;
    integer n;
    Boolean procedure before;
    begin
      integer t, p, q;
      for p := 1 step 1 until n - 1 do
        for q := 1 step 1 until n - p do
          if before(a[q + 1], a[q]) then
            begin
              t := a[q];
              a[q] := a[q + 1];
              a[q + 1] := t
            end
    end sort;

  d := random(true);

  for i := 1 step 1 until 20 do
    b[i] := random(false);

  sort(b, 20, less);

  for i := 1 step 1 until 20 do
    begin
      outinteger(1, b[i]);
      outstring(1, "\n")
    end;

  sort(b, 20, modless);

  for i := 1 step 1 until 20 do
    begin
      outinteger(1, b[i]);
      outstring(1, "\n")
    end
end
```

Hmm, one issue: comments placed between declarations in the declaration part. `comment helper for the second order ;` — in the declaration part, a comment is treated as a null declaration. Should be fine.

Hmm, one concern: the comment text contains a comma and other punctuation — fine. Avoid semicolons inside. Good.

I'm slightly worried about `end rem100;` in the declaration part when the procedure is an integer procedure — the name `rem100` contains a digit; MARST should handle the name check.

Alright. One more paranoid consideration: `d := random(true);` then `for i := ... b[i] := random(false);` — fine.

I'm fairly comfortable. Let me produce the answer.

Actually hold on, let me reconsider one thing: in the bubble sort, the inner loop bound is `n - p`. For p = 1: q goes 1..19. Good. But note in ALGOL 60, when the for-until expression is `n - p`, it's evaluated once when the inner loop starts. p is fixed then. Fine.

Also: what if MARST evaluates the until expression each iteration? Then `n - p` with p unchanged during the inner loop is still fine. Good.

Double-check `for p := 1 step 1 until n - 1 do` — n=20, so p=1..19. Good.

Done. Let me also verify: no q1/q2, no negative step, no own array. All requirements met:
1. integer function random with Boolean parameter, own state declared inside function. ✓
2. sorting procedure with Boolean function order parameter. ✓
3. main program as specified. ✓

Final answer.
