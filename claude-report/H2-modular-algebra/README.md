# H2 Modular algebra: Modular linear algebra and polynomial arithmetic

[Report](../README.md)

**What it tests:** integer arithmetic with long mixed-operator formulas, 2-dimensional arrays, nested and downward counting loops, procedures that modify their own parameters.

## Results

| Model and language | Result | Correct per condition |
|---|---|---|
| [Opus 5.5](opus-5.5/README.md) | **All correct** | C 5/5 |
| [Opus 5.5 in Velm](opus-5.5-velm/README.md) | **With the report: all correct** | C-Velm 5/5 · E-Velm 2/3 · F-Velm 5/5 |
| [Sonnet 5.5](sonnet-5.5/README.md) | **All correct** | C 3/3 |
| [Sonnet 5.5 in Velm](sonnet-5.5-velm/README.md) | **With the report: all correct** | C-Velm 3/3 · F-Velm 3/3 |
| [Haiku 5.5](haiku-5.5/README.md) | **None correct** | C 0/3 |
| [Haiku 5.5 in Velm](haiku-5.5-velm/README.md) | **With the report: mixed** | C-Velm 0/3 · F-Velm 2/2 |

## The task, exactly as the models got it

```text
All arithmetic below is done modulo the prime p = 32003: every number is an integer in the range 0 to p-1, "x mod p" is always the remainder in that range (also for negative x), and division by a nonzero number means multiplication by its inverse modulo p (the number y in 1..p-1 with x*y mod p = 1).

Matrix. Let x_0 = 12345 and, for t = 1, 2, ..., 36, x_t = (x_(t-1)^2 + 7*x_(t-1) + 3) mod p. Let A be the 6 x 6 matrix with entries a(i,j) = x_(6(i-1)+j), for i, j = 1..6 (row i, column j; the entries are taken row by row from x_1, x_2, ..., x_36). Let b be the vector with b_i = (3*i^2 + 7*i + 1) mod p, i = 1..6. All leading principal minors of A are nonzero modulo p, so A is invertible and A has an LU decomposition without row exchanges: A = L*U with L lower triangular with all diagonal entries equal to 1, and U upper triangular (all entries modulo p).

Polynomials. All polynomials have coefficients modulo p; c_k denotes the coefficient of x^k. Let P(x) = c_0 + c_1*x + ... + c_9*x^9 with c_t = (29*t^3 + 17*t + 5) mod p. Let U(x) = (x-3)(x+7)(x-12)(x+4) and V(x) = (x-3)(x-12)(x^2+5x+9)(x-2), both multiplied out with coefficients modulo p. The greatest common divisor of U and V (monic) has degree 2; write it as x^2 + g_1*x + g_0.

Print, one per line and in this order:
1. det(A) mod p (1 number);
2. the solution x_1, ..., x_6 of the system A*x = b modulo p (6 numbers);
3. the first row of the inverse of A modulo p (6 numbers);
4. for the matrix C = A*A modulo p (entries reduced): the sum of its diagonal entries mod p, then the sum of all its 36 entries mod p (2 numbers);
5. the diagonal entries u_11, u_22, ..., u_66 of U (6 numbers);
6. the coefficients of the remainder of P on division by U: r_0, r_1, r_2, r_3 (4 numbers);
7. g_0 and g_1 (2 numbers);
8. the coefficients of the product U*V, from x^0 up to x^9 (10 numbers).

Print only the numbers, no other text.
```

## Expected output

```
26900 27141 17936 28075 8942 23418 31100 18962 10874 15853 31490 6811 3072 10032 567 23151 20438 18796 25190 28821 9121 22200 28370 9775 30471 36 31988 18879 27403 5657 30364 7958 2120 1333 31940 31987 1
```

Numbers are compared in order, real numbers to a relative 1e-6; text between them is ignored.

## Reference solutions

The models never saw them. Both were checked with the same compiler.

ALGOL 60 ([reference.alg](reference.alg)):

