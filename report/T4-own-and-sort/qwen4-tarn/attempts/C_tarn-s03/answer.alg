begin integer i;
array a[1:20];

integer procedure random (restart); Boolean restart;
begin own integer state;
    if restart then goto rndset;
    state := (25173 * state + 13849) % 65536;
    random := state;
    goto rndend;
rndset: random := 1
end

Boolean procedure less (x, y); integer x, y;
begin less := x < y end

Boolean procedure modless (x, y); integer x, y;
begin modless := (x % 100 < y % 100) | ((x % 100 = y % 100) & (x > y)) end

procedure sort (a, n, before); array a; integer n; Boolean procedure before;
begin integer p, q, tmp;
    p := 2;
outer: if p <= n then begin
        tmp := a[p];
        q := p - 1;
    inner: if q < 1 then goto placed;
        if !before (a[q], tmp) then goto placed;
        a[q+1] := a[q];
        q := q - 1;
        goto inner
    end
placed: a[q+1] := tmp;
    p := p + 1
end

random (true);
for i := 1 step 1 until 20 do a[i] := random (false);
sort (a, 20, less);
for i := 1 step 1 until 20 do begin outinteger (1, a[i]); outstring (1, "\n") end
sort (a, 20, modless);
for i := 1 step 1 until 20 do begin outinteger (1, a[i]); outstring (1, "\n") end
