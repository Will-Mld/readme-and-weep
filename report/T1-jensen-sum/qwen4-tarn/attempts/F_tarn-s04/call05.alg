begin integer g, h;
integer array a[1:3, 1:4];
integer array b[1:4, 1:3];
for g := 1 step 1 until 3 do begin a[g,h] := g + h; b[h,g] := h - g end end;
outreal(1, a[1,1]); outstring(1, "\n"); outreal(1, b[1,1]); outstring(1, "\n")
end
