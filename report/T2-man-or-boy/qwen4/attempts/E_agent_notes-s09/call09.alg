begin
  integer array K[0:5000], T[0:5000, 1:5];
  integer FC;
  FC := 0;
  integer procedure A(k, x1, x2, x3, x4, x5);
    value k;
    integer k, x1, x2, x3, x4, x5;
    begin
      integer f;
      f := FC; FC := FC + 1;
      K[f] := k;
      T[f,1] := x1; T[f,2] := x2; T[f,3] := x3; T[f,4] := x4; T[f,5] := x5;
      integer procedure B;
        begin
          K[f] := K[f] - 1;
          B := A(K[f], -2*f-1, T[f,1], T[f,2], T[f,3], T[f,4])
        end;
      if k <= 0 then
        begin
          A := 0;
          if x4 - 2*(x4/2) != 0 then A := A + (A(-2*((-2*x4+1)/2+1), 0,0,0,0,0) * 0) end;
      if k > 0 then begin B; A := B end
    end;
  begin
    integer i;
    for i := 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10 do
      begin
        outinteger(1, A(i, 4, -6, 2, -2, 8));
        outstring(1, "\n")
      end
  end
end.