```algol
begin
   comment H2: modular matrix and polynomial arithmetic;
   integer p, i, j, k, c, q, f, s, t, det, da, db, dt, du, dv, dp, more, dm;
   integer array xx[0:36], a[1:6, 1:6], w[1:6, 1:12], lu[1:6, 1:6], bv[1:6], y[1:6], xs[1:6];
   integer array ua[0:9], va[0:9], ta[0:9], fa[0:9], fb[0:9], pr[0:9], qa[0:2], tm[0:9];

   integer procedure md(x); value x; integer x;
   begin
      x := x - x % p * p;
      if x < 0 then x := x + p;
      md := x
   end md;

   integer procedure mul(x, y); value x, y; integer x, y;
      mul := md(x * y);

   integer procedure inv(a1); value a1; integer a1;
   begin
      integer r0, s0, s1, qq, tt, e;
      r0 := p; s0 := 0; s1 := 1;
      for e := 1 while a1 != 0 do
      begin
         qq := r0 % a1;
         tt := r0 - qq * a1; r0 := a1; a1 := tt;
         tt := s0 - qq * s1; s0 := s1; s1 := tt
      end;
      inv := md(s0)
   end inv;

   procedure emit(v); value v; integer v;
   begin outinteger(1, v); outstring(1, "\n") end emit;

   procedure gj(m, cols); value cols; integer array m; integer cols;
   begin
      integer c1, i1, j1, f1;
      det := 1;
      for c1 := 1 step 1 until 6 do
      begin
         det := mul(det, m[c1, c1]); f1 := inv(m[c1, c1]);
         for j1 := 1 step 1 until cols do m[c1, j1] := mul(m[c1, j1], f1);
         for i1 := 1 step 1 until 6 do
            if i1 != c1 then
            begin
               f1 := m[i1, c1];
               for j1 := 1 step 1 until cols do m[i1, j1] := md(m[i1, j1] - f1 * m[c1, j1] + 2 * p)
            end
      end
   end gj;

   procedure pmul(f1, df, g1, dg, r1); value df, dg; integer array f1, g1, r1; integer df, dg;
   begin
      integer i1, j1;
      for i1 := 0 step 1 until df + dg do r1[i1] := 0;
      for i1 := 0 step 1 until df do
         for j1 := 0 step 1 until dg do
            r1[i1 + j1] := md(f1[i1] * g1[j1] + r1[i1 + j1])
   end pmul;

   procedure mullin(f1, d1, c1); value d1, c1; integer array f1; integer d1, c1;
   begin
      integer i1;
      for i1 := d1 + 1 step -1 until 1 do f1[i1] := md(c1 * f1[i1] + f1[i1 - 1]);
      f1[0] := mul(c1, f1[0])
   end mullin;

   procedure prem(f1, df, g1, dg); value dg; integer array f1, g1; integer df, dg;
   begin
      integer d1, t1, q1, ginv, e;
      Boolean more1;
      ginv := inv(g1[dg]);
      for d1 := df step -1 until dg do
      begin
         q1 := mul(f1[d1], ginv);
         for t1 := 0 step 1 until dg do
            f1[d1 - dg + t1] := md(f1[d1 - dg + t1] - q1 * g1[t1] + 2 * p)
      end;
      df := dg - 1; more1 := true;
      for e := 1 while more1 do
         if df < 0 then more1 := false
         else if f1[df] != 0 then more1 := false
         else df := df - 1
   end prem;

   p := 32003;
   comment the 36 matrix entries;
   xx[0] := 12345;
   for t := 1 step 1 until 36 do xx[t] := md(xx[t - 1] * xx[t - 1] + 7 * xx[t - 1] + 3);
   for i := 1 step 1 until 6 do
      for j := 1 step 1 until 6 do
      begin
         a[i, j] := xx[6 * (i - 1) + j];
         w[i, j] := a[i, j]; lu[i, j] := a[i, j];
         w[i, j + 6] := if i = j then 1 else 0
      end;
   for i := 1 step 1 until 6 do bv[i] := md(3 * i * i + 7 * i + 1);

   comment determinant and inverse by Gauss-Jordan;
   gj(w, 12);
   emit(det);

   comment LU without pivoting in place, then solve;
   for c := 1 step 1 until 5 do
   begin
      f := inv(lu[c, c]);
      for i := c + 1 step 1 until 6 do
      begin
         q := mul(lu[i, c], f); lu[i, c] := q;
         for j := c + 1 step 1 until 6 do lu[i, j] := md(lu[i, j] - q * lu[c, j] + 2 * p)
      end
   end;
   for i := 1 step 1 until 6 do
   begin
      s := bv[i];
      for k := 1 step 1 until i - 1 do s := md(s - lu[i, k] * y[k] + p);
      y[i] := s
   end;
   for i := 6 step -1 until 1 do
   begin
      s := y[i];
      for k := i + 1 step 1 until 6 do s := md(s - lu[i, k] * xs[k] + p);
      xs[i] := mul(s, inv(lu[i, i]))
   end;
   for i := 1 step 1 until 6 do emit(xs[i]);
   for j := 7 step 1 until 12 do emit(w[1, j]);

   comment trace and entry sum of A times A;
   t := 0; q := 0;
   for i := 1 step 1 until 6 do
      for j := 1 step 1 until 6 do
      begin
         s := 0;
         for k := 1 step 1 until 6 do s := md(a[i, k] * a[k, j] + s);
         if i = j then t := md(t + s);
         q := md(q + s)
      end;
   emit(t); emit(q);
   for i := 1 step 1 until 6 do emit(lu[i, i]);

   comment polynomials;
   for i := 0 step 1 until 9 do
   begin ua[i] := 0; va[i] := 0; fa[i] := 0; fb[i] := 0; ta[i] := 29 * i * i * i + 17 * i + 5; ta[i] := md(ta[i]) end;
   ua[0] := 1; du := 0;
   mullin(ua, du, p - 3); du := du + 1;
   mullin(ua, du, 7); du := du + 1;
   mullin(ua, du, p - 12); du := du + 1;
   mullin(ua, du, 4); du := du + 1;
   va[0] := 1; dv := 0;
   mullin(va, dv, p - 3); dv := dv + 1;
   mullin(va, dv, p - 12); dv := dv + 1;
   qa[0] := 9; qa[1] := 5; qa[2] := 1;
   pmul(va, dv, qa, 2, tm);
   for i := 0 step 1 until dv + 2 do va[i] := tm[i];
   dv := dv + 2;
   mullin(va, dv, p - 2); dv := dv + 1;
   comment remainder of the degree 9 polynomial by ua;
   dt := 9;
   prem(ta, dt, ua, du);
   for i := 0 step 1 until 3 do emit(ta[i]);
   comment greatest common divisor of ua and va, monic;
   for i := 0 step 1 until 9 do begin fa[i] := va[i]; fb[i] := ua[i] end;
   da := dv; db := du; more := 1;
   for dm := 1 while more = 1 do
   begin
      prem(fa, da, fb, db);
      for i := 0 step 1 until 9 do begin t := fa[i]; fa[i] := fb[i]; fb[i] := t end;
      t := da; da := db; db := t;
      if db < 0 then more := 0
   end;
   f := inv(fa[da]);
   emit(mul(fa[0], f)); emit(mul(fa[1], f));
   pmul(ua, du, va, dv, pr);
   for i := 0 step 1 until du + dv do emit(pr[i])
end
```

