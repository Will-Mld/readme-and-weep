program main;
  integer i, j, k;
  integer a[1:3,1:4];
  integer b[1:4,1:3];
  real S[1:100];
  real outerS[1:3];
  real R;
  procedure Sum(l, u, arr);
    integer idx;
    real total;
    begin
      total := 0;
      for idx := l to u do
        total := total + arr[idx];
      end;
      R := total;
    end;
begin
  for i := 1 to 3 do
    for j := 1 to 4 do
      a[i,j] := i + j;
  for j := 1 to 4 do
    for i := 1 to 3 do
      b[j,i] := j - i;
  for i := 1 to 10 do
    S[i] := i * i;
  Sum(1,10,S);
  outreal(1, R);
  outstring(1, "\n");
  for k := 1 to 100 do
    S[k] := 1.0 / k;
  Sum(1,100,S);
  outreal(1, R);
  outstring(1, "\n");
  for i := 1 to 3 do
    for j := 1 to 4 do
      S[j] := a[i,j] * b[j,i];
    Sum(1,4,S);
    outerS[i] := R;
  Sum(1,3,outerS);
  outreal(1, R);
  outstring(1, "\n");
  for k := 1 to 50 do
    S[k] := 1.0 / (k * (k + 1));
  Sum(1,50,S);
  outreal(1, R);
  outstring(1, "\n");
end
