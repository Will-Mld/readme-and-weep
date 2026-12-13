begin integer procedure B; B:=42;
  begin integer procedure A(k, x); value k; integer k, x; A:=B+k+x; stop
  end;
  outinteger(1, A(3, 7)); outstring(1, "\n")
end
