begin
  integer i, j;
  real procedure sum(idx, lo, hi, expr);
    integer idx, lo, hi; real expr;
    begin real s; s := 0; for idx := lo step 1 until hi do s := s + expr; sum := s end;
  outinteger(1, entier(sum(i, 1, 10, i*i)));
  outstring(1, "\n");
  outreal(1, sum(j, 1, 100, 1/j));
  outstring(1, "\n");
  outinteger(1, entier(sum(i, 1, 3, sum(j, 1, 4, i*i + j*j))));
  outstring(1, "\n")
end
