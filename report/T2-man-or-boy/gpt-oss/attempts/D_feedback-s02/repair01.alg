begin
  procedure A (k, x1, x2, x3, x4, x5);
  integer k;
  integer procedure x1;
  integer procedure x2;
  integer procedure x3;
  integer procedure x4;
  integer procedure x5;
  value k;
  procedure x1, x2, x3, x4, x5;
  begin
    procedure B;
    begin
      k := k - 1;
      B := A(k, B, x1, x2, x3, x4);
      A := B
    end
    if k <= 0 then
      A := x4 + x5
    else
      A := B
  end;
  integer i;
  for i := 0 step 1 until 10 do
    begin
      outinteger(1, A(i, 2, -3, 1, -1, 4));
      outchar(1, "\n", 1)
    end
end
