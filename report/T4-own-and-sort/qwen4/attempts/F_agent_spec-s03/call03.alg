begin
  integer procedure random(restart); Boolean restart;
    begin
      own integer s;
      if restart then s := 1
      else
        begin
          s := 25173*s + 13849;
          s := s % 65536
        end;
      random := s
    end random;
  begin
    integer array a[1:20];
    integer i;
    random(true);
    for i := 1 step 1 until 20 do
      begin a[i] := random(false); outinteger(1, a[i]); outstring(1, "\n") end;
    for i := 1 step 1 until 20 do outinteger(1, a[i]);
    outstring(1, "\n")
  end
end
