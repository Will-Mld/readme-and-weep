begin
  integer procedure A(k, x1, x2, x3, x4, x5);
    value k; integer k, x1, x2, x3, x4, x5;
    begin
      outstring(1, "A k="); outinteger(1, k);
      outstring(1, " x1="); outinteger(1, x1);
      outstring(1, " x2="); outinteger(1, x2);
      outstring(1, " x3="); outinteger(1, x3);
      outstring(1, " x4="); outinteger(1, x4);
      outstring(1, " x5="); outinteger(1, x5);
      outstring(1, "\n");
      if k <= 0 then
        A := x4 + x5
      else
        begin
          k := k - 1;
          A := A(k, 0, x1, x2, x3, x4)
        end
    end;
  integer kk;
  for kk := 0 step 1 until 5 do
    begin
      outstring(1, "K="); outinteger(1, kk); outstring(1, "\n");
      outinteger(1, A(kk, 2, -3, 1, -1, 4));
      outstring(1, "\n")
    end
end
