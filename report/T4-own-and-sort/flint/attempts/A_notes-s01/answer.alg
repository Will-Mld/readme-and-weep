integer order;

integer function random(Boolean restart);
  own integer state;
  begin
    if restart then
      state := 1;
      random := 1
    else
      state := (25173 * state + 13849) mod 65536;
      random := state
    end
  end
end

Boolean function before(x, y);
  begin
    if order = 0 then
      before := x < y
    else
      before := (x mod 100 < y mod 100) | ((x mod 100 == y mod 100) & (x > y))
    end
  end
end

procedure sort(array a, integer n);
  integer i;
  integer j;
  integer t;
  begin
    i := n;
    while i > 1 do
      j := 1;
      while j < i do
        if before(a[j+1], a[j]) then
          t := a[j];
          a[j] := a[j+1];
          a[j+1] := t;
        end;
        j := j + 1;
      end;
      i := i - 1;
    end
  end
end

begin
  integer i;
  integer x;
  integer a[1:20];
  order := 0;
  x := random(true);
  i := 1;
  while i <= 20 do
    a[i] := random(false);
    i := i + 1;
  end;
  sort(a, 20);
  i := 1;
  while i <= 20 do
    outinteger(1, a[i]);
    outstring(1, "\n");
    i := i + 1;
  end;
  order := 1;
  sort(a, 20);
  i := 1;
  while i <= 20 do
    outinteger(1, a[i]);
    outstring(1, "\n");
    i := i + 1;
  end;
end
