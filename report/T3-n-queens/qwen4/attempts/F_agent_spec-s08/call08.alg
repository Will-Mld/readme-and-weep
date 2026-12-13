begin
  integer procedure p(k); value k; integer k;
    begin integer i;
      outinteger(1, k);
      if k < 3 then for i := 1 step 1 until 2 do p(k+1);
      outstring(1, "x")
    end;
  p(0);
  outstring(1, "\n")
end
