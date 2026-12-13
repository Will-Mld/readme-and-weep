begin integer array col[1:10]; integer cnt, n;
procedure place(k); integer k;
begin integer j;
  for j:=1 step 1 until n do
    if ok(k,j) then
      begin col[k]:=j;
        if k=n then cnt:=cnt+1 else place(k+1)
      end
end place;
Boolean procedure ok(i,c); integer i,c;
begin integer h; ok:=true;
  for h:=1 step 1 until i-1 do
    if col[h]=c | col[h]-c=i-h | c-col[h]=i-h then ok:=false
end ok;
for n:=1 step 1 until 10 do
  begin cnt:=0; place(1); outinteger(1,n); outinteger(1,cnt); outstring(1,"\n") end
end
