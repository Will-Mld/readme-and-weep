begin
   integer n;
   array colused[1:10] of Boolean;
   array diag1[1:19] of Boolean;
   array diag2[1:19] of Boolean;
   integer solutions;

   procedure init(size);
      integer i;
      for i := 1 to size do
         begin
            colused[i] := false;
         end;
      for i := 1 to 2*size-1 do
         begin
            diag1[i] := false;
            diag2[i] := false;
         end;
      end;

   procedure place(row, size);
      integer row, size, col;
      if row > size then
         solutions := solutions + 1
      else
         for col := 1 to size do
            if !colused[col] & !diag1[row+col] & !diag2[row-col+size] then
               begin
                  colused[col] := true;
                  diag1[row+col] := true;
                  diag2[row-col+size] := true;
                  place(row+1, size);
                  colused[col] := false;
                  diag1[row+col] := false;
                  diag2[row-col+size] := false
               end;
      fi;
   end;

   for n := 1 to 10 do
      begin
         solutions := 0;
         init(n);
         place(1, n);
         outinteger(1, n);
         outinteger(1, solutions);
         outstring(1, "\n")
      end;
end.
