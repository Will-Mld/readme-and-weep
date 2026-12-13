begin
  integer array occ_c(1:20), occ_d1(1:20), occ_d2(1:20);
  integer count, i;
  for i := 1 step 1 until 20 do
    begin
      occ_c[i] := 0; occ_d1[i] := 0; occ_d2[i] := 0
    end;
  procedure place(row, n);
    value row, n; integer row, n;
  begin
    if row > n then
      count := count + 1
    else
      for c := 1 step 1 until n do
        if occ_c[c] = 0 & occ_d1[row+c] = 0 & occ_d2[row-c+n] = 0 then
          begin
            occ_c[c] := 1; occ_d1[row+c] := 1; occ_d2[row-c+n] := 1;
            place(row+1, n);
            occ_c[c] := 0; occ_d1[row+c] := 0; occ_d2[row-c+n] := 0
          end
  end;
  for n := 1 step 1 until 10 do
    begin
      count := 0;
      place(1, n);
      outinteger(1, n); outinteger(1, count); outstring(1, "\n")
    end
end
