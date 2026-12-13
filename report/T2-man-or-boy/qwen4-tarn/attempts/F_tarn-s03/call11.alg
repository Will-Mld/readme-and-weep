begin integer procedure A(k); value k; integer k;
  integer procedure B; B:=k+1; A:=B
  end;
  A:=k*2
end;
begin integer kk; for kk:=0 step 1 until 3 do begin outinteger(1, A(kk, 5)); outstring(1, "\n") end
end
