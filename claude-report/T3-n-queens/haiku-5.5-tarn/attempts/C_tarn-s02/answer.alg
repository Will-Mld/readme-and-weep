begin
integer n, cnt;
array c[1:10];
procedure place (row); value row; integer row;
begin integer col, r; Boolean ok;
if row>n then cnt:=cnt+1 else
for col:=1 step 1 until n do
begin
    ok:=true;
    for r:=1 step 1 until row-1 do if c[r]=col | iabs(c[r]-col)=row-r then ok:=false;
    if ok then begin c[row]:=col; place(row+1) end
end
end;
for n:=1 step 1 until 10 do
begin
    cnt:=0;
    place(1);
    outinteger(1, n);
    outinteger(1, cnt);
    outstring(1, "\n")
end
end
