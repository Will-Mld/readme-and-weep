begin
  integer procedure fact(k); value k; integer k;
    begin integer i, tot;
      tot := 1;
      if k > 1 then for i := 1 step 1 until 1 do tot := tot * fact(k-1);
      fact := tot
    end;
  outinteger(1, fact(5));
  outstring(1, "\n")
end
