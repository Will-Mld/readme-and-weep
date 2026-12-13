begin
   integer N, count, i, c, d1, d2, row;
   integer col[1..10];
   integer diag1[1..19];
   integer diag2[1..19];

   procedure solve(row) ; integer row;
   begin
      if row > N then
         count := count + 1
      else
         begin
            for c := 1 step 1 until N do
               begin
                  if (col[c] = 0) & (diag1[row + c - 1] = 0) & (diag2[row - c + N] = 0) then
                     begin
                        col[c] := 1;
                        diag1[row + c - 1] := 1;
                        diag2[row - c + N] := 1;
                        solve(row + 1);
                        col[c] := 0;
                        diag1[row + c - 1] := 0;
                        diag2[row - c + N] := 0;
                     end
               end
         end
   end;

   for i := 1 step 1 until 10 do
      begin
         N := i;
         count := 0;
         for c := 1 step 1 until N do
            col[c] := 0;
         for d1 := 1 step 1 until 2*N-1 do
            begin
               diag1[d1] := 0;
               diag2[d1] := 0;
            end;
         solve(1);
         outinteger(1,N);
         outinteger(1,count);
         outstring(1,"\n");
      end

end.
