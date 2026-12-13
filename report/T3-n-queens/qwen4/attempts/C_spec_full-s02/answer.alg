begin integer n;
  comment marker arrays for occupied columns and diagonals;
  integer array uc[0:10], d1[0:20], d2[0:20];

  integer procedure place(row);
    value row; integer row;
    begin
      integer s, c;
      s := 0;
      for c := 1 step 1 until n do
        if uc[c] = 0 & d1[row+c] = 0 & d2[row-c+n] = 0 then
          begin
            uc[c] := 1;
            d1[row+c] := 1;
            d2[row-c+n] := 1;
            if row = n then s := s+1
            else s := s + place(row+1);
            uc[c] := 0;
            d1[row+c] := 0;
            d2[row-c+n] := 0
          end;
      place := s
    end place;

  for n := 1 step 1 until 10 do
    begin
      outinteger(1, n);
      outinteger(1, place(1));
      outstring(1, "\n")
    end
end
