begin
   integer procedure g;
      begin outstring(1,"g\n"); g := 1 end;
   begin
      outstring(1,"--- with value spec ---\n");
      id(g); id(g);
      outstring(1,"--- done ---\n")
   end;
   integer procedure id(x); value x; integer x;
      begin outinteger(1,x); outstring(1,"\n") end
end
