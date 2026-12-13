begin
  integer count, i, n, c;
  integer array occc[1:20];
  integer array occd1[1:40];
  integer array occd2[1:40];
  integer array cc[1:11];
  procedure place(row, nn);
    value row, nn; integer row, nn;
  begin
    if row > nn then
      count := count + 1
    else
      for c := 1 step 1 until nn do
        if occc[c] = 0 & occd1[row+c] = 0 & occd2[row-c+nn] = 0 then
          begin
            occc[c] := 1; occd1[row+c] := 1; occd2[row-c+nn] := 1;
            cc[row] := c;
            place(row+1, nn);
            c := cc[row];
            occc[c] := 0; occd1[row+c] := 0; occd2[row-c+nn] := 0
          end
  end;
  for i := 1 step 1 until 20 do
    occc[i] := 0;
  for i := 1 step 1 until 40 do
    begin
      occd1[i] := 0;
      occd2[i] := 0
    end;
  for n := 1 step 1 until 10 do
    begin
      count := 0;
      place(1, n);
      outinteger(1, n); outinteger(1, count); outstring(1, "\n")
    end
end
