begin
    Boolean procedure less(x, y); integer x, y;
        less := x < y;
    Boolean procedure modless(x, y); integer x, y;
    begin
        integer rx, ry;
        rx := x - (x % 100)*100;
        ry := y - (y % 100)*100;
        modless := rx < ry | (rx = ry & x > y)
    end modless;
    procedure sort(a) size:(n) order:(before);
        integer array a; integer n; Boolean procedure before;
    begin
        integer i, j, v, w;
        for i:=2 step 1 until n do
        begin
            v:=a[i];
            j:=i;
        L:
            if j>1 then
            begin
                w:=a[j-1];
                if before(v, w) then
                begin
                    a[j]:=w;
                    j:=j-1;
                    go to L
                end
            end;
            a[j]:=v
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
