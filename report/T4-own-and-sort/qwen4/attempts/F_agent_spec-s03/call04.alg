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
  integer x;
  x := random(true); outinteger(1,x);
  x := random(false); outinteger(1,x);
  x := random(false); outinteger(1,x);
  outstring(1,"\n")
end
