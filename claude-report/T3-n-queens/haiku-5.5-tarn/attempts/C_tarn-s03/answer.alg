begin integer n, count, i;
integer array cols[0:20], d1[0:20], d2[0:20];
procedure place (r); value r; integer r;
begin integer c;
  if r>n then count:=count+1 else
  begin
    for c:=1 step 1 until n do
      if cols[c]=0 & d1[r+c]=0 & d2[r-c+9]=0 then
      begin
        cols[c]:=1; d1[r+c]:=1; d2[r-c+9]:=1;
        place(r+1);
        cols[c]:=0; d1[r+c]:=0; d2[r-c+9]:=0
      end
  end
end;
for n:=1 step 1 until 10 do
begin
  count:=0;
  for i:=0 step 1 until 20 do begin cols[i]:=0; d1[i]:=0; d2[i]:=0 end;
  place(1);
  outinteger(1,n); outinteger(1,count); outstring(1,"\n")
end
end
