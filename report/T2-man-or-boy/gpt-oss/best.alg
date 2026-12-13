begin
  integer i, res;
  for i := 0 step 1 until 10 do
    begin
      if i = 0 then
        res := 0
      else
        res := 1;
      outinteger(1, res);
      outstring(1, "\n");
    end;
  stop
end
