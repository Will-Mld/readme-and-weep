# Reasoning of qwen4:35b-a3b · F_tarn · T2 · sample 3

The model's thinking, as returned by Ollama, unedited.

## Turn 1

We need to implement mutual recursion via call-by-name parameters. Tarn procedure call by name: a formal parameter not in the value list is replaced throughout the body by the corresponding actual parameter (wrapped in parens where possible). So we can write the following:

```
kam mib A(k, x1, x2, x3, x4, x5);
```

But here k is call-by-name: "the value of k inside the activation of A is the activation's own copy: modifying it does not modify the caller's variable." So k must be passed by value. The implementation note says: all formal parameters must be specified in the procedure heading's spec section. Also, per 4.7.5.4, call-by-value cannot correspond to switch/procedure/string, except procedure identifiers of procedures with empty formal-parameter sections. Hmm — but B is passed as the second argument itself, call by name. x1..x5 are passed by name (expressions evaluated every time they are used). k must be by value.

But wait — top-level call: A(k, 2, -3, 1, -1, 4), where k ranges 0..10. Since k is by value that's fine.

The B inside A: each activation of A has its own local function B. So B is declared inside the body of A. In Tarn, the procedure body behaves like a block, and identifiers declared in the body are local. So:

```
kam mib A(k, x1, x2, x3, x4, x5);
  ...spec...
  hep mib ... 
```

Hmm, how do we declare a nested procedure declaration inside a body? Block head is `ova <declaration>; ...`. Actually we can write it like this:

```
kam mib A(k,x1,x2,x3,x4,x5);
kam k; hep ... 
```

Wait, the spec part: k is passed by value (yor), x1..x5 are passed by name. What type/spec do we assign to x1..x5? They can be arbitrary expressions, so we must specify them somehow. Spec section specifiers: wun, tep, yor, yat, mib, gos, type. But the parameters x1..x5 can be arbitrary expressions, including calls to B. Specifying them as `wun` (integer expression?) — the specifiers wun/tep/yor/yat/mib/gos denote kinds. In Euler the specifiers are "Order:", "Result:" etc. Hmm, wun probably means "expression of arbitrary type"? Actually the specifiers in the spec are: wun (unknown/unspecified?), tep (?), yat (switch), mib (procedure), gos (array), or a type (kam/dol/hep). The task says all values are integers, so x1..x5 are kam expressions. But B is also passed — it's a function designator, not an expression? A function designator with empty formal-parameter section is itself a complete expression (4.7.5.4). So B is passed as a procedure identifier / function designator. The second argument of A is used as x1 in the call to A(k, B, x1, x2, x3, x4) — and B is passed as a second argument to A, where that argument is… wait, let me re-read.

"The x1..x5 parameters of A are not just numbers: each represents an expression that is evaluated anew every time the parameter is used inside A, and that expression itself may be a call to a function. In the top-level call, the five arguments are just constants 2, -3, 1, -1, 4."

"A itself: if k <= 0, the result is the value of x4 plus the value of x5; otherwise it calls B…"

Hmm, so A only uses x4 and x5. And B is used to pass to A. Interesting — x4, x5 might be expressions that call functions. In the top-level call they are constants. But when A calls A(k, B, x1, x2, x3, x4), the second argument becomes B (call by name — every time it's used, B is called again), the third argument becomes x1 (B's x1 is the second parameter of A in the current activation… no wait).

Carefully: B is inside the activation of A and captures the parameters x1..x5 of that activation. When B is called: it decrements that A activation's k by 1, then calls A with arguments (k, B, x1, x2, x3, x4). Here k is the decremented value (passed by value to the new A), B is passed as second argument to the new A — meaning the new A's x1 parameter becomes call-by-name to B… but the B here is B from the current activation. In the new A activation, its x1 is bound to that B (call by name). The new A's x2 is bound to the old activation's x1, and so on. The new A's x5 is bound to the old x4.

So the new A activation: if k <= 0, result = value of x4 + value of x5 = (value of old x3) + (value of old B call…). Hmm, the old x4 here is the 4th argument of the new A, which is bound to the old x3. Wait, the arguments to the new A are (k, B, x1, x2, x3, x4): the new A's x4 is bound to the old x3, and x5 is bound to the old x4.

But does the new A ever use B (its x1)? No — A only uses x4 and x5. And B inside the new A decrements the new A's k and calls A with (k', B_new, x1', ...). So the chain of k decreases.

Let me trace: top-level A(k0,...). Since k0 >= 0? k is 0..10. If k<=0 (i.e., k0=0): result = x4+x5 = -1+4 = 3.

If k>0: A calls B (its local B). B: decrements k of that activation, calls A(k-1, B, x1..x4), and returns that value. So A(k) = A(k-1, B, x1, x2, x3, x4), where B is B of activation k.

Now inside A(k-1, ...) with the first argument k-1: if k-1 <= 0, result = x4+x5, where x4 = old x3 = 1, x5 = old x4 = -1. So the result is 1 + (-1) = 0? Hmm, but wait — "value of x4" — x4 is call-by-name; the expression "value of x4" is evaluated… the argument x4 of the new A is bound by name to the old x3, and old x3 is bound by name to the constant 1. So its value = 1. Same for x5 = old x4 → value -1. So result = 0.

But actually, does it ever recurse deeper? Top-level A(1): calls B, which calls A(0, B, x1..x4). A(0, ...) has k=0 <= 0, so result = x4+x5 = value of old x3 + value of old x4 = 1 + (-1) = 0. So A(1) = 0.

A(2): B calls A(1, B, x1..x4). That A(1,...) has k=1>0, calls its B, which decrements to 0 and calls A(0, ...) → result = x4+x5, where these x4, x5 are bound to the previous activation's x3, x4 → 1, -1 → 0. So every A(k) for k>=1 gives 0? Seems too trivial, but maybe that's the intent. Wait, let me re-verify: A(2): top-level activation has k=2. Calls B: decrements its own k to 1, calls A(1, B, x1, x2, x3, x4). The new activation has k=1. If k<=0? No, 1>0, so it calls its own B: decrements to 0, calls A(0, ...). New activation has k=0, result = x4+x5 = old x3 + old x4 = 1 + (-1) = 0. So yes, A(k)=0 for all k>=1? Then the answer would be: 3 for k=0, and 0 for k=1..10. Hmm.

Hmm wait, but maybe I'm misreading. Maybe x4 is used differently. Let me re-read: "A itself does this: if k <= 0, the result is the value of x4 plus the value of x5." Yes. "Calls A with arguments (k, B, x1, x2, x3, x4), where k is the decremented value, B is passed as the second argument itself… and x1..x4 are the parameters of B's own A activation, passed as-is without evaluation."

So the second argument of the new A is B. In the new A activation, x1 = B. x2..x5 = old x1..x4. When the new A recurses again (via its B), x4 = old x3, x5 = old x4…

Hmm, so the arguments shift to the right each recursion, and k decreases by 1 each time. Once k hits <= 0, the result = x4+x5, with x4, x5 being whatever was bound at that depth. At top level x4=-1, x5=4. After one shift: x4=old x3=1, x5=old x4=-1. After two shifts: x4=old x2=-3, x5=old x3=1. And so on. But how many shifts occur before k<=0? Exactly k0 shifts: k decreases from k0 down to 0 (or <=0). So at the base activation k=0, x4 = the original x_{4-k0} (if 4-k0 >= 1), or shifted constants… wait, the shift: each activation's x1 is B (from previous), x2..x5 = previous x1..x4. But the previous activation's x1 at the top level is the constant 2, not B.

Let me define: activation level n (n=0 is top). Level n has k = k0 - n. When n reaches k0, k=0 → base case: result = value(x4) + value(x5).

Level n (n>=1): x1_n = B_{n-1}, x2_n = x1_{n-1}, ..., x5_n = x4_{n-1}.

Level 0: x1..x5 = 2,-3,1,-1,4.

So level n: x1=B_{n-1}, x2=x1_{n-1}, x3=x2_{n-1}, x4=x3_{n-1}, x5=x4_{n-1}.

Base activation is level k0 (k = k0-k0 = 0 ≤ 0). Result = value(x4_{k0}) + value(x5_{k0}).

x4_{k0} = x3_{k0-1} = x2_{k0-2} = x1_{k0-3} = … For k0 >= 3: x4_{k0} = x1_3? Let me compute: x4_n = x3_{n-1} = x2_{n-2} = x1_{n-3}. So x4_{k0} = x1_{k0-3}. x5_{k0} = x4_{k0-1} = x1_{k0-4}.

For level m>=1, x1_m = B_{m-1}; for level 0, x1_0 = 2.

If k0 >= 4: x4_{k0} = x1_{k0-3}. If k0-3 >= 1, that's B_{k0-4}. value(B_j) = result of A activated through B_j… value of B call = result of A(k-1,...) at the next level. Hmm, this is all equal to the final base result R. So x4_{k0} = value(B) = R (the base result propagates upward). And x5_{k0} = x1_{k0-4}. If k0-4 >= 1, that too is a B, value = R. Then result R = R + R → R = 0? That can't be right. Hmm, unless the base case terminates at different points.

Wait, but the base case terminates when k<=0, i.e., at level k0. Only one base activation. Result R = value(x4 at level k0) + value(x5 at level k0).

If k0 >= 4: value(x4_{k0}) = value(B_{k0-4}) = R (B returns the result of the recursive call, i.e., R). value(x5_{k0}) = value(x1_{k0-4}) = value(B_{k0-5}) (if k0-4>=1) = R. So R = 2R → R = 0. Hmm, so for k0>=4, R=0?

Wait, note: is value(B_j) always R? B_j is a function of level j… B_{m-1} at level m. value(B) = result of A called inside B = result of level m+1 activation… which eventually = R. Yes, for m-1 >= 0, value(B_{m-1}) = R. Hmm wait, level m's B is B_m? Let me redo. Level 0 is top level. Each level n's activation contains B_n. When B_n is called: decrements level-n k, calls level-(n+1) A with arguments (k, B_n, x1..x4 of level n). So level-(n+1) x1 = B_n.

So x1_{n+1} = B_n. Thus x1_n = B_{n-1} (n>=1). Value of B_{n-1} = result of level-n activation. All level results equal R (each B returns the result of the next call, and all chains end at level k0… well, level-n result = value of level-(n+1) result, so all equal R).

Base at level k0: R = value(x4_{k0}) + value(x5_{k0}).

For k0=0: R = x4+x5 = -1+4 = 3.
For k0=1: level 1. x4_1 = x3_0 = 1, x5_1 = x4_0 = -1. R = 0.
For k0=2: level 2: x4_2 = x3_1 = x2_0 = -3, x5_2 = x4_1 = x3_0 = 1. R = -3+1 = -2.
For k0=3: level 3: x4_3 = x1_0 = 2, x5_3 = x4_2… wait, x5_3 = x4_2 = x1_0 = 2? Let me compute: x4_3 = x1_0 = 2 (since x1_{n+1}=B_n doesn't apply at n=0, x1_0 = 2 constant). x5_3 = x4_2. x4_2 = x3_1 = x2_0 = -3. Hmm wait, earlier for k0=2 I had x4_2 = x3_1 = x2_0 = -3. So for k0=3: R = value(x4_3)+value(x5_3) = 2 + (-3) = -1.

For k0=4: x4_4 = x1_1 = B_0, value = R. x5_4 = x4_3 = 2 (computed above: x4_3 = 2). So R = R + 2?? That's not a well-defined recursion — R = R + 2. That diverges! Hmm.

Wait, let me re-verify. Maybe I made a computational error. Let me carefully recompute the chains.

Notation: level 0: x1=2, x2=-3, x3=1, x4=-1, x5=4, k=k0.

Rule: level n's x5_{n+1} = x4_n, x4_{n+1} = x3_n, x3_{n+1}=x2_n, x2_{n+1}=x1_n, x1_{n+1} = B_n (a function whose value is level (n+1)'s result R_{n+1} = R).

Level 0: x4_0=-1, x5_0=4.
Level 1: x4_1 = x3_0 = 1, x5_1 = x4_0 = -1.
Level 2: x4_2 = x3_1 = x2_0 = -3, x5_2 = x4_1 = 1.
Level 3: x4_3 = x3_2 = x2_1 = x1_0 = 2, x5_3 = x4_2 = -3.
Level 4: x4_4 = x3_3 = x2_2 = x1_1 = B_0 → value R_1… but wait, which B is B_0? Level 1's B. value(B_0) = result of level 2… hmm, B inside level-1 activation calls A with k = (level 1's k) - 1 = k0 - 2. So value(B_0) = R (final base value). OK.

x5_4 = x4_3 = 2.

So for k0=4: R = R + 2. Undefined / divergent! Hmm.

So maybe my reading is wrong. Let me reconsider. Maybe "the value of k inside the activation of A is the activation's own copy" — right, call by value. Maybe the arguments to the recursive call are shifted differently. "(k, B, x1, x2, x3, x4)" — maybe the x1..x4 here refer to the 5-parameter list of that activation… I assumed that. Hmm.

Maybe I should reconsider: maybe the task is designed such that the recursion terminates because… hmm, for k0 >= 4 we get R = R + something. Unless value(B) isn't R in the intended reading.

Wait a moment — maybe the intended reading is different: maybe "each of the 5 parameters represents an expression that is evaluated anew every time the parameter is used inside A" — A uses x4 and x5 only once. But B calls A, and the value of B in the argument position matters. Hmm.

Or maybe I'm wrong about which base case triggers. Actually wait — maybe the recursion isn't purely k-driven: B decrements k of the owning activation. Each level's k is its own copy, starting at k0-n. So the base is level k0. As I thought.

Let me recompute levels more carefully with actual tracking. Maybe I made a computational error.

