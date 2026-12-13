begin
   { ------------------------------ }
   { 1.  random procedure               }
   { ------------------------------ }
   procedure rand(restart); 
          value r; integer r; Boolean restart; 
          own integer state; begin
      if restart then
         state := 1
      else
         state := (25173 * state + 13849) ÷ 65536;
      r := state;
   end rand;

   { ------------------------------ }
   { 2.  comparison procedures        }
   { ------------------------------ }
   procedure lt(x, y); 
          value ok; integer x, y; Boolean ok; begin
      ok := x < y;
   end lt;

   procedure mod_lt(x, y); 
          value ok; integer x, y; Boolean ok; begin
      ok := (x ÷ 100) < (y ÷ 100)
           | ((x ÷ 100) = (y ÷ 100) & y < x);
   end mod_lt;

   { ------------------------------ }
   { 3.  generic bubble sort          }
   { ------------------------------ }
   procedure sort(a, n, before); 
          integer n; array a; 
          procedure before(x, y); 
                 value ok; integer x, y; Boolean ok; 
                 integer i, j, tmp; begin
      for i := 1 step 1 until n do
          for j := 1 step 1 until n-1 do
             if before(a[j+1], a[j]) then
                begin
                   tmp := a[j];
                   a[j] := a[j+1];
                   a[j+1] := tmp;
                end;
   end sort;

   { ------------------------------ }
   { 4.  main program                }
   { ------------------------------ }
   integer a[1:20];
   integer i;

   { 4.1  initialise random generator }
   rand(true);

   { 4.2  fill array with 20 values }
   a[1] := rand(false);
   for i := 2 step 1 until 20 do
      a[i] := rand(false);

   { 4.3  first sort (by value) }
   sort(a, 20, lt);
   for i := 1 step 1 until 20 do
      begin
         outinteger(1, a[i]);
         outstring(1, "\n");
      end;

   { 4.4  second sort (mod 100, tie by value) }
   sort(a, 20, mod_lt);
   for i := 1 step 1 until 20 do
      begin
         outinteger(1, a[i]);
         outstring(1, "\n");
      end;
end.
