begin
  integer array K[0:300000], TK[0:300000,1:5], TV[0:300000,1:5];
  integer top; top := 0;
  integer procedure callB(a); value a; integer a;
  begin
    K[a] := K[a] - 1;
    top := top + 1;
    K[top] := K[a];
    TK[top,1] := 1; TV[top,1] := a;
    TK[top,2] := TK[a,1]; TV[top,2] := TV[a,1];
    TK[top,3] := TK[a,2]; TV[top,3] := TV[a,2];
    TK[top,4] := TK[a,3]; TV[top,4] := TV[a,3];
    TK[top,5] := TK[a,4]; TV[top,5] := TV[a,4];
    callB := V(top)
  end;
  integer procedure evalslot(i,a); value i,a; integer i,a;
  begin
    if TK[a,i] = 0 then evalslot := TV[a,i]
    else evalslot := callB(TV[a,i])
  end;
  integer procedure V(a); value a; integer a;
  begin
    if K[a] <= 0 then V := evalslot(4,a) + evalslot(5,a)
    else V := callB(a)
  end;
  integer n, i;
  for n := 0 step 1 until 10 do
    begin
      top := 1;
      K[1] := n;
      TK[1,1] := 0; TV[1,1] := 2;
      TK[1,2] := 0; TV[1,2] := -3;
      TK[1,3] := 0; TV[1,3] := 1;
      TK[1,4] := 0; TV[1,4] := -1;
      TK[1,5] := 0; TV[1,5] := 4;
      outinteger(1, V(1));
      outstring(1, "\n")
    end
end
