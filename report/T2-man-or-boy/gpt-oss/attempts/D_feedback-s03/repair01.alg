begin
  procedure A(k, x1, x2, x3, x4, x5);
    integer k;
    integer result;
    procedure B();
      integer result;
    begin
      k := k - 1;
      result := A(k, B, x1, x2, x3, x4);
    end;
    if k <= 0 then
      result := x4 + x5;
    else
      result := B();
  end;

  integer k;
  integer res;

  for k := 0 step 1 until 10 do
    begin
      res := A(k, 2, -3, 1, -1, 4);
      outinteger(1, res);
      outstring(1, "\n");
    end
end.
