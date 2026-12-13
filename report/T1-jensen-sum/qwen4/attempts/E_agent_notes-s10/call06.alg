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
        outstring(1, " ");
        outinteger(1, f);
        outstring(1, "\n")
      end;
      sum := s
    end sum;
  outstring(1, "A:\n");
  outreal(1, sum(j, 1, 4, sum(h, 1, 3, 0)));
  outstring(1, "B:\n");
  outreal(1, sum(h, 1, 3, sum(i, 1, 4, 0)));
  outstring(1, "done\n")
end
