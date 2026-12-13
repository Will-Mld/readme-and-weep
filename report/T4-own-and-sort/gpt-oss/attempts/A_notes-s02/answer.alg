integer function random restart: Boolean;
begin
   integer state;
   if restart then
      state := 1;
   else
      state := (25173 * state + 13849) mod 65536;
   return state
end;

function less(x, y: integer) : Boolean;
begin
   return x < y
end;

function mod_compare(x, y: integer) : Boolean;
begin
   if x mod 100 < y mod 100 then
      return true
   else if x mod 100 > y mod 100 then
      return false
   else
      return x > y
end;

procedure sort(n: integer; a: array[1..n] of integer; before: function (x,y: integer) : Boolean);
begin
   integer i, j, temp;
   for i := 1 to n-1 do
      for j := 1 to n-i do
         if not before(a[j], a[j+1]) then
            begin
               temp := a[j];
               a[j] := a[j+1];
               a[j+1] := temp
            end
end;

begin
   integer a[1..20];
   integer i;
   random(true);
   for i := 1 to 20 do
      a[i] := random(false);
   sort(20, a, less);
   for i := 1 to 20 do
      begin
         outinteger(1, a[i]);
         outstring(1, "\n")
      end;
   sort(20, a, mod_compare);
   for i := 1 to 20 do
      begin
         outinteger(1, a[i]);
         outstring(1, "\n")
      end;
   stop
end.
