begin integer g; integer array a[1:3, 1:4];
for g := 1 step 1 until 3 do a[g,g] := g
end outinteger(1, a[1,1])
