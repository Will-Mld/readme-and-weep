begin integer n, cnt, c;
Boolean array used[1:10], d1[1:20], d2[1:19];
procedure Place(row); integer row;
begin integer cc;
if row>n then cnt:=cnt+1 **else**
for cc:=1 step 1 until n do begin
  if ¬used[cc] & ¬d1[cc+row] & ¬d2[row-cc+10] then begin
    used[cc]:=true; d1[cc+row]:=true; d2[row-cc+10]:=true;
    Place(row+1);
    used[cc]:=false; d1[cc+row]:=false; d2[row-cc+10]:=false
  **end**
**end**;
for c:=1 step 1 until 10 do used[c]:=false;
for c:=1 step 1 until 20 do d1[c]:=false;
for c:=1 step 1 until 19 do d2[c]:=false;
for n:=1 step 1 until 10 do begin
  cnt:=0;
  Place(1);
  outinteger(1,n); outinteger(1,cnt); outstring(1,"\n")
**end**
