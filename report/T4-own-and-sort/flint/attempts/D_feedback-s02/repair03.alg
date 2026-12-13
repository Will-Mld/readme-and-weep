begin
  Boolean procedure less(x, y); integer x, y;
  less := x < y;
  Boolean procedure modBefore(x, y); integer x, y;
  modBefore := ((x - 100 * (x % 100)) < (y - 100 * (y % 100))) | (((x - 100 * (x % 100)) = (y - 100 * (y % 100))) & (x > y));
  procedure sort(A, n, before); array A; integer n; procedure before;
  begin
    integer i, j, t;
    for i := 1 step 1 until n - 1 do
      for j := i + 1 step 1 until n do
        if before(A[j], A[i]) then begin
          t := A[i];
          A[i] := A[j];
          A[j] := t
        end
  end;
  integer procedure random(restart); Boolean restart;
  begin
    own integer state;
    integer t;
    if restart then state := 1 else begin
      t := (25173 * state + 13849);
      state := t - 65536 * (t % 65536)
    end;
    random := state
  end;
  integer array A[1:20];
  integer i;
  random(true);
  for i := 1 step 1 until 20 do A[i] := random(false);
  sort(A, 20, less);
  for i := 1 step 1 until 20 do begin outinteger(1, A[i]); outstring(1, "\n") end;
  sort(A, 20, modBefore);
  for i := 1 step 1 until 20 do begin outinteger(1, A[i]); outstring(1, "\n") end;
end
