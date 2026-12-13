begin
  integer array a[1:3];
  procedure sort(n, arr, before);
  value n; integer n; integer array arr; Boolean procedure before;
  begin
    integer i, j, t;
    for i := 1 step 1 until n - 1 do
      for j := 1 step 1 until n - i do
        if before(arr[j+1], arr[j]) then
          begin t := arr[j]; arr[j] := arr[j+1]; arr[j+1] := t end
  end sort;
  Boolean procedure less(x, y);
  value x, y; integer x, y;
  less := x < y;
  a[1] := 3; a[2] := 1; a[3] := 2;
  sort(3, a, less);
  outinteger(1, a[1]); outinteger(1, a[2]); outinteger(1, a[3]);
  outstring(1, "\n")
end.
