begin
  integer procedure fact(k); value k; integer k;
    begin integer m;
      m := k - 1;
      fact := if k <= 1 then 1 else k * fact(m)
    end;
  outinteger(1, fact(5));
  outstring(1, "\n")
end
