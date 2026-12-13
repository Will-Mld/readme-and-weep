comment For every board size n = 1,2,...,10 count the ways of placing
n mutually non-attacking queens on an n x n board, using recursive
backtracking; for each n the line contains n and the count.;

begin
  integer array col(0:10), d1(0:20), d2(0:20);
  integer cnt, n;

  comment place(r): row r is filled below the queens already placed in
  rows 1,...,r-1; cnt collects all complete solutions;

  procedure place(r); value r; integer r;
    begin
      integer c;
      for c := 1 step 1 until n do
        if col(c) = 0 & d1(r + c) = 0 & d2(r - c + 11) = 0 then
          begin
            col(c) := 1;
            d1(r + c) := 1;
            d2(r - c + 11) := 1;
            if r = n then cnt := cnt + 1 else place(r + 1);
            col(c) := 0;
            d1(r + c) := 0;
            d2(r - c + 11) := 0
          end
    end;

  for n := 1 step 1 until 10 do
    begin
      cnt := 0;
      place(1);
      outinteger(1, n);
      outinteger(1, cnt);
      outstring(1, "\n")
    end
end
