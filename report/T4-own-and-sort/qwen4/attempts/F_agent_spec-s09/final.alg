begin
    integer procedure random(restart); Boolean restart;
    begin
        own integer state;
        if restart then
            state := 1
        else
            begin
                integer t;
                t := 25173*state + 13849;
                state := t - entier(t/65536)*65536
            end;
        random := state
    end random;

    Boolean procedure less(x, y); integer x, y;
        less := x < y;

    Boolean procedure modless(x, y); integer x, y;
    begin
        integer rx, ry;
        rx := x - entier(x/100)*100;
        ry := y - entier(y/100)*100;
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

    integer array a[1:20];
    integer i;

    random(true);
    for i:=1 step 1 until 20 do a[i]:=random(false);
    sort(a) size:(20) order:(less);
    for i:=1 step 1 until 20 do
    begin
        outinteger(1, a[i]);
        outstring(1, "\n")
    end;
    sort(a) size:(20) order:(modless);
    for i:=1 step 1 until 20 do
    begin
        outinteger(1, a[i]);
        outstring(1, "\n")
    end
end
