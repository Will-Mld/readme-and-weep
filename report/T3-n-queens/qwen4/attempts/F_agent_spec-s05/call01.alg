begin
integer n, count, c, k;
array pos[1:10];
procedure place(r); integer r;
begin
  for c:=1 step 1 until n do
    begin
      Boolean ok; integer k;
      ok:=true;
      for k:=1 step 1 until r-1 do
        if (pos[k]=c) | (abs(pos[k]-c)=r-k) then ok:=false;
      if ok then
        begin
          pos[r]:=c;
          if r=n then count:=count+1 else place(r+1)
        end
    end
end;
for n:=1 step 1 until 10 do
  begin
    count:=0;
    place(1);
    outinteger(1,n); outinteger(1,count); outstring(1,"\n")
  end
end
