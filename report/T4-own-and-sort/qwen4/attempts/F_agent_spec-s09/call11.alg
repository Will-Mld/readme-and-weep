begin
    Boolean procedure less(x, y); integer x, y;
        less := x < y;
    Boolean procedure modless(x, y); integer x, y;
        modless := x % 100 < y % 100;
    procedure sort(a) size:(n) order:(before);
        integer array a; integer n; Boolean procedure before;
    begin
        integer i, j;
        for i:=2 step 1 until n do
            if before(a[i], a[1]) then
            begin
                j:=a[i]; a[i]:=a[1]; a[1]:=j
            end
    end sort;
    integer array a[1:5];
    integer i;
    for i:=1 step 1 until 5 do a[i]:=6-i;
    sort(a) size:(5) order:(less);
    for i:=1 step 1 until 5 do outinteger(1, a[i]);
    outstring(1, "\n");
    sort(a) size:(5) order:(modless);
    for i:=1 step 1 until 5 do outinteger(1, a[i]);
    outstring(1, "\n")
end
