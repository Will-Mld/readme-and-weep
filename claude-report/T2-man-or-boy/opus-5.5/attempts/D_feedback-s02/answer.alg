begin
  integer procedure A(k, x1, x2, x3, x4, x5);
    value k;
    integer k, x1, x2, x3, x4, x5;
  begin
    integer t;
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
      t := x4;
      t := t + x5;
      A := t
    end
    else
      t := B
  end A;

  integer n;

  for n := 0 step 1 until 10 do
  begin
    outinteger(1, A(n, 2, -3, 1, -1, 4));
    outstring(1, "\n")
  end
end
