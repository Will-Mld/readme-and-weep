procedure A(k, x1, x2, x3, x4, x5);
A(k, x1, x2, x3, x4, x5); value k; integer k; integer x1, x2, x3, x4, x5;
begin
  procedure B;
  begin
    k := k - 1;
    B := A(k, B, x1, x2, x3, x4);
  end
  if k <= 0 then A := x4 + x5
  else A := B
end
end A;

begin
  for k := 0 step 1 until 10 do
    outinteger(1, A(k, 2, -3, 1, -1, 4))
end
