begin
  integer procedure random(restart); Boolean restart;
    begin
      own integer s;
      if restart then s := 1
      else
        begin
          s := 25173*s + 13849;
          s := s - 65536*(s % 65536)
        end;
      random := s
    end random;

  Boolean procedure less(x, y); integer x, y;
    less := x < y;

  integer procedure md(x, y); integer x, y;
    md := x - y*(x % y);

  Boolean procedure lessmod(x, y); integer x, y;
    lessmod := md(x,100) < md(y,100) |
      (md(x,100) == md(y,100) & x > y);

  procedure sort(a, n, before);
    integer array a; integer n; Boolean procedure before;
    begin
      integer i, j, w;
      for i := 2 step 1 until n do
        for j := i step -1 until 2 do
          if before(a[j], a[j-1]) then
            begin w := a[j]; a[j] := a[j-1]; a[j-1] := w end
    end sort;

  begin
    integer array a[1:20];
    integer i;
    random(true);
    for i := 1 step 1 until 20 do a[i] := random(false);
    sort(a, 20, less);
    for i := 1 step 1 until 20 do
      begin outinteger(1, a[i]); outstring(1, "\n") end;
    sort(a, 20, lessmod);
    for i := 1 step 1 until 20 do
      begin outinteger(1, a[i]); outstring(1, "\n") end;
  end
end
