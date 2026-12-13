begin
integer n, count;
array pos[1:10];
procedure place(r); integer r;
begin
  integer cc;
  Boolean ok; integer k;
  for cc:=1 step 1 until n do
    begin
      ok:=true;
      for k:=1 step 1 until r-1 do
        if (pos[k]=cc) | (abs(pos[k]-cc)=r-k) then ok:=false;
      if ok then
        begin
          pos[r]:=cc;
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
