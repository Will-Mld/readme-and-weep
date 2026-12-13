begin
  integer procedure f();
    begin own integer s;
      s:=s+1; f:=s
    end f;
  integer i;
  for i:=1 step 1 until 5 do outinteger(1, f())
end
