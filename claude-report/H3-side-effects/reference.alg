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
