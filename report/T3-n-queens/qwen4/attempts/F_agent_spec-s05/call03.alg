begin
integer n, count;
array pos[1:10];
procedure place(r); integer r;
begin
  integer cc;
  Boolean ok;
  for cc:=1 step 1 until n do
    begin
      ok:=true;
      for n2:=1 step 1 until r-1 do ok:=ok & (pos[n2]!=cc) & (abs(pos[n2]-cc)!=r-n2)
    end
end
end
