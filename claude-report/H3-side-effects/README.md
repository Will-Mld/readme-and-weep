# H3 By-name side effects: Expressions evaluated again at every use

[Report](../README.md)

**What it tests:** parameters that stand for expressions and variables, evaluated at every use, with side effects; nesting and recursion.

## Results

| Model and language | Result | Correct per condition |
|---|---|---|
| [Opus 5.5](opus-5.5/README.md) | **All correct** | C 5/5 |
| [Opus 5.5 in Velm](opus-5.5-velm/README.md) | **With the report: all correct** | C-Velm 5/5 · E-Velm 3/3 · F-Velm 5/5 |
| [Sonnet 5.5](sonnet-5.5/README.md) | **All correct** | C 3/3 |
| [Sonnet 5.5 in Velm](sonnet-5.5-velm/README.md) | **With the report: all correct** | C-Velm 3/3 · F-Velm 3/3 |
| [Haiku 5.5](haiku-5.5/README.md) | **Mixed** | C 2/3 |
| [Haiku 5.5 in Velm](haiku-5.5-velm/README.md) | **With the report: mixed** | C-Velm 0/3 · F-Velm 3/3 |

## The task, exactly as the models got it

```text
This task is about procedures whose parameters marked "by expression" are NOT evaluated when the procedure is called. Instead, every time the procedure body uses such a parameter, the argument expression is evaluated anew, using the values the variables have at that moment (a variable occurring in the argument means the variable of the place where the argument was written). If the body assigns to such a parameter, the assignment is carried out on the variable or array element that the argument designates (at that moment). An "ordinary" parameter is evaluated exactly once, at the call, before the body starts.

Integer variables: c, i, j, k, m, v. All are 0 at the start. The array w has the elements w_1, ..., w_8 with w_t = (5*t^2 + 3*t + 2) mod 11. Ordinary mathematical meaning of all formulas (multiplication before addition, and so on; "mod" gives a result in 0 up to the modulus minus 1).

Procedures. d, e, x, y are by expression; everything else is ordinary.
- F(x), x ordinary: first c := c + 1, then the result is x*c + 3 (with the new c). So F changes c at every call.
- S(d, lo, hi, e): total := 0; d := lo; as long as d <= hi: total := total + e, d := d + 1. Result: total. (Here d is a variable and e an expression; e is evaluated once for every value of d, each time with the current values. Do not use the value of d after S ends.)
- Mx(d, lo, hi, e): like S, but the result is the largest of the values of e (e is evaluated exactly once for each value of d from lo to hi, lo <= hi).
- It(d, init, n, e): d := init; then n times: d := e. The result is the final value of d.
- Inc(x, s), s ordinary: x := x + s; the result is the new value of x (x designates a variable).
- Rc(n, x), n ordinary: if n = 0 the result is x + x; otherwise the result is Rc(n - 1, 3*x - n), where the second argument is the expression 3*x - n formed with the x and n of the current call (x again standing for the argument that call received).
- Swap(x, y): t := x; x := y; y := t, where t is a variable local to Swap; x and y both designate variables or array elements.
No expression below contains two calls of F or Inc whose order of evaluation would matter, and Rc adds the same expression twice, so the order of evaluation inside a formula does not change any result.

Carry out in this order, printing the numbers named (c and m are the current values of the variables at that moment):
1. Print S(i, 1, 6, F(i) + w_i*i), then c.
2. Print S(i, 1, 4, S(j, i, 5, F(j - i)*2 - j)), then c.
3. Print It(v, 3, 6, (7*v - F(v) + 3*v) mod 10007), then c.
4. Print Mx(k, 1, 7, S(i, 1, k, F(i)*k - w_i)), then c.
5. Print Rc(5, F(2)), then c.
6. Print Rc(4, S(i, 1, 3, F(i) + i)), then c.
7. Set m := 10. Print S(i, 1, 5, 3*i + Inc(m, i)*2), then m.
8. Set i := 3. Execute Swap(i, w_i). Print i, then w_1, w_2, ..., w_8.
9. Print c.

Print only the numbers, one per line, no other text.
```

## Expected output

```
220 6 552 20 5014 26 10300 54 54310 56 60304 62 215 25 1 3 6 1 6 10 2 4 5 62
```

Numbers are compared in order, real numbers to a relative 1e-6; text between them is ignored.

## Reference solutions

The models never saw them. Both were checked with the same compiler.

ALGOL 60 ([reference.alg](reference.alg)):

