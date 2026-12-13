begin
   integer procedure A(k,x1,x2,x3,x4,x5);
      value k; integer k,x1,x2,x3,x4,x5;
      begin
         integer procedure B;
            begin k := k-1; B := A(k,B,x1,x2,x3,x4) end;
         if k <= 0 then
            begin outinteger(1,x1); outstring(1,","); outinteger(1,x2);
                  outstring(1,","); outinteger(1,x3); outstring(1,",");
                  outinteger(1,x4); outstring(1,","); outinteger(1,x5);
                  outstring(1,"  -> "); outinteger(1,x4+x5); outstring(1,"\n");
                  A := x4+x5 end
         else A := B
      end A;
   begin
      outinteger(1, A(5,2,-3,1,-1,4)); outstring(1,"\n")
   end
end
