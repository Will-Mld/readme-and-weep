begin
  for k:=0 to 10
    outinteger(1, A(k, 2, -3, 1, -1, 4));
  outterminator(1)
end

procedure A(k, x1, x2, x3, x4, x5);
  begin
    integer procedure B;
    B: k := k - 1; B := A(k, B, x1, x2, x3, x4);
    if k <= 0 then x4 + x5 else B
  end
end
