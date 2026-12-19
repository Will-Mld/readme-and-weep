begin
  integer n, count;

  for n := 1 step 1 until 10 do
  begin
    Boolean array col[1:n], up[2:2*n], down[1-n:n-1];
    integer i;

    procedure place(row);
      value row;
      integer row;
    begin
      integer c;
      if row > n then
        count := count + 1
      else
        for c := 1 step 1 until n do
        begin
          if !(col[c] | up[row+c] | down[row-c]) then
          begin
            col[c] := true;
            up[row+c] := true;
            down[row-c] := true;
            place(row + 1);
            col[c] := false;
            up[row+c] := false;
            down[row-c] := false
          end
        end
    end place;

    for i := 1 step 1 until n do
      col[i] := false;
    for i := 2 step 1 until 2*n do
      up[i] := false;
    for i := 1-n step 1 until n-1 do
      down[i] := false;

    count := 0;
    place(1);
    outinteger(1, n);
    outinteger(1, count);
    outstring(1, "\n")
  end
end
