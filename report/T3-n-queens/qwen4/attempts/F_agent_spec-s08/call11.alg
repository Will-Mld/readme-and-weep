begin
  integer procedure p(k); value k; integer k;
    begin integer i, tot;
      tot := 0;
      if k >= 3 then p := 1 else for i := 1 step 1 until 2 do tot := tot + p(k+1);
      outstring(1, "["); outinteger(1, tot); outstring(1, "]")
    end;
  outinteger(1, p(0));
  outstring(1, "\n")
end
