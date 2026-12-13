begin
  integer array pos[1:10];
  integer procedure fact(m);
    value m; integer m;
    fact := if m<=1 then 1 else m*fact(m-1);
  integer procedure fill(k, n);
    value k, n; integer k, n;
    begin
      pos[k] := k*k;
      fill := pos[k] + (if k=1 then 0 else fill(k-1,n))
    end;
  outinteger(1, fact(10));
  outstring(1, "\n");
  outinteger(1, fill(3, 5));
  outinteger(1, pos[1]);
  outinteger(1, pos[2]);
  outinteger(1, pos[3]);
  outstring(1, "\n")
end
