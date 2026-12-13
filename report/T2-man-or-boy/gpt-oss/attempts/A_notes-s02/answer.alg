begin
  procedure A (value k; name x1, name x2, name x3, name x4, name x5) : integer;
  begin
    procedure B : integer;
    begin
      k := k - 1;
      A := A(k, B, x1, x2, x3, x4);
      B := A;
    end;
    if k <= 0 then
      A := x4 + x5;
    else
      A := B;
  end;
  integer i, r;
  for i := 0 step 1 until 10 do
    begin
      r := A(i, 2, -3, 1, -1, 4);
      outinteger(1, r);
      outstring(1, "\n");
    end;
  stop;
end
