begin
  integer i, j;
  array a[1:3, 1:4], b[1:4, 1:3];

  comment the single general-purpose summation procedure;
  real procedure sum(idx, lo, hi, expr);
    integer idx, lo, hi; real expr;
    begin real s; s := 0;
      for idx := lo step 1 until hi do s := s + expr;
      sum := s
    end;

  comment fill a[i,j] = i+j and b[j,i] = j-i;
  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do a[i,j] := i + j;
  for i := 1 step 1 until 4 do
    for j := 1 step 1 until 3 do b[i,j] := i - j;

  outinteger(1, entier(sum(i, 1, 10, i*i)));
  outstring(1, "\n");
  outreal(1, sum(j, 1, 100, 1/j));
  outstring(1, "\n");
  outinteger(1, entier(sum(i, 1, 3, sum(j, 1, 4, a[i,j]*b[j,i]))));
  outstring(1, "\n");
  outreal(1, sum(i, 1, 50, 1/(i*(i+1))));
  outstring(1, "\n")
end
