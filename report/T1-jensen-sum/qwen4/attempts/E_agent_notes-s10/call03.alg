begin
  integer i, j, h;
  real procedure sum(i, lo, hi, f);
    integer i, lo, hi; real f;
    begin
      real s;
      s := 0;
      for i := lo step 1 until hi do
      begin
        s := s + f;
        outinteger(1, i);
        outstring(1, ": ");
        outreal(1, f);
        outstring(1, "\n")
      end;
      sum := s
    end sum;
  outreal(1, sum(j, 1, 4, sum(h, 1, 3, i * 10 + j)));
  outstring(1, "\n")
end
