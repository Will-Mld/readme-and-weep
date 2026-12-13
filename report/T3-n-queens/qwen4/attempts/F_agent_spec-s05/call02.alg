begin
integer count, n, c, k;
array pos[1:10];
procedure place(r); integer r;
begin
  integer cc;
  for cc:=1 step 1 until n do
    begin
      Boolean ok; integer k;
      ok:=true;
      for k:=1 step 1 until r-1 do
        if (pos[k]=cc) | (abs(pos[k]-cc)=r-k) then ok:=false;
      outinteger(1,r); outinteger(1,cc); outstring(1," ok=");
      if ok then outinteger(1,1) else outinteger(1,0);
      outstring(1,"\n");
      if ok then
        begin
          pos[r]:=cc;
          if r=n then count:=count+1 else place(r+1)
        end
    end
end;
count:=0; n:=4; place(1);
outstring(1,"count="); outinteger(1,count); outstring(1,"\n")
end
