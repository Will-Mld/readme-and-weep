begin integer g; integer array a[1:3, 1:4];
for g := 1 step 1 until 3 do begin a[g,g] := g; a[g,g] := a[g,g]*2 end
end
