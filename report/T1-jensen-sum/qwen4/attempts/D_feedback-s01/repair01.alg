begin
  integer i, j;
  integer array a[1:3, 1:4], b[1:4, 1:3];

  real procedure Summation(ix, low, high, term);
    integer ix, low, high; real term;
    begin
      real s;
      s := 0;
      for ix := low step 1 until high do s := s + term;
      Summation := s
    end;

  for i := 1 step 1 until 3 do
    for j := 1 step 1 until 4 do a[i,j] := i + j;
  for j := 1 step 1 until 4 do
    for i := 1 step 1 until 3 do b[j,i] := j - i;

  outinteger(1, entier(Summation(i, 1, 10, i*i)));
  outstring(1, "\n");
  outreal(1, Summation(i, 1, 100, 1/i));
  outstring(1, "\n");
  outinteger(1, entier(Summation(i, 1, 3, Summation(j, 1, 4, a[i,j]*b[j,i]))));
  outstring(1, "\n");
  outreal(1, Summation(i, 1, 50, 1/(i*(i+1))));
  outstring(1, "\n");
end
