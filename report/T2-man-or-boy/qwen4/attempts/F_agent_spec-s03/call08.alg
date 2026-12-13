begin
   integer procedure A(k,x1,x2,x3,x4,x5);
      value k;
      integer k,x1,x2,x3,x4,x5;
      begin integer procedure B; begin k:=k-1; B:=A(k,B,x1,x2,x3,x4) end;
         A:=if k<=0 then x4+x5 else B
      end A;
   begin
      integer kk;
      for kk:=0 step 1 until 10 do outinteger(1,A(kk,2,-3,1,-1,4))
   end
end
