begin
  integer function random(restart);
  boolean restart;
  integer random;
  own integer state;
  begin
    if restart then
      state := 1
    else
      state := (25173 * state + 13849) mod 65536
    fi;
    random := state;
  end;

  procedure sort(a, n, before);
  integer a[1:n];
  integer n;
  function before; integer x, y; boolean before;
  integer i, j, temp;
  begin
    for i := 1 step 1 until n-1 do
      for j := 1 step 1 until n-i do
        if before(a[j+1], a[j]) then
          temp := a[j];
          a[j] := a[j+1];
          a[j+1] := temp
        fi
      od
    od
  end;

  boolean function less(x, y);
  integer x, y;
  boolean less;
  begin
    less := x < y;
  end;

  boolean function lessmod(x, y);
  integer x, y;
  boolean lessmod;
  integer xm, ym;
  begin
    xm := x mod 100;
    ym := y mod 100;
    if xm < ym then
      lessmod := true;
    else if xm > ym then
      lessmod := false;
    else
      lessmod := x > y;
    fi;
  end;

  array a[1:20];
  integer i;

  begin
    random(true);
    for i := 1 step 1 until 20 do
      a[i] := random(false);
    od;
    sort(a, 20, less);
    for i := 1 step 1 until 20 do
      outinteger(1, a[i]); outstring(1, "\n")
    od;
    sort(a, 20, lessmod);
    for i := 1 step 1 until 20 do
      outinteger(1, a[i]); outstring(1, "\n")
    od;
    stop
  end
end.
