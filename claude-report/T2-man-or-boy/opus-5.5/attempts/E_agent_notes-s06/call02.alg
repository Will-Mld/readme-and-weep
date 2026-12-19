begin
  integer procedure A(k, x1, x2, x3, x4, x5);
    value k;
    integer k, x1, x2, x3, x4, x5;
  begin
    integer procedure B;
    begin
      integer t;
      k := k - 1;
      t := A(k, B, x1, x2, x3, x4);
      A := t;
      B := t
    end B;
    integer u, v;
    if k <= 0 then
    begin
      u := x4; v := x5; A := u + v
    end
    else B
  end A;
  integer i;
  for i := 0 step 1 until 10 do
  begin
    outinteger(1, A(i, 1, -1, -1, 1, 0));
    outinteger(1, A(i, 2, -3, 1, -1, 4));
    outstring(1, "\n")
  end
end