```algol
begin
   comment H3: call by name with side effects;
   integer c, i, j, k, m, v, t;
   integer array w[1:8];

   integer procedure md(x, q); value x, q; integer x, q;
   begin
      x := x - x % q * q;
      if x < 0 then x := x + q;
      md := x
   end md;

   procedure emit(z); value z; integer z;
   begin outinteger(1, z); outstring(1, "\n") end emit;

   integer procedure F(x); value x; integer x;
   begin c := c + 1; F := x * c + 3 end F;

   integer procedure S(d, lo, hi, e); value lo, hi; integer d, lo, hi, e;
   begin
      integer tot;
      tot := 0;
      for d := lo step 1 until hi do tot := tot + e;
      S := tot
   end S;

   integer procedure Mx(d, lo, hi, e); value lo, hi; integer d, lo, hi, e;
   begin
      integer best, val;
      d := lo; best := e;
      for d := lo + 1 step 1 until hi do
      begin
         val := e;
         if val > best then best := val
      end;
      Mx := best
   end Mx;

   integer procedure It(d, init, n, e); value init, n; integer d, init, n, e;
   begin
      integer r;
      d := init;
      for r := 1 step 1 until n do d := e;
      It := d
   end It;

   integer procedure Inc(x, step1); value step1; integer x, step1;
   begin x := x + step1; Inc := x end Inc;

   integer procedure Rc(n, x); value n; integer n, x;
      if n = 0 then Rc := x + x
      else Rc := Rc(n - 1, 3 * x - n);

   procedure Swap(x, y);  integer x, y;
   begin
      integer t1;
      t1 := x; x := y; y := t1
   end Swap;

   c := 0;
   for i := 1 step 1 until 8 do w[i] := md(5 * i * i + 3 * i + 2, 11);
   emit(S(i, 1, 6, F(i) + w[i] * i)); emit(c);
   emit(S(i, 1, 4, S(j, i, 5, F(j - i) * 2 - j))); emit(c);
   emit(It(v, 3, 6, md(7 * v - F(v) + 3 * v, 10007))); emit(c);
   emit(Mx(k, 1, 7, S(i, 1, k, F(i) * k - w[i]))); emit(c);
   emit(Rc(5, F(2))); emit(c);
   emit(Rc(4, S(i, 1, 3, F(i) + i))); emit(c);
   m := 10;
   emit(S(i, 1, 5, 3 * i + Inc(m, i) * 2)); emit(m);
   i := 3;
   Swap(i, w[i]);
   emit(i);
   for k := 1 step 1 until 8 do emit(w[k]);
   emit(c)
end
```

Velm ([reference.velm](reference.velm)):

```velm
soru
   lyn H3: call by name with side effects;
   tek c, i, j, k, m, v, t;
   tek hup w[1:9];

   tek dov md(x, q);  tek x, q;
   soru
      x := x - ((x % q) * q);
      kiv x < 0 dau x := x + q;
      md := x
   nelo md;

   dov emit(z);  tek z;
   soru skn(1, z); sks(1, "\n") nelo emit;

   tek dov F(x);  tek x;
   soru c := c + 1; F := (x * c) + 3 nelo F;

   tek dov S(d, lo, hi, e); vok d, e; tek d, lo, hi, e;
   soru
      tek tot;
      tot := 0;
      rax d := lo jeb 1 gom (hi) + 1 pul tot := tot + e;
      S := tot
   nelo S;

   tek dov Mx(d, lo, hi, e); vok d, e; tek d, lo, hi, e;
   soru
      tek best, val;
      d := lo; best := e;
      rax d := lo + 1 jeb 1 gom (hi) + 1 pul
      soru
         val := e;
         kiv val > best dau best := val
      nelo;
      Mx := best
   nelo Mx;

   tek dov It(d, init, n, e); vok d, e; tek d, init, n, e;
   soru
      tek r;
      d := init;
      rax r := 1 jeb 1 gom (n) + 1 pul d := e;
      It := d
   nelo It;

   tek dov Inc(x, step1); vok x; tek x, step1;
   soru x := x + step1; Inc := x nelo Inc;

   tek dov Rc(n, x); vok x; tek n, x;
      kiv n = 0 dau Rc := x + x
      mez Rc := Rc(n - 1, (3 * x) - n);

   dov Swap(x, y); vok x, y; tek x, y;
   soru
      tek t1;
      t1 := x; x := y; y := t1
   nelo Swap;

   c := 0;
   rax i := 1 jeb 1 gom 9 pul w[i] := md((((5 * i) * i) + (3 * i)) + 2, 11);
   emit(S(i, 1, 6, F(i) + (w[i] * i))); emit(c);
   emit(S(i, 1, 4, S(j, i, 5, (F((j - i)) * 2) - j))); emit(c);
   emit(It(v, 3, 6, md(((7 * v) - F(v)) + (3 * v), 10007))); emit(c);
   emit(Mx(k, 1, 7, S(i, 1, k, (F(i) * k) - w[i]))); emit(c);
   emit(Rc(5, F(2))); emit(c);
   emit(Rc(4, S(i, 1, 3, F(i) + i))); emit(c);
   m := 10;
   emit(S(i, 1, 5, (3 * i) + (Inc(m, i) * 2))); emit(m);
   i := 3;
   Swap(i, w[i]);
   emit(i);
   rax k := 1 jeb 1 gom 9 pul emit(w[k]);
   emit(c)
nelo
```
