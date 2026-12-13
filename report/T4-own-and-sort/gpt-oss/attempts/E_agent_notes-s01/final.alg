begin
  integer procedure random(restart: Boolean);
    integer state := 1;
    begin
      if restart then
        state := 1
      else
        state := (25173 * state + 13849) mod 65536;
      random := state
    end;

  Boolean procedure less_than(x, y: integer);
    less_than := x < y
  end;

  Boolean procedure mod100_less(x, y: integer);
    integer xm, ym;
    begin
      xm := x mod 100;
      ym := y mod 100;
      mod100_less := (xm < ym) or ((xm = ym) and (x > y))
    end;

  procedure sort(a: integer array; n: integer; before: procedure(x, y: integer) Boolean);
    integer i, j, temp;
    begin
      for i := 1 to n - 1 do
        for j := i + 1 to n do
          if before(a[j], a[i]) then
            begin
              temp := a[i];
              a[i] := a[j];
              a[j] := temp
            end
    end;

  own arr: integer[1:20];
  integer i;
  begin
    random(true);
    for i := 1 to 20 do
      arr[i] := random(false);
    sort(arr, 20, less_than);
    for i := 1 to 20 do
      begin
        outinteger(1, arr[i]);
        outstring(1, "\n")
      end;
    sort(arr, 20, mod100_less);
    for i := 1 to 20 do
      begin
        outinteger(1, arr[i]);
        outstring(1, "\n")
      end;
    stop
  end;
end;
