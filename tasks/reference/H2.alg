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
