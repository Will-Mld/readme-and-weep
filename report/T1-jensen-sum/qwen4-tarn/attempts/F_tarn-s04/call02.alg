real procedure Sum(v, term, lo, hi); value lo, hi; integer v; real term; integer lo, hi;
begin real s;
s := 0;
for v := lo step 1 until hi do s := s + term;
Sum := s
end Sum;
begin integer g;
outreal(1, Sum(g, g*g, 1, 10)); outstring(1, "\n")
end