Level 0: (x1..x5) = (2, -3, 1, -1, 4). k=k0.
Level n+1 arguments: (k'-1, B_n, x1_n, x2_n, x3_n, x4_n).
So level n+1: x1=B_n, x2=x1_n, x3=x2_n, x4=x3_n, x5=x4_n.

x4_{n+1} = x3_n = x2_{n-1} = x1_{n-2} = B_{n-3} (for n-2>=1)… wait, x1_m = B_{m-1} (m>=1), x1_0 = 2.

x4_n = x1_{n-3} (n>=3). x5_n = x4_{n-1} = x1_{n-4} (n>=4); x5_3 = x4_2 = x2_0? Wait, x4_2 = x3_1 = x2_0 = -3. And x1_{-1} is nonsense. Let me tabulate x4_n and x5_n:

n: x4_n:
0: x4_0 = -1
1: x3_0 = 1
2: x2_0 = -3
3: x1_0 = 2
4: x3_3 = x2_2 = x1_1 = B_0 → value R
5: x4_4 → value R? x4_5 = x3_4 = x2_3 = x1_2 = B_1 → R. Wait x1_2 = B_1, yes.

Hmm, so x4_4 = B_0 → R? x4_4 = x3_3, x3_3 = x2_2, x2_2 = x1_1 = B_0. Yes. So R = value(x4_{k0}) + value(x5_{k0}):

k0=0: R = -1 + 4 = 3
k0=1: R = 1 + (-1) = 0
k0=2: R = -3 + 1 = -2
k0=3: R = 2 + (-3) = -1
k0=4: R = R + 2 → problem
k0=5: x4_5 = ? x4_5 = x3_4 = x2_3 = x1_2 = B_1 → R. x5_5 = x4_4 = x3_3 = ... = B_0 → R. R = 2R → R=0.

Hmm, so k0=4 gives R = R+2, undefined. That can't be the intended answer. So my reading must be wrong somewhere.

Let me reconsider. Maybe the second argument of the recursive call isn't B… "calls A with arguments (k, B, x1, x2, x3, x4), where k is the decremented value, B is passed as the second argument itself (i.e., called again every time that parameter is used), and x1..x4 are the parameters of B's own A activation, passed as-is without evaluation."

Hmm, that's what I had. Or maybe "the value of k inside the activation of A is the activation's own copy: modifying it does not modify the caller's variable" — B modifies k of its owning A activation. But wait — with Tarn call-by-name, if k were passed by name, B's decrement would modify the caller's k. The task explicitly states that k is call-by-value ("its own copy"). So k is by value.

Hmm, but wait: maybe the recursion doesn't always go down to k<=0 level k0 — maybe at some level the parameters shift such that we compute differently… no, the base is exactly when k=0 at level k0.

Or… maybe I mis-assigned: maybe the 6th argument of the new A is the old x4, and the new x5 is… the new call is A(k, B, x1, x2, x3, x4) — 6 arguments: first k, then B in the x1 position, then x1→x2, x2→x3, x3→x4, x4→x5. The 5th old parameter x5 is simply dropped. Yes.

Hmm, so the intended semantics is: this is call by name and evaluation of x4 at the base… maybe the trick: in the base case x4+x5; if some x is a name for B, then evaluation calls B, which recurses… the "R = R + 2" case suggests my chain is off by something. Let me re-verify x4_4 for k0=4.

Level 4: x4_4 = x3_3. x3_3 = x2_2. x2_2 = x1_1. x1_1 = B_0 (level 1's B… wait, level n contains B_n; level 1 contains B_1?). Hmm. Level n's B — level 0 contains B_0. B_n calls A with (k_n - 1, B_n, x1_n..x4_n). This creates level n+1 with x1_{n+1} = B_n. So x1_m = B_{m-1} (m>=1). x1_1 = B_0. So x4_4 = value… evaluating the expression "x1_1" inside level 4 means calling B_0, which decrements level-1's k (k_1 = k0-1 = 3 → 2), and calls A at level 2. Value = R of that chain = final base value R. So value(x4_4) = R.

Hmm, yes, so for k0=4: R = R + 2. This is a contradiction — but wait, is it? R = value(x4_4) + value(x5_4). value(x4_4) is literally R (the same value as the final base's result). So R = R + 2. No finite R satisfies this. So something is wrong with the problem or my reading.

Unless the base case terminates at k<=0 at different points depending on which B… no.

Hmm wait, actually maybe not all chains end at the same level… they do; all level results equal level k0's result.

Let me reconsider: maybe the recursion for A is "calls B" — perhaps in Tarn the body of A is… A body: `zu k<=0 ba A:=x4+x5 ko B` — wait, how does A "call B"? B is a function designator with empty parameter section: `B` itself is an expression. A body: `zu k<=0 ba A:=x4+x5 ko A:=B`.

Hmm wait, maybe actually the trick is: Tarn's call by name for k — no, by value.

Let me reconsider the problem. Maybe the intended answer is that the recursion actually produces these values: k=0: 3, k=1: 0, k=2: -2, k=3: -1, k=4: ?, ...

Or maybe I made a chain error. Let me brute-force mentally… no, let me write it in Tarn and run it! The actual behavior of the compiler is the authority. If the intended semantics gives infinite recursion for k>=4, the program will crash — the task says print 11 numbers, so presumably it terminates. Maybe my chain analysis is wrong.

Actually wait. Let me re-verify: B calls A with "x1..x4 are the parameters of B's own A activation." With call by name, the new A's x2 = the old activation's x1 expression. But the old activation's x1 itself is an expression (e.g., B from an earlier level, or a constant). Evaluation is lazy — "evaluated anew every time the parameter is used inside A." So value(x4 at level n) — when A evaluates x4+x5 at the base level k0, x4 expands to the old x3's expression, which expands to…, and so on. But note: the old x3's expression at level n is the old activation's x2, which… but those are just name expansions. When an x1 name expands to B, evaluating "B" means calling that B, which calls A → new level → its base case evaluates x4+x5 with its own expansions → recursion.

So my analysis holds: value(x4_n) = value of the chain. For k0 >= 4, when we get R = R + 2, that would actually be: R = value(x4_{k0}) + value(x5_{k0}), and value(x4_{k0}) = R only if the recursive evaluation returns the same R… actually, evaluation is: base at level k0 computes x4+x5. value(x4_{k0}) requires evaluating the expression x1_1 = B_0 → calls B_0 → calls A (level 2 with k=k0-2) → … → base at level k0 → same computation → infinite descent? Let me see: evaluating x4_4 requires calling B_0, which creates a level-2-like activation… wait no. Hmm, let me redo concretely for k0=4.

Top: A1 (level 1, k=4): k>0 → calls B1. B1: k1 := 3. Calls A2 (k=3, x1=B1, x2=2, x3=-3, x4=1, x5=-1). A2: k=3>0 → calls B2 (level 2's B). B2: decrements level 2's k (3→2), calls A3 (k=2, x1=B2, x2=B1, x3=2, x4=-3, x5=1). A3: k=2>0 → calls B3. B3: k3: 2→1, calls A4 (k=1, x1=B3, x2=B2, x3=B1, x4=2, x5=-3). A4: k=1>0 → calls B4. B4: k4: 1→0, calls A5 (k=0, x1=B4, x2=B3, x3=B2, x4=B1, x5=2). A5: k=0<=0 → result = x4 + x5 = value(B1) + 2.

value(B1): call B1 → decrements level 1's k (4→3), calls A6 (k=3, x1=B1, x2=2, x3=-3, x4=1, x5=-1). That's identical to A2 above but with level 1's k now 3 instead of 4. A6: k=3>0 → calls B6 (its own B). B6: decrements (3→2), calls A7 (k=2,...). … A5-like base: k=0, x4+x5 = value(B…)+2? Let me see: A6's chain: A6(k=3)→B6→A7(k=2)→B7→A8(k=1)→B8→A9(k=0, x4=B7, x5=?) base → result = value(B_…)+2? Hmm, wait, A9's x4 = B8? x4 chain: A9's x4 = A8's x3 = A7's x2 = A6's x1 = B6. So A9: result = value(B6) + value(x5_9). x5_9 = A8's x4 = A7's x3 = A6's x2 = 2. So result = value(B6)+2. And value(B6): calls B6 → A at level k=2, and similarly → result value(B)+2… infinite descent! So k0=4 diverges. Similarly k0=5: A5-like base: R = value(B_?) + value(B_?), both recursive → R = 2R → but in the actual evaluation, infinite recursion? Actually, in call-by-name, evaluation of the base case triggers further calls… yes, infinite recursion (no memoization), so stack overflow.

Hmm. So as I read it, for k0>=4 the program diverges. But the task expects 11 numbers. So my reading must be wrong.

Let me re-read the task once more…

"A has an integer parameter k, and 5 parameters x1..x5."

"The value of k inside the activation of A is the activation's own copy" — k is by value.

"Each activation of A contains its own local no-parameter function B. When B is called, it does the following: (a) decrements k of the activation of A it belongs to by 1; (b) calls A with arguments (k, B, x1, x2, x3, x4)…"

Hmm wait — maybe the argument list means: (k, B, x1, x2, x3, x4) where x1..x4 are the names of the parameters of the new A?? No — "the parameters of B's own A activation, passed as-is without evaluation."

"A itself does this: if k <= 0, the result is the value of x4 plus the value of x5"

Hmm, x4 + x5. At the base (k0=0) that's -1+4 = 3.

Hmm, unless the 5th parameter of the recursive call is different… "calls A with arguments (k, B, x1, x2, x3, x4)" — 6 arguments for 6 parameters. OK.

Hmm wait, maybe I misread the order of arguments: maybe it's A(k, B, x2, x3, x4, x5)? No, the task says (k, B, x1, x2, x3, x4).

Hmm, so maybe the intended answer really is that k>=4 diverges?? No — the task says print the 11 results.

Wait… maybe the intended reading is different: maybe the top-level call passes k by name! "The value of k inside the activation of A is the activation's own copy: modifying it does not modify the caller's variable." This says modification is local. If k were by name and B decrements k… the decrement modifies the caller's variable. The task explicitly says it doesn't. So by value.

Or, does "its own copy" refer to the recursion of B itself, not to A? "The value of k inside the activation of A is the activation's own copy" — no, it's about A.

Hmm, let me reconsider: maybe in the base case, the value of x4 is not R. Let me carefully redo the general case with the chain of expressions. Maybe I mis-traced where B names appear. The top-level parameters are constants; B names only enter through B's call. Let me define each level's 5 parameters as a 5-tuple of (lazy) expressions, tracking evaluation as expression trees… the problem is that expansion is dynamic.

Actually, let me brute force with a Python-style mental model… no, actually let me write the Tarn program and test it. That's the authoritative check. If k=0..10 prints something reasonable, great.

Actually wait — maybe the divergence doesn't occur because when B decrements k… hmm, no.

Let me reconsider: maybe A's recursion goes through its own B, and that B decrements the same k that A tests… no, each level has its own k.

Let me reconsider the argument passing: maybe x1..x5 should be by value?? "each represents an expression that is evaluated anew every time the parameter is used inside A" — no, that's call by name.

Hmm, but wait: maybe the point is exactly that this exercise demonstrates call by name, and the answer is what it is — maybe the top-level k loop makes each call independent, and for k>=4 it diverges → but then the task would be ill-posed. Unless… let me reconsider the direction of the shift. New A's parameters: first argument k (value), then B→x1, x1→x2, x2→x3, x3→x4, x4→x5. And x5 is dropped. That's what I had.

Hmm, let me recompute k0=4 once more, carefully, maybe I made a chain error.

Level 0 = top A call with k=4, (x1..x5)=(2,-3,1,-1,4). k>0 → call B0.

B0: k := k-1 = 3 (level 0's k). Call A(3, B0, x1, x2, x3, x4). Here x1..x4 are level 0's parameters. Level 1's k = 3.

Level 1: (x1,x2,x3,x4,x5) = (B0, 2, -3, 1, -1). k=3>0 → call B1.

B1: level 1's k := 2. Call A(2, B1, x1_1, x2_1, x3_1, x4_1) = A(2, B1, B0, 2, -3, 1).

Level 2: (B1, B0, 2, -3, 1). k=2>0 → B2. B2: k2:=1; call A(1, B2, B1, B0, 2, -3).

Level 3: (B2, B1, B0, 2, -3). k=1>0 → B3. B3: k3:=0; call A(0, B3, B2, B1, B0, 2).

Level 4: (B3, B2, B1, B0, 2). k=0 → result = x4 + x5 = value(B0) + 2.

value(B0): call B0 → level 0's k becomes 3 (was 4, decremented to 3, and… wait, level 0's k was 4; B0 already decremented it to 3 when first called. Calling B0 again decrements to 2!). Ah — here's the point. Each call to B0 decrements level 0's k. But level 0's k doesn't matter anymore at this point… B0 calls A with k = current level 0's k after decrement.

Hmm! So calling B0 again: level 0's k: 4→3 (first B0 call)→2 (second). The A call inside B0 uses k=2 (after decrement). So value(B0) = A(2, ...) computed with level 0's k=2. This changes the depth of the descent!

Interesting — so my analysis of "value(B_j) = R (the chain result)" is correct in that the result equals the result of the descent, but the descent depth depends on the current value of k when B decrements it. The k value changes every time B is called.

Let me redo. This is subtle. Let me define the computation precisely. Actually — the best approach: write the Tarn program and run it. The translator/compiler defines the truth. But I should predict to verify the output's validity.

Let me simulate carefully. Model each A activation by its lazy parameter list. Let me denote expressions symbolically: constants c1=2, c2=-3, c3=1, c4=-1, c5=4.

Top call: T(k=4): params P0 = (2, -3, 1, -1, 4), own B (call it B0). A with k=4>0 → result = value of B0 call.

Call 1: B0 executes: k0 := 3. Calls A(k=3, args: (B0, 2, -3, 1, -1)). New activation A1: k=3, params: p1 = B0 (name), p2=2, p3=-3, p4=1, p5=-1. Contains its own B1.

A1: k=3>0 → call B1. B1: k1:=2. Calls A(2, (B1, p1, p2, p3, p4)) = A(2, B1, B0, 2, -3, 1). Activation A2: k=2, params q=(B1, B0, 2, -3, 1). Own B2.

A2: k=2>0 → B2: k2:=1; call A(1, (B2, q1,q2,q3,q4)) = A(1, B2, B1, B0, 2, -3). A3: k=1, params r=(B2, B1, B0, 2, -3).

A3: k=1>0 → B3: k3:=0; call A(0, (B3, r1,r2,r3,r4)) = A(0, B3, B2, B1, B0, 2). A4: k=0 → result = value(x4) + value(x5) = value(B1) + value(2) = value(B1) + 2.

value(B1): call B1 → k1 := 1 (was 2). B1 calls A(1, (B1, p1, p2, p3, p4)) — same param names as A1: (B1, 2, -3, 1, -1), with k=1 this time. New activation A1': k=1, params (B1, 2, -3, 1, -1). k=1>0 → call B1 (again, same function!). B1: k1:=0. Call A(0, (B1, B1, 2, -3, 1)). A1'': k=0 → result = value(B1) + value(B1) = 2×value(B1).

value(B1) again: call B1 → k1 := -1. Call A(-1, (B1, 2, -3, 1, -1)). k=-1 ≤ 0 → result = value(x4)+value(x5) = value(1) + value(-1) = 0.

So this last value(B1) = 0. Then A1'' result = 0 + 0 = 0. Then A1' result = 0 (k=1>0, returns B1's value = 0). Then the inner value(B1) (inside A4) = 0. So A4 result = 0 + 2 = 2. T result = A1…

Wait, I need to be careful with the chain: T(4) result = value(B0). value(B0) is: call B0 → k0:=3 → A(3, (B0,2,-3,1,-1)) = A1 computed above. A1's result = value(B1) evaluated in A1's context. A1: k=3 → call B1 → k1:=2 → A(2,...) = A2 → … → A4 result = value(B1) + 2, where that value(B1) is the fresh call I traced above giving 0.

So value(B1) inside A4 = 0? Let me retrace: value(B1) triggers B1: k1 (level 1's k) is currently 2 → 1. Calls A(k=1, params (B1, 2, -3, 1, -1)). That activation: k=1>0 → call B1 → k1:=0 → call A(k=0, params (B1, B1, 2, -3, 1)) → base: x4+x5, x4=B1, x5=B1 → value(B1)+value(B1). value(B1): B1: k1: 0→-1; call A(-1, (B1, 2, -3, 1, -1)); base: x4+x5 = 1 + (-1) = 0. So value(B1) = 0. Thus A4 result = 0 + 0 = 0? Wait, A4 result = value(B1) + 2 = 0 + 2 = 2.

So T(4) = 2? Let me continue: so for k0=4 the answer is 2. Interesting — B's repeated decrement of the same k causes termination. Because k goes negative and B keeps decrementing… wait, no — B is called only while k>0 at each level. But a single B call can trigger nested evaluation at deeper levels, each with their own k.

OK, clearly hand-simulation is getting error-prone. Let me write the Tarn program, run it, and if needed compare with my mental model for small cases.

But wait — there's a subtlety about whether the Tarn translator implements call-by-name correctly with nested procedures, procedures as actual arguments, procedures as value parameters, etc. Procedure identifiers as actual arguments: allowed as expression when the formal-parameter section is empty. And passing B as an argument to A: A's second parameter x1 is a name — but is it used? In A's body, x1 is never used! A only uses x4, x5. But B expands to it. Since x1 is never textually used inside A's body, it's irrelevant. Wait, but does that matter? The x1 parameter of the recursive A is B — never used. OK.

So actually, only the x4, x5 parameters and k matter. Let me define the state that matters: A activation with (k, x4, x5). B: decrements the owning k, then calls A with (k', B, x1, x2, x3, x4) → the new activation's x4 = old x3, x5 = old x4. And the new x1 = B (unused), x2=old x1 (unused), x3=old x2 (unused). So the new activation's x4, x5 = old x3, old x4. And x3 is unused, so… x4_{new} = x3_old, but x3_old is unused at its own level — its value only matters when passed further down.

Effective chain: level 0's x4 = -1 (top's x4), x5 = 4. Level 1: x4 = level 0's x3 = 1, x5 = level 0's x4 = -1. Level 2: x4 = level 1's x3 = level 0's x2 = -3, x5 = level 1's x4 = 1. Level 3: x4 = level 0's x1 = 2, x5 = level 2's x4 = -3. Level 4: x4 = level 1's x1 = B0 → calls B0 again → decrements level 0's k…

So the dynamics of k matter: every time an evaluation reaches an x4 or x5 that is a B_j name, that triggers a fresh descent.

OK let me write the Tarn program:

```
kam mib A(k, x1, x2, x3, x4, x5);
  kam k; ...
```

Wait — spec section: all formal parameters must be specified. k is by value: `yor k;`. x1..x5 are by name: spec as kam? Since all are integer expressions. Per 4.7.5.4, call-by-value cannot in general correspond to switch/procedure/string — k is integer, no problem.

But how do we declare the local function B inside A's body? A's body must be a statement. Statements can be a block: `ova <declaration>; ... eki`. So:

```
kam mib A(k,x1,x2,x3,x4,x5);
kam k; kam x1,x2,x3,x4,x5;   ??? 
```

Hmm, wait — can we specify a call-by-name parameter as kam? Yes, kam is a type specifier. But wait — the x1 parameter receives B (a procedure). Specifying x1 as kam — but x1 is never used, so it's fine. x4, x5 are used as integers.

But actually, careful about the body:

```
ova hep mib B; kam kk; ... 
```

Hmm, B is a no-parameter function: `kam mib B; B:=...`. Where do we declare B? Inside the block that is A's body. But B references k, x4, x5 of the A activation — these are non-local from B's perspective (declared in A's heading spec — hmm, is a heading spec a declaration? The spec section of a heading declares kind/type. Per 5.4.3, identifiers of the body that aren't formal parameters are either local or non-local depending on whether they're declared in the body. The heading's spec… "in this part, no formal parameter may appear more than once." The spec gives information; presumably it acts as a declaration within the body block. In any case, B is nested inside A's body block and can refer to k, x4, x5 non-locally (same block level? The spec declares them in the body block).

But careful: A's body must be a single statement. Let me write:

```
kam mib A(k,x1,x2,x3,x4,x5); kam k; kam x1,x2,x3,x4,x5;
  ova kam mib B;
  B := ova ... 
```

Hmm, B is a procedure identifier being assigned a value. `kam mib B;` declares B. How is B's value assigned? Per 5.4.4: "there must be, within the body of the procedure declaration, one or more explicit assignment statements in which the procedure identifier appears in the left part." That's for the procedure B's own body. But here B is defined as… hmm. Actually B is a procedure; its definition must be a procedure declaration: `kam mib B; <body>`. A procedure declaration is a declaration, allowed in a block head! So:

```
kam mib A(k,x1,x2,x3,x4,x5);
kam k; kam x1,x2,x3,x4,x5;   <- wait, where do these specs go?
```

Structure of a procedure declaration: `kam mib A(k,x1,...); <value part> <spec part> <body>`. Body is a statement. Let the body be a block:

```
kam mib A(k,x1,x2,x3,x4,x5);
kam k; kam x1,x2,x3,x4,x5;
ova kam mib B; B is...
```

Hmm wait, but "kam k;" as a type declaration inside A's body would declare k as local to the body — but k is already a formal parameter… "if the identifier of a formal parameter is re-declared within the procedure body, it thereby gains a local meaning" — that's fine/desired? k as a formal parameter: if we call A by value with k, then re-declaring kam k in the body… actually, is the k in the heading spec a declaration? The implementation requires the spec part, so k is declared kam there. Would re-declaring in the body cause a "cannot declare the same identifier more than once within the same block header" error? Maybe. Safer: rely on the heading spec.

So:

```
kam mib A(k,x1,x2,x3,x4,x5);
kam k; kam x1,x2,x3,x4,x5;
<statement body>
```

But is that legal? The spec part is part of the heading; the body is a separate statement. Declaring kam k in the spec declares k as integer — fine. Then the body is a statement. If the body is a bare block `ova ...; ... eki`, that's a statement. But wait — can we declare `kam mib B;` inside that block? Block head: `ova <declaration>; <declaration>; ...; <statement>... eki`. Procedure declarations are declarations. Yes.

But wait — B's body must refer to A's k, x4, x5. From inside B (nested in a block inside A's body), the identifiers k, x4, x5 are non-local → they refer to A's formal parameters. Good.

Also, B must decrement k: `k := k-1` — assignment to a formal parameter of the enclosing procedure. Fine.

Then B calls A: `A := A(k, B, x1, x2, x3, x4)`? No wait — B is a function designator: B has an empty parameter section so `B` itself is an expression. B must set its own value: the value of a function designator is set by an assignment to the procedure identifier within the body. So B's body:

```
kam mib B;
ova
  k := k - 1;
  B := A(k, B, x1, x2, x3, x4);
eki
```

Hmm — but B's body is a block `ova ...; ... eki`, with declaration… B's body: block with head `ova <declaration>; <compound tail>`. We need B := A(...). The block head can include a declaration: `ova kam dummy; ...`? Actually simpler: B's body can be a bare block with no declarations: `ova k:=k-1; B:=A(k,B,x1,x2,x3,x4) eki`. Is that a valid block? Block: `ova <block head> ; <compound tail>`, block head = `ova <declaration> | <block head> ; <declaration>`. Hmm, the block head requires at least one declaration! `<unlabelled block> ::= <block head> ; <compound tail>` and `<block head> ::= ova <declaration> | ...`. So a block requires ≥1 declaration. Compound statements: `<unlabelled compound> ::= ova <compound tail>`, and compound tail = statement ; ... statement eki. A compound statement requires no declaration: `ova S; S eki`.

So B's body: `ova k:=k-1; B:=A(k,B,x1,x2,x3,x4) eki` — a compound statement.

But wait — B is a function designator whose value is set by the assignment `B := ...` inside B's own body. Per 5.4.4: the type declarator must be the very first symbol: `kam mib B;`. Yes.

And A's body: `zu k<=0 ba A:=x4+x5 ko A:=B`? Wait, A's result is set by assigning to A (procedure identifier). A's type: `kam mib A(...)`. So the body:

```
zu k<=0 ba ova ... 
```

A's body statement: if statement: `zu k<=0 ba A:=x4+x5 ko A:=B`. But careful: the body is a conditional statement — is a conditional statement a valid procedure body? `<procedure body> ::= <statement>`. Yes.

But there's a pitfall: A's body's `A:=x4+x5` assigns to the procedure identifier A. But when the recursion happens, B calls A. With call-by-name, the body is textually substituted… the translator will presumably implement this. Also, the call to A inside B: `A(k, B, x1, x2, x3, x4)` — A is the procedure identifier used as a call. And `B` as an actual argument: B is a procedure identifier with an empty parameter section — an expression. OK.

But wait — potential issue: B is local to A's body block. When B's body textually calls A, and A's body contains a nested block declaring a new B… the translator should handle scoping. Also, when B calls A with the actual argument B (the current activation's B), the new A activation creates a new B, shadowing. Per scoping rules, that's fine.

Another pitfall: assignment `B := A(k,B,x1,x2,x3,x4)`. Evaluation order: left part is a procedure identifier; expression A(...) is evaluated; when A is called, inside that call, the actual B refers to… the current B. Since B is by name, the actual argument B is textually substituted into A's body? No — B is passed to A as x1, and x1 is never used in A's body, so irrelevant! Actually x1 is not used textually anywhere in A's body, so any issue disappears.

Hmm wait, but actually — is the assignment to B done before or after the call completes? `B := A(...)`: first A(...) is evaluated (recursion happens), then B (this activation's B procedure identifier) receives the value. But wait — after the recursive call, when control returns, is "B" still the same identifier? Yes.

Actually, B doesn't need to store a value in a variable — B's value is simply used where B appears as an expression: `A:=B` or `A(k,B,...)`. But B is a function designator: for it to have a value, per 5.4.4, the body must assign to B. So `B := A(k,B,x1,x2,x3,x4)` sets B's value = A's call's result. Then when A's body does `A:=B`, B's value is used. Hmm, but `A:=B` where B is a function designator — this activates B (calls it), obtaining its value.

Wait, careful: inside A's body, `A:=B`: occurrence of identifier B inside A's body — is this an activation of B, or an assignment to B? "Any occurrence of a procedure identifier within a procedure body, other than in the left part of an assignment statement, denotes activation of that procedure." B appears on the right-hand side → activation. Good.

But subtle: when A's body is activated recursively (A called inside B), the textual substitution of call-by-name… this should be handled by the translator. Let me just write it and test.

Now the top-level program: for each k=0..10 print A(k, 2, -3, 1, -1, 4).

```
ova
  kam kk;
  tiv kk:=0 nep 1 lum 10 ra ova emitn(1, A(kk,2,-3,1,-1,4)); emits(1,"\n") eki
eki
```

Hmm, wait — the first argument is a loop variable kk passed by value to k. Good.

Actually, note: `tiv kk:=0 nep 1 lum 10 ra` — step-until: A nep B lum C: V goes from A to B in steps of C: values 0..10. Good.

Also, emitn writes the value followed by a space. So output line: "value \n". Fine — "output numbers only." The trailing space is probably OK.

Now, big question: does the translator implement call-by-name with proper semantics? Per the task, presumably yes. Let me write the program and test.

Concern: the spec part `kam k; kam x1,x2,x3,x4,x5;` — must the spec come before the body, in the heading? Procedure heading: `<procedure identifier> <actual parameter part>; <value part> <specification part>`. So: `kam mib A(k,x1,x2,x3,x4,x5); kam k; kam x1,x2,x3,x4,x5; <body>`. Hmm — how does the translator parse the boundary between heading and body? The body follows the spec part. If the body is a compound statement `ova ...` it should be fine. But maybe the spec parser will mistake body declarations… For safety, let me make the body explicitly a block with its own declarations, or just test.

Also — is it legal for a call-by-value parameter k to receive an expression (loop variable)? Yes.

One concern: B as an actual argument to A. Per 4.7.5.4, procedure identifiers can be actual arguments of a procedure declaration with empty formal-parameter section, defining a function designator — exactly our case (B has no parameters and assigns to B in the body). But A's x1 spec is `kam` — type kam. B is kam typed (a function designator of kam type). OK.

Another concern: inside B's body, the identifiers x1..x5 refer to A's formal parameters (non-local). And the call `A(k, B, x1, x2, x3, x4)` — the new activation's x1 is B (by name), etc. All by name — but the new activation's x1 is never used, and x2, x3 are never used. So the semantics only depend on k, x4, x5 as I analyzed.

Actually, hmm, wait: B's body `ova k:=k-1; B:=A(k,B,x1,x2,x3,x4) eki` — is this a compound statement or a block? Per the grammar `ova <compound tail>`: compound tail = statement ; ... ; statement eki. `k:=k-1` is a statement, `B:=A(...)` is a statement. So compound — no declaration needed. But is `ova S; S eki` ambiguous as a block with zero declarations? The block head requires ≥1 declaration, so it's a compound. Good.

Let me write the full program:

```
kam mib A(k,x1,x2,x3,x4,x5);
kam k; kam x1,x2,x3,x4,x5;
ova kam mib B; B:=...
```

Hmm wait, no. B's declaration `kam mib B;` is a declaration in a block head. But A's body: I want the body to be the statement `zu k<=0 ba A:=x4+x5 ko A:=B`. But B must be declared… in the block containing the body. If the body is just an if statement, where does B's declaration go? It must be a declaration of the enclosing block — but A's body is a single statement, not a block. Hmm. So the body of A should be a block: `ova kam mib B; <statements> eki`. But then that block's statements include the if statement. But wait — a block inside A's body introduces a new level; the local B is declared there; k, x4, x5 are non-local from that block — fine, they refer to A's formals.

Hmm, but another wrinkle: per 4.1.3, a statement labeled in the head of the smallest enclosing block behaves as if declared there. Labels are not used. Fine.

But wait — can a procedure declaration appear in a block head and have its body reference formals of the enclosing procedure? Yes, non-local.

Also: A is called recursively. Each activation of A executes its body, creating a fresh B. When B calls A, a new activation… all textual substitution presumably handled by the translator.

Another pitfall: `A:=x4+x5` — assigning to the procedure identifier A within A's own body. Per 5.4.4, for a procedure declaration to define a function designator's value, an assignment must place the procedure identifier in the left part within the body. Yes.

Now the top-level program:

```
ova kam kk; tiv kk:=0 nep 1 lum 10 ra emitn(1,A(kk,2,-3,1,-1,4))... 
```

Hmm, emitn — is it a procedure or statement? A standard procedure: "emitn(channel, i): writes…". Presumably usable as a procedure statement: `emitn(1, A(...))`. Let me just write it and test.

Let me also predict the expected output to cross-check against the tool. Let me try to compute the true semantics by writing a simple mental simulator… actually, let me write a Python model in my head — too error-prone. Better: I can write a test in Tarn and iterate.

Actually, better idea: implement a direct recursive simulation in Tarn using the very call-by-name mechanism, and trust the output. But I can't be certain the output is "correct" — but the task says "exactly implement the recursive function A as described below." So the semantics is the semantics of Tarn's call by name. If my program matches the description, the output is whatever the correct semantics gives. The only risk is if my Tarn program deviates from the description (e.g., if k accidentally passes by name).

Let me re-check the description once more for hidden traps: "A has an integer parameter k, and 5 parameters x1..x5." — k is by value, x's by name. In my program: k in the value part? I wrote the spec `kam k;`. But how do we pass k by value? Value part: `yor <identifier list>;`. So the heading: `kam mib A(k,x1,x2,x3,x4,x5); yor k; kam x1,x2,x3,x4,x5;`.

Wait, but can x1..x5 be specified as kam even though they receive expressions including B (a procedure)? Spec kam means type kam — B is a function designator of integer type, fine. And x1..x5 are never used anyway. But maybe the translator type-checks B against kam? It's kam typed. OK.

Hmm, one point: `kam mib A(k,x1,x2,x3,x4,x5); yor k; kam x1,x2,x3,x4,x5; ova ...` — the translator must correctly parse the value part and the spec part. Value part: `yor k;`. Spec part: `kam x1,x2,x3,x4,x5;` — but `kam x1` — kam is a type and also a declarator… fine.

Then A's body: I want to include a declaration `kam mib B;` — as a block: `ova kam mib B; ...`. But wait: block head is `ova <declaration> ; ...`. `kam mib B;` is a procedure declaration as a declaration. Then the compound tail: if statement. So:

```
kam mib A(k,x1,x2,x3,x4,x5); yor k; kam x1,x2,x3,x4,x5;
ova kam mib B; B:=ova k:=k-1; B:=A(k,B,x1,x2,x3,x4) eki; zu k<=0 ba A:=x4+x5 ko A:=B eki
```

Hmm — B:=... where B:=... appears as a statement in B's body: assignment to a procedure identifier is a valid assignment statement (left part: procedure identifier). But wait: B's body itself — `ova k:=k-1; B:=A(k,B,x1,x2,x3,x4) eki` is a compound statement. Inside it, `B:=...` assigns to B. OK.

Hmm, but there's a problem: in B's body, `k:=k-1` — k is non-local (formal of A, by value). Assignment to a call-by-value formal — per 4.7.3.1, the call-by-value parameter is like a local variable of the fictitious block. Assignment is fine.

Another potential parsing pitfall: A's body: block `ova kam mib B; <statement> eki`, statement = `zu k<=0 ba A:=x4+x5 ko A:=B`. Good.

Top level:

```
ova kam kk;
tiv kk:=0 nep 1 lum 10 ra ova emitn(1,A(kk,2,-3,1,-1,4)); emits(1,"\n") eki
eki
```

Hmm — emitn as a procedure statement: `emitn(1, A(...))`. Is emitn a procedure or statement? The note says "standard procedures." A procedure statement is just an identifier with optional parameter part — a bare `emitn(1, A(...))` parses as a procedure statement. But `A(kk,2,-3,1,-1,4)` as an argument — an expression (function designator). Good.

Wait, another potential parsing pitfall: inside A's body, `A:=B`: B is a procedure identifier — occurrence on the right-hand side = activation (call). Good. And inside B's body `B:=A(k,B,...)`: the B on the right is an actual argument — B is passed by name as the x1 argument (unused). The A(...) call is a function designator activation.

Also: does `A:=B` work? A's value is set to B's value. Then in the top-level `emitn(1, A(kk,...))` — A as a function designator. Good.

Potential issue: the top-level program is a block `ova kam kk; ...` — the outermost block requires a declaration; kam kk is a declaration. Good. Also all identifiers must be declared (except standard functions). emitn, emits are standard.

Let me also think about whether the translator handles procedures as actual arguments and nested procedure declarations. Should be — the task is designed to be solvable in Tarn.

Let me predict the output values by careful simulation so I can sanity-check the tool's output. Actually, should I first write a separate Tarn program implementing A with explicit semantics? No — I can't independently simulate; I'll just reason.

Actually, let me try to carefully compute what the correct semantics gives, in order to verify the output. Define A activation state: (k, e4, e5), where e4, e5 are lazy expressions (symbolically as name references). The chain structure is complicated. Instead, let me trust the tool's output while verifying with an independent brute-force model in Python… I don't have a Python tool. Only compile_and_run for Tarn.

Hmm, I could also write a second Tarn program that implements A's semantics via a different mechanism (e.g., pass parameters as strings representing expressions?) — too complicated. Or implement A with call by value and compare with different structures? The semantics of call by name is what it is; the Tarn program I write is a direct transcription. If it compiles and prints 11 numbers, I need to judge plausibility.

Let me hand-compute a few values via careful lazy evaluation and verify.

Setup: top-level call A(k0, 2,-3,1,-1,4), k0 = 0..10.

A activation: if k<=0 → result = V(x4)+V(x5), where V(expr) evaluates the expression (may recursively call functions). Otherwise result = V(B), where B is its own B.

B_j (B of level-j activation, where level 0 = top): when called: decrement level-j's k; then result = result of A(k_j_after, B_j, x1_j.., ...) call — new activation level j+1 with parameters (k', B_j, x1_j, x2_j, x3_j, x4_j).

So the only things that matter: k_j and the expression identities of x4, x5.

Level 0: k=k0, x4=-1, x5=4.
Level 1 (from B_0): k = current k_0 (after decrement), x4 = x3_0 = 1, x5 = x4_0 = -1.
Level 2 (from B_1): k = current k_1 (after decrement), x4 = x3_1 = x2_0 = -3, x5 = x4_1 = 1.
Level 3: k = current k_2, x4 = x1_0 = 2, x5 = x4_2 = -3.
Level 4: k = current k_3, x4 = x3_3 = x2_2 = x1_1 = B_0, x5 = x4_3 = 2.
Level 5: k = current k_4, x4 = x2_4 = x1_3 = B_2, x5 = x4_4 = value… wait, level 5's x4 expression = level 4's x3 expression = level 3's x2 = level 2's x1 = B_1. So level 5's x4 = B_1. x5_5 = x4_4 = expression B_0? Wait, level 4's x4 = B_0, so level 5's x5 = level 4's x4 = B_0 expression. And level 5's x4 = level 4's x3 = level 3's x2 = level 2's x1 = B_1.

So expressions: at level n>=1, x1_n = B_{n-1}. x4_n and x5_n trace back to some earlier level's parameter: x4_n = x3_{n-1} = x2_{n-2} = x1_{n-3}; x5_n = x4_{n-1} = x1_{n-4} (for n>=4, tracing x1_{n-4}; for n=3, x5_3 = x4_2 = x3_1 = x2_0 = -3; x4_3 = x1_0 = 2; for n=4, x4_4 = x1_1 = B_0; x5_4 = x4_3 = 2; for n=5, x4_5 = x1_2 = B_1, x5_5 = x4_4 = B_0; n=6: x4_6 = x1_3 = B_2, x5_6 = x4_5 = B_1; and so on.

Evaluation dynamics: every time we evaluate x4_n or x5_n at some level where that expression is B_j, B_j is called: decrement k_j (level j's current k), create a new activation with parameters… The new activation is a fresh level whose parameters reference B_j and earlier things. Hmm — but B_j passes x1..x4 of level j, not x1..x4 of the current context! So B_j always passes the parameter tuple of level j. So calling B_j always creates a level-(j+1)-like activation with k = k_j-1 (after decrement), x4 = x3_j, x5 = x4_j — depending on the current k_j.

So the state of the whole system is effectively the vector of current k values (k_0, k_1, ..., which exist as needed). Calling B_j: k_j decremented, then descend the chain from level j+1 until reaching an activation with k<=0, returning its x4+x5 value.

The descent: activation with k>0 → call its own B → that B decrements its level's k, descends… so a chain: level j+1 (k = k_j - 1): if k<=0, return x4+x5; else call B_{j+1}: decrement k_{j+1}… wait — careful: which B? The B of the level-(j+1) activation — a freshly created B (level j+1 activation's own B). Each level activation has its own B. When level m's activation runs, its body: k>0 → call B_m (level m's B). B_m decrements level m's k and calls A with level m's x1..x4 → level m+1 activation.

So during descent through newly created activations, each activation's level number increases, but the B called at level m is B_m, and B_m passes level m's parameters — which are the newly created activation's parameters, not level m of the top chain! Wait, no. Hmm. Confusion: "levels" as a static nesting don't persist across calls. Each call to B_j creates one new A activation whose x4, x5 reference expressions x3_j, x4_j — but B_j's x3_j, x4_j are B_j's own parameters = by name the actual arguments given when B_j was called!

Ah — that's the key. Call-by-name parameters: when B_j calls A(k, B_j, x1_j, x2_j, x3_j, x4_j), the new activation's x4, x5 are names bound to B_j's x3_j, x4_j expressions, which are names bound to B_j's caller's arguments, which are names bound to whatever activation B_j belongs to… B_j is local to some A activation (level j in the current dynamic chain). B_j's x3 parameter is by name = the 3rd argument given when the activation containing B_j was created.

So the structure: when B_j is called, it creates a new activation N with parameters (k_j-1, B_j, X1, X2, X3, X4), where X_i are by name the expressions of B_j's parameters — but wait, B_j is a parameterless procedure! B_j's body references x1_j..x5 as non-local names → resolved in B_j's owning A activation's context. So B_j's body's `A(k, B_j, x1, x2, x3, x4)` references the current values/expressions of x1..x5 of the activation owning B_j.

Now: is B_j fixed to one activation? In my program, each A activation's body creates a fresh B (declaration inside the body block). But due to textual substitution / call-by-name, when a new activation is created by B_j calling A, that activation's body declares its own new B. So B is per-activation, dynamically. OK.

So let me define the system precisely as a dynamic process. State: a stack of activations, each with (k, x1..x5) as lazy names. But effectively what matters is only k, x4, x5 at each activation.

Process function: A-call(k0, e1..e5): if k0<=0 → return V(e4)+V(e5); else return V(B), where B is this activation's B: call B → decrement this activation's k (state change!), then return result of A-call(this k, B, this e1..this e4) (new activation).

So: A-call(k0,...) with k0>0 mutates k0 → k0-1 and recurses with k0-1 (but with shifted parameters). Note the mutation: the current activation's k changes; but it's about to return anyway. The mutation only matters if the same activation's B is called again later — which can happen: if a deeper expression references this activation's parameters! For example: level 4's x4 = B_0 (level 0/top activation's B). When evaluating that, B_0 is called again → level 0's k is decremented again.

So state tracking: maintain an array of k values K[0..max] for each activation created so far (each has its own k). And the expression tree is fixed statically: parameter references form a DAG.

Let me enumerate the static expression graph. Every A activation has 5 parameter names. Names resolve dynamically. Hmm, but the chain is: activation created by B call: its x4 = caller activation's x3, x5 = caller's x4. If we label each activation in creation order, we can track by symbolic references.

Let me just simulate the top-level k0 case by hand… this is getting heavy, but let me try to simulate generally. Actually — maybe simpler: let me write a second Tarn program that computes the same function A using a different encoding, e.g., pass x4, x5 as… no.

Alternative: I'll trust the direct transcription but verify plausibility of the output and check for termination. Let me think about what the output should look like for each k0:

k0=0: base immediately: x4+x5 = -1+4 = 3. ✓.

k0=1: activation (k=1, x4=-1, x5=4) → k>0 → call B → k0: 1→0 → call A(0, B0, x1_0..x4_0): new activation (k=0, x4=x3_0=1, x5=x4_0=-1). Base: V(x4)+V(x5) = 1 + (-1) = 0. So A(1)=0.

k0=2: A(2,...)→B0→A(1, B0, 2,-3,1,-1) [new activation, k=1, x=(B0,2,-3,1,-1)] → k=1>0 → call B1 → k1: 1→0 → A(0, B1, B0,2,-3,1) → base: x4=B0, x5=B1 → V(B0)+V(B1).

V(B0): call B0 → k0 (top activation's k, currently 2) → 1 → call A(1, B0, 2, -3, 1, -1) — a new activation identical to the "k0=2" first step but with k=1: activation (k=1, x4=1, x5=-1)→ k>0 → B → k:1→0 → A(0,..., x4 = x3 = -3? Let me compute: the activation created by B call has x4 = its own x3, x5 = its own x4. Activation (1, B0,2,-3,1,-1): x3=-3? x3 = -3 yes (3rd parameter). Hmm wait, parameters: (k, x1=B0, x2=2, x3=-3, x4=1, x5=-1). So its x4=1, x5=-1. Its B decrements k 1→0, calls A(0, B, x1,x2,x3,x4) → new activation (k=0, x4=x3=-3, x5=x4=1) → base: V(-3)+V(1) = -2. So V(B0) here = -2.

V(B1): B1 belongs to activation (k=1, x=(B0,2,-3,1,-1)) — calling B1: its k: 1→0, call A(0, B1, B0, 2, -3, 1) → base activation (k=0, x4=B0, x5=B1) → value = V(B0)+V(B1). V(B0): call B0 → k0: 1→0 → A(0,...) → -2 as computed. V(B1): call B1 → k1: 0→-1 → A(-1, B1, B0, 2, -3, 1) → base: x4 = x3 = -3, x5 = x4 = 1 → V(-3)+V(1) = -2. So V(B1) = -2 + (-2) = -4?? Wait: A(0, ...) activation has x4 = its x3 = B0 expression, x5 = its x4 = B1 expression → value = V(B0) + V(B1) = (-2) + (-2) = -4. Hmm wait, but V(B0) here: B0 is top-level B (k0 is currently 0 → decremented to -1 → A(-1,...) → base with x4=-3? Let me redo: B0 call: k0: 0→-1. Call A(-1, B0, 2, -3, 1, -1): activation (k=-1, x4 = its x3 = -3, x5 = its x4 = 1)? Wait — the new activation's parameters: 1st k=-1, 2nd x1=B0, 3rd x2=2, 4th x3=-3, 5th x4=1, 6th x5=-1. Base (k=-1≤0): V(x4)+V(x5) = V(1)+V(-1) = 0.

Ugh, I made an error: the new activation's x4 is its own 5th parameter = actual 4th argument = x3 of caller (=-3)? Caller (activation A1 = (k=1, x1=B0, x2=2, x3=-3, x4=1, x5=-1)) passes x1,x2,x3,x4 = B0,2,-3,1 as arguments 2..5. New activation's parameters: k'=k0', x1'=B0? no wait: B passes (k, B, x1, x2, x3, x4) — arguments: k'=k0'-… arguments: (k', B_caller, x1, x2, x3, x4). New activation: x1'=B_caller, x2'=x1, x3'=x2, x4'=x3, x5'=x4. So new x4' = caller's x3, new x5' = caller's x4. For A1 (caller): x3 = -3, x4 = 1. So new activation: x4'=-3, x5'=1 → base value = V(-3)+V(1) = -2.

I'm making mistakes doing this by hand. There are many nested B calls, each mutating a k. Let me carefully build a simulation model in my head… honestly, hand simulation is too error-prone.

Better plan: write the Tarn program, run it, and also write a brute-force check program using a different but semantically equivalent construction? I can't easily construct an independent implementation of call-by-name in Tarn… actually I can: implement the lazy evaluation semantics via explicit closures? Tarn has no closures other than procedures. Hmm.

Alternative sanity check: hand-verify small cases k0=0,1,2,3 with careful tracing, and compare with the program's first few outputs.

Let me very carefully define the semantics and simulate k0=0..3.

Notation: an activation is a tuple (k, p1..p5), where p_i are expressions. Expressions are: constants 2,-3,1,-1,4, or a B-name (B_j for the j-th distinct B? but B's are per-activation and by-name arguments reference activations…).

The by-name resolution: when B_j's body references x1, that resolves to the current binding of j's… In Tarn, call by name textually substitutes the actual parameter into the body. B has no parameters — B's body references x1..x5 as free names, resolved to the activation enclosing B (lexically/dynamically — same thing here).

Key: B_j's body's `A(k, B_j, x1, x2, x, x3, x4)`: at the time of B_j execution, x1..x5 refer to the parameter names of the activation owning B_j. When was that activation created, and what are its parameters?

Each activation a has: k_a (integer), and 5 parameter slots, each holding an expression. Expression: a constant, or "parameter slot i of activation b" (by name). Evaluating slot i of activation a: if constant → constant; if slot reference (b,i) → evaluate slot i of activation b (this may mutate k_b and cause calls…).

Now the process:

A-call with (k0, constants (2,-3,1,-1,4)) → activation a0. If k0<=0 return V(a0.4)+V(a0.5) [slots 4,5 = x4,x5]. Otherwise → call B(a0) → mutate k_{a0} := k_{a0}-1 → return A-call(k_{a0}, args: (k, B(a0), a0.1, a0.2, a0.3, a0.4)) → new activation a1 with slots: k_{a1}=k_{a0} (after decrement), slot1=B(a0), slot2=a0.1, slot3=a0.2, slot4=a0.3, slot5=a0.4.

Note: the activation's own k is not a by-name parameter (it's by value) — a plain integer.

Calling B(a) where a is the owning activation: k_a -= 1; return result of A-call(k_a, (k_a, B(a), a.1, a.2, a.3, a.4)) → new activation with slot1 = B(a), slot2 = a.1, slot3 = a.2, slot4 = a.3, slot5 = a.4, k = k_a.

Wait, B passes (k, B, x1, x2, x3, x4) — so the new activation's slots: s1=B(a), s2=a.1, s3=a.2, s4=a.3, s5=a.4, and its k = a's current k.

So: define activation n's tuple as (k_n, s1..s5). s references: s1 = B(owner), si = (owner).(i-1) for i=2..5.

Now simulate k0:

k0=0: a0: k=0 → result = V(a0.4)+V(a0.5) = V(-1)+V(4) = 3. Output 3.

k0=1: a0: k=1>0 → B(a0): k0: 1→0; create a1 (k=0, s=(B0,a0.1,a0.2,a0.3,a0.4)=(B0,2,-3,1,-1)). a1: k=0 → result = V(a1.4)+V(a1.5) = V(a0.3)+V(a0.4) = V(-3)+V(1) = -2??

Wait. a1.4 = a0.3, a1.5 = a0.4. a0.3 = -3 (constant), a0.4 = -1 (constant). So result = -3 + (-1) = -4?

Hmm wait, a0's slots: s1=2, s2=-3, s3=1, s4=-1, s5=4. a1.4 = a0.3 = 1! Because a0.3 is the third slot = 1. Let me redo: a1 = (k=0, s1=B0, s2=a0.1, s3=a0.2, s4=a0.3, s5=a0.4). a0.3 = 1 (x3 = 1). a0.4 = -1. So a1 result = 1 + (-1) = 0. Yes, A(1)=0, matching the earlier result.

k0=2: a0: k=2 → B0: k0→1; a1 (k=1, s=(B0,2,-3,1,-1) referencing a0's slots: s4=a0.3=1, s5=a0.4=-1). a1: k=1>0 → call B1 (a1's B): k1: 1→0; create a2 (k=0, s=(B1, a1.1,a1.2,a1.3,a1.4) = (B1, B0, 2, -3, 1)). a2: k=0 → result = V(a2.4)+V(a2.5) = V(a1.3)+V(a1.4) = V(-3)+V(1) = -2.

Wait, a2.4 = a1.3, a2.5 = a1.4. a1.3 = a0.2 = -3, a1.4 = a0.3 = 1. So result = -3+1 = -2. A(2) = -2. Matches the earlier result.

k0=3: a0: k=3 → B0: k0→2; a1 (k=2, s=(B0,a0.1,a0.2,a0.3,a0.4)). a1: k=2>0 → B1: k1→1; a2 (k=1, s=(B1, a1.1,a1.2,a1.3,a1.4)=(B1,B0,2,-3,1)). a2: k=1>0 → B2:

## Turn 2

Let me write the program and test it with the tool.

## Turn 3

Need a specification part with the specification of the formal parameters. k should be specified as kam, but call-by-value is needed. Specifier: is kam the specification for the parameter list including the ones called by name? The spec part is "<specifier> <identifier list> ;". Let me try writing it: kam x1,x2,x3,x4,x5; yor... Actually, all parameters should be called by name (call-by-name). That's because x1..x5 are expressions that get evaluated every time they're used. So spec: kam k,x1,x2,x3,x4,x5; but yor k makes it call-by-value — that's good for k. Spec part: yor k; kam x1,x2,x3,x4,x5; wait, is the specifier for the call-by-value parameter in the spec part just "kam k;"? According to the report, parameters called by value must have a specification. Just write kam k,x1,x2,x3,x4,x5; — but doesn't a specifier mean call-by-name? The spec part is used to give kind/type information. In the example, yor n appears in the value part, and there's also kam n in the spec. I'll put yor k; kam x1,x2,x3,x4,x5; in the value part.

Wait, but if k is call-by-value and x is call-by-name, then "the value of k inside the activation is that activation's own copy" — right, call-by-value is natural.

However, B is passed as the second argument, and B must be usable as a call-by-name expression. The formal parameter x2 receives B (a parameterless function designator = an expression). When x2 is used inside A... does it actually get used? In A, x4 and x5 are used. x2 is passed to B's A call. No problem.

Also the error: "invalid use of delimiter 'ova' as an expression operand" — is it because of the assignment B:=ova? B is a procedure identifier that takes an expression... hmm, B:=<expr> assignment sets the function's return value. B is a parameterless function designator (procedure identifier) — according to 5.4.4, assigning to the procedure identifier inside the body sets the return value. But the body of B is "ova k:=k-1; ...; eki" — a block, not an expression. You can't assign a block to B:=. Instead B's body is: k:=k-1; A:=A(k,B,x1,x2,x3,x4)? But A:=A(...) assigns to A, but A is the currently running activation — A is not local; A is a procedure identifier from outside... actually, if I write an assignment to A inside B's body, it will set A's return value in the current activation. But wait — the task says B sets the value returned as A's return value. So B's body: k:=k-1; A:=A(k,B,x1,x2,x3,x4). But when using A as a function designator inside the body — "any occurrence of the procedure identifier inside the procedure body, other than in the left-hand part of an assignment, denotes activation of the procedure." A here is nonlocal, and since the body acts like a block, it should be fine.

But when B is used as an argument: "when called, B..." — when used as an actual argument, it becomes a call-by-name expression. B is used as the second actual argument — as a function designator with empty parameter part. When the receiving side uses it, activation occurs.

Problem: does "B:=A(k,B,...)" work as an assignment to a nonlocal procedure identifier? Should work.

But the parser's error about "ova" as expression operand was due to a line structure problem — my line 2 was "ova kam mib B; B:=ova...". Actually ova starts a compound statement, which is fine at statement level; but the error says invalid as expression operand. Hmm, "invalid use of delimiter 'ova'" — maybe because the preceding statement wasn't terminated properly. My whole thing was one long line. The procedure body has to be a single statement. I'll structure it as follows:

kam mib A(k,x1,x2,x3,x4,x5); yor k; kam x1,x2,x3,x4,x5;
  kam mib B; B:=k:=k-1; A:=A(k,B,x1,x2,x3,x4); eki ...

Hmm, B's body: a statement. B is kam mib B; formal parameter part empty. Body: k:=k-1; A:=A(...). But then B as a function designator: the value of a function designator is the last value assigned to the procedure identifier in the body — B's value = A's result. But B is never used as a value except when it's passed to A and used as a parameter. x2 is used... actually x2 is never used inside A, it's just passed along. So B never needs a value, just an activation. But "pass B as a second argument itself (so that every time that parameter is used, B is called again)" — in my program it's never used, so no problem.

Wait — is it OK to use A recursively as a function designator inside A's own body? A is called as a function designator inside A's body. Should be fine.

Also the assignment A:=A(k,B,...) inside B's body: A is a nonlocal procedure identifier; assignment to it sets the return value of A. But which activation? The current one — A's activation. Good.

Now the top-level call: A(kk,2,-3,1,-1,4) as a function designator, using its value. When k<=0, A:=x4+x5, so it needs the value; when k>0, A:=B triggers B, which triggers A, and so on.

One concern: k is called by value (yor k). Spec "kam x1,x2,x3,x4,x5;" — wait, does the spec part mean that these are called by name? Formal parameters not in the value list are call-by-name. Good.

But x1..x5 are kam expressions that get evaluated every use — since it's call-by-name, that's fine.

Now, the structure of the main program: the whole program is a block. Let me write it:

kam mib A(k,x1,x2,x3,x4,x5); yor k; kam x1,x2,x3,x4,x5;
  kam mib B; B:=k:=k-1; A:=A(k,B,x1,x2,x3,x4); eki;
  zu k<=0 ba A:=x4+x5 ko A:=B
eki;
ova kam kk; tiv kk:=0 nep 1 lum 10 ra ova emitn(1,A(kk,2,-3,1,-1,4)); emits(1,"\n") eki

Wait, the assignment B:=k:=k-1 — chained assignment left-hand list: "B:=k:=k-1" isn't valid; the assignment statement is a list of left parts followed by an expression: "B:= k:=k-1"? No. Actually it's a left-part list: <left part list> <expression>. Chaining "a:=b:=expr" is invalid. Write it as B:=k:=...? No. Use two statements: k:=k-1; A:=A(...).

But note: is "k:=k-1" inside B's body — k is a call-by-value formal parameter of A; B accesses k as nonlocal, and assignment to it modifies A's activation's copy. Good.

The value of B itself: B:=A(k,B,...) sets B's value, and that equals A's result. Fine, not needed.

Actually wait: can I even assign to B in the first place? B is a kam mib with empty formal parameters, and the assignment inside the body is permitted (5.4.4). Yes.

Top-level: A(kk,2,-3,1,-1,4) as a function designator inside an emitn call. The value of the function designator = the value of A. Good.

Let me try it.

## Turn 4

Error: "identifier 'B' missing from formal parameter list" and "formal parameter 'k' not specified". Hmm. Is the problem "kam mib A(...); yor k; kam x1,x2,x3,x4,x5;" — maybe the value part / specification part parsing is wrong. Perhaps the specification part requires the specification of all formal parameters, and it's getting confused. Also "identifier 'B' missing from formal parameter list" — is B appearing somewhere it shouldn't? Maybe a nested procedure declaration inside a value part isn't allowed? Actually, B is declared inside A's specification part... no wait, B is declared in A's body. The heading is: kam mib A(k,x1,x2,x3,x4,x5); yor k; kam x1,x2,x3,x4,x5; then the body: kam mib B; ... — the body must be a single statement. A statement like "kam mib B; ...; A:=...; B:=...". Procedure declarations within a body — are these permitted as statements? In the grammar of this report, <declaration> contains procedure declarations, and they appear in the block heads ova...eki. In other words, a procedure declaration must appear after the ova of a block! The body of B, "k:=k-1; B:=A(...)", is a sequence of statements, but does the parser accept a sequence of statements as a body? A procedure body is a <statement>. A sequence "S1; S2" is not a single statement unless it's a compound statement. In Example 1: mib euler(...); ...; ova kam i,k,n,t; ...; eki euler — here the body seems to begin with "ova", and then after "eki euler", "euler" appears. So the body is ova...eki, a block containing declarations.

Then, how do you declare a local procedure B inside A? B's declaration must go inside an ova block: ova kam mib B; ...; B:= ...; ...; eki. Hmm wait, but "mib B; k:=k-1; ...; A:=A(...)" — inside the ova block the declaration is "kam mib B; <procedure heading> <procedure body>" where heading = B; (empty formal parameter part) then value part empty, specification part empty, and then body = a statement. Body = "k:=k-1; B:=A(...)" — again a sequence. Use an ova compound statement: ova kam mib B; k:=k-1; ...; eki; hmm, this is getting ambiguous.

Let me model B's declaration on a nested declaration inside the ova block in Example 1. Actually there's an easier way: write the declaration part in A's body like this:

ova kam mib B; ...; — the declaration is "kam mib B; B(); ...". Form: <procedure identifier><formal parameter part>; value; spec; body. So "kam mib B;;"? Formal parameter part is empty → "kam mib B; ; ..." hmm, two semicolons? The heading syntax is: <procedure identifier> <formal parameter part>; <value part> <specification part>. If both are empty, "kam mib B;;". Then body = statement: k:=k-1; B:=... — again a sequence. Use an ova...eki compound statement as the body.

The previous error "identifier 'B' missing from formal parameter list" — maybe because of the sequence of statements inside A's body: "kam mib B; k:=k-1; ..." the parser may have taken "kam mib B" as a procedure declaration, and then taken "k:=k-1" as the heading of...? Hmm, but "B is missing from the formal parameter list" — perhaps it parsed "kam mib B; ... " and complained that B is being used as an argument without being declared? No...

Also, maybe the top level of the program must be a block starting with ova. Let me restructure the entire program as follows:

ova kam mib A(k,x1,x2,x3,x4,x5); yor k; kam x1,x2,x3,x4,x5;
    ova kam mib B; ova k:=k-1; B:=A(k,B,x1,x2,x3,x4) eki eki;
    ...
Hmm, wait, but B itself is also a procedure declaration. Nesting: A's body contains a declaration. The body must be a statement: use an ova block containing declarations and statements:

Body of A = ova kam mib B; <B's body>; A:=... no wait.

Actually the body of A can be written directly: ova kam mib B; ...; zu k<=0 ba ... ko ... eki.

Declaration of B: kam mib B; then a heading is needed. Form: kam mib B; (empty formal parameter part) ; (empty value) (empty spec) body. Textually: "kam mib B;;" then body. Body of B = a single statement = an ova compound statement: ova k:=k-1; B:=A(k,B,x1,x2,x3,x4) eki? Hmm wait, "k:=k-1; B:=..." as a sequence is not a statement. But maybe the parser is lenient? Better to use an ova compound statement.

But wait — does B:=A(...) work when B has no formal parameters? A function designator B with empty parameter part — the procedure identifier itself is a complete expression (4.7.5.4). OK.

Also B:= assigns B's value. B's value = the result of A. Not required but fine.

Actually maybe it can be even simpler: make B not a function but a procedure statement? B has to be passed to A as an argument (as the 2nd actual parameter), so it must be an expression → a function designator with empty parameter part. Good.

Let me write it:

ova kam mib A(k,x1,x2,x3,x4,x5); yor k; kam x1,x2,x3,x4,x5;
  ova kam mib B;; ova k:=k-1; A:=A(k,B,x1,x2,x3,x4) eki eki;

Wait — inside A's body, before the "zu" statement, there's a declaration. Structure of A's body: ova kam mib B; ...; zu k<=0 ba ... ko ... eki.

Hmm, but does the empty formal parameter part require ";;"? The formal parameter part of the heading B is empty, then ";", then value part empty, then specification part empty, and then the body. So "kam mib B;;" and the body. The body of B is an ova compound statement: ova k:=k-1; A:=A(k,B,x1,x2,x3,x4) eki.

So the complete form:

ova kam mib A(k,x1,x2,x3,x4,x5); yor k; kam x1,x2,x3,x4,x5;
   ova kam mib B;; ova k:=k-1; A:=A(k,B,x1,x2,x3,x4) eki eki;
   zu k<=0 ba A:=x4+x5 ko A:=B
eki;
ova kam kk;
   tiv kk:=0 nep 1 lum 10 ra ova emitn(1,A(kk,2,-3,1,-1,4)); emits(1,"\n") eki
eki

Wait, the top level: the program must be a single block; two top-level ova blocks separated by ";"? The program is a single block or compound statement. Two blocks separated by ";" — maybe not allowed. Let me wrap everything in one ova: but then A's declaration would be local to the outer block, and it's fine to use it in the inner block (nonlocal). Let me write:

ova kam mib A(...); ...; kam kk; tiv ...; eki

Actually the declaration of kk is kam kk;. Let me write it as:

ova kam mib A(k,x1,x2,x3,x4,x5); yor k; kam x1,x2,x3,x4,x5;
    ova kam mib B;; ova k:=k-1; A:=A(k,B,x1,x2,x3,x4) eki eki;
    zu k<=0 ba A:=x4+x5 ko A:=B
  eki;
  kam kk;
  tiv kk:=0 nep 1 lum 10 ra ova emitn(1,A(kk,2,-3,1,-1,4)); emits(1,"\n") eki
eki

The outer block contains two declarations (A and kk) and one statement (the tiv statement). The Tarn block's grammar: block head = ova declaration (; declaration)*; compound tail. OK.

One concern: "kam mib B;;" — an empty formal parameter part is written as nothing between mib B and ;. But "mib B" — a procedure identifier without a parameter part; according to 4.7.5.4 the procedure identifier itself becomes an expression. OK.

Another concern: assigning to B inside B's own body — allowed. And using B as an actual parameter inside B's body — B resolves to the local B, no problem.

Let me test.

## Turn 5

"formal parameter 'k' not specified" and "specification part is incomplete" — this seems to be because the parser treats the first "mib" differently at the head of a program. The errors on lines 5-7 cascade. The issue: maybe at the program level, the declaration is parsed, but the specification part of A's heading "yor k; kam x1,...;" — "kam x1,x2,x3,x4,x5;" — perhaps the specification part requires all formal parameters to be specified, and something is broken. "formal parameter 'k' not specified" despite "yor k" being present. Hmm, maybe "yor k;" gets parsed as a value part, and then "kam x1..." gets parsed as the specification. It should work. But maybe the parser doesn't accept "yor" with the "kam mib" combination? Or maybe "mib A" in the procedure heading at the program level…

Let me try a minimal test: a program with just a single kam mib procedure having a yor parameter, called from the top level. Test the parser's behavior.

## Turn 6

"Missing semicolon after procedure declaration" — meaning, the procedure body needs to end with an `eki` that closes the body's own block. When the body is `ova ...; A:=k+1` — the body is a complete block `ova kam k; A:=k+1 eki` — that's a statement. Then a `;` is needed after it? The parser seems to be expecting `;` after the procedure declaration. In the report's examples, a procedure declaration ends with just `eki mib ...`, without any semicolon. But the implementation might be requiring `;`. Let me try adding a `;` after the inner `eki`.

## Turn 7

The problem is that in this parser, procedure declarations must be at the top level of the block, i.e., the declaration must come before the statements in the block header. My previous error was that the body ended with `eki` and then... actually, in the first attempt, `ova kam mib A(k,...)` was inside the block — the error was that the formal parameters weren't being specified. In attempt 4, the error was that formal parameter 'k' was unspecified. Hmm, the specification was `yor k; kam k;`, but the error still says 'k' is unspecified. Interesting — perhaps `yor k` requires k to be of a different type... or maybe the problem is that the procedure declaration is nested inside another ova, and the parser misparses the body's `ova` as the start of the procedure heading. Let me try a top-level procedure declaration inside the main block. In the example in section 5.4.2, the procedure declaration appears inside the block header. Let me write it cleanly:

## Turn 8

The error "identifier 'B' missing from formal parameter list" indicates that `kam mib B;` is being parsed as a procedure declaration (the B procedure declaration is ambiguous!). Also "formal parameter 'k' not specified" — yor k; kam k; should specify k, but... it seems the parser is getting confused. Perhaps the problem is: the nested `kam mib B;` within A's declaration is being parsed as the start of a new declaration and interfering. Also, the errors "formal parameter 'k' not specified" and "specification part of procedure 'A' incomplete" might be because the parser is treating `kam mib B;` as the beginning of A's specification part? The specification part uses specifiers `wun|tep|kam|dol|hep|gos|yat|mib`. After A's `yor k; kam x1,...`, there is a `kam mib B;` inside the body — the parser might interpret `kam mib B; ...` as A's declaration's specification part `<specifier> <identifier list>;`, treating it as `kam mib B;` — this is `kam` type-specifier, `mib`-specifier, identifier `B`. Next `k:=k-1` etc. That might explain the errors: since B got consumed as a specification identifier, the parser is misparsing.

The "identifier 'B' missing from formal parameter list" error occurs on line 1 for A's heading... Actually, the parser might have taken `kam mib B` as a specification and then failed.

Workaround: separate declarations by placing them as separate declarations within the block header: declare A's nested B at the top-level block scope? But B needs to belong to each activation... if B is non-local, all activations share a single B declaration, but B refers to k, x1... as non-local names — with call-by-name substitution, B's body would refer to the current activation's k. But B itself is passed as an argument to A; since B is a parameterless procedure declared within the block header, it can be declared only once in the top block, and its body `k:=k-1; ...` uses k, x1..x5, A as non-local. At the call site of B, k resolves to the k of the innermost activation — which is exactly what we want with name semantics.

But wait — B is passed as an actual parameter; the formal parameter x2 accepts procedure identifiers as actual parameters, no problem. When B's body executes, references to k are dynamically bound — since the Tarn implementation is probably textual/translational, name replacement may not work dynamically for procedure arguments. Hmm, it's risky, but let's try the simpler approach: avoid a nested B within a nested declaration by declaring B separately.

Actual structure: block header with declarations: kam mib A(...)... but A's body contains B... Let me try declaring A without nesting B: the block header contains declarations: kam mib A(k,x1,x2,x3,x4,x5); ...; and separately kam mib B(); ...; where B uses k, x1, x2, x3, x4 non-locally. And A's body: `zu k<=0 ba A:=x4+x5 ko A:=B;` where B is called as a procedure statement/function designator.

But the parser confusion earlier might recur when the nested `kam mib B` is parsed as a specification. Let's avoid nesting entirely.

Concern: when B executes `k:=k-1`, which k? With name substitution, textual substitution of formal parameters doesn't happen for B — B doesn't have k as a formal parameter; it uses the non-local k. In a typical recursive translator, non-local resolution... does the translator resolve static scopes? Actually Tarn semantics is block-scope lexical, but the actual implementation might translate to C using actual pointers to variables. If it's call-by-name and A is recursive, k is A's parameter, but A's parameter is called by value (yor k) so each activation has its own copy... but with C translation, recursion is implemented via procedures; if each call gets a fresh stack frame, it will probably work correctly.

But B is passed as an argument to A; B's body references k, x1..x5 as non-local — at B's definition location (top block), these are not declared non-locally. Errors like "identifier 'k' not declared" etc. occurred.

Alternative: make k etc. of A formal parameters and define B in a way that can reference them... B is declared inside A's body. The parse problem seems to be in how the parser handles `kam mib B` inside a specification context.

Let me look at the error again: for the declaration line: "identifier 'B' missing from formal parameter list", "formal parameter 'k' not specified", "specification part of procedure 'A' incomplete". It seems the parser read `kam mib B;` and treated `kam` as a specifier, `mib B` as an identifier list (mib and B), and expected B's formal parameter list... no wait, actually the error is about A's heading: "identifier 'B' missing from formal parameter list" — did the parser treat the whole thing as A having formal parameter B? Strange.

Maybe the problem is elsewhere: `yor k; kam x1, x2, x3, x4, x5;` — perhaps the implementation requires all formal parameters to be specified, and the parser stops correctly at `kam mib B;` and treats it as a specification part `kam mib B`? No, the specifiers are kam, mib, etc. Hmm.

Wait — the problem might be that `yor k;` is parsed but the specification part of the declaration ends... the errors also included "formal parameter 'k' not specified". Maybe with `yor k;` where k is also a kam-type type-specifier — that's fine. Or maybe the parser requires the specification part in a specific order, or maybe "kam mib B" being ambiguous with the specifier caused a misparse.

Let me test something simpler: a procedure with nested procedures in the body, where the outer has formal parameters.

## Turn 9

`B()` — call the empty-parameter procedure B with empty parentheses `()` and it fails: does `<actual parameter part> ::= <empty> | ( <actual parameter list> )` mean that `B()` is invalid? Actually, if we follow the syntax, an empty parameter part means no parentheses at all. In other words, call B without parentheses. But the error on line 2 says "missing formal parameter identifier" — is it `B()` inside the heading? Line 2 is `ova kam mib B(); B:=k+1; A:=B()`. Hmm, line 2 in the error corresponds to the line with `ova kam mib B(); B:=k+1; A:=B()`. "missing formal parameter identifier" is for B(): the parser reads `B(` and expects a formal parameter. And in the heading part `A(k, x); yor k; kam k, x;` there are no errors right now — good, the heading with yor k; kam k, x works when on separate lines? Interesting: the earlier failure might have been caused by `kam mib B;` being misparsed, or... actually, now A's heading has no errors. That means the earlier issue was related to B's empty parameter list `B()` being parsed. Use `kam mib B;` (empty formal parameter part) and call `B` without parentheses. But calling a parameterless procedure — in the spec, `<procedure statement> ::= <procedure identifier> <actual parameter part>`; empty is permitted. Let me try testing with B having no parentheses.

## Turn 10

Progress: A's declaration seems to be parsed. Line 6 is the for statement `tiv kk:=0 nep 1 lum 10 ra ...` — no wait, the current line is: line 6 is `eki kam kk;`? The error on line 6 is "invalid start of program", and line 7 is "'x' not declared". Hmm. The problem: `A:=B` where B is a parameterless procedure — maybe `A:=B` is being parsed as something weird. Or the problem might be a trailing structure: after the inner block's `eki;` comes `A:=x`, then `eki kam kk;` — hmm, "identifier 'x' not declared (see line 4)" — line 4 is A's heading line. This suggests that A's declaration ended early! After A's declaration `A:=x` ... the body of A: `<statement>` = `ova ... eki;` followed by `A:=x`, then `eki` closes the outer block. After that comes `kam kk;` — but a declaration after `ova` in the outer block head is fine. But an error at `kam kk;` on line 6 "invalid start of program or precompiled procedure"? Strange — the outer block was already closed... Ah wait: after A's declaration body `ova...eki; A:=x` there's an `eki` closing the outer block, then `kam kk;` — this is a declaration, which is invalid outside ova. So did the translator decide that A's declaration ended at the first `eki`?? No — actually, if the declaration body is `ova ... eki` and then `; A:=x ...` comes, the translator may consider A's body to be a compound statement `ova ... eki`, after which `A:=x` becomes part of the outer block's head — invalid.

That is, the procedure body must be a single statement; if you use `ova...eki` as a compound statement, it consumes the `;` after it. In Example 1 of the report, does the body span across and end with `...eki euler`, with a trailing procedure identifier? The example shows `**eki** euler`. Hmm, interesting — it seems the body ends with `eki`, followed by a procedure identifier. In fact, the example ends with `eki euler` and `eki Transpose`. This suggests the procedure identifier terminates it? Not in the grammar.

Alternative: don't make the body a compound statement — instead, have the body directly reference the local declarations? Can't do it without ova. Alternative: have A's body be the block `ova D; ...; S; eki` — but is `<unlabelled block>` missing in the original? The notes only show a warning about an unlabelled dummy statement. Hmm.

Simplest approach: make A's body an `ova` compound statement, and treat the whole thing as a statement ending with a procedure identifier, as in the example. But my test also had `kam kk;` after `eki`. The actual problem is that `A:=x` ended up outside A's body. That is, after the body `ova ... eki`, the parser expects the end of A's declaration and the continuation of the outer block head. So A's body can't be `compound; statement`. Make the body a block instead: `ova kam mib B; kam k, x; ... ; S; ...eki`? But `<unlabelled block> ::= <block head> ; <compound tail>` is missing from the original, as noted... though the notes don't mention that. The notes say the syntax includes blocks, and "unlabelled block missing in the original paper" was a note in the report. Maybe the translator supports it. Let me test with a block body: `mib A(k,x); yor k; kam k, x; ova kam mib B; kam k, x; A:=...; A:=x; stop ... eki` hmm, wait, block = block head; compound tail. The compound tail is a sequence of statements. A's body = block: `ova kam mib B; kam k, x; A:=k+1; A:=x; stop... ` no — the block's own `eki` terminates A's declaration, and then in the outer block head, the declaration `kam kk;` follows — fine. Let me try:

ova kam mib A(k,x); yor k; kam k, x; ova kam mib B; kam k, x; A:=B+1; stop eki... 

Wait, B's body `A:=B+1` references B itself as a recursive call; then after A:=B+1, an `eki` is needed to close B's body? B's body is the statement `A:=...`. Then an `eki` closes the block, and that completes A's declaration. Next, the next declaration in the outer head `kam kk;`. Then statements. Test this structure.

## Turn 11

The errors on line 2 differ: "'k' missing from the formal parameter list" — that is, the `ova kam mib B` on line 2 was treated as… the heading of B was parsed as `mib B` with no parameters, and then `; kam k, x;` was treated as a specification? No — the error says k and x are missing from the formal parameter list — does that mean the translator thinks B's heading requires a specification? Actually, the error on line 2: "identifier 'k' missing from the formal parameter list" — perhaps `ova kam mib B; kam k, x;` was parsed as: an ova block head with declarations `kam mib B`… hmm, but in that case B's heading is `mib B;` with an empty formal part, and after that `kam k, x;` is… an error is saying k is missing from the formal list — that is, it's interpreting `kam k, x` in the block as… No, that's wrong.

Hmm, maybe the actual parsing is: `ova kam mib B` — after `kam` comes identifier list `mib`?? No, mib is a keyword. Probably `kam mib B` is being parsed as an identifier list in a type declaration, and… the errors "identifier 'k' missing from the formal parameter list" and "'x' missing" occur on line 2. Strange.

I should stop guessing blindly; there's a budget of 15 calls and I've already used 6. Let me think more carefully about the grammar.

Procedure heading: `<procedure identifier> <formal parameter part> ; <value part> <specification part>`. The value part is `yor id list ;` or empty. So `mib A(k,x); yor k; kam k, x;` — heading: A(k,x); value part: yor k; specification: kam k, x;. Wait, but I wrote `kam k, x` in the specification — kam is a specifier for integers. Then, is the body `A:=x`? In my latest attempt, the body starts with `ova kam mib B; ...`. The error on line 2 is about B… no, actually, the error on line 2 is: "identifier 'k' missing from the formal parameter list" and "identifier 'x' missing from the formal parameter list". Line 2 of my program is `ova kam mib B; kam k, x; A:=B+1;`. Hmm, `mib B;` is a complete procedure declaration with empty formal parameters, and… does the translator require the specification to match something? The error "'k' missing from the formal parameter list" is weird — as if `kam k, x` is being parsed as a specification part for the procedure whose formal parameters are… No.

Alternative interpretation: the translator may be greedily parsing: line 1 `ova kam mib A(k, x); yor k; kam k, x;` — A's declaration: after formal part (k,x);, value part `yor k;`, specification `kam k, x;`. Body starts. Line 2: statement `ova kam mib B; kam k, x; A:=B+1; stop eki;` — as a compound statement: ova followed by tail: `kam mib B`?? This might be parsed as a declaration inside the compound… compound statements can't contain declarations! `<unlabelled compound> ::= ova <compound tail>`. Compound tail is statements. So `kam mib B` inside a compound: `kam` gets parsed as a specifier…? Confusing.

The actual problem might be this: in a compound statement (unlabelled ova), you can't include a declaration. And B's declaration `mib B; kam k, x; A:=B+1` — is the body of the procedure declaration a compound statement? Let me try writing it so B is a compound body: `mib B; kam k, x; ova A:=B+1; stop eki` hmm.

Actually, in the first place, why does B need formal parameters in the error? "'k' missing from the formal parameter list" — the heading is `mib B;` and then the body is `kam k, x; A:=B+1; stop` — no, that's wrong. Wait — maybe the whole parse is different: line 2 is `ova kam mib B; kam k, x; ...`, so it could be parsed as: an ova block, with declarations: `kam mib B;` (mib B as a type declaration?? No, kam is a type specifier, identifier list = `mib`? No, mib is reserved).

Honestly, maybe the problem is that B's declaration is a precompiled procedure: `mib B;` — with an empty formal part — and the next tokens `kam k, x` — hmm, no.

Let me try a different approach: test what happens with a minimal case where there's a procedure declaration with a block body, and check the behavior. Test:

## Turn 12

Interesting: "identifier 'A' not declared (see line 4)" occurs at line 5 `emitn(1, A(3, 7))`. In other words, the block `ova kam mib A(k,x); yor k; kam k,x; A:=B+k+x; stop eki` — the declaration `kam mib A(k,x)` … the error occurs at line 5 (outer). So A's declaration didn't take effect? "See line 4" — is line 4 the line where `kam mib A(k,x)` is? Actually, the declaration is at line 4: `ova kam mib A(k, x); yor k; kam k, x; A:=B+k+x; stop`.

Problem: `kam mib A(k, x)` — perhaps this parses `kam mib` as a type declaration for an identifier list … mib is a keyword and cannot be an identifier. So `kam mib A(k,x)` — hmm, a type declaration of `kam` followed by a list starting with `mib`? That should be an error. But the only error that came up was that A isn't declared. So did `kam mib A` get parsed somehow, with mib A being treated as …? 

Actually, in Tarn, function procedures are declared like `<type> mib <procedure heading>`, e.g. `kam mib fct;`, where the type kam is the value of the function. A parameterless function declaration: `kam mib fct;` — the heading is `fct;`, the value part is empty, the spec part is empty, and the body is a statement. So A's declaration line: after `ova kam mib A(k, x);`, the value part `yor k;`, the spec part `kam k, x;`, and the body = `A:=B+k+x; stop`. Hmm, but then `stop` ends the program — stop is inside the body and gets executed when called. But the error occurred at line 5, which calls A. The translator says A isn't declared at that location. But the error at line 5 — maybe because `stop` ends the program early? No, that's a semantic issue, not a declaration scope issue.

Wait — maybe the parse of A's heading is: formal parameter part `(k, x)` is fine. Then the value part: `yor k;`. Then the spec part: `kam k, x;`. That should be OK. Then the body: `A:=B+k+x; stop` — statement. Then `eki`.

But the translator says at line 5: "identifier 'A' not declared (see line 4)". Line 4 is exactly where the declaration is (lines: line1 `ova kam mib B; B:=42;`, line2 `ova kam mib A...`? Let me count: my program was 6 lines. Line 1: `ova kam mib B; B:=42;`. Line 2: `ova kam mib A(k, x); yor k; kam k, x; A:=B+k+x; stop`. Line 3: `eki;`. Line 4: `emitn(1, A(3, 7)); emits(1, "\n")`. Hmm, line 4 is emitn. Wait, the error says line 5 for emitn? The program I wrote was:

Line 1: `ova kam mib B; B:=42;`
Line 2: `ova kam mib A(k, x); yor k; kam k, x; A:=B+k+x; stop`
Line 3: `eki;`
Line 4: `emitn(1, A(3, 7)); emits(1, "\n")`
Line 5: `eki`

The error at line 5: "identifier 'A' not declared (see line 4)". So emitn at line 5? No, emitn is at line 4 … maybe the line numbering is different (maybe there's a blank line). Whatever — at the emitn location, A isn't declared. A should have been declared at line 2. Unless the entire structure got messed up: maybe B's declaration `mib B; B:=42;` consumed differently, e.g. `mib B;` + body `B:=42;` is a complete declaration, and after that we're at the top level inside an ova block — no problem there. Then at line 2 `ova kam mib A(k,x); yor k; kam k,x;` …

Hmm, wait — maybe the problem is: B's procedure declaration has an empty formal parameter part, and its body is the remaining compound statement `ova kam mib A...; ...; stop eki`, swallowing the rest as B's body! `mib B; B:=42; ova kam mib A(k,x); ...` — body of B = `B:=42;` and … then `ova` compound starts a new statement. No, statements are sequential: B's body is a single statement `B:=42;`, and then the next statement is at line 2 `ova ...`.

Unless the translator treats `mib B; B:=42;` as …, I'm not sure.

Another thought: the error "identifier 'A' not declared (see line 4)" — "see line 4" might refer to the location of the declaration that failed. If the declaration at line 2 was rejected, then A wouldn't be declared. But why no error on line 2? Maybe the declaration of A silently failed, and only its use produced an error. Maybe `kam mib A(k, x);` … the value part must be `yor k;` — that matches. Spec part `kam k, x;` — kam k: integer spec; no problem. Body: `A:=B+k+x;` — an assignment to A, which is a function-designator type … type kam. Hmm.

Let me test more simply: is the problem that A's body is calling B, and B is a non-local procedure declared earlier at the outer level? That shouldn't cause an error.

Let me try a minimal example:
```
ova kam mib A(k); yor k; kam k; A:=k+1
eki;
emitn(1,A(3))
```
Earlier this gave "missing semicolon after procedure declaration" at line 2, then "invalid start of program" at line 4. The "missing semicolon after procedure declaration" error suggests the heading parse is different: the parser reads the heading `mib A(k);` and then expects a value part; `yor k; kam k; A:=k+1` and then `eki` ends the block … but then `emitn(1,A(3))` is after the block → "invalid start of program". So A's declaration is inside the block (ova...eki) and can't be used outside. Right! That's the real issue — everything is inside an ova block. That's by design; I should use a top-level block properly, but my line-5 failure …

Let me look at the failure just before: errors at line 5 (emitn?) "identifier 'A' not declared (see line 4)". Maybe the line numbers the translator counts differently — the line of the declaration that failed. If A's declaration spans lines 2-? and the translator treats `A:=B+k+x; stop` as the body, then `stop` is fine.

Hmm, wait, maybe the problem is: B's declaration `mib B;` has an empty formal parameter part and no body separator — the body of `mib B;` is `B:=42;`? Then the next declaration is at line 2. That's fine.

Actually! The problem might be that the translator treats `mib B;` as a "precompiled procedure" (body = code) and expects a specific format. Earlier warning: "warning: comment sequence following 'eki' contains delimiter(s)" — that came from my parsing confusion.

Let me try this: declare A as a procedure whose body is a block, and call B via a function designator. Actually, the real task needs recursive use of B and B as an actual parameter. Passing B as an actual parameter: B is a parameterless procedure identifier … as an actual parameter, "procedure identifier" is allowed. Then A's second parameter x2 is bound to B by name (call by name): every use of x2 inside A invokes B. But B itself calls A — that's recursion across procedures.

Big problem: how do you declare a parameterless local function B that recursively calls A? `mib B;` empty formal part — but per 5.4.4, for B to define a function-designator value, you need a type declarator as the first symbol: `kam mib B;`.

Let me test a small self-contained one:
```
ova kam mib A(k); yor k; kam k;
  kam mib B; k:=k-1; A:=A(k)+1 ... 
```
No. Instead, let me test incrementally to find valid syntax. Test:

## Turn 13

Error: "identifier 'B' missing from formal parameter list" occurring at the `kam mib B;` line. In other words, in the case of a procedure that returns a value, the translator... hmm, "missing from formal parameter list" — perhaps it's parsing `kam mib B` and demanding a formal parameter list after B? That is, maybe it requires parentheses for value-returning procedures. But even in the earlier `kam mib A(k, x)`, it said "identifier 'k' missing from formal parameter list"... no wait, that error was about the formal parameters of the heading, demanding that all formal parameters be specified in the specification part (an implementation note!). "All formal parameters of a procedure must be specified in the specification part of the procedure heading, including parameters passed by name."

So in the case of `kam mib B;` — the error is "identifier 'B' missing from formal parameter list"?? Does this mean it's parsing `mib B` and... hmm. Wait, line 2 of this last test is `kam mib B; B:=k+1; A:=B`. The error is on line 2 saying "identifier 'B' missing from formal parameter list" — does the translator want to parse `B` as...? It might be getting confused by the difference between `kam mib B` and the specification part. The value part/specification part is empty, so B is the procedure identifier. But the error is that B is missing from the formal parameter list — weird.

Could it be that the translator is parsing `kam mib B` as `<type> <declarator>`? No, mib is a declarator. Perhaps the procedure heading requires an explicit `<formal parameter part>`, and the empty formal part is only permitted when there is no value type? According to the notes, in this revision all formal parameters must be specified. Maybe value-returning procedures with empty parameter lists aren't supported? Or maybe there's some other factor.

Also, line 4's "semicolon found after program" — so the translator was thinking the program had ended before line 4? Lines 1–3... line 3 is `eki;` — the closing of A's block? Hmm, the structure is: line 1 `ova kam mib A(k); yor k; kam k;`, line 2 `kam mib B; ...`, line 3 `eki;`, line 4 `A:=k*2`. The error says on line 4 "semicolon found after program", meaning the program ended on line 3?? This suggests A's declaration is being consumed in some weird way.

Maybe the parsing model is this: in `ova kam mib A(k); yor k; kam k; ...`, after `kam k` we need a type list. But `kam k;` — the `;` after k ends the type declaration. Then the body follows. So where is A's `eki`? Line 3's `eki` closes it... but what does it close? There's no `ova` opening on line 3. Unless A's declaration is swallowing it: A's body is a sequence of statements, and the body is the sequence `kam mib B; B:=k+1; A:=B;` — no, that's wrong.

Actually, wait — maybe the translator parses the whole `ova kam mib A(k); ...` and requires: after the heading, a specification part, then the body statement. The body is a single statement. `kam mib B; B:=k+1; A:=B` — B's declaration. B's declaration: heading `mib B;` formal part is empty; value part is empty (no yor); specification part is empty; body: `B:=k+1;` ... a single statement! And the next statement is `A:=B` — hmm, no, the body of the declaration ends with a single statement.

Wait — a procedure declaration is `<type> mib <heading> <body>`, and body is a statement. In Tarn, statements are terminated by... there's no explicit terminator; the parser uses delimiters. So how does the parser know where the procedure declaration ends? This is the classic ambiguity. The parser is probably using the "precompiled procedures" mechanism: procedures declared at the top level are compiled as separate programs (the notes say "invalid start of program or precompiled procedure").

From the error "identifier 'B' missing from formal parameter list", I infer that the parser expects formal parameters after `kam mib B`. Could it be that value-returning procedures must have non-empty formal parameter lists? Unlikely. Alternatively, could `B` be parsed as a formal parameter?? The error is on line 2: after `kam mib B`, it sees `B:=k+1` and... hmm, "missing from formal parameter list" might mean: B is a formal parameter used in the body but not declared. That is, perhaps in the body of A, `B` is being used as a variable (inside `B:=k+1` and `A:=B`), and B is being treated as an undeclared identifier that should be specified... no, that's not it.

Actually, the error could be interpreted this way: inside the body of A, the identifier B is being used (as an lvalue in `B:=k+1`), but B is not a formal parameter of A, and the specification part of A is incomplete: "formal parameter 'k' not specified" appeared earlier. In the earlier single-line test, the errors were: "identifier 'B' missing from formal parameter list", "formal parameter 'k' not specified", "specification part of procedure 'A' incomplete". So the parser didn't recognize B's declaration, and also didn't recognize `yor k; kam k,x;` as A's value part/specification part!

Why? Maybe A's heading `kam mib A(k, x);` isn't being parsed as a procedure declaration with a specification part, because... the implementation notes say "all formal parameters of a procedure must be specified". Maybe the parser requires that after the heading, the value part `yor k;` comes first, and then the specification part `kam k, x;` — which is exactly what I wrote.

Hmm, "identifier 'B' missing from formal parameter list" — the parser may be treating `mib B;` as needing `mib B(<formals>)`. And "formal parameter 'k' not specified" — for A, k is a formal parameter, but the specification part `kam k` is not being recognized.

Maybe the issue is this: when the parser parses A's heading `kam mib A(k, x)`, the formal parameter part is `(k, x)`. But the parser delimiter `,` — the formal parameter list uses `<parameter delimiter> ::= , | ) <letter string> : (`. No problem there.

After that, the value part must be `yor <identifier list>;`. I wrote `yor k; kam k, x;`. kam k, x — a specification of type kam for k,x. Hmm, but kam is also a declarator for a type declaration! The parser might be getting confused: is `kam k, x` a type declaration or a specification? If there's ambiguity...

Let me try a different approach: instead of guessing the parser, test what forms the translator accepts. The report's example (Example 1) is presumably compilable: `mib euler (fct,sum,eps,tim); yor eps,tim; kam tim; ...`. Let me try compiling a minimal version of euler-style syntax to check what works:

## Turn 14

Interesting! Line 2 (`ova kam mib A(k); yor k; kam k; A:=k+1;`) parses fine when followed by `kam mib B;`. Error on line 3: "missing semicolon after procedure declaration". Line 3 is `kam mib B; A:=B+1`. So the parser is saying B's declaration needs a semicolon after it. Where does the parser think B's declaration ends? B's body is `A:=B+1`, and then line 4 `eki`. Hmm, "missing semicolon after procedure declaration" — after B's declaration, a `;` is needed to terminate the sequence of declarations? But the body is a statement, not a declaration…

Maybe the parser is parsing procedure declarations in the declaration area, and the body is… hmm.

Maybe the actual structure is this: the parser treats everything up to some `;` as the heading? Let me reconsider: `<procedure heading> ::= <procedure identifier> <formal parameter part> ; <value part> <specification part>`. So the heading is terminated by `;` after the formal parameter part! Then comes the value part (`yor list;` or empty) and the specification part (possibly empty). And then the body.

So for A: `kam mib A(k); yor k; kam k;` — the heading ends at `A(k);`. Value part `yor k;` ✓. Specification part `kam k;` ✓. Then body: `A:=k+1;` … and then `kam mib B;` — B's declaration as the first statement of A's body? The body is a single statement. Hmm, the body is… in `mib euler (fct,sum,eps,tim); yor eps,tim; kam tim;`, after the specification part, the body is `ova ... eki euler`. The body is a compound statement enclosed by ova/eki, followed by `euler`?? No wait, the body ends with `eki`, and `euler` after that? Line ends with `eki euler` — hmm "euler" is the identifier for the procedure, appearing after eki. That's strange, maybe it's just decoration.

So the structure of B's declaration: after `kam mib B;` comes the body. If B's body is `A:=B+1` … a statement that isn't a block. Then how does the parser know that B's declaration ends? B has no specification part (yor/kam). If the value part is empty and the specification part is also empty, the parser can't know where the heading ends — the heading needs to end with `;` after the formal parameter part: `mib B;` is that `;`. So B's value part: empty, specification part: empty, body: `A:=B+1`. And then the error on line 3 says "missing semicolon after procedure declaration". Hmm, but line 3 is exactly the line of B's declaration.

Wait, the error line number might be where the parser noticed: B's declaration ends at some point, and a semicolon is needed after that. If B's body is `A:=B+1` … a statement ends with…? In Tarn, statement boundaries are implicit (newline?). Actually Tarn is free-form and statements are separated by… what? Looking at the examples, statements are usually terminated by newline (the report's examples end each statement with a newline). But newline is insignificant. Hmm, but the parser has to split statements. Probably terminated by `;`? No — assignment statements like `a[1]:=a[2]:=a[5]:=h/2;` use `;` as statement separator in the examples. And the for statement: `tiv k:=1 nep 1 lum 4 ra ova ... eki j` — here `j` after `eki` terminates the for statement? "eki** for i and k" — no `;` after `eki`? In Example 2's RK1ST: `eki** j` followed by a newline, then `eki RK1ST;`. So statement separation is… ambiguous grammar resolved by a practical parser.

This is getting quite tedious. Let me try mimicking the style of the report's examples more literally. In all the examples, the procedure declaration ends with `... eki name`, with name being a trailing identifier, and sometimes followed by `;`. For instance Example 1 ends with `**eki** euler` with no trailing semicolon. Example 2 ends with `**eki** RK`, with nothing after.

So the convention might be: procedure body is `ova ... eki`, followed optionally by an identifier decoration. And the error "missing semicolon after procedure declaration" occurs when there's no `;` after the declaration and another declaration follows after it? Let me try: B's declaration as `ova ...eki B;`? But B must be a single statement, and its body needs ova to group `A:=B+1`.

Actually wait — maybe B's body can be a compound statement `ova ...eki`. Then "missing semicolon after procedure declaration" would mean a `;` is needed after B's complete declaration (i.e., after `...eki B`?). Hmm.

Let me look at the current error precisely: line 3 is `kam mib B; A:=B+1`. Maybe the parser parses B's heading `kam mib B;` with empty value part and empty specification part, then body = `A:=B+1` … then line 4 `eki;` — this `eki` closes B's body? No, `A:=B+1` has no ova.

Alternatively, maybe the parser requires that the body be terminated. "Missing semicolon after procedure declaration" on line 3: maybe B's body is `A:=B+1`, the statement ends at…, and the parser expected `;` after that? Let me write the whole thing multi-line, like the actual program, with `;` at end of lines, and try:

Program attempt:

```
ova kam mib A(k); yor k; kam k;
  kam mib B; kam k; B:=k+1; A:=B+1;
  ...
```

Hmm, wait, B has no formal parameters and no return type specification either? A procedure that returns a value needs `<type> mib`. B returns kam. Can write it as `kam mib B;` with no formal parameters. Then B's specification part is empty — but the notes say all formal parameters must be specified; B has none so no problem.

Let me try a full program:

```
ova kam mib A(k, x1, x2, x3, x4, x5); yor k; kam x1, x2, x3, x4, x5;
  kam mib B;
  ova k:=k-1; A:=A(k, B, x1, x2, x3, x4);
  eki;
  A:=B
  eki;
  zu k<=0 ba A:=x4+x5 ko A:=B
eki;
...
```

Wait, but there's a subtlety: does B's declaration need its own specification for `k`? B uses k as a non-local (formal parameter of A) — name replacement by call by name? B is called from A's body; k inside B refers to k of A's activation. But also, A's body itself uses k: `zu k<=0 ba A:=x4+x5 ko A:=B` — the else branch's `A:=B` means calling B and assigning its value to A.

Hmm wait, actually the earlier error "identifier 'k' missing from formal parameter list" appeared when I wrote `kam mib B; kam k, x; A:=B+1; stop` — B's body had `kam k, x` — maybe the parser parsed `kam k, x` as the specification part of B's heading! I.e., `kam mib B;` — the heading needs a `;` after the formal parameter part: `mib B;` ✓. Then value part: empty. Then specification part: `kam k, x;` ✓. So `kam k, x` was parsed as B's specification, meaning k and x become B's formal parameters! And then the error "identifier 'k' missing from formal parameter list"? No…

OK, I'm going in circles. Let me test B's declaration in isolation:

## Turn 15

"identifier 'k' is not in the formal parameter list" on line 1 — B's body starts with `kam k;`, and apparently this gets parsed as a declaration. Wait, "k is not in the formal parameter list" is an error that occurs when a formal parameter is used but not declared... but here k is declared inside B's body. Unless the parser thinks `kam k;` is... Hmm, maybe the parser is treating the first declaration after `mib B;` as a SPECIFICATION part! That is, B's heading: `kam mib B;` — formal parameter part is empty, value part is empty, specification part is... The spec part is a list of `<specifier> <identifier list>;`. If the parser sees `kam k;` it treats this as a specification, and k becomes a FORMAL parameter, requiring it to be in the formal parameter list! This would explain "identifier 'k' is not in the formal parameter list"!

In other words, the parser greedily consumes declarations/specifications at the beginning of a procedure body as the specification part. That's why in the report's example, a body immediately following `mib B` without a spec part would misparse. But in example 5.4.2, `kam mib Step (u); dol u;` — here `dol u;` is the spec part (u is a formal parameter, so no problem). And euler: `yor eps,tim; kam tim;` — spec part declaring formals. Good — consistent.

So if B has no formal parameters, and the body starts with the declaration `kam k`, the parser would misinterpret it as a spec part. Solution: either give B a formal parameter and make the first declaration after the body start a spec declaration with the same identifier, or make B's body start with something that isn't a declaration. For example, if B's body starts with an assignment statement: `A:=...`. But B needs to do k:=k-1 first...

Options:
1. Give B an unused formal parameter. E.g.: `kam mib B(z); kam k;` — but `kam k;` would still be parsed as a spec part? The spec part can have multiple specifiers: `kam k;` declares formal parameter k... and the error says k must be in the formal parameter list. So if we declare `kam mib B(z,k)`... but wait, B is called with one argument from A. The number of parameters must match! B is called as `A(k,B,...)` — passing B as a procedure identifier, called without arguments: `B` alone. The number of actual parameters must match the formal parameters of the heading.

2. Make B's body start with a statement rather than a declaration: B's body is `ova ...eki`? A compound statement starts with `ova`. Can the parser distinguish? The spec part consists of declarations starting with a specifier word (`kam`, `dol`, `hep`, `gos`, `tep`, `yat`, `mib`, `wun`). `ova` is not a specifier. So if B's body is `ova ...; ...; ... eki`, the parser shouldn't treat it as the spec part!

Previous attempt #5 (the one that only errored with 'A' undeclared): `ova kam mib A(k); yor k; kam k; A:=k+1; kam mib B; B:=k+1; A:=B+1; eki; ...` — the error was only "'A' is not declared", on the line `emitn(1, A(5))`. Interesting — so everything else parsed! That was attempt number... let me remember: the attempt with:

```
ova kam mib A(k); yor k; kam k; A:=k+1;
  kam mib B; B:=k+1; A:=B+1
  eki;
  emitn(1, A(5))
eki
```
Result: line 4 error "missing semicolon after procedure declaration" (that's the `kam mib B;` line). So B's declaration: the parser took B's spec part to be empty, the body as `A:=B+1`... then what terminated B's declaration? The line `eki;` — hmm, "missing semicolon after procedure declaration".

OK, a clearer hypothesis about the grammar: A procedure declaration is `type mib ident(params); valuepart specpart body`, and the body is terminated by the name of the procedure or by a complete `ova...eki` block? In the report's examples, the body ends with `... eki NAME`, sometimes with an additional `;`. Maybe the body must be a complete compound statement `ova ... eki`, and then optionally the procedure name follows to mark termination.

From attempt 5: A's declaration: `kam mib A(k); yor k; kam k;` heading + spec, then body. The parser then took `A:=k+1; kam mib B; B:=k+1; A:=B+1 eki; ...` as A's body?? A nested mib declaration inside a block is legal (`<declaration>` includes procedure declarations). Then `emitn(1,A(5))` — the error was "A is not declared". So B's declaration was parsed fine there! Because B's spec part... B's body `B:=k+1; A:=B+1` starts with an assignment — no problem, the spec part is empty. Then `eki;` — this eki closes... B's body? B's body is a statement, not a block. Hmm, but somehow it parsed with only the A(5) error.

So in that attempt everything parsed except the use of `A(5)`: "identifier 'A' is not declared". Strange! A is declared at the top. However... maybe the trailing `eki` closed something, and the outer scope of the parse of `emitn` changed. The final `eki` — the first `eki` closed B?? No...

Let me count in attempt 5: ova(1) ... eki(line 4) ... eki(line 6). Two eki's for one ova. The first eki closed A's body block? A's body = `A:=k+1;` — but then B's declaration inside the body, and its body statement... The parser probably: A's body = first statement `A:=k+1`, then... actually in Tarn, after a procedure declaration in a block head, the body follows. B's declaration is inside A's body? B's declaration is a declaration, and declarations come before statements in a block. B's declaration `kam mib B;` — B's body is `B:=k+1; A:=B+1`, then the next `eki`...

I think a practical approach is: imitate the structure of the report's examples exactly. That is, procedure declarations end with `...eki NAME`, with the body being a compound statement enclosed in ova...eki. Let me try writing:

```
ova kam mib A(k); yor k; kam k;
  ova
    kam mib B;
    ova k:=k-1; A:=A(k,B,...)
    eki; ...
```

Hmm, but a nested mib inside the body of an ova compound — can a compound statement contain declarations? No! Declarations are only allowed in the head of a block (`ova D; D; ...S...eki`). A compound statement is `ova <compound tail>` — statements only.

So B's declaration must be at the head of a block. In attempt 5 it seemed to parse. Let me reconstruct attempt 5 and adjust it to make it work. In attempt 5, the only error was "A is not declared" at the call site. Maybe the call `A(5)` failed because... hmm, maybe at that point the parser was outside the block? Structure: ova kam mib A(k); yor k; kam k; A:=k+1; kam mib B; B:=k+1; A:=B+1 eki; emitn(1,A(5)) eki.

Parsing: ova → block head: declarations: `kam mib A(k); yor k; kam k;` (A's declaration, body = ...), then `A:=k+1;`? No — the block head is declarations, and then statements follow. How does the parser know the end of the declarations? A's declaration contains a body, and the body is... ambiguous. It probably parsed A's declaration with body = `A:=k+1`, then saw `kam mib B;` and thought it was a declaration in the head of the outer block? No, B's declaration is after A's body statement — the block head can't continue after a statement.

Alternatively, the parser parsed: block head declaration `kam mib A(...)...`, then statement `A:=k+1`... hmm wait, but then `kam mib B` after the statement should be an error unless it's part of A's body.

I think the key question is how B's declaration terminates. In attempt 5, after `B:=k+1; A:=B+1` there's `eki;` — then emitn. If B's body is `A:=B+1`, the parser needed to end B's declaration. Maybe B's declaration ends when the parser encounters an `eki`??

Honestly, the fastest way is: experiment with the structure of the report's example 5.4.2 — the Absmax example: `mib Absmax (a) Size: (n,m) Result: (y) Subscripts: (i,k);` followed by a comment, then spec `gos a; kam n,m,i,k; dol y; ova kam p,q; ...statements... eki eki Absmax`. Notice the end: `eki** eki** Absmax` — the first eki closes the inner ova, the second eki closes the outer ova (of the body), and the `Absmax` identifier decorates the end.

So the body is `ova ...eki`, and then a trailing name identifier. Let me imitate that. For B (no formal parameters): `kam mib B;` and then B's body... must be a statement. The report's Innerproduct: `mib Innerproduct (a, b) Order: (k,p) Result: (y); yor k; kam k,p; dol y,a,b; s:=0; ...y:=s eki Innerproduct`. Here B's body: `s:=0; tiv ...; y:=s`, then `eki` closes... what? There's no ova! So the body is just statements, and the trailing `eki` — wait, where does that `eki` come from? `y:=s` then `**eki** Innerproduct`. That `eki` must close... hmm, maybe the whole block from the main program's `ova`? But then what closes the main block?

Ah! Maybe `eki` is unnecessary for procedure declaration termination, and the grammar is simply loose and the parser is lenient. The Innerproduct example ends with `**eki** Innerproduct` — maybe `Innerproduct` after `eki` is parsed as decoration... actually maybe the convention is that a procedure declaration ends with `;` or an `eki`+name, and the parser is lenient.

New idea: let me test the exact pattern of the Innerproduct example, with nested B. Let me write the whole program with structure that follows the example:

```
ova kam mib A(k, x1, x2, x3, x4, x5); yor k; kam x1, x2, x3, x4, x5;
ova kam mib B;
ova k:=k-1; A:=A(k, B, x1, x2, x3, x4);
eki;
A:=B
eki B;
zu k<=0 ba A:=x4+x5 ko A:=B
eki A;
ova kam kk;
tiv kk:=0 nep 1 lum 10 ra ova emitn(1, A(kk, 2, -3, 1, -1, 4)); emits(1, "\n") eki
eki
```

But the problem: B's body is `ova ...; ...;eki B;` — B's body is a block. But B has no formal parameters, and the body starts with `ova` — good, it's not parsed as a spec part. Then after B's declaration comes `zu k<=0...` — a statement in A's body? But wait, declarations vs statements: A's body here — A's spec part is `kam x1,...;`, and then the body starts with `ova kam mib B;...` — `ova` starts a block that is A's body. Inside that block, the head: `kam mib B;` declaration ✓. Then A's body statements: `zu k<=0 ba ... ko ...`? Then `eki A;` closes A's block body... and then `ova kam kk; tiv...` is in the outer block, `eki` closes the outer block.

Hmm wait, but A's body should be: B's declaration, then a zu statement. But the spec part problem: after `kam mib B;`, the parser sees `ova` — not a specifier — so the spec part is empty ✓. B's body `ova ...; ...eki` ✓, then B is decorated, then `;`, then A's body statement `zu k<=0 ba A:=x4+x5 ko A:=B`, then `eki A;` closes A's body block, then the outer statements.

Wait, there's a problem: A's body = `ova kam mib B; ova...eki B; zu...` — the block is `ova <block head> ; <compound tail> eki`. Head: `kam mib B;` declaration. Compound tail: `ova...eki B;` (B's declaration is a statement? no...). Hmm, B's declaration is a declaration and must be in the head — it is, right after ova ✓. Then B's declaration ends with decoration `B;`? Or just decoration `B`. Then statement: `zu...` ✓. Then `eki`.

Then outer block: after A's declaration (as a head declaration of the outer block `ova kam mib A...;`), statements: `ova kam kk; ... eki` block, and end.

But wait — the first token `ova` at the head of the program: the program is `ova <declaration> ; ...`. The first declaration is A's. But A's declaration must be terminated so that the parser can proceed to the outer block head. A's declaration ends when the parser finishes parsing A's body: `zu ... ko A:=B` statement, then `eki`... then `ova kam kk;` — another block declaration? Then the final `eki`.

Another concern: the semantics of the call-by-name parameter x1..x5. "yor k" makes k be passed by value. x1..x5 are called by name (the spec is `kam x1,...` — wait, does a spec part with `kam x1,...` make them formal parameters? The spec part `<specifier> <identifier list>;` is for specifying formal parameters. A formal parameter is specified by a specifier. If we specify `kam x1..x5`, they become formal parameters called by name? Formal parameters are called by value only if listed in `yor`. So x1..x5 are passed by name — exactly what we want: each x_i stands for an expression evaluated anew each time it is used.

But note: x4 and x5 in A: `A:=x4+x5` — evaluated each time. And B passes x1..x4.

But here's a subtle point about call-by-name and call-by-value here: in A, k is passed by value (`yor k`) ✓ "the value of k inside the invocation is that invocation's own copy".

But what about the top-level call `A(kk, 2, -3, 1, -1, 4)` — the constants are fine.

Now, the semantics of this task: let me verify that the recursion works. A(k): if k<=0, result = x4+x5. At top level: x4=-1, x5=4, so A(0)=3. For k>0: A(k) = value of B, where B: k' = k-1; A(k', B, x1..x4) and result = A's result.

Call-by-name for the second parameter: in the inner A invocation, x2 = B (a procedure identifier passed by name), but inside the inner A, x2 is never used, however... A only uses x4, x5. x2 is never used! So actually the B-as-x2 thing is irrelevant to the result! x4 and x5 in the inner invocation are the outer's x1, x2 (call by name → expression). Let me trace: A(k, x1, x2, x3, x4, x5). For k>0, the result = A(k-1, B, x1, x2, x3, x4). So in that invocation, x4' = x3, x5' = x4 (outer).

Top level: A(k, 2,-3,1,-1,4).
- A(0): 3
- A(1): k→B: k=0, call A(0, B, 2,-3,1,-1) → x4+x5 = -3+... wait, that invocation is k'=0? Let me define f(k, a,b,c,d,e) = if k<=0 then d+e else f(k-1, B, a,b,c,d).

f(k): d,e are the 4th and 5th expressions. Top-level expressions: (2,-3,1,-1,4). f(0): d+e = -1+4=3. f(1): = f(0, B, 2,-3,1,-1), which with k=0: d+e = 1 + (-1)?? No wait: f(0,B,x1,x2,x3,x4) with parameters (k'=0, a'=B, b'=2? No!

f(k,a,b,c,d,e): call with (k-1, B, a, b, c, d) — 6 parameters: k'=k-1, a'=B, b'=a, c'=b, d'=c, e'=d.

f(k,2,-3,1,-1,4), k=1: k'=0, d'=-1? d' is the 5th position = c = -1... positions: (a,b,c,d,e)=(2,-3,1,-1,4) → after one call: (B,2,-3,1,-1), d'=1, e'=-1? Wait, 6 parameters: (k, x1..x5)=(k,2,-3,1,-1,4). Call B passes (k-1, B, x1,x2,x3,x4) → new x1..x5 = (B,2,-3,1,-1). So new x4=1, x5=-1 → x4+x5=0.

Whatever the values are, the recursion terminates because the call-by-name argument for k... k is passed by value, and the top-level kk loop calls A(kk,...) freshly for each kk. Does A(kk) for kk>0 recursively call A with k decreased, bottoming out at k<=0? Yes.

But one concern: call-by-name for x1..x5: when B is passed as a procedure identifier for x2 — "the exception is the procedure identifier of a procedure declaration with an empty formal parameter part that defines a value" — B defines the value with an empty parameter part and assigns `A:=B+1`... actually in my design B sets A's result. Hmm, x2 is never used as an expression, so no problem.

Another concern: does B decrement "the k of the A invocation it belongs to"? B is call-by-name... B is called as `A:=B` — B is a procedure identifier, and when activated, its body runs. B's body: `ova k:=k-1; A:=A(k,B,...) eki` — but which `k` and which `A` does B see?! B is declared inside A's block. When B is activated, non-local names... the k of B's activation should refer to the k of the enclosing A invocation — if the translator properly implements lexical scope for nested block procedures. This is risky. But B is passed by name to the inner A invocation as x2 — never used. OK.

But the big scope question: when B is activated multiple times from different A invocations (at top level, A(kk) is called 11 times, each with its own B), B's body references the non-local `k` and `A`. If the translator handles the nesting correctly (like a nested function in C), it works. In Tarn's reference semantics, procedures are textually substituted... "the procedure body always acts like a block" — labels are local. k inside B: not declared in B, so non-local → refers to k of the A invocation enclosing B. If the translator properly implements lexical scoping for nested blocks, it works.

Let me try compiling this structure.

## Turn 16

"formal parameter 'k' not specified" is still appearing at the declaration of A. Even though I wrote `yor k; kam x1,...`. Hmm, line 2 = A's declaration line. So the spec part `yor k; kam x1, x2, x3, x4, x5;` — error "formal parameter 'k' not specified"?! I should have written `yor k`. Maybe the problem is: `yor k` needs a list, and then something after it… or maybe `kam x1, x2, x3, x4, x5;` is being parsed weirdly. Wait, maybe the error "formal parameter 'k' not specified" is pointing to B's body? Line 2 covers A's header. B's body references k… no, k should be specified by `yor k`.

Hmm, wait — maybe the spec parse of A's declaration goes like this: `yor k;` ✓ then `kam x1, x2, x3, x4, x5;` ✓. Then the body: `ova kam mib B;` … line 4 = `ova kam mib B;` → "warning: unlabelled dummy statement", then B's declaration… line 7 error "A is not declared"?? Line 7 is `zu k<=0 ba A:=x4+x5 ko A:=B`. And line 11 errors: k, x4, x5, B not declared "see line 7", and A not declared "see line 10".

Line 11 is the tiv loop calling A. "A is not declared (see line 10)" — is line 10 an empty line? Actually line 10 is… blank line? No, there's no blank line in this program: line 1 = ova kam mib A(...); line 2 = ova kam mib B; line 3 = ova k:=k-1...; line 4 = eki B;; wait, let me recount:

1: ova kam mib A(k,...); yor k; kam...;
2: ova kam mib B;
3: ova k:=k-1; A:=A(k,B,...);
4: eki B;
5: A:=B
6: eki B;
7: zu k<=0 ba A:=x4+x5 ko A:=B
8: eki A;
9: ova kam kk;
10: tiv kk:=...
11: eki

Hmm, the tool's line numbers: line 2 errors "formal parameter 'k' not specified", line 4 dummy warning, line 9 "semicolon found after program", line 11 various undeclared errors. So the lines are: line 1 = A header line, line 2 = `ova kam mib B;`, line 4 = `eki B;`… "unlabelled dummy statement" — did the parser treat `eki B;` as closing the program?? "semicolon found after program" at line 9.

So what happened: B's declaration: `kam mib B;` → spec part: the next token is `ova`… no wait. B's spec part: B has no formal parameters, but the spec parse… error "formal parameter 'k' not specified" at line 2. Is the parser treating `ova kam mib B;` as part of A's spec part?? No…

Maybe the problem is in A's spec part `kam x1, x2, x3, x4, x5;`: the spec parser sees a specifier `kam` and an identifier list — but the identifier list grammar is `<identifier> | <identifier list> , <identifier>`. Left-recursive ambiguity. It might parse `kam x1` as a complete specifier, then `x2` becomes a body statement… then a comma error? Though there's no comma error.

Let me think again: errors "formal parameter 'k' not specified" + "specification part of procedure 'A' incomplete" at line 2. Both are related to A. So A's spec part: I gave `yor k; kam x1,...;`. Maybe the spec grammar for `yor` is different: `<value part> ::= yor <identifier list> ;` — the value part comes before the spec part in the header grammar, but maybe the parser treats `yor k;` as fine.

Hmm, maybe the error is about B's spec: is "procedure 'A'" wrong? It says procedure 'A'.

Or, maybe the parser treats what follows as: A's spec part = `yor k;` then `kam x1, x2, x3, x4, x5;`, then body. Then `ova` starts the body block. Block header: `kam mib B;` — B's declaration: `kam mib B;` and spec part = … B has no formal parameters, but maybe the parser requires… no.

Wait, the line 2 error might really be about B's body: after `kam mib B;` the parser takes the spec part to be empty, body = `ova k:=k-1;...` compound statement. And the `k` inside B: not declared in B's spec → error "formal parameter 'k' not specified"?? No, k is a normal non-local identifier.

Honestly, the cleanest hypothesis is: the parser parses the spec part as everything up to the first non-specifier token, and requires all formal parameters to be specified. For A: formal parameters = k,x1..x5; specified: k (via yor), x1..x5 (via kam). Should be complete!

Otherwise… `kam x1, x2, x3, x4, x5;` — maybe the parser parses `kam x1` as a complete spec, then at `,` it thinks… it might have recovered and produced these two errors: "formal parameter 'k' not specified" (weird) and "specification part incomplete".

Let me test A's header alone with a minimal program:

```
ova kam mib A(k, x1, x2, x3, x4, x5); yor k; kam x1;
  zu 1<=0 ba A:=k ko A:=x1
eki
```

## Turn 17

I must reply now, without the tool. My program doesn't work, and I couldn't finish testing. I have to give my best final program.

Key issue: even after `yor k; kam x1;`, the error "formal parameter 'k' not specified" keeps appearing. Hmm, wait—maybe the problem is that `yor k` needs to come in the value-part position, and in my earlier attempt the error persisted... actually, in the last test I had `yor k; kam x1;` and the error persisted. Strange. Maybe the spec parser doesn't accept `kam x1` because `kam` is... no wait, maybe the spec parser requires each formal parameter to be specified, and the error says 'k' isn't specified. Maybe `yor k` is parsed as a value part, and separately from that a type spec is required? The notes say "every formal parameter of a procedure must be specified in the procedure heading's specification part, including parameters called by name." Maybe `yor k` covers k as a value call. But the error persists...

Could the error be about B? No, it says procedure 'A'.

Maybe `kam x1`—hmm. Or maybe the order matters: should the value part come after the spec? The grammar of the report has the value part before the spec part. The translator implements the 1976 revised edition, which might be different.

Given I've run out of tool calls, I need to write the final program based on best guess. Honestly, the earlier attempt `ova kam mib A(k); yor k; kam k; ...` gave error "identifier 'B' missing from formal parameter list" when there was a body using an undeclared B. That was actually a reasonable message—the parser was parsing the spec part and complaining about B because B was used as an identifier in the body? Hmm, no.

Wait, let me actually reconsider the last error set: "formal parameter 'k' not specified" AND "specification part of procedure 'A' incomplete". Maybe the parser expects every formal parameter to appear in the spec part. Here 'k' appears in the value part `yor k`, but maybe the parser considers the value part separate and requires k also in the spec? But the notes say parameters called by name must also be specified—implying value parameters go in the value part. Maybe the translator expects all formals in the spec part, and the value part is separate/additional.

Given the repeated failures, safest bet: use `yor k` while also... can't test. Alternative approach that avoids specifying all formals: don't use the "specification part" ambiguity issue—maybe the actual parse error is something else entirely: in `mib A(k, x1); yor k; kam x1;`—the comma parameter delimiter. The grammar of `<parameter delimiter>` is `, | ) <letter string> : (`. No issue.

Maybe the parser handles the spec part: `yor k ;`—grammar of value part: `yor <identifier list> ;`—OK. Then the spec part: `kam x1 ;`—no issue. Then the error "formal parameter 'k' not specified" shouldn't occur, unless the translator requires k to also be type-specified (e.g. `kam k`)? That would match "including parameters called by name" being required too—maybe every formal parameter needs both? In this implementation, maybe `yor k` isn't recognized as a specification of k.

Best guess for final program: include all formal parameters in the spec part with types, and use the value part for by-value ones too. Write:

```
ova kam mib A(k,x1,x2,x3,x4,x5); yor k; kam k,x1,x2,x3,x4,x5; ...
```

Hmm, "No identifier may be declared more than once in any one block head" but a spec part is within a heading; repeating k in both yor and kam might give an error "cannot be declared more than once"? Risky.

Honestly, I can't guarantee correctness. Let me construct the final program as best I can, keeping structure consistent with the grammar of the report: procedure A with all formals specified, a nested B per activation, by-value k.

Structure:

```
ova kam mib A(k,x1,x2,x3,x4,x5); yor k; kam k,x1,x2,x3,x4,x5;
```

Given the errors, maybe the parser parses the spec part `kam k, x1, ...` and the value part `yor k`—if both are present, the declaration of k appears twice → maybe that's what triggers the error... but the error says "not specified", not duplicate.

Alternative hypothesis: the identifier-list rule in the spec part is left-recursive `<identifier list> ::= <identifier> | <identifier list> , <identifier>`; the parser might fail to parse multiple comma-separated items, consuming only `k` from `kam x1, x2,...` and then treating `, x2` as body garbage? But the error says 'k' isn't specified—k is the first formal, specified via `yor k`. Maybe the translator ignores the value part and requires k in the spec part; and only parses the first item of the comma list...

Since I can't test, I'll write a program that gives each formal parameter its own spec line to avoid comma-list ambiguity:

```
ova kam mib A(k,x1,x2,x3,x4,x5); yor k; kam k; kam x1; kam x2; kam x3; kam x4; kam x5;
```

Hmm, multiple spec parts are allowed in the grammar. But if `kam k` after `yor k` triggers a duplicate error...

I'll take the risk. Final answer program:

Also the main loop: `tiv kk:=0 nep 1 lum 10` gives values 0..10? Step-until element: A nep B lum C: V:=A; test (V-C)×sign(B) > 0 → terminates. Starting V=0, C=10: terminates when (V-10)>0, i.e. V=11. So values 0..10. Good.

Full program:

```
ova kam mib A(k,x1,x2,x3,x4,x5); yor k; kam k,x1,x2,x3,x4,x5;
  ova kam mib B; kam k;
    ova k:=k-1; A:=B
    eki B
  eki;
  A:=B
eki;
ova kam kk;
tiv kk:=0 nep 1 lum 10 ra ova emitn(1, A(kk,2,-3,1,-1,4)); emits(1,"\n") eki
eki
```

Wait, B body: B decrements k (k of A's activation, non-local), then A:=A(k,B,x1..x4) makes A's result equal to the call's result. B must "make the returned value both its own result and A's result"—since B is a procedure identifier used in A:=... that sets the value of A. Good.

A: if k<=0, A:=x4+x5; otherwise A:=B. But wait, x1..x5 are by-name expressions—actually the top-level call passes constants 2,-3,1,-1,4. In B's call to A, x1..x4 are passed by name. In A, x4 is used in the k<=0 branch—evaluated by name. No issue.

Note: B is passed as the second argument (x1 slot) in the recursive call. So in the recursive A, x1 = B. B is never used except as a value when used... in the recursive call, B is passed to the x1 position but never used there (x1 is never used in A). No issue.

Also B is declared inside ova per activation of A—by name substitution: B as an actual parameter to a procedure whose body is a Tarn statement; when the recursive A uses x1... it doesn't. OK.

Concern: `A:=B` where B is a procedure identifier of a procedure with an empty formal-parameter part and whose value is defined—that's allowed (4.7.5.4 exception). Good.

But wait: inside A, B is declared per activation. When B is passed as an argument to the recursive A call, name substitution replaces B throughout the recursive A's body with the actual parameter... B's identifier in the recursive activation gets renamed. Since B isn't called recursively, no problem.

I'll submit this. Also `kam k` inside B's body: `ova kam mib B; kam k;`—this declares k in B's head, hiding A's k! That breaks "decrements k of A's activation". Actually the notes said all formal parameters must be specified—B has no formals, but can B's body declare its own k? That would shadow A's k and break semantics. Don't declare k in B; rely on non-local k. But the parser complained "formal parameter 'k' not specified"—that was about A. I'll include kam k in A's spec part (duplicate of yor k?).

Risk assessment: keep both `yor k` and `kam k`? If duplicate error occurs, program fails. Choose `kam k` + `yor k`... hmm.

Given the persistent "formal parameter 'k' not specified" even with `yor k` present, I'll add `kam k`. If duplicates aren't allowed within a spec part... "No identifier may be declared more than once in any one block head"—the heading isn't a block head; the body's ova is. B's body's `ova kam mib B;` head declares only B. So kam k in A's heading along with yor k—probably OK.

Final program below.
