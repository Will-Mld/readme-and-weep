begin
  Boolean array b[0:20];
  integer i, total, n;
  n := 4;
  total := 0;
  for i := 1 step 1 until n do
  begin
    outinteger(1, i);
    outboolean(1, !b[i])  ;
    outstring(1, "\n")
  end
end.
