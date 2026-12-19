begin
  integer n, nn, count, k;
  boolean array colUsed[1:10], d1[2:20], d2[-9:9];

  procedure solve(r);
    value r;
    integer r;
  begin
    integer c;
    if r > nn then
      count := count + 1
    else
    begin
      for c := 1 step 1 until nn do
        if (!colUsed[c]) & (!d1[r+c]) & (!d2[r-c]) then
        begin
          colUsed[c] := true;
          d1[r+c] := true;
          d2[r-c] := true;
          solve(r+1);
          colUsed[c] := false;
          d1[r+c] := false;
          d2[r-c] := false
        end
    end
  end solve;

  for n := 1 step 1 until 10 do
  begin
    nn := n;
    count := 0;
    for k := 1 step 1 until 10 do colUsed[k] := false;
    for k := 2 step 1 until 20 do d1[k] := false;
    for k := -9 step 1 until 9 do d2[k] := false;
    solve(1);
    outinteger(1, n);
    outinteger(1, count);
    outstring(1, "\n")
  end
end
