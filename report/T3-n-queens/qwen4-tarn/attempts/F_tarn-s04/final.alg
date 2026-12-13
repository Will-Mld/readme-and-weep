begin integer array cu[0:30], d1[0:40], d2[0:40], pos[1:11];
integer N, row, c, count, r;
N := 1;
LN: count := 0;
r := 0;
LZ: r := r + 1; pos[r] := 0; if r < N then goto LZ;
row := 1;
L2: c := pos[row] + 1;
L3: if c > N then goto LB;
if cu[c] = 1 | d1[row+c] = 1 | d2[row-c+N] = 1 then goto L6;
if pos[row] > 0 then goto LM;
LP: pos[row] := c; cu[c] := 1; d1[row+c] := 1; d2[row-c+N] := 1;
if row < N then goto L5;
count := count + 1;
L4: cu[c] := 0; d1[row+c] := 0; d2[row-c+N] := 0;
L6: c := c + 1; goto L3;
L5: row := row + 1; pos[row] := 0; goto L2;
LB: if pos[row] > 0 then goto LM;
LG: row := row - 1;
if row > 0 then goto L2;
outinteger(1, N); outinteger(1, count); outstring(1, "\n");
N := N + 1;
if N <= 10 then goto LN
LM: cu[pos[row]] := 0; d1[row+pos[row]] := 0; d2[row-pos[row]+N] := 0; goto LG;
end
