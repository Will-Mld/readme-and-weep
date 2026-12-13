begin
  integer procedure p(k); value k; integer k;
    begin integer i;
      p := 0;
      if k >= 3 then p := 1 else for i := 1 step 1 until 2 do p := p + p(k+1);
      outstring(1, "["); outinteger(1, p); outstring(1, "]")
    end;
  outinteger(1, p(0));
  outstring(1, "\n")
end
