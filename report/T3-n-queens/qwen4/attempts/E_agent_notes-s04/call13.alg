begin
  integer count;
  integer array occc[1:20];
  integer array occd1[1:40];
  integer array occd2[1:40];
  procedure place(row, n);
    value row, n; integer row, n;
  begin
    if row > n then
      count := count + 1
    else
      for c := 1 step 1 until n do
        if occc[c] = 0 & occd1[row+c] = 0 & occd2[row-c+n] = 0 then
          begin
            occc[c] := 1; occd1[row+c] := 1; occd2[row-c+n] := 1;
            place(row+1, n);
            occc[c] := 0; occd1[row+c] := 0; occd2[row-c+n] := 0
          end
  end;
  integer i, n;
  for i := 1 step 1 until 40 do
    begin
      occd1[i] := 0;
      occd2[i] := 0
    end;
  for i := 1 step 1 until 20 do
    occc[i] := 0;
  for n := 1 step 1 until 10 do
    begin
      count := 0;
      place(1, n);
      outinteger(1, n); outinteger(1, count); outstring(1, "\n")
    end
end
