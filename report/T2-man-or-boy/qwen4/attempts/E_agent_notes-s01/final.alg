begin
  integer array K[0:99999], P[0:99999, 1:5];
  integer top, i, res;
  integer procedure Ares(a); value a; integer a;
    begin
      integer b, j, jj, act, p, sum;
      if K[a] > 0 then
        begin
          K[a] := K[a] - 1;
          b := top; top := top + 1;
          K[b] := K[a];
          P[b, 1] := 2 * a + 1;
          for j := 1 step 1 until 4 do P[b, j + 1] := P[a, j];
          Ares := Ares(b)
        end
      else
        begin
          sum := 0;
          for j := 4 step 1 until 5 do
            begin
              p := P[a, j];
              if p / 2 * 2 = p then sum := sum + p / 2
              else
                begin
                  act := (p - 1) / 2;
                  K[act] := K[act] - 1;
                  b := top; top := top + 1;
                  K[b] := K[act];
                  P[b, 1] := 2 * act + 1;
                  for jj := 1 step 1 until 4 do P[b, jj + 1] := P[act, jj];
                  sum := sum + Ares(b)
                end
            end;
          Ares := sum
        end
    end;
  for i := 0 step 1 until 10 do
    begin
      top := 1;
      K[0] := i;
      P[0, 1] := 4; P[0, 2] := -6; P[0, 3] := 2; P[0, 4] := -2; P[0, 5] := 8;
      res := Ares(0);
      outinteger(1, res);
      outstring(1, "\n")
    end
end
