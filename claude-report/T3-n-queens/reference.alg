begin
   comment T3 reference: n-queens by backtracking, arrays with computed bounds;
   integer n;
   for n := 1 step 1 until 10 do
   begin
      integer count, i;
      Boolean array col[1:n], up[2:2 * n], down[1 - n:n - 1];

      procedure place(r);
         value r; integer r;
      begin
         integer c;
         if r > n then count := count + 1
         else
            for c := 1 step 1 until n do
               if !col[c] & !up[r + c] & !down[r - c] then
               begin
                  col[c] := up[r + c] := down[r - c] := true;
                  place(r + 1);
                  col[c] := up[r + c] := down[r - c] := false
               end
      end place;

      for i := 1 step 1 until n do col[i] := false;
      for i := 2 step 1 until 2 * n do up[i] := false;
      for i := 1 - n step 1 until n - 1 do down[i] := false;
      count := 0;
      place(1);
      outinteger(1, n); outinteger(1, count); outstring(1, "\n")
   end
end
