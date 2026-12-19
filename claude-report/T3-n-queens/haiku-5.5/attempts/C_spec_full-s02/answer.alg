begin
  integer n, c, cnt;
  boolean array cols[1:10], dA[2:20], dB[-9:9];

  procedure place(r, m); value r, m; integer r, m;
  begin
    integer k;
    if r > m then cnt := cnt + 1
    else
    begin
      for k := 1 step 1 until m do
        if !cols[k] & !dA[r+k] & !dB[r-k] then
        begin
          cols[k] := true; dA[r+k] := true; dB[r-k] := true;
          place(r+1, m);
          cols[k] := false; dA[r+k] := false; dB[r-k] := false
        end
    end
  end place;

  for n := 1 step 1 until 10 do
  begin
    cnt := 0;
    for c := 1 step 1 until 10 do cols[c] := false;
    for c := 2 step 1 until 20 do dA[c] := false;
    for c := -9 step 1 until 9 do dB[c] := false;
    place(1, n);
    outinteger(1, n);
    outinteger(1, cnt);
    outstring(1, "\n")
  end
end
