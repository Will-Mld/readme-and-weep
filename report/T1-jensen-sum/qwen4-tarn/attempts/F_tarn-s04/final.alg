real procedure Sum(v, term, lo, hi); value lo, hi; integer v; real term; integer lo, hi;
begin real s;
s := 0;
for v := lo step 1 until hi do s := s + term;
Sum := s
end Sum;
begin integer g, h;
integer array a[1:3, 1:4];
integer array b[1:4, 1:3];
for g := 1 step 1 until 3 do begin for h := 1 step 1 until 4 do b[h,g] := h - g; a[g,h] := g + h end;
outreal(1, Sum(g, g*g, 1, 10)); outstring(1, "\n");
outreal(1, Sum(h, 1/h, 1, 100)); outstring(1, "\n");
outreal(1, Sum(g, Sum(h, a[g,h]*b[h,g], 1, 4), 1, 3)); outstring(1, "\n");
outreal(1, Sum(h, 1/(h*(h+1)), 1, 50)); outstring(1, "\n")
end
