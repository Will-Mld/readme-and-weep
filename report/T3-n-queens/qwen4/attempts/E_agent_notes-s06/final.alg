begin
  integer array used1[1:10];
  integer array used2[1:20];
  integer array used3[1:20];
  integer total, n;
  procedure place(row, nn);
    value row, nn; integer row, nn;
  begin
    integer c;
    if row > nn then
      begin total := total + 1; go to done end
    else
      for c := 1 step 1 until nn do
        if used1[c] = 0 & used2[row + c] = 0 & used3[row - c + nn] = 0 then
          begin
            used1[c] := 1; used2[row + c] := 1; used3[row - c + nn] := 1;
            place(row + 1, nn);
            used1[c] := 0; used2[row + c] := 0; used3[row - c + nn] := 0
          end;
    done:
  end;
  for n := 1 step 1 until 10 do
    begin
      total := 0;
      place(1, n);
      outinteger(1, n); outstring(1, " "); outinteger(1, total); outstring(1, "\n")
    end
end
