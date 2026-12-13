begin
    integer array a[1 : 20];
    integer i;
    integer procedure random(restart);
        value restart;
        Boolean restart;
    begin
        own integer state;
        integer tmp;
        if restart then
            begin
                state := 1;
                random := state
            end
        else
            begin
                tmp := 25173 * state + 13849;
                state := tmp - 65536 * (tmp % 65536);
                random := state
            end
    end;
    Boolean procedure before(x, y);
        value x, y;
        integer x, y;
    begin
        if x < y then
            before := true
        else
            before := false
    end;
    Boolean procedure before2(x, y);
        value x, y;
        integer x, y;
    begin
        integer rx, ry;
        rx := x - 100 * (x % 100);
        ry := y - 100 * (y % 100);
        if rx < ry then
            before2 := true
        else if rx = ry & x > y then
            before2 := true
        else
            before2 := false
    end;
    procedure sort(a, n, before);
        value n;
        integer array a;
        integer n;
        Boolean procedure before;
    begin
        integer i, j, temp;
        for i := 1 step 1 until n-1 do
            for j := 1 step 1 until n-i do
                if before(a[j+1], a[j]) then
                    begin
                        temp := a[j];
                        a[j] := a[j+1];
                        a[j+1] := temp
                    end
    end;
    random(true);
    for i := 1 step 1 until 20 do
        a[i] := random(false);
    sort(a, 20, before);
    for i := 1 step 1 until 20 do
        begin
            outinteger(1, a[i]);
            outstring(1, "\n")
        end;
    sort(a, 20, before2);
    for i := 1 step 1 until 20 do
        begin
            outinteger(1, a[i]);
            outstring(1, "\n")
        end;
end.
