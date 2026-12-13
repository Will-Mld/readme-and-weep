begin
  integer n, solutions;
  integer col[10];

  procedure place(row: integer);
    integer c, j, dcol, diff;
    Boolean conflict;
  begin
    if row > n then
      solutions := solutions + 1
    else
      for c := 1 step 1 until n do
        begin
          conflict := false;
          for j := 1 step 1 until row-1 do
            begin
              dcol := col[j] - c;
              if dcol < 0 then dcol := -dcol;
              diff := j - row;
              if diff < 0 then diff := -diff;
              if dcol = diff then
                conflict := true
            end;
          if !conflict then
            begin
              col[row] := c;
              place(row+1);
            end
        end;
  end;

  for n := 1 step 1 until 10 do
    begin
      solutions := 0;
      place(1);
      outinteger(1, n);
      outinteger(1, solutions);
      outstring(1, "\n");
    end;
end.
