begin
  integer result; integer k;
  procedure A(k, x1, x2, x3, x4, x5);
  value k;
  Result: (A);
  integer k, A, x1, x2, x3, x4, x5;
  begin
    procedure B;
    Result: (B);
    integer B;
    begin
      k := k - 1;
      B := A(k, B, x1, x2, x3, x4);
      A := B;
    end B;
    if k <= 0 then
      A := x4 + x5
    else
      B
  end A;
  for k := 0 step 1 until 10 do
    begin
      result := A(k, 2, -3, 1, -1, 4);
      outinteger(1, result);
      outstring(1, "\n");
    end
end