Velm ([reference.velm](reference.velm)):

```velm
soru
   lyn H2: modular matrix and polynomial arithmetic;
   tek p, i, j, k, c, q, f, s, t, det, da, db, dt, du, dv, dp, more, dm;
   tek hup xx[0:37], a[1:7, 1:7], w[1:7, 1:13], lu[1:7, 1:7], bv[1:7], y[1:7], xs[1:7];
   tek hup ua[0:10], va[0:10], ta[0:10], fa[0:10], fb[0:10], pr[0:10], qa[0:3], tm[0:10];

   tek dov md(x);  tek x;
   soru
      x := x - ((x % p) * p);
      kiv x < 0 dau x := x + p;
      md := x
   nelo md;

   tek dov mul(x, y);  tek x, y;
      mul := md(x * y);

   tek dov inv(a1);  tek a1;
   soru
      tek r0, s0, s1, qq, tt, e;
      r0 := p; s0 := 0; s1 := 1;
      rax e := 1 fub a1 != 0 pul
      soru
         qq := r0 % a1;
         tt := r0 - (qq * a1); r0 := a1; a1 := tt;
         tt := s0 - (qq * s1); s0 := s1; s1 := tt
      nelo;
      inv := md(s0)
   nelo inv;

   dov emit(v);  tek v;
   soru skn(1, v); sks(1, "\n") nelo emit;

   dov gj(m, cols);  tek hup m; tek cols;
   soru
      tek c1, i1, j1, f1;
      det := 1;
      rax c1 := 1 jeb 1 gom 7 pul
      soru
         det := mul(det, m[c1, c1]); f1 := inv(m[c1, c1]);
         rax j1 := 1 jeb 1 gom (cols) + 1 pul m[c1, j1] := mul(m[c1, j1], f1);
         rax i1 := 1 jeb 1 gom 7 pul
            kiv i1 != c1 dau
            soru
               f1 := m[i1, c1];
               rax j1 := 1 jeb 1 gom (cols) + 1 pul m[i1, j1] := md((m[i1, j1] - (f1 * m[c1, j1])) + (2 * p))
            nelo
      nelo
   nelo gj;

   dov pmul(f1, df, g1, dg, r1);  tek hup f1, g1, r1; tek df, dg;
   soru
      tek i1, j1;
      rax i1 := 0 jeb 1 gom (df + dg) + 1 pul r1[i1] := 0;
      rax i1 := 0 jeb 1 gom (df) + 1 pul
         rax j1 := 0 jeb 1 gom (dg) + 1 pul
            r1[i1 + j1] := md((f1[i1] * g1[j1]) + r1[(i1 + j1)])
   nelo pmul;

   dov mullin(f1, d1, c1);  tek hup f1; tek d1, c1;
   soru
      tek i1;
      rax i1 := d1 + 1 jeb -1 gom 0 pul f1[i1] := md((c1 * f1[i1]) + f1[(i1 - 1)]);
      f1[0] := mul(c1, f1[0])
   nelo mullin;

   dov prem(f1, df, g1, dg); vok df; tek hup f1, g1; tek df, dg;
   soru
      tek d1, t1, q1, ginv, e;
      cay more1;
      ginv := inv(g1[dg]);
      rax d1 := df jeb -1 gom (dg) - 1 pul
      soru
         q1 := mul(f1[d1], ginv);
         rax t1 := 0 jeb 1 gom (dg) + 1 pul
            f1[(d1 - dg) + t1] := md((f1[((d1 - dg) + t1)] - (q1 * g1[t1])) + (2 * p))
      nelo;
      df := dg - 1; more1 := lej;
      rax e := 1 fub more1 pul
         kiv df < 0 dau more1 := pyx
         mez kiv f1[df] != 0 dau more1 := pyx
         mez df := df - 1
   nelo prem;

   p := 32003;
   lyn the 36 matrix entries;
   xx[0] := 12345;
   rax t := 1 jeb 1 gom 37 pul xx[t] := md(((xx[(t - 1)] * xx[(t - 1)]) + (7 * xx[(t - 1)])) + 3);
   rax i := 1 jeb 1 gom 7 pul
      rax j := 1 jeb 1 gom 7 pul
      soru
         a[i, j] := xx[(6 * ((i - 1))) + j];
         w[i, j] := a[i, j]; lu[i, j] := a[i, j];
         w[i, j + 6] := kiv i = j dau 1 mez 0
      nelo;
   rax i := 1 jeb 1 gom 7 pul bv[i] := md((((3 * i) * i) + (7 * i)) + 1);

   lyn determinant and inverse by Gauss-Jordan;
   gj(w, 12);
   emit(det);

   lyn LU without pivoting in place, dau solve;
   rax c := 1 jeb 1 gom 6 pul
   soru
      f := inv(lu[c, c]);
      rax i := c + 1 jeb 1 gom 7 pul
      soru
         q := mul(lu[i, c], f); lu[i, c] := q;
         rax j := c + 1 jeb 1 gom 7 pul lu[i, j] := md((lu[i, j] - (q * lu[c, j])) + (2 * p))
      nelo
   nelo;
   rax i := 1 jeb 1 gom 7 pul
   soru
      s := bv[i];
      rax k := 1 jeb 1 gom (i - 1) + 1 pul s := md((s - (lu[i, k] * y[k])) + p);
      y[i] := s
   nelo;
   rax i := 6 jeb -1 gom 0 pul
   soru
      s := y[i];
      rax k := i + 1 jeb 1 gom 7 pul s := md((s - (lu[i, k] * xs[k])) + p);
      xs[i] := mul(s, inv(lu[i, i]))
   nelo;
   rax i := 1 jeb 1 gom 7 pul emit(xs[i]);
   rax j := 7 jeb 1 gom 13 pul emit(w[1, j]);

   lyn trace and entry sum of A times A;
   t := 0; q := 0;
   rax i := 1 jeb 1 gom 7 pul
      rax j := 1 jeb 1 gom 7 pul
      soru
         s := 0;
         rax k := 1 jeb 1 gom 7 pul s := md((a[i, k] * a[k, j]) + s);
         kiv i = j dau t := md(t + s);
         q := md(q + s)
      nelo;
   emit(t); emit(q);
   rax i := 1 jeb 1 gom 7 pul emit(lu[i, i]);

   lyn polynomials;
   rax i := 0 jeb 1 gom 10 pul
   soru ua[i] := 0; va[i] := 0; fa[i] := 0; fb[i] := 0; ta[i] := ((((29 * i) * i) * i) + (17 * i)) + 5; ta[i] := md(ta[i]) nelo;
   ua[0] := 1; du := 0;
   mullin(ua, du, p - 3); du := du + 1;
   mullin(ua, du, 7); du := du + 1;
   mullin(ua, du, p - 12); du := du + 1;
   mullin(ua, du, 4); du := du + 1;
   va[0] := 1; dv := 0;
   mullin(va, dv, p - 3); dv := dv + 1;
   mullin(va, dv, p - 12); dv := dv + 1;
   qa[0] := 9; qa[1] := 5; qa[2] := 1;
   pmul(va, dv, qa, 2, tm);
   rax i := 0 jeb 1 gom (dv + 2) + 1 pul va[i] := tm[i];
   dv := dv + 2;
   mullin(va, dv, p - 2); dv := dv + 1;
   lyn remainder of the degree 9 polynomial by ua;
   dt := 9;
   prem(ta, dt, ua, du);
   rax i := 0 jeb 1 gom 4 pul emit(ta[i]);
   lyn greatest common divisor of ua and va, monic;
   rax i := 0 jeb 1 gom 10 pul soru fa[i] := va[i]; fb[i] := ua[i] nelo;
   da := dv; db := du; more := 1;
   rax dm := 1 fub more = 1 pul
   soru
      prem(fa, da, fb, db);
      rax i := 0 jeb 1 gom 10 pul soru t := fa[i]; fa[i] := fb[i]; fb[i] := t nelo;
      t := da; da := db; db := t;
      kiv db < 0 dau more := 0
   nelo;
   f := inv(fa[da]);
   emit(mul(fa[0], f)); emit(mul(fa[1], f));
   pmul(ua, du, va, dv, pr);
   rax i := 0 jeb 1 gom (du + dv) + 1 pul emit(pr[i])
nelo
```
