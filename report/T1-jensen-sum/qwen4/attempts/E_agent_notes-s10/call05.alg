begin
  integer i, j, h;
  real procedure sum(i, lo, hi, f);
    integer i, lo, hi; real f;
    begin
      real s;
      s := 0;
      for i := lo step 1 until hi do
      begin
        outinteger(1, i);
        outstring(1, ": ");
        outinteger(1, f);
        outstring(1, "\n")
      end;
      sum := s
    end sum;
  outstring(1, "test1: inner f is constant expr h+i\n");
  outreal(1, sum(j, 1, 4, h + i));
  outstring(1, "test2: inner f = 2*h\n");
  outreal(1, sum(j, 1, 4, 2 * h));
  outstring(1, "done\n")
end
