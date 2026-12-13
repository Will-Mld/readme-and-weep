begin
  integer array EK[0:999999,1:5], EV[0:999999,1:5], KA[0:999999];
  integer nr;
  integer procedure E(s, j); value s, j; integer s, j;
    begin
      if j >= 1 then
        begin
          if EK[s,j] = 0 then E := EV[s,j] else E := E(EV[s,j], 0)
        end
      else
        begin
          if KA[s] <= 0 then E := E(s, 4) + E(s, 5)
          else
            begin
              integer c, t;
              KA[s] := KA[s] - 1;
              c := nr;
              if c >= 999999 then fault("overflow", c) else
              begin
                nr := c + 1;
                KA[c] := KA[s];
                EK[c,1] := 1; EV[c,1] := s;
                for t := 2 step 1 until 5 do
                  begin EK[c,t] := EK[s,t-1]; EV[c,t] := EV[s,t-1] end;
                E := E(c, 0)
              end
            end
        end
    end;
  begin
    integer n;
    for n := 0 step 1 until 10 do
      begin
        nr := 1;
        KA[0] := n;
        EK[0,1] := 0; EV[0,1] := 2;
        EK[0,2] := 0; EV[0,2] := -3;
        EK[0,3] := 0; EV[0,3] := 1;
        EK[0,4] := 0; EV[0,4] := -1;
        EK[0,5] := 0; EV[0,5] := 4;
        outinteger(1, E(0, 0));
        outstring(1, "\n")
      end
  end
end
