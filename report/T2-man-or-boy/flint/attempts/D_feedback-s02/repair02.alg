begin
  for k:=0 to 10
    outinteger(1, A(k, 2, -3, 1, -1, 4));
  outterminator(1)
end

procedure A(k, x1, x2, x3, x4, x5);
  begin
    integer r;
    if k <= 0 then r := x4 + x5
    else
      procedure B;
        k := k - 1;
        r := A(k, B, x1, x2, x3, x4);
        B := r;
      end B;
      r := B;
    A := r
  end
end
