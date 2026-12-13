begin
  integer procedure sum(lower, upper, summand);
  begin
    integer i;
    real s := 0.0;
    for i := lower to upper do
      s := s + summand;
    sum := s
  end;

  integer array a[1:3,1:4];
  integer array b[1:4,1:3];
  real r1, r2, r3, r4;

  begin
    for i := 1 to 3 do
      for j := 1 to 4 do
        a[i,j] := i + j;
    end;
  end;

  begin
    for j := 1 to 4 do
      for i := 1 to 3 do
        b[j,i] := j - i;
    end;
  end;

  r1 := sum(1,10,i*i);
  r2 := sum(1,100,1/i);
  r3 := 0.0;
  begin
    for ii := 1 to 3 do
      r3 := r3 + sum(1,4,a[ii,i] * b[i,ii]);
    end;
  end;

  r4 := sum(1,50,1/(i*(i+1)));

  outreal(1,r1); outstring(1,"\n");
  outreal(1,r2); outstring(1,"\n");
  outreal(1,r3); outstring(1,"\n");
  outreal(1,r4); outstring(1,"\n");

  stop
end
