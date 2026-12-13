integer procedure random(restart); Boolean restart;
begin
 own integer state;
 if restart then
  begin state := 1; random := 1 end
 else
  begin
   state := 25173*state + 13849;
   state := state - 65536*(state % 65536);
   random := state
  end
end;

integer procedure mod100(x); integer x;
 mod100 := x - 100*(x % 100);

procedure isort(cmp,n,a); Boolean procedure cmp; integer n; integer array a;
begin integer i,j,k;
 for i:=2 step 1 until n do
  for j:=i step -1 until 2 do
   if cmp(a[j],a[j-1]) then
    begin k:=a[j]; a[j]:=a[j-1]; a[j-1]:=k end
end;

Boolean procedure lt(x,y); integer x,y;
 lt := x < y;

Boolean procedure lt2(x,y); integer x,y;
 lt2 := mod100(x) < mod100(y) | (mod100(x) = mod100(y) & x > y);

begin
 integer array a[1:20];
 integer i;
 random(true);
 for i:=1 step 1 until 20 do
  begin a[i] := random(false) end;
 isort(lt,20,a);
 for i:=1 step 1 until 20 do
  begin outinteger(1,a[i]); outstring(1,"\n") end;
 isort(lt2,20,a);
 for i:=1 step 1 until 20 do
  begin outinteger(1,a[i]); outstring(1,"\n") end
end
