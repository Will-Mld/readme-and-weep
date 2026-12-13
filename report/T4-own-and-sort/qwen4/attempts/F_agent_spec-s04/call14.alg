procedure sort(a) order:(n) comp:(before);
  integer array a; integer n; Boolean procedure before;
begin
  integer i, j, v;
  for i := 2 step 1 until n do
    begin
      v := a[i];
      j := i - 1;
    loop: if (j >= 1) & before(v, a[j]) then
            begin a[j+1] := a[j]; j := j - 1; goto loop end;
      a[j+1] := v
    end;
  comment test direct;
  for i := 2 step 1 until n do outinteger(1, less(a[i], a[i-1]))
end sort;

Boolean procedure less(x, y);
  integer x, y;
  less := x < y;

begin
  integer array A[1:5];
  integer i;
  for i := 1 step 1 until 5 do A[i] := 6 - i;
  sort(A, 5, less)
end.
