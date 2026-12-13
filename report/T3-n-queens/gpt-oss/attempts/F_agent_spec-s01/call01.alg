integer board[10,10];
integer n;
integer solutions;
integer i, j, c;

procedure attacked(row, col); Boolean attacked;
begin
   attacked := false;
   for i := 1 step 1 until row-1 do
      begin
         for c := 1 step 1 until n do
            begin
               if board[i,c] = 1 then
                  begin
                     if c = col then
                        attacked := true
                     else if iabs(row-i) = iabs(c-col) then
                        attacked := true;
                  end;
            end;
      end;
end attacked;

procedure place(row);
begin
   if row > n then
      solutions := solutions + 1
   else
      for j := 1 step 1 until n do
         begin
            if !attacked(row, j) then
               begin
                  board[row,j] := 1;
                  place(row+1);
                  board[row,j] := 0;
               end;
         end;
end place;

begin
   for n := 1 step 1 until 10 do
      begin
         solutions := 0;
         for i := 1 step 1 until 10 do
            for c := 1 step 1 until 10 do
               board[i,c] := 0;
         place(1);
         outinteger(1, n);
         outinteger(1, solutions);
         outstring(1, "\n");
      end;
end.
