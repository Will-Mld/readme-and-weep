# T2 Man or boy: Nested recursion with delayed arguments (man-or-boy variant)

[Report](../../README.md)

**What it tests:** nested procedures, call-by-name parameters, assignment to an enclosing procedure's result.

## Results

| Model | Verdict | Details |
|---|---|---|
| [gpt-oss 20B](gpt-oss/README.md) | **Complete failure** | one answer 0/9 · repair 0/3 · compiler tool 0/4 |
| [flint-1.1](flint/README.md) | **Complete failure** | one answer 0/9 · repair 0/3 · compiler tool 0/4 |
| [qwen4 35B-A3B](qwen4/README.md) | **With caveat: about 1 in 3 with a compiler** | one answer 0/9 · repair 0/3 · compiler tool 7/20 |
| [qwen4 in Tarn](qwen4-tarn/README.md) | **Lucky once** | one answer 0/3 · compiler tool 1/4 |

## The task, exactly as the models got it

```text
Implement the recursive function A described below exactly, and print A(k, 2, -3, 1, -1, 4) for every k from 0 to 10.

A has an integer parameter k and five parameters x1, x2, x3, x4, x5. The parameters x1..x5 are not plain numbers: each one stands for an expression that is evaluated anew every time the parameter is used inside A, and that expression may itself be a call of a function. In the top-level calls the five arguments are simply the constants 2, -3, 1, -1, 4. The value of k inside an activation of A is that activation's own copy: changing it does not change the caller's variable.

Each activation of A contains its own local parameterless function B. When B is called, it:
  (a) decreases k of the activation of A it belongs to by 1;
  (b) calls A with the arguments (k, B, x1, x2, x3, x4), where k is the decreased value, B is passed as the second argument itself (so that whenever that parameter is used, B is called again), and x1..x4 are the parameters of B's own activation of A, passed on without evaluating them;
  (c) makes the value returned by that call both its own result and the result of the activation of A that B belongs to.

A itself does this: if k <= 0, its result is the value of x4 plus the value of x5; otherwise it calls B, and its result is the value that B set as A's result.

All values are integers. Print the 11 results for k = 0, 1, ..., 10 in this order, one per line. Print only the numbers, no other text.
```

## Expected output

```
3 0 -2 -1 1 1 2 1 -8 -31 -75
```

Numbers are compared in order, real numbers to a relative 1e-6; text between them is ignored.

## Reference solution

Written with full knowledge of ALGOL 60 and checked on MARST ([reference.alg](reference.alg)). The models never saw it.

```algol
begin
   comment T2 reference: man-or-boy with start values 2, -3, 1, -1, 4;
   integer procedure A(k, x1, x2, x3, x4, x5);
      value k;
      integer k, x1, x2, x3, x4, x5;
   begin
      integer procedure B;
      begin
         k := k - 1;
         B := A := A(k, B, x1, x2, x3, x4)
      end B;
      if k <= 0 then A := x4 + x5 else B
   end A;

   integer k;
   for k := 0 step 1 until 10 do
   begin
      outinteger(1, A(k, 2, -3, 1, -1, 4)); outstring(1, "\n")
   end
end
```
