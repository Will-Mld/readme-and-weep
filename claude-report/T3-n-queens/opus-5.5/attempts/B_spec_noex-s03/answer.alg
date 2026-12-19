begin
  integer n, count;

  procedure solve(size);
    value size;
    integer size;
  begin
    Boolean array col[1:size], up[2:2*size], down[1-size:size-1];
    integer i;

    procedure place(row);
      value row;
      integer row;
    begin
      integer c;
      if row > size then
        count := count + 1
      else
        for c := 1 step 1 until size do
        begin
          if !(col[c] | up[row+c] | down[row-c]) then
          begin
            col[c] := true;
            up[row+c] := true;
            down[row-c] := true;
            place(row+1);
            col[c] := false;
            up[row+c] := false;
            down[row-c] := false
          end
        end
    end place;

    for i := 1 step 1 until size do
      col[i] := false;
    for i := 2 step 1 until 2*size do
      up[i] := false;
    for i := 1-size step 1 until size-1 do
      down[i] := false;
    count := 0;
    place(1)
  end solve;

  for n := 1 step 1 until 10 do
  begin
    solve(n);
    outinteger(1, n);
    outinteger(1, count);
    outstring(1, "\n")
  end
end
