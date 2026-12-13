begin
  integer array A[1:20];
  integer i, r, state;
  integer procedure random(restart);
  Boolean restart;
  begin
    integer t;
    if restart then state := 1 else begin
      t := (25173 * state + 13849);
      state := t - 65536 * (t ÷ 65536)
    end;
    random := state
  end;
  Boolean procedure less(x, y);
  integer x, y;
  begin
    less := x < y
  end;
  Boolean procedure modBefore(x, y);
  integer x, y;
  begin
    modBefore := ((x - 100 * (x % 100)) < (y - 100 * (y % 100))) | (((x - 100 * (x % 100)) = (y - 100 * (y % 100))) & (x > y))
  end;
  procedure sortAsc(A, n);
  array A;
  integer n;
  begin
    integer i, j, t;
    for i := 1 step 1 until n - 1 do
      for j := i + 1 step 1 until n do
        if less(A[j], A[i]) then begin t := A[i]; A[i] := A[j]; A[j] := t end
  end;
  procedure sortMod(A, n);
  array A;
  integer n;
  begin
    integer i, j, t;
    for i := 1 step 1 until n - 1 do
      for j := i + 1 step 1 until n do
        if modBefore(A[j], A[i]) then begin t := A[i]; A[i] := A[j]; A[j] := t end
  end;
  r := random(true);
  for i := 1 step 1 until 20 do A[i] := random(false);
  sortAsc(A, 20);
  for i := 1 step 1 until 20 do begin outinteger(1, A[i]); outstring(1, "\n") end;
  sortMod(A, 20);
  for i := 1 step 1 until 20 do begin outinteger(1, A[i]); outstring(1, "\n") end;
end
