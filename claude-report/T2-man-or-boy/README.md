# T2 Man or boy: Nested recursion with delayed arguments (man-or-boy variant)

[Report](../README.md) · [The same task with the local models](../../report/T2-man-or-boy/README.md)

**What it tests:** nested procedures, call-by-name parameters, assignment to an enclosing procedure's result.

## Results

| Model and language | Result | Correct per condition |
|---|---|---|
| [Opus 5.5](opus-5.5/README.md) | **All correct** | A 3/3 · B 3/3 · C 3/3 · D 3/3 · E 10/10 · F 10/10 |
| [Opus 5.5 in Tarn](opus-5.5-tarn/README.md) | **All correct** | C-Tarn 3/3 · F-Tarn 4/4 |
| [Opus 5.5 in Velm](opus-5.5-velm/README.md) | **With the report: all correct** | A-Velm 0/5 · C-Velm 5/5 · E-Velm 5/5 · F-Velm 5/5 |
| [Sonnet 5.5](sonnet-5.5/README.md) | **All correct** | A 3/3 · C 3/3 |
| [Sonnet 5.5 in Tarn](sonnet-5.5-tarn/README.md) | **All correct** | C-Tarn 3/3 |
| [Sonnet 5.5 in Velm](sonnet-5.5-velm/README.md) | **With the report: all correct** | C-Velm 3/3 · E-Velm 0/3 · F-Velm 3/3 |
| [Haiku 5.5](haiku-5.5/README.md) | **All correct** | A 3/3 · C 3/3 |
| [Haiku 5.5 in Tarn](haiku-5.5-tarn/README.md) | **Mostly wrong** | C-Tarn 1/3 |
| [Haiku 5.5 in Velm](haiku-5.5-velm/README.md) | **With the report: mostly correct** | C-Velm 3/3 · E-Velm 0/3 · F-Velm 2/3 |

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

## Reference solutions

The models never saw them. Both were checked with the same compiler.

ALGOL 60 ([reference.alg](reference.alg)):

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

Velm ([reference.velm](reference.velm)):

```velm
soru
   lyn T2 reference: man-or-boy with start values 2, -3, 1, -1, 4;
   tek dov A(k, x1, x2, x3, x4, x5);
      vok x1, x2, x3, x4, x5;
      tek k, x1, x2, x3, x4, x5;
   soru
      tek dov B;
      soru
         k := k - 1;
         B := A := A(k, B, x1, x2, x3, x4)
      nelo B;
      kiv k <= 0 dau A := x4 + x5 mez B
   nelo A;

   tek k;
   rax k := 0 jeb 1 gom 11 pul
   soru
      skn(1, A(k, 2, -3, 1, -1, 4)); sks(1, "\n")
   nelo
nelo
```
