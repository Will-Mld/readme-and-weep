begin
   integer n, total, i;
   integer array col[1:10];
   integer array diag1[1:19];
   integer array diag2[1:20];

   procedure NQueens(n, total);
      integer n; integer total;
   begin
      procedure backtrack(r);
         integer r;
      begin
         if r > n then
            total := total + 1;
         else
            begin
               integer c;
               for c := 1 step 1 until n do
                  if col[c] = 0 & diag1[r - c + n] = 0 & diag2[r + c] = 0 then
                     begin
                        col[c] := 1;
                        diag1[r - c + n] := 1;
                        diag2[r + c] := 1;
                        backtrack(r + 1);
                        col[c] := 0;
                        diag1[r - c + n] := 0;
                        diag2[r + c] := 0;
                     end;
            end;
      end;

      integer i;
      for i := 1 step 1 until 10 do col[i] := 0;
      for i := 1 step 1 until 19 do diag1[i] := 0;
      for i := 1 step 1 until 20 do diag2[i] := 0;

      backtrack(1);
   end;

   for n := 1 step 1 until 10 do
      begin
         total := 0;
         NQueens(n, total);
         outinteger(1, n);
         outinteger(1, total);
         outchar(1, "\n", 1);
      end;

end
