begin
  integer procedure A(k, x1, x2, x3, x4, x5);
    value k;
    integer k, x1, x2, x3, x4, x5;
  begin
    integer s, t;
    integer procedure B;
    begin
      integer r;
      k := k - 1;
      r := A(k, B, x1, x2, x3, x4);
      A := r;
      B := r
    end B;
    if k <= 0 then
    begin
      s := x4;
      t := x5;
      A := s + t
    end
    else B
  end A;
  integer i;
  for i := 0 step 1 until 10 do
  begin
    outinteger(1, A(i, 2, -3, 1, -1, 4));
    outstring(1, "\n")
  end
end
