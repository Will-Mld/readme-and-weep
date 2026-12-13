begin
  Boolean array used[0:10], d1[0:20], d2[0:19];
  integer procedure place(k, n);
    integer k, n;
    begin
      integer total, c;
      place := 1;
      if k <= n then
        begin
          total := 0;
          for c := 1 step 1 until n do
            if !used[c] & !d1[k+c] & !d2[k-c+10] then
              begin
                used[c] := d1[k+c] := d2[k-c+10] := true;
                total := total + place(k+1, n);
                used[c] := d1[k+c] := d2[k-c+10] := false
              end;
          place := total
        end
    end;
  integer n, i;
  for n := 1 step 1 until 10 do
    begin
      for i := 0 step 1 until 10 do used[i] := false;
      for i := 0 step 1 until 20 do d1[i] := false;
      for i := 0 step 1 until 19 do d2[i] := false;
      outinteger(1, n);
      outinteger(1, place(1, n));
      outstring(1, "\n")
    end
end
