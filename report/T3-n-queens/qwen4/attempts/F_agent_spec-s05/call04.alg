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
      for n:=1 step 1 until 10 do
        begin
          count:=0;
          place(1);
          outinteger(1,n); outinteger(1,count); outstring(1,"\n")
        end
end
end
