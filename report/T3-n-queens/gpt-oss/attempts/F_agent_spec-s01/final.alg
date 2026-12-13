begin
   /* -------------------------- */
   /*  N‑Queens count for n=1..10  */
   /* -------------------------- */

   integer board[10,10];
   integer n;
   integer solutions;
   integer r, c, q;

   /*---------------------------------------------------------------*/
   /*  test whether a queen in (row,col) would be attacked          */
   /*---------------------------------------------------------------*/
   procedure attacked(row, col); Boolean attacked;
   begin
      attacked := false;
      for r := 1 step 1 until row-1 do
         begin
            for c := 1 step 1 until n do
               begin
                  if board[r,c] = 1 then
                     begin
                        if c = col then
                           attacked := true
                        else if iabs(row-r) = iabs(c-col) then
                           attacked := true
                     end
               end
         end
   end attacked;

   /*---------------------------------------------------------------*/
   /*  recursive backtracking: place queens in successive rows      */
   /*---------------------------------------------------------------*/
   procedure place(row);
   begin
      if row > n then
         solutions := solutions + 1
      else
         for q := 1 step 1 until n do
            begin
               if !attacked(row, q) then
                  begin
                     board[row,q] := 1;
                     place(row+1);
                     board[row,q] := 0;
                  end
            end
   end place;

   /*---------------------------------------------------------------*/
   /*  main: iterate n from 1 to 10, reset board, call place, output  */
   /*---------------------------------------------------------------*/
   for n := 1 step 1 until 10 do
      begin
         solutions := 0;
         /* clear board */
         for r := 1 step 1 until 10 do
            for c := 1 step 1 until 10 do
               board[r,c] := 0;
         place(1);
         outinteger(1, n);
         outinteger(1, solutions);
         outstring(1, "\n");
      end
end.
