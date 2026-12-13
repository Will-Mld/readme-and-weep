begin
   var board: array 1:10 of integer;
   var n, solutions, col, row, i: integer;

   procedure backtrack(row: integer, n: integer, var solutions: integer);
   begin
      if row > n then
         solutions := solutions + 1
      else
      begin
         for col := 1 step 1 until n do
         begin
            board[row] := col;
            if safe(row, n) then
               backtrack(row+1, n, solutions)
         end
      end
   end;

   function safe(row: integer, n: integer): Boolean;
   var ok: Boolean;
   begin
      ok := true;
      for i := 1 step 1 until row-1 do
      begin
         if board[i] = board[row] then
            ok := false
         else if board[i] - board[row] = row - i then
            ok := false
         else if board[row] - board[i] = row - i then
            ok := false
      end;
      safe := ok
   end;

   for n := 1 step 1 until 10 do
   begin
      solutions := 0;
      backtrack(1, n, solutions);
      outinteger(1, n);
      outinteger(1, solutions);
      outstring(1, "\n");
   end;
end.
