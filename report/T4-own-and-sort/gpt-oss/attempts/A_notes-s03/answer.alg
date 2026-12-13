integer function random(value restart);
Boolean restart;
integer state;
begin
   if restart then
      begin state := 1; random := 1 end
   else
      begin state := (25173 * state + 13849) mod 65536;
             random := state
      end
end;

Boolean function less(x, y);
integer x, y;
begin
   less := x < y
end;

Boolean function modsort(x, y);
integer x, y;
integer xm, ym;
begin
   xm := x mod 100;
   ym := y mod 100;
   if xm < ym then
      modsort := true
   else if xm > ym then
      modsort := false
   else
      modsort := x > y
end;

procedure sort(array a, integer n, Boolean procedure before(x, y));
integer a[1:n];
integer i, j, temp;
Boolean procedure before(x, y);
integer x, y;
begin
   for i := 2 step 1 until n do
      begin
         temp := a[i];
         j := i - 1;
         while j >= 1 and before(temp, a[j]) do
            begin
               a[j+1] := a[j];
               j := j - 1
            end;
         a[j+1] := temp
      end
end;

begin
   random(true);
   integer arr[1:20];
   integer i;
   for i := 1 step 1 until 20 do
      arr[i] := random(false);
   sort(arr, 20, less);
   for i := 1 step 1 until 20 do
      begin
         outinteger(1, arr[i]);
         outstring(1, "\n")
      end;
   sort(arr, 20, modsort);
   for i := 1 step 1 until 20 do
      begin
         outinteger(1, arr[i]);
         outstring(1, "\n")
      end;
   stop
end.
