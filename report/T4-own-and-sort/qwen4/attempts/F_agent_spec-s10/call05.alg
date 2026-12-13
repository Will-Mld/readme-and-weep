begin
  integer procedure f(restart);
    Boolean restart;
  begin
    own integer st;
    if restart then st := 1 else st := (25173 * st + 13849) % 65536;
    f := st
  end;
  integer i, v;
  f(true);
  for i := 1 step 1 until 5 do begin v := f(false); outinteger(1, v) end
end
