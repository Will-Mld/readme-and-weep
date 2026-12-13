array a[1:20];

function random(restart: Boolean) : integer;
  own integer state;
begin
  if restart then begin
    state := 1;
    random := 1;
  end else begin
    state := (25173 * state + 13849) % 65536;
    random := state;
  end
end

function less_than(x, y: integer) : Boolean;
begin
  less_than := x < y;
end

function mod_before(x, y: integer) : Boolean;
begin
  mod_before := (x % 100 < y % 100) | ((x % 100 == y % 100) & (x > y));
end

procedure sort(a: array; n: integer; before: function);
  integer i, j, temp;
begin
  for i := 1 to n - 1 do begin
    for j := 1 to n - i do begin
      if before(a[j+1], a[j]) then begin
        temp := a[j];
        a[j] := a[j+1];
        a[j+1] := temp;
      end;
    end;
  end;
end

program main;
begin
  integer r, i;
  r := random(true);
  for i := 1 to 20 do a[i] := random(false);
  sort(a, 20, less_than);
  for i := 1 to 20 do begin
    outinteger(1, a[i]);
    outstring(1, "\n");
  end;
  sort(a, 20, mod_before);
  for i := 1 to 20 do begin
    outinteger(1, a[i]);
    outstring(1, "\n");
  end;
  stop
end
