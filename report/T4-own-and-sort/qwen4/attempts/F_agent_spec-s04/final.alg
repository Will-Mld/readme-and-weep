integer procedure rem(x, y);
  integer x, y;
  rem := x - y * (x % y);

integer procedure random(restart);
  Boolean restart;
begin
  own integer s;
  if restart then
    begin s := 1; random := 1 end
  else
    begin s := rem(25173 * s + 13849, 65536); random := s end
end random;

procedure sort(a) order:(n) comp:(before);
  integer array a; integer n; Boolean procedure before;
begin
  integer i, j, v, w;
  for i := 2 step 1 until n do
    begin
      v := a[i];
      j := i - 1;
    loop: if j >= 1 then
            begin
              w := a[j];
              if before(v, w) then
                begin a[j+1] := a[j]; j := j - 1; goto loop end
            end;
      a[j+1] := v
    end
end sort;

Boolean procedure less(x, y);
  integer x, y;
  less := x < y;

Boolean procedure modless(x, y);
  integer x, y;
begin
  integer mx, my;
  mx := rem(x, 100); my := rem(y, 100);
  modless := (mx < my) | (mx = my & x > y)
end modless;

begin
  integer array A[1:20];
  integer i;
  random(true);
  for i := 1 step 1 until 20 do
    A[i] := random(false);
  sort(A, 20, less);
  for i := 1 step 1 until 20 do
    begin outinteger(1, A[i]); outstring(1, "\n") end;
  sort(A, 20, modless);
  for i := 1 step 1 until 20 do
    begin outinteger(1, A[i]); outstring(1, "\n") end
end.
