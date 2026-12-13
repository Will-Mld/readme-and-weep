algol
begin
  integer i, k;
  integer array a[1:3,1:4];
  integer array b[1:4,1:3];

  real procedure sum(lower, upper, f);
  integer: lower, upper;
  real procedure: f;
  begin
    real s;
    s := 0.0;
    for k := lower to upper do
      s := s + f;
    sum := s;
  end;

  real procedure f1;
  begin
    f1 := k * k;
  end;

  real procedure f2;
  begin
    f2 := 1.0 / k;
  end;

  real procedure f_inner;
  begin
    f_inner := a[i,k] * b[k,i];
  end;

  real procedure f_outer;
  begin
    i := k;
    f_outer := sum(1,4, f_inner);
  end;

  real procedure f4;
  begin
    f4 := 1.0 / (k * (k + 1));
  end;

  { fill arrays }
  for i := 1 to 3 do
    for k := 1 to 4 do
      a[i,k] := i + k;
  for k := 1 to 4 do
    for i := 1 to 3 do
      b[k,i] := k - i;

  { compute sums }
  outreal(1, sum(1,10,f1));
  outstring(1,"\n");
  outreal(1, sum(1,100,f2));
  outstring(1,"\n");
  outreal(1, sum(1,3,f_outer));
  outstring(1,"\n");
  outreal(1, sum(1,50,f4));
  outstring(1,"\n");

  stop;
end.
