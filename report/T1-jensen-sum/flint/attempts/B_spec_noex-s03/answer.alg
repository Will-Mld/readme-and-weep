begin
  procedure sum(L, U, E, R);
    integer i;
    R := 0;
    for i := L to U do R := R + E;
  end
  array a[1:3, 1:4];
  array b[1:4, 1:3];
  integer i, j, s1, s3, t;
  real s2, s4;
  for i := 1 to 3 do for j := 1 to 4 do a[i,j] := i+j;
  for j := 1 to 4 do for i := 1 to 3 do b[j,i] := j-i;
  sum(1, 10, i*i, s1);
  sum(1, 100, 1/i, s2);
  sum(1, 3, sum(1, 4, (i+j)*(j-i), t), s3);
  sum(1, 50, 1/(i*(i+1)), s4);
  outinteger(1, s1);
  outreal(1, s2);
  outinteger(1, s3);
  outreal(1, s4);
  stop
end
