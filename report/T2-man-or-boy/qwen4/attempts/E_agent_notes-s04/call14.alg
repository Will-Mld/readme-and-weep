begin
  integer procedure P(x);
    value x; integer x;
    integer procedure Q(y);
      value y; integer y;
      Q: begin end;
    begin Q(0) end;
  outinteger(1, P(1))
end
