begin
integer n, count, i;
Boolean array colu[0:10], dg1[0:20], dg2[0:20];
procedure place (r); value r; integer r;
begin integer c;
  if r>n then count:=count+1 else
  for c:=1 step 1 until n do
    if colu[c] & dg1[r+c] & dg2[r-c+n] then begin
      colu[c]:=false; dg1[r+c]:=false; dg2[r-c+n]:=false;
      place(r+1);
      colu[c]:=true; dg1[r+c]:=true; dg2[r-c+n]:=true
    end
end;
for i:=0 step 1 until 10 do colu[i]:=true;
for i:=0 step 1 until 20 do begin dg1[i]:=true; dg2[i]:=true end;
for n:=1 step 1 until 10 do begin
  count:=0;
  place(1);
  outinteger(1,n);
  outinteger(1,count);
  outstring(1,"\n")
end
end
