begin
   array board (1:10) of integer;
   integer i;
   for i := 1 step 1 until 10 do
      board[i] := i;
   for i := 1 step 1 until 10 do
      outinteger(1, board[i]);
end.
