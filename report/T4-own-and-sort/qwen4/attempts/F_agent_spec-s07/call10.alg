begin
  integer procedure modp(x, m); integer x, m; modp := x - m * (x / m);
  integer procedure random(restart); Boolean restart;
  begin
    own integer s;
    if restart then
      begin s := 1; random := 1 end
    else
      begin s := modp(25173 * s + 13849, 65536); random := s end
  end random;

  procedure sort(a) Order: (n) Before: (before);
  value n; integer n; integer array a; Boolean procedure before;
  begin
    integer i, j, w;
    for i := 2 step 1 until n do
      begin
        w := a[i];
        j := i - 1;
      L: if j >= 1 & before(w, a[j]) then
        begin a[j+1] := a[j]; j := j - 1; go to L end;
        a[j+1] := w
      end
  end sort;

  Boolean procedure less(x, y); integer x, y; less := x < y;
  Boolean procedure modless(x, y); integer x, y;
    modless := modp(x,100) < modp(y,100) | (modp(x,100) = modp(y,100) & x > y);

  integer array a[1:20];
  integer i;
  random(true);
  for i := 1 step 1 until 20 do a[i] := random(false);
  sort(a) Order: (20) Before: (less);
  for i := 1 step 1 until 20 do
    begin outinteger(1, a[i]); outstring(1, "\n") end;
  sort(a) Order: (20) Before: (modless);
  for i := 1 step 1 until 20 do
    begin outinteger(1, a[i]); outstring(1, "\n") end
end
