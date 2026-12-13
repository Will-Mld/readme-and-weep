begin
  integer array K[1:20000], T[1:20000,1:5], F[1:20000,1:5];
  integer top, k, j;
  integer procedure doB(b); value b; integer b;
    begin
      K[b] := K[b] - 1;
      top := top + 1;
      K[top] := K[b];
      T[top,1] := b; F[top,1] := 1;
      T[top,2] := T[b,1]; F[top,2] := F[b,1];
      T[top,3] := T[b,2]; F[top,3] := F[b,2];
      T[top,4] := T[b,3]; F[top,4] := F[b,3];
      T[top,5] := T[b,4]; F[top,5] := F[b,4];
      doB := A(top);
      top := top - 1
    end;
  integer procedure evalT(a, jj); value a, jj; integer a, jj;
    evalT: if F[a,jj] = 0 then evalT := T[a,jj] else evalT := doB(T[a,jj]);
  integer procedure A(a); value a; integer a;
    A: if K[a] <= 0 then A := evalT(a,4) + evalT(a,5) else A := doB(a);
  for k := 0 step 1 until 10 do
    begin
      top := 1; K[1] := k;
      T[1,1] := 2; T[1,2] := -3; T[1,3] := 1; T[1,4] := -1; T[1,5] := 4;
      for j := 1 step 1 until 5 do F[1,j] := 0;
      outinteger(1, A(1)); outstring(1, "\n")
    end
end
