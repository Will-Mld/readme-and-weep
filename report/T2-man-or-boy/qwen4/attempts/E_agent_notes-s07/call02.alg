begin
  integer array KK[0:64], KD[0:64,1:5], K1[0:64,1:5], K2[0:64,1:5];
  integer procedure Val(L, j); value L, j; integer L, j;
    Val: if KD[L,j] == 0 then Val := K1[L,j]
         else if KD[L,j] == 1 then Val := Bexec(K1[L,j])
         else Val := Val(K1[L,j], K2[L,j]);
  integer procedure Bexec(m); value m; integer m;
    Bexec: begin
             integer j;
             KK[m] := KK[m] - 1;
             KD[m+1,1] := 1; K1[m+1,1] := m;
             for j := 2 step 1 until 5 do
               begin K2[m+1,j] := j-1; K1[m+1,j] := m; KD[m+1,j] := 2 end;
             KK[m+1] := KK[m];
             Bexec := Act(m+1)
           end;
  integer procedure Act(L); value L; integer L;
    Act: if KK[L] <= 0 then Act := Val(L,4) + Val(L,5)
         else Act := Bexec(L);
  begin
    integer n;
    for n := 0 step 1 until 10 do
      begin
        KK[0] := n;
        KD[0,1] := 0; K1[0,1] := 2;
        KD[0,2] := 0; K1[0,2] := -3;
        KD[0,3] := 0; K1[0,3] := 1;
        KD[0,4] := 0; K1[0,4] := -1;
        KD[0,5] := 0; K1[0,5] := 4;
        outinteger(1, Act(0));
        outstring(1, "\n")
      end
  end
end
