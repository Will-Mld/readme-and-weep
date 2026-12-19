begin
  integer array a[1:20];
  integer i, dummy;

  integer procedure random(restart);
    value restart; Boolean restart;
  begin
    own integer state;
    integer t;
    if restart then
      begin state:=1; random:=1 end
    else
      begin
        t:=25173*state+13849;
        state:=t-65536*(t%65536);
        random:=state
      end
  end random;

  Boolean procedure less(x, y);
    value x, y; integer x, y;
    less:=x<y;

  Boolean procedure byLast(x, y);
    value x, y; integer x, y;
  begin
    integer mx, my;
    mx:=x-100*(x%100);
    my:=y-100*(y%100);
    if mx<my then byLast:=true
    else if mx=my then byLast:=x>y
    else byLast:=false
  end byLast;

  procedure sort(a, n, before);
    value n;
    integer array a; integer n; Boolean procedure before;
  begin
    integer i, j, t;
    for i:=2 step 1 until n do
    begin
      t:=a[i]; j:=i-1;
      L: if j>=1 then
           if before(t, a[j]) then
           begin a[j+1]:=a[j]; j:=j-1; goto L end;
      a[j+1]:=t
    end
  end sort;

  dummy:=random(true);
  for i:=1 step 1 until 20 do a[i]:=random(false);

  sort(a, 20, less);
  for i:=1 step 1 until 20 do
  begin outinteger(1, a[i]); outstring(1, "\n") end;

  sort(a, 20, byLast);
  for i:=1 step 1 until 20 do
  begin outinteger(1, a[i]); outstring(1, "\n") end
end
