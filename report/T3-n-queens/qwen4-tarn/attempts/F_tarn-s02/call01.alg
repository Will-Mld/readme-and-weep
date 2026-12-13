begin
**integer** n, cnt, j;
**array** pos[1:10];
**Boolean** col[1:10], d1[1:20], d2[1:20];
**procedure** bt(r); **integer** r;
**begin integer** k;
**if** r <= n **then** begin
**for** k := 1 **step** 1 **until** n **do**
**if** !col[k] & !d1[r+k] & !d2[r-k+n] **then** begin
col[k] := d1[r+k] := d2[r-k+n] := true;
bt(r+1);
col[k] := d1[r+k] := d2[r-k+n] := false
**end** k
**end** k
**end** bt;
**for** n := 1 **step** 1 **until** 10 **do** begin
cnt := 0;
**for** j := 1 **step** 1 **until** 10 **do** col[j] := d1[j+n] := d2[2*n] := false
**end** j;
bt(1);
outinteger(1, n); outinteger(1, cnt); outstring(1, "\n")
**end** n
**end**
