begin
  integer array occc[1:20];
  integer array occd1[1:40];
  integer array occd2[1:40];
  integer count, i;
  for i := 1 step 1 until 40 do
    begin
      occd1[i] := 0;
      occd2[i] := 0
    end;
  for i := 1 step 1 until 20 do
    occc[i] := 0;
  procedure place(row, n);
    value row, n; integer row, n;
  begin
    outinteger(1, row + n)
  end;
  count := 0;
  place(3, 4)
end
