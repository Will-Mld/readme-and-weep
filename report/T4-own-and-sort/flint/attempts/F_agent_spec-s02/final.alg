begin
  integer array A[1:20];
  integer x;
  integer i;
  integer procedure random (restart);
  Boolean restart;
  begin
    own integer state;
    if restart then state := 1 else state := (25173 * state + 13849) % 65536;
    random := state;
  end;
  procedure sort1 (A, n);
  array A; integer n;
  integer i, j, temp;
  begin
    for i := 1 step 1 until n-1 do
      for j := 1 step 1 until n-i do
        if A[j] > A[j+1] then
          begin
            temp := A[j];
            A[j] := A[j+1];
            A[j+1] := temp;
          end
      end
  end;
  procedure sort2 (A, n);
  array A; integer n;
  integer i, j, temp;
  begin
    for i := 1 step 1 until n-1 do
      for j := 1 step 1 until n-i do
        if (A[j+1] mod 100 < A[j] mod 100) or ((A[j+1] mod 100 = A[j] mod 100) and (A[j+1] > A[j])) then
          begin
            temp := A[j];
            A[j] := A[j+1];
            A[j+1] := temp;
          end
      end
  end;
  x := random(true);
  for i := 1 to 20 do A[i] := random(false);
  sort1(A, 20);
  for i := 1 to 20 do
    outinteger(1, A[i]);
    outstring(1, "\n");
  sort2(A, 20);
  for i := 1 to 20 do
    outinteger(1, A[i]);
    outstring(1, "\n");
end
