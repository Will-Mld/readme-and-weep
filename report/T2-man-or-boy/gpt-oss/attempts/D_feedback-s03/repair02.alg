begin
  procedure A (k, x1, x2, x3, x4, x5);
    integer k;
    integer A;
    name x1;
    integer procedure x2;
    name x3;
    name x4;
    name x5;
    procedure B;
      integer B;
      begin
        k := k - 1;
        B := A(k, B, x1, x2, x3, x4);
        A := B;
      end B;
    if k <= 0 then
      A := x4 + x5
    else
      A := B();
    end;
  end A;
  integer k, res;
  for k := 0 step 1 until 10 do
    begin
      res := A(k, 2, -3, 1, -1, 4);
      outinteger(1, res);
      outstring(1, "\n");
    end;
end.
