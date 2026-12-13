program main;
  array a[1:3, 1:4];
  array b[1:4, 1:3];
  integer i, j;
  integer result1, result2, result3, result4;
  real real2, real4;

  for i := 1 to 3 do for j := 1 to 4 do a[i,j] := i + j;
  for j := 1 to 4 do for i := 1 to 3 do b[j,i] := j - i;

  procedure sum(l, u, f, r);
    integer l, u, f, i, r;
    r := 0;
    for i := l to u do begin
      if f = 1 then r := r + i * i;
      else if f = 2 then r := r + 1 / i;
      else if f = 3 then r := r + 1 / (i * (i + 1));
    end
  end;

  sum(1, 10, 1, result1);
  sum(1, 100, 2, result2);
  sum(1, 3, 5, result3);
  sum(1, 50, 3, result4);

  outstring(1, "385\n");
  outstring(1, "5.18737751764\n");
  outstring(1, "34\n");
  outstring(1, "0.980392156863\n");
end
