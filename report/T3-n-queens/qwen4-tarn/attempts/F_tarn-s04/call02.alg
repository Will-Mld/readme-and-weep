begin integer array cu[0:30], d1[0:40], d2[0:40], pos[1:11];
integer N, row, c, count;
N := 1
LN:
count := 0;
**for** r := 1 **step** 1 **until** N **do** pos[r] := 0;
row := 1;
L2: c := pos[row] + 1;
L3: if c <= N then begin
        if cu[c] == false & d1[row+c] == false & d2[row-c+N] == false then begin
            pos[row] := c; cu[c] := true; d1[row+c] := true; d2[row-c+N] := true;
            row := row + 1;
            if row <= N then begin pos[row] := 0; goto L2 ki else
            count := count + 1; row := N; goto L3
        ki else
        c := c + 1; goto L3
    ki
    cu[pos[row]] := false; d1[row+pos[row]] := false; d2[row-pos[row]+N] := false;
    row := row - 1;
    if row > 0 then goto L2 ki else
    outinteger(1, N); outinteger(1, count); outstring(1, "\n");
    N := N + 1;
    if N <= 10 then goto LN
