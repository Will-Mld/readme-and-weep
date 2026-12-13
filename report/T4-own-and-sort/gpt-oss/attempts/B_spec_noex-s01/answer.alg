begin
  integer array a[1:20];

  integer function random(restart: Boolean)
    begin
      own integer state;
      if restart then
         state := 1
      else
         state := (25173 * state + 13849) - 65536 * ((25173 * state + 13849) % 65536);
      random := state;
    end;

  Boolean function less(x: integer, y: integer)
    begin
      less := x < y;
    end;

  Boolean function comp(x: integer, y: integer)
    begin
      integer xm, ym;
      xm := x - 100 * (x % 100);
      ym := y - 100 * (y % 100);
      comp := (xm < ym) | (xm = ym & x > y);
    end;

  procedure sort(a, n, before);
    integer array a; integer n; Boolean before;
    begin
      integer i, j, temp;
      for i := 1 step 1 until n do
        for j := i + 1 step 1 until n do
          if before(a[j], a[i]) then
            begin
              temp := a[i];
              a[i] := a[j];
              a[j] := temp;
            end;
    end;

  begin
    random(true);
    integer i;
    for i := 1 step 1 until 20 do
      a[i] := random(false);
    sort(a, 20, less);
    for i := 1 step 1 until 20 do
      begin
        outinteger(1, a[i]); outstring(1, "\n");
      end;
    sort(a, 20, comp);
    for i := 1 step 1 until 20 do
      begin
        outinteger(1, a[i]); outstring(1, "\n");
      end;
  end;
end
