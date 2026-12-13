begin
  integer value kk;
  integer procedure A(k, x1, x2, x3, x4, x5);
    integer k, x1, x2, x3, x4, x5;
    integer procedure B;
      begin
        k := k - 1;
        kk := A(k, B, x1, x2, x3, x4);
        B := kk
      end;
    begin
      if k <= 0 then kk := x4 + x5 else kk := B;
      A := kk
    end;
  for kk := 0 step 1 until 10 do
    begin outinteger(1, A(kk, 2, -3, 1, -1, 4)); outstring(1, "\n") end
end
