begin
   integer procedure p;
      p := 7;
   integer procedure q;
      q := p + 1;
   begin
      integer z;
      z := p + q;
      outinteger(1, z); outstring(1,"\n");
      outinteger(1, p); outstring(1,"\n");
      outinteger(1, q); outstring(1,"\n")
   end
end
