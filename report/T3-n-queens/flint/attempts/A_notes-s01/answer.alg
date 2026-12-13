integer N, count;
integer colUsed(20), diag1Used(20), diag2Used(20);

procedure search(r);
  if r = N then
    count := count + 1
  else
    trycol(r, 0);
end

procedure trycol(r, c);
  if c < N then
    begin
      if colUsed[c] = 0 then
        begin
          if diag1Used[r - c + N] = 0 then
            begin
              if diag2Used[r + c] = 0 then
                begin
                  colUsed[c] := 1;
                  diag1Used[r - c + N] := 1;
                  diag2Used[r + c] := 1;
                  search(r + 1);
                  colUsed[c] := 0;
                  diag1Used[r - c + N] := 0;
                  diag2Used[r + c] := 0;
                end
            end
          end
        end
      end;
      trycol(r, c + 1);
    end
end

begin
  N := 1; count := 0; search(0); outinteger(1, N); outinteger(1, count); outstring(1, "\n");
  N := 2; count := 0; search(0); outinteger(1, N); outinteger(1, count); outstring(1, "\n");
  N := 3; count := 0; search(0); outinteger(1, N); outinteger(1, count); outstring(1, "\n");
  N := 4; count := 0; search(0); outinteger(1, N); outinteger(1, count); outstring(1, "\n");
  N := 5; count := 0; search(0); outinteger(1, N); outinteger(1, count); outstring(1, "\n");
  N := 6; count := 0; search(0); outinteger(1, N); outinteger(1, count); outstring(1, "\n");
  N := 7; count := 0; search(0); outinteger(1, N); outinteger(1, count); outstring(1, "\n");
  N := 8; count := 0; search(0); outinteger(1, N); outinteger(1, count); outstring(1, "\n");
  N := 9; count := 0; search(0); outinteger(1, N); outinteger(1, count); outstring(1, "\n");
  N := 10; count := 0; search(0); outinteger(1, N); outinteger(1, count); outstring(1, "\n");
end
