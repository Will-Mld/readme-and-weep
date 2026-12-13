begin
  integer procedure A(k, x1, x2, x3, x4, x5);
    value k; integer k, x2, x3, x4, x5; procedure x1;
    integer procedure B;
    B: begin
         k := k - 1;
         A := A(k, B, x1, x2, x3, x4)
       end;
    begin integer r;
      if k <= 0 then r := x4 + x5 else B;
      A := r
    end
end;
begin
  integer k;
  for k := 0 step 1 until 10 do
    begin outinteger(1, A(k, 2, -3, 1, -1, 4)); outstring(1, "\n") end
end
