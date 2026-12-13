begin
  integer procedure random(restart);
    boolean restart;
    begin
      integer own state;
      if restart then
        begin state := 1; random := 1 end
      else
        begin state := (25173 * state + 13849) mod 65536; random := state end
    end;

  boolean procedure lt(x, y); x, y;
    begin lt := x < y end;

  boolean procedure ml(x, y); x, y;
    begin ml := (x mod 100) < (y mod 100)
             | ((x mod 100) = (y mod 100) & x > y) end;

  procedure sort(a, n, before);
    array a; integer n; boolean procedure before;
    begin
      integer i, j, t;
      for i := 1 step 1 until n - 1 do
        for j := 1 step 1 until n - i do
          if before(a[j+1], a[j]) then
            begin t := a[j]; a[j] := a[j+1]; a[j+1] := t end
    end;

  begin
    integer procedure random2; random2 := 0;
    integer array a[1:20];
    integer i;
    random(true);
    for i := 1 step 1 until 20 do
      a[i] := random(false);
    sort(a, 20, lt);
    for i := 1 step 1 until 20 do
      begin outinteger(1, a[i]); outstring(1, "\n") end;
    sort(a, 20, ml);
    for i := 1 step 1 until 20 do
      begin outinteger(1, a[i]); outstring(1, "\n") end
  end
end.
