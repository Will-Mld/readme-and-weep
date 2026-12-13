begin
    integer procedure random(restart); Boolean restart;
    begin
        own integer state;
        if restart then
            begin state:=1; random:=1 end
        else
            begin
                state := (25173*state + 13849) % 65536;
                random := state
            end
    end random;

    Boolean procedure less(x, y); integer x, y;
        less := x < y;

    Boolean procedure modless(x, y); integer x, y;
        modless := (x % 100) < (y % 100)
                   | ((x % 100) = (y % 100) & x > y);

    procedure sort(a) size:(n) order:(before);
        integer array a; integer n; Boolean procedure before;
    begin
        integer i, j, v;
        for i:=2 step 1 until n do
        begin
            v:=a[i];
            j:=i;
        L:
            if j>1 & before(v, a[j-1]) then
            begin
                a[j]:=a[j-1];
                j:=j-1;
                go to L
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
